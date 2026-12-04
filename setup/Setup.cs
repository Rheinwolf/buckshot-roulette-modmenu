// Graphical installer for the unofficial Buckshot Roulette mod menu (fan mod, not by the game's
// developer). One exe with the mod script inside: it finds the game, then installs, updates or
// removes the mod. It does the same as install.ps1, keep the two in step. Build: setup\build.ps1
// (C# 5, .NET Framework 4, which every Windows 10 and 11 has).
//
// The window is drawn by hand (Theme, FancyButton, PathCard, StatusCard, SetupForm): no title bar
// of Windows, the shells of the mod's shell display in the header, three steps, rounded cards.
//
// Command line (optional):
//   --path "<game folder>"    use this folder instead of searching
//   --install | --uninstall   no window; exit code 0 = done, 1 = failed
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Text;
using System.IO;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Text;
using System.Text.RegularExpressions;
using System.Windows.Forms;
using Microsoft.Win32;

namespace BuckshotModMenuSetup
{
	static class Mod
	{
		public const int AppId = 2835570;
		public const string ExeName = "Buckshot Roulette.exe";
		public const string ModFile = "buckshot_modmenu.gd";
		public const string Marker = "; buckshot-roulette-modmenu";
		public const string Site = "https://github.com/Rheinwolf/buckshot-roulette-modmenu";
		static readonly string[] LogFiles = { "buckshot_modmenu.log", "buckshot_modmenu.old.log" };
		static byte[] script;

		public static string SettingsFile
		{
			get
			{
				return Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData),
					@"Godot\app_userdata\Buckshot Roulette\buckshot_modmenu.cfg");
			}
		}

		// The mod script, built into this exe as a resource.
		public static byte[] Script
		{
			get
			{
				if (script == null)
				{
					using (Stream s = Assembly.GetExecutingAssembly().GetManifestResourceStream(ModFile))
					using (MemoryStream m = new MemoryStream())
					{
						s.CopyTo(m);
						script = m.ToArray();
					}
				}
				return script;
			}
		}

		public static string VersionOf(string text)
		{
			Match m = Regex.Match(text, "const VERSION := \"([^\"]+)\"");
			return m.Success ? m.Groups[1].Value : null;
		}

		public static string Version
		{
			get { return VersionOf(Encoding.UTF8.GetString(Script)) ?? "?"; }
		}

		// ------------------------------------------------------------------ find the game folder

		// The Steam installation, all Steam libraries, and the game's folder in the one that has it.
		public static string FindGame()
		{
			string steam = null;
			string[] keys = { @"HKEY_CURRENT_USER\Software\Valve\Steam", @"HKEY_LOCAL_MACHINE\SOFTWARE\WOW6432Node\Valve\Steam",
				@"HKEY_LOCAL_MACHINE\SOFTWARE\Valve\Steam" };
			foreach (string key in keys)
			{
				foreach (string value in new[] { "SteamPath", "InstallPath" })
				{
					try { steam = Registry.GetValue(key, value, null) as string; }
					catch (Exception) { steam = null; }
					if (!string.IsNullOrEmpty(steam)) break;
				}
				if (!string.IsNullOrEmpty(steam)) break;
			}
			if (string.IsNullOrEmpty(steam)) return null;
			steam = steam.Replace('/', '\\');

			List<string> libs = new List<string> { steam };
			try
			{
				string vdf = Path.Combine(steam, @"steamapps\libraryfolders.vdf");
				if (File.Exists(vdf))
					foreach (Match m in Regex.Matches(File.ReadAllText(vdf), "\"path\"\\s+\"([^\"]+)\""))
						libs.Add(m.Groups[1].Value.Replace(@"\\", @"\"));
			}
			catch (Exception) { }

			HashSet<string> seen = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
			foreach (string lib in libs)
			{
				if (!seen.Add(lib)) continue;
				try
				{
					string manifest = Path.Combine(lib, @"steamapps\appmanifest_" + AppId + ".acf");
					if (!File.Exists(manifest)) continue;
					string installDir = "Buckshot Roulette";
					Match m = Regex.Match(File.ReadAllText(manifest), "\"installdir\"\\s+\"([^\"]+)\"");
					if (m.Success) installDir = m.Groups[1].Value;
					string found = FindExeBelow(Path.Combine(lib, @"steamapps\common\" + installDir), 2);
					if (found != null) return RealPath(found);
				}
				catch (Exception) { }
			}
			return null;
		}

		// The folder with the game's exe: this one or up to two levels below it.
		public static string FindExeBelow(string dir, int depth)
		{
			try
			{
				if (!Directory.Exists(dir)) return null;
				if (File.Exists(Path.Combine(dir, ExeName))) return dir;
				string preferred = Path.Combine(dir, "Buckshot Roulette_windows");
				if (depth > 0 && File.Exists(Path.Combine(preferred, ExeName))) return preferred;
				if (depth == 0) return null;
				foreach (string sub in Directory.GetDirectories(dir))
				{
					string hit = FindExeBelow(sub, depth - 1);
					if (hit != null) return hit;
				}
			}
			catch (Exception) { }
			return null;
		}

		// A folder (or the exe) the user picked: the game folder it stands for, or null.
		public static string Resolve(string picked)
		{
			if (string.IsNullOrEmpty(picked)) return null;
			string dir = File.Exists(picked) ? Path.GetDirectoryName(picked) : picked;
			string found = FindExeBelow(dir, 2);
			return found == null ? null : RealPath(found);
		}

		// Steam often stores its path in lower case: the real spelling, for override.cfg.
		public static string RealPath(string path)
		{
			DirectoryInfo di = new DirectoryInfo(Path.GetFullPath(path));
			List<string> parts = new List<string>();
			while (di.Parent != null)
			{
				string name = di.Name;
				try
				{
					DirectoryInfo[] hit = di.Parent.GetDirectories(di.Name);
					if (hit.Length > 0) name = hit[0].Name;
				}
				catch (Exception) { }
				parts.Insert(0, name);
				di = di.Parent;
			}
			return di.FullName.ToUpperInvariant() + string.Join(@"\", parts);
		}

		// ------------------------------------------------------------------ state

		// The version in mods\buckshot_modmenu.gd ("?" if unreadable), or null if it is not there.
		public static string InstalledVersion(string game)
		{
			string file = Path.Combine(game, "mods", ModFile);
			if (!File.Exists(file)) return null;
			try { return VersionOf(File.ReadAllText(file)) ?? "?"; }
			catch (Exception) { return "?"; }
		}

		public static bool OverrideIsOurs(string game)
		{
			string file = Path.Combine(game, "override.cfg");
			try { return File.Exists(file) && File.ReadAllText(file).Contains(Marker); }
			catch (Exception) { return false; }
		}

		public static bool GameRunning(string game)
		{
			foreach (Process p in Process.GetProcessesByName(Path.GetFileNameWithoutExtension(ExeName)))
			{
				try
				{
					if (p.MainModule.FileName.StartsWith(game + "\\", StringComparison.OrdinalIgnoreCase)) return true;
				}
				catch (Exception) { return true; }   // can't tell: better say it runs
			}
			return false;
		}

		// -1 if a is older than b, 0 if the same, 1 if newer (0 if either is not a version).
		public static int Compare(string a, string b)
		{
			System.Version va, vb;
			if (a == null || b == null || !System.Version.TryParse(a, out va) || !System.Version.TryParse(b, out vb)) return 0;
			return va.CompareTo(vb);
		}

		// ------------------------------------------------------------------ install and remove

		static bool IsLink(string path)
		{
			try { return (File.GetAttributes(path) & FileAttributes.ReparsePoint) != 0; }
			catch (Exception) { return false; }
		}

		// Run as administrator, the setup must not write through a link someone put into the game
		// folder: it refuses symbolic links and junctions at every path it touches.
		static void RefuseLinks(string game)
		{
			string modsDir = Path.Combine(game, "mods");
			string over = Path.Combine(game, "override.cfg");
			List<string> paths = new List<string> { game, modsDir, Path.Combine(modsDir, ModFile), over, over + ".bak" };
			foreach (string name in LogFiles)
			{
				paths.Add(Path.Combine(modsDir, name));
				paths.Add(Path.Combine(Path.GetDirectoryName(SettingsFile), name));
			}
			foreach (string p in paths)
				if (IsLink(p))
					throw new IOException(p + " is a link (symbolic link or junction). For safety, the setup does not touch links. "
						+ "Please remove it and try again.");
		}

		public static void Install(string game, List<string> log)
		{
			RefuseLinks(game);
			string modsDir = Path.Combine(game, "mods");
			string dest = Path.Combine(modsDir, ModFile);
			string over = Path.Combine(game, "override.cfg");
			Directory.CreateDirectory(modsDir);
			File.WriteAllBytes(dest, Script);
			log.Add(@"Copied mods\" + ModFile + ".");
			if (File.Exists(over) && !File.ReadAllText(over).Contains(Marker))
			{
				File.Copy(over, over + ".bak", true);
				log.Add("Backed up your own override.cfg as override.cfg.bak (it comes back when you remove the mod).");
			}
			// Godot needs an absolute path here: a relative one would be looked up inside the game archive.
			string cfg = Marker + "\n"
				+ "; Unofficial Buckshot Roulette mod menu (fan mod, not by the game's developer).\n"
				+ "; Godot reads this file at startup and loads the mod as well.\n"
				+ "; To remove it: run the setup (Remove mod) or uninstall.bat, or delete this file and mods\\" + ModFile + ".\n"
				+ "\n"
				+ "[autoload]\n"
				+ "\n"
				+ "BuckshotModMenu=\"" + dest.Replace('\\', '/') + "\"\n";
			File.WriteAllText(over, cfg, new UTF8Encoding(false));
			log.Add("Wrote override.cfg.");
		}

		public static void Uninstall(string game, List<string> log)
		{
			RefuseLinks(game);
			string modsDir = Path.Combine(game, "mods");
			string dest = Path.Combine(modsDir, ModFile);
			string over = Path.Combine(game, "override.cfg");
			string backup = over + ".bak";
			if (File.Exists(over))
			{
				if (File.ReadAllText(over).Contains(Marker))
				{
					File.Delete(over);
					log.Add("Removed override.cfg.");
				}
				else log.Add("override.cfg was not written by this mod, so it stays as it is.");
			}
			if (File.Exists(backup) && !File.Exists(over))
			{
				File.Move(backup, over);
				log.Add("Restored your own override.cfg.");
			}
			if (File.Exists(dest))
			{
				File.Delete(dest);
				log.Add(@"Removed mods\" + ModFile + ".");
			}
			// The debug log (only there if it was turned on in the menu).
			string settingsDir = Path.GetDirectoryName(SettingsFile);
			foreach (string name in LogFiles)
			{
				foreach (string dir in new[] { modsDir, settingsDir })
				{
					string file = Path.Combine(dir, name);
					if (File.Exists(file))
					{
						File.Delete(file);
						log.Add("Removed the debug log " + name + ".");
					}
				}
			}
			if (Directory.Exists(modsDir) && Directory.GetFileSystemEntries(modsDir).Length == 0) Directory.Delete(modsDir);
			if (File.Exists(SettingsFile))
			{
				File.Delete(SettingsFile);
				log.Add("Removed the mod settings.");
			}
		}
	}

	// ====================================================================== look

	static class Theme
	{
		public static readonly Color Back = Color.FromArgb(12, 12, 13);
		public static readonly Color Foot = Color.FromArgb(17, 17, 19);
		public static readonly Color Line = Color.FromArgb(46, 46, 52);
		public static readonly Color Fore = Color.FromArgb(232, 232, 236);
		public static readonly Color Dim = Color.FromArgb(142, 142, 150);
		public static readonly Color Faint = Color.FromArgb(84, 84, 92);
		public static readonly Color Brass = Color.FromArgb(209, 168, 77);
		public static readonly Color BrassLight = Color.FromArgb(246, 216, 146);
		public static readonly Color BrassDark = Color.FromArgb(138, 100, 36);
		public static readonly Color Live = Color.FromArgb(226, 52, 58);
		public static readonly Color Blank = Color.FromArgb(56, 104, 236);
		public static readonly Color Ok = Color.FromArgb(108, 214, 124);
		public static readonly Color Warn = Color.FromArgb(255, 196, 72);
		public static readonly Color Bad = Color.FromArgb(255, 96, 92);

		public static readonly Font Kicker = new Font("Segoe UI Semibold", 8.5F);
		public static readonly Font Title = Display(34F);
		public static readonly Font Body = new Font("Segoe UI", 10F);
		public static readonly Font Small = new Font("Segoe UI", 9F);
		public static readonly Font Label = new Font("Segoe UI Semibold", 7.5F);
		public static readonly Font Step = new Font("Segoe UI Semibold", 8F);
		public static readonly Font Heading = new Font("Segoe UI Semibold", 12.5F);
		public static readonly Font Button = new Font("Segoe UI", 10F);
		public static readonly Font ButtonBold = new Font("Segoe UI Semibold", 10.5F);
		public static readonly Font Key = new Font("Segoe UI Semibold", 9.5F);

		public static float K = 1F;   // display scale, 1 = 96 dpi (100 %)

		public static int S(float v) { return (int)Math.Round(v * K); }
		public static float F(float v) { return v * K; }
		public static Color Alpha(Color c, int a) { return Color.FromArgb(a, c.R, c.G, c.B); }

		public static Color Shade(Color c, float f)
		{
			return Color.FromArgb(c.A, Clamp(c.R * f), Clamp(c.G * f), Clamp(c.B * f));
		}

		static int Clamp(float v) { return v < 0 ? 0 : v > 255 ? 255 : (int)v; }

		// The display face of Windows 11 if it is there, else Segoe UI.
		static Font Display(float pt)
		{
			foreach (string name in new[] { "Segoe UI Variable Display Semibold", "Segoe UI Variable Display" })
			{
				Font f = new Font(name, pt, name.EndsWith("Semibold") ? FontStyle.Regular : FontStyle.Bold);
				if (f.Name == name) return f;
				f.Dispose();
			}
			return new Font("Segoe UI Semibold", pt);
		}

		public static GraphicsPath Round(RectangleF r, float radius)
		{
			GraphicsPath p = new GraphicsPath();
			float d = Math.Min(radius * 2, Math.Min(r.Width, r.Height));
			if (d <= 0)
			{
				p.AddRectangle(r);
				return p;
			}
			p.AddArc(r.X, r.Y, d, d, 180, 90);
			p.AddArc(r.Right - d, r.Y, d, d, 270, 90);
			p.AddArc(r.Right - d, r.Bottom - d, d, d, 0, 90);
			p.AddArc(r.X, r.Bottom - d, d, d, 90, 90);
			p.CloseFigure();
			return p;
		}

		static readonly StringFormat typo = Typo();

		static StringFormat Typo()
		{
			StringFormat f = (StringFormat)StringFormat.GenericTypographic.Clone();
			f.FormatFlags |= StringFormatFlags.MeasureTrailingSpaces | StringFormatFlags.NoWrap;
			return f;
		}

		// Text with space between the letters; returns the x after it.
		public static float Tracked(Graphics g, string text, Font font, Color color, float x, float y, float tracking)
		{
			using (SolidBrush b = new SolidBrush(color))
				foreach (char c in text)
				{
					string s = c.ToString();
					g.DrawString(s, font, b, x, y, typo);
					x += g.MeasureString(s, font, PointF.Empty, typo).Width + tracking;
				}
			return x - tracking;
		}

		// The same as an outline, for a gradient fill.
		public static GraphicsPath TrackedPath(Graphics g, string text, Font font, float x, float y, float tracking)
		{
			GraphicsPath p = new GraphicsPath();
			float em = font.SizeInPoints * g.DpiY / 72F;
			foreach (char c in text)
			{
				string s = c.ToString();
				p.AddString(s, font.FontFamily, (int)font.Style, em, new PointF(x, y), typo);
				x += g.MeasureString(s, font, PointF.Empty, typo).Width + tracking;
			}
			return p;
		}

		// A soft round light.
		public static void Glow(Graphics g, RectangleF r, Color c)
		{
			using (GraphicsPath p = new GraphicsPath())
			{
				p.AddEllipse(r);
				using (PathGradientBrush b = new PathGradientBrush(p))
				{
					b.CenterColor = c;
					b.SurroundColors = new[] { Color.FromArgb(0, c.R, c.G, c.B) };
					g.FillPath(b, p);
				}
			}
		}

		// Film grain over the background, so the dark areas don't look flat.
		static Bitmap grain;
		public static Bitmap Grain
		{
			get
			{
				if (grain == null)
				{
					grain = new Bitmap(128, 128);
					Random r = new Random(7);
					for (int y = 0; y < 128; y++)
						for (int x = 0; x < 128; x++)
							grain.SetPixel(x, y, Color.FromArgb(r.Next(0, 9), 255, 255, 255));
				}
				return grain;
			}
		}

		// A shotgun shell standing on (cx, baseY), w wide and h tall, turned by angle degrees.
		public static void Shell(Graphics g, float cx, float baseY, float w, float h, float angle, Color color)
		{
			GraphicsState st = g.Save();
			g.TranslateTransform(cx, baseY);
			g.RotateTransform(angle);
			float x = -w / 2, top = -h, brassH = h * 0.27F, mid = -brassH, r = w * 0.16F;
			using (GraphicsPath body = new GraphicsPath())
			{
				body.AddArc(x, top, 2 * r, 2 * r, 180, 90);
				body.AddArc(x + w - 2 * r, top, 2 * r, 2 * r, 270, 90);
				body.AddLine(x + w, mid, x, mid);
				body.CloseFigure();
				using (LinearGradientBrush b = new LinearGradientBrush(new RectangleF(x, top, w, h), color, color, LinearGradientMode.Horizontal))
				{
					ColorBlend cb = new ColorBlend();
					cb.Colors = new[] { Shade(color, 0.32F), Shade(color, 1.2F), color, Shade(color, 0.5F), Shade(color, 0.22F) };
					cb.Positions = new[] { 0F, 0.27F, 0.5F, 0.82F, 1F };
					b.InterpolationColors = cb;
					g.FillPath(b, body);
				}
				GraphicsState clip = g.Save();
				g.SetClip(body, CombineMode.Intersect);
				using (SolidBrush hi = new SolidBrush(Color.FromArgb(70, 255, 255, 255)))
					g.FillRectangle(hi, x + w * 0.19F, top + r, w * 0.07F, (mid - top) - r * 1.5F);
				using (Pen crimp = new Pen(Color.FromArgb(80, 0, 0, 0), Math.Max(1F, w * 0.035F)))
					for (int i = 1; i <= 3; i++)
						g.DrawLine(crimp, x, top + i * w * 0.075F, x + w, top + i * w * 0.075F);
				g.Restore(clip);
			}
			RectangleF br = new RectangleF(x - w * 0.05F, mid, w * 1.1F, brassH);
			using (LinearGradientBrush b = new LinearGradientBrush(br, BrassDark, BrassDark, LinearGradientMode.Horizontal))
			{
				ColorBlend cb = new ColorBlend();
				cb.Colors = new[] { Shade(BrassDark, 0.6F), BrassLight, Brass, BrassDark, Shade(BrassDark, 0.45F) };
				cb.Positions = new[] { 0F, 0.3F, 0.55F, 0.84F, 1F };
				b.InterpolationColors = cb;
				g.FillRectangle(b, br);
			}
			using (SolidBrush dark = new SolidBrush(Color.FromArgb(110, 0, 0, 0)))
			{
				g.FillRectangle(dark, br.X, br.Y, br.Width, Math.Max(1F, brassH * 0.05F));
				g.FillRectangle(dark, br.X, br.Bottom - brassH * 0.2F, br.Width, Math.Max(1F, brassH * 0.06F));
			}
			g.Restore(st);
		}

		// A round badge with a check, an exclamation mark, a cross, an "i" or a spinner.
		public static void Badge(Graphics g, RectangleF r, Color color, StatusCard.Mood mood)
		{
			float cx = r.X + r.Width / 2, cy = r.Y + r.Height / 2, u = r.Width / 2;
			if (mood == StatusCard.Mood.Busy)
			{
				using (Pen track = new Pen(Alpha(color, 50), F(3)))
					g.DrawEllipse(track, r.X + F(2), r.Y + F(2), r.Width - F(4), r.Height - F(4));
				using (Pen arc = new Pen(color, F(3)))
				{
					arc.StartCap = arc.EndCap = LineCap.Round;
					g.DrawArc(arc, r.X + F(2), r.Y + F(2), r.Width - F(4), r.Height - F(4), (Environment.TickCount / 3) % 360, 100);
				}
				return;
			}
			using (SolidBrush fill = new SolidBrush(Alpha(color, 34))) g.FillEllipse(fill, r);
			using (Pen ring = new Pen(Alpha(color, 170), F(1.5F))) g.DrawEllipse(ring, r);
			using (Pen p = new Pen(color, F(2.6F)))
			{
				p.StartCap = p.EndCap = LineCap.Round;
				p.LineJoin = LineJoin.Round;
				if (mood == StatusCard.Mood.Ok)
					g.DrawLines(p, new[] { new PointF(cx - u * 0.4F, cy + u * 0.02F), new PointF(cx - u * 0.1F, cy + u * 0.32F),
						new PointF(cx + u * 0.42F, cy - u * 0.28F) });
				else if (mood == StatusCard.Mood.Bad)
				{
					g.DrawLine(p, cx - u * 0.3F, cy - u * 0.3F, cx + u * 0.3F, cy + u * 0.3F);
					g.DrawLine(p, cx + u * 0.3F, cy - u * 0.3F, cx - u * 0.3F, cy + u * 0.3F);
				}
				else
				{
					bool warn = mood == StatusCard.Mood.Warn;
					g.DrawLine(p, cx, cy + (warn ? -u * 0.42F : -u * 0.08F), cx, cy + (warn ? u * 0.1F : u * 0.42F));
					float dot = F(3.2F), dy = warn ? cy + u * 0.42F : cy - u * 0.42F;
					using (SolidBrush b = new SolidBrush(color)) g.FillEllipse(b, cx - dot / 2, dy - dot / 2, dot, dot);
				}
			}
		}
	}

	// A button drawn by hand: brass (primary), outlined (ghost), red (danger), or a title-bar button.
	class FancyButton : Control, IButtonControl
	{
		public enum Kind { Primary, Ghost, Danger, Minimize, Close }
		Kind kind;
		bool hover, down;

		public DialogResult DialogResult { get; set; }

		public FancyButton(string text, Kind look)
		{
			SetStyle(ControlStyles.AllPaintingInWmPaint | ControlStyles.OptimizedDoubleBuffer | ControlStyles.UserPaint
				| ControlStyles.ResizeRedraw | ControlStyles.SupportsTransparentBackColor | ControlStyles.Selectable, true);
			SetStyle(ControlStyles.StandardClick | ControlStyles.StandardDoubleClick, false);
			BackColor = Color.Transparent;
			Cursor = Cursors.Hand;
			AccessibleRole = AccessibleRole.PushButton;
			Look = look;
			Text = text;
		}

		public Kind Look
		{
			get { return kind; }
			set
			{
				kind = value;
				Font = value == Kind.Primary || value == Kind.Danger ? Theme.ButtonBold : Theme.Button;
				Invalidate();
			}
		}

		public void NotifyDefault(bool value) { }

		public void PerformClick()
		{
			if (Enabled && Visible) OnClick(EventArgs.Empty);
		}

		protected override void OnTextChanged(EventArgs e) { base.OnTextChanged(e); AccessibleName = Text; Invalidate(); }
		protected override void OnEnabledChanged(EventArgs e) { base.OnEnabledChanged(e); Cursor = Enabled ? Cursors.Hand : Cursors.Default; Invalidate(); }
		protected override void OnGotFocus(EventArgs e) { base.OnGotFocus(e); Invalidate(); }
		protected override void OnLostFocus(EventArgs e) { base.OnLostFocus(e); Invalidate(); }
		protected override void OnMouseEnter(EventArgs e) { base.OnMouseEnter(e); hover = true; Invalidate(); }

		protected override void OnMouseLeave(EventArgs e)
		{
			base.OnMouseLeave(e);
			hover = down = false;
			Invalidate();
		}

		protected override void OnMouseDown(MouseEventArgs e)
		{
			base.OnMouseDown(e);
			if (e.Button != MouseButtons.Left) return;
			down = true;
			Invalidate();
		}

		protected override void OnMouseUp(MouseEventArgs e)
		{
			base.OnMouseUp(e);
			bool click = down && ClientRectangle.Contains(e.Location);
			down = false;
			Invalidate();
			if (click) PerformClick();
		}

		protected override void OnKeyUp(KeyEventArgs e)
		{
			base.OnKeyUp(e);
			if (e.KeyCode == Keys.Space) PerformClick();
		}

		protected override void OnPaint(PaintEventArgs e)
		{
			Graphics g = e.Graphics;
			g.SmoothingMode = SmoothingMode.AntiAlias;
			bool chrome = kind == Kind.Minimize || kind == Kind.Close;
			RectangleF r = new RectangleF(Theme.F(3), Theme.F(3), Width - Theme.F(6), Height - Theme.F(6));
			float rad = chrome ? Theme.F(7) : Theme.F(10);
			Color text = Enabled ? Theme.Fore : Theme.Faint;
			using (GraphicsPath p = Theme.Round(r, rad))
			{
				if (kind == Kind.Primary && Enabled)
				{
					if (hover && !down)
						for (int i = 3; i >= 1; i--)
							using (Pen glow = new Pen(Theme.Alpha(Theme.Brass, 22 * (4 - i)), Theme.F(i * 1.6F))) g.DrawPath(glow, p);
					Color top = down ? Theme.Brass : hover ? Color.FromArgb(255, 228, 168) : Theme.BrassLight;
					Color bottom = down ? Theme.BrassDark : hover ? Theme.Brass : Color.FromArgb(194, 150, 60);
					using (LinearGradientBrush b = new LinearGradientBrush(r, top, bottom, LinearGradientMode.Vertical)) g.FillPath(b, p);
					using (Pen edge = new Pen(Color.FromArgb(100, 255, 255, 255), Theme.F(1)))
						g.DrawLine(edge, r.X + rad, r.Y + Theme.F(1), r.Right - rad, r.Y + Theme.F(1));
					text = Color.FromArgb(28, 20, 6);
				}
				else if (kind == Kind.Danger)
				{
					using (SolidBrush b = new SolidBrush(Theme.Alpha(Theme.Bad, !Enabled ? 10 : down ? 80 : hover ? 52 : 26))) g.FillPath(b, p);
					using (Pen pen = new Pen(Theme.Alpha(Theme.Bad, !Enabled ? 40 : hover ? 220 : 130), Theme.F(1))) g.DrawPath(pen, p);
					text = Enabled ? Color.FromArgb(255, 164, 160) : Theme.Faint;
				}
				else if (chrome)
				{
					if (hover)
						using (SolidBrush b = new SolidBrush(kind == Kind.Close ? Color.FromArgb(200, 42, 30) : Color.FromArgb(30, 255, 255, 255)))
							g.FillPath(b, p);
				}
				else   // ghost, and a disabled primary
				{
					using (SolidBrush b = new SolidBrush(Color.FromArgb(!Enabled ? 4 : down ? 34 : hover ? 22 : 10, 255, 255, 255))) g.FillPath(b, p);
					using (Pen pen = new Pen(Color.FromArgb(!Enabled ? 24 : hover ? 80 : 44, 255, 255, 255), Theme.F(1))) g.DrawPath(pen, p);
				}
			}
			if (Focused && ShowFocusCues)
			{
				RectangleF f = RectangleF.Inflate(r, Theme.F(2.2F), Theme.F(2.2F));
				using (GraphicsPath fp = Theme.Round(f, rad + Theme.F(2.2F)))
				using (Pen pen = new Pen(Theme.BrassLight, Theme.F(1.6F))) g.DrawPath(pen, fp);
			}
			if (chrome)
			{
				float cx = Width / 2F, cy = Height / 2F, u = Theme.F(5);
				using (Pen pen = new Pen(hover ? Color.White : Theme.Dim, Theme.F(1.3F)))
				{
					if (kind == Kind.Close)
					{
						g.DrawLine(pen, cx - u, cy - u, cx + u, cy + u);
						g.DrawLine(pen, cx + u, cy - u, cx - u, cy + u);
					}
					else g.DrawLine(pen, cx - u, cy, cx + u, cy);
				}
				return;
			}
			TextRenderer.DrawText(g, Text, Font, Rectangle.Round(r), text,
				TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.EndEllipsis | TextFormatFlags.NoPrefix);
		}
	}

	// The game folder: a card with a folder, the path and a Change button.
	class PathCard : Control
	{
		public readonly FancyButton Change = new FancyButton("Change...", FancyButton.Kind.Ghost);
		string path = "";

		public PathCard()
		{
			SetStyle(ControlStyles.AllPaintingInWmPaint | ControlStyles.OptimizedDoubleBuffer | ControlStyles.UserPaint
				| ControlStyles.ResizeRedraw | ControlStyles.SupportsTransparentBackColor, true);
			BackColor = Color.Transparent;
			AccessibleRole = AccessibleRole.StaticText;
			Controls.Add(Change);
			PathText = "";
		}

		public string PathText
		{
			get { return path; }
			set
			{
				path = value ?? "";
				Text = path;
				AccessibleName = "Game folder: " + (path == "" ? "not found yet" : path);
				Invalidate();
			}
		}

		protected override void OnResize(EventArgs e)
		{
			base.OnResize(e);
			Change.SetBounds(Width - Theme.S(128), (Height - Theme.S(44)) / 2, Theme.S(116), Theme.S(44));
		}

		protected override void OnPaint(PaintEventArgs e)
		{
			Graphics g = e.Graphics;
			g.SmoothingMode = SmoothingMode.AntiAlias;
			g.TextRenderingHint = TextRenderingHint.AntiAliasGridFit;
			RectangleF r = new RectangleF(0.5F, 0.5F, Width - 1F, Height - 1F);
			using (GraphicsPath p = Theme.Round(r, Theme.F(14)))
			{
				using (LinearGradientBrush b = new LinearGradientBrush(r, Color.FromArgb(29, 29, 33), Color.FromArgb(20, 20, 23), LinearGradientMode.Vertical))
					g.FillPath(b, p);
				using (Pen pen = new Pen(Theme.Line, 1F)) g.DrawPath(pen, p);
			}
			// folder
			float fx = Theme.F(22), fw = Theme.F(28), fh = Theme.F(21), fy = Height / 2F - fh / 2 + Theme.F(1);
			using (SolidBrush back = new SolidBrush(Theme.BrassDark))
			{
				using (GraphicsPath tab = Theme.Round(new RectangleF(fx, fy - Theme.F(4), fw * 0.45F, Theme.F(8)), Theme.F(2))) g.FillPath(back, tab);
				using (GraphicsPath plate = Theme.Round(new RectangleF(fx, fy, fw, fh), Theme.F(3))) g.FillPath(back, plate);
			}
			RectangleF front = new RectangleF(fx, fy + Theme.F(5), fw, fh - Theme.F(5));
			using (GraphicsPath fp = Theme.Round(front, Theme.F(3)))
			using (LinearGradientBrush b = new LinearGradientBrush(front, Theme.BrassLight, Theme.Brass, LinearGradientMode.Vertical))
				g.FillPath(b, fp);
			float tx = Theme.F(66);
			Theme.Tracked(g, "GAME FOLDER", Theme.Label, Theme.Dim, tx, Height / 2F - Theme.F(20), Theme.F(1.8F));
			Rectangle pr = new Rectangle(Theme.S(66), Height / 2 - Theme.S(4), Width - Theme.S(66) - Theme.S(142), Theme.S(24));
			TextRenderer.DrawText(g, path == "" ? "Not found yet" : path, Theme.Body, pr, path == "" ? Theme.Faint : Theme.Fore,
				TextFormatFlags.PathEllipsis | TextFormatFlags.SingleLine | TextFormatFlags.NoPrefix | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPadding);
		}
	}

	// What is going on: a badge, a heading and the details (optionally with a key cap, "press F1").
	class StatusCard : Control
	{
		public enum Mood { Ok, Warn, Bad, Info, Busy }
		Mood mood = Mood.Info;
		string heading = "", detail = "", keyBefore, keycap, keyAfter;

		public StatusCard()
		{
			SetStyle(ControlStyles.AllPaintingInWmPaint | ControlStyles.OptimizedDoubleBuffer | ControlStyles.UserPaint
				| ControlStyles.ResizeRedraw | ControlStyles.SupportsTransparentBackColor, true);
			BackColor = Color.Transparent;
			AccessibleRole = AccessibleRole.StaticText;
		}

		public void Show(Mood m, string head, string text)
		{
			mood = m;
			heading = head;
			detail = text ?? "";
			keycap = null;
			AccessibleName = head;
			AccessibleDescription = detail;
			Invalidate();
		}

		public void ShowKey(Mood m, string head, string before, string key, string after, string text)
		{
			Show(m, head, text);
			keyBefore = before;
			keycap = key;
			keyAfter = after;
			AccessibleDescription = before + " " + key + " " + after + " " + detail;
		}

		public bool Busy { get { return mood == Mood.Busy; } }

		protected override void OnPaint(PaintEventArgs e)
		{
			Graphics g = e.Graphics;
			g.SmoothingMode = SmoothingMode.AntiAlias;
			Color c = mood == Mood.Ok ? Theme.Ok : mood == Mood.Warn ? Theme.Warn : mood == Mood.Bad ? Theme.Bad : Theme.Brass;
			Theme.Badge(g, new RectangleF(Theme.F(2), Theme.F(2), Theme.F(40), Theme.F(40)), c, mood);
			int x = Theme.S(60);
			TextRenderer.DrawText(g, heading, Theme.Heading, new Point(x, Theme.S(2)), Theme.Fore, TextFormatFlags.NoPrefix | TextFormatFlags.NoPadding);
			int y = Theme.S(32);
			TextFormatFlags flat = TextFormatFlags.NoPrefix | TextFormatFlags.NoPadding | TextFormatFlags.SingleLine;
			if (keycap != null)
			{
				int kx = x;
				Size s1 = TextRenderer.MeasureText(g, keyBefore, Theme.Body, Size.Empty, flat);
				TextRenderer.DrawText(g, keyBefore, Theme.Body, new Point(kx, y + Theme.S(3)), Theme.Dim, flat);
				kx += s1.Width + Theme.S(8);
				Size ks = TextRenderer.MeasureText(g, keycap, Theme.Key, Size.Empty, flat);
				RectangleF kr = new RectangleF(kx, y - Theme.F(1), ks.Width + Theme.F(18), Theme.F(26));
				using (GraphicsPath kp = Theme.Round(kr, Theme.F(5)))
				{
					using (LinearGradientBrush b = new LinearGradientBrush(kr, Color.FromArgb(62, 62, 70), Color.FromArgb(36, 36, 41), LinearGradientMode.Vertical))
						g.FillPath(b, kp);
					using (Pen pen = new Pen(Color.FromArgb(110, 110, 120), Theme.F(1))) g.DrawPath(pen, kp);
				}
				using (Pen shadow = new Pen(Color.FromArgb(150, 0, 0, 0), Theme.F(2)))
					g.DrawLine(shadow, kr.X + Theme.F(4), kr.Bottom + Theme.F(1), kr.Right - Theme.F(4), kr.Bottom + Theme.F(1));
				TextRenderer.DrawText(g, keycap, Theme.Key, Rectangle.Round(kr), Theme.Fore,
					flat | TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter);
				kx = (int)kr.Right + Theme.S(8);
				TextRenderer.DrawText(g, keyAfter, Theme.Body, new Point(kx, y + Theme.S(3)), Theme.Dim, flat);
				y += Theme.S(34);
			}
			TextRenderer.DrawText(g, detail, Theme.Small, new Rectangle(x, y, Width - x, Height - y), Theme.Dim,
				TextFormatFlags.NoPrefix | TextFormatFlags.WordBreak | TextFormatFlags.NoPadding);
		}
	}

	class SetupForm : Form
	{
		const int W = 720, H = 556;   // at 100 % display scale
		enum Next { Install, StartGame, RunAsAdmin, ConfirmRemove, Busy }

		readonly FancyButton minBtn = new FancyButton("Minimize", FancyButton.Kind.Minimize);
		readonly FancyButton xBtn = new FancyButton("Close the window", FancyButton.Kind.Close);
		readonly PathCard card = new PathCard();
		readonly StatusCard status = new StatusCard();
		readonly FancyButton removeBtn = new FancyButton("Remove mod", FancyButton.Kind.Danger);
		readonly FancyButton repairBtn = new FancyButton("Repair", FancyButton.Kind.Ghost);
		readonly FancyButton mainBtn = new FancyButton("Install", FancyButton.Kind.Primary);
		readonly FancyButton closeBtn = new FancyButton("Close", FancyButton.Kind.Ghost);
		readonly LinkLabel link = new LinkLabel();
		readonly Timer anim = new Timer();
		readonly Timer fade = new Timer();
		Bitmap backdrop;
		bool ownBorder = true;
		string game, before;
		Next next = Next.Install;
		int step = 1;             // 1 find the game, 2 install, 3 play
		float progress = -1F;     // the thin bar while installing (-1 = hidden)
		int t0;
		bool installing, workDone;
		List<string> log = new List<string>();

		[DllImport("dwmapi.dll")]
		static extern int DwmSetWindowAttribute(IntPtr hwnd, int attr, ref int value, int size);

		public SetupForm(string startPath)
		{
			SetStyle(ControlStyles.AllPaintingInWmPaint | ControlStyles.OptimizedDoubleBuffer | ControlStyles.UserPaint, true);
			AutoScaleMode = AutoScaleMode.None;
			FormBorderStyle = FormBorderStyle.None;
			MaximizeBox = false;
			Text = "Buckshot Roulette Mod Menu Setup";
			StartPosition = FormStartPosition.CenterScreen;
			ClientSize = new Size(Theme.S(W), Theme.S(H));
			BackColor = Theme.Back;
			ForeColor = Theme.Fore;
			Font = Theme.Body;
			Opacity = 0;
			try { Icon = Icon.ExtractAssociatedIcon(Application.ExecutablePath); }
			catch (Exception) { }

			Place(minBtn, W - 14 - 46 - 46, 10, 46, 36);
			Place(xBtn, W - 14 - 46, 10, 46, 36);
			minBtn.TabStop = xBtn.TabStop = false;
			minBtn.Click += delegate { WindowState = FormWindowState.Minimized; };
			xBtn.Click += delegate { Close(); };

			link.Text = Mod.Site.Replace("https://", "");
			link.Font = Theme.Small;
			link.LinkColor = link.VisitedLinkColor = Theme.Shade(Theme.Brass, 0.9F);
			link.ActiveLinkColor = Theme.BrassLight;
			link.LinkBehavior = LinkBehavior.HoverUnderline;
			link.BackColor = Color.Transparent;
			link.AutoSize = true;
			link.Location = new Point(Theme.S(40), Theme.S(160));
			link.LinkClicked += delegate
			{
				try { Process.Start(Mod.Site); }
				catch (Exception) { }
			};
			Controls.Add(link);

			Place(card, 40, 262, W - 80, 76);
			Place(status, 40, 358, W - 80, 96);
			Place(removeBtn, 37, 482, 146, 52);
			Place(repairBtn, 37 + 146 + 4, 482, 110, 52);
			Place(closeBtn, W - 37 - 118, 482, 118, 52);
			Place(mainBtn, W - 37 - 118 - 6 - 240, 482, 240, 52);
			card.Change.Click += delegate { Browse(); };
			removeBtn.Click += delegate { AskRemove(); };
			repairBtn.Click += delegate { Begin(true); };
			mainBtn.Click += delegate { Main_Click(); };
			closeBtn.Click += delegate { Close_Click(); };
			AcceptButton = mainBtn;
			CancelButton = closeBtn;
			card.Change.TabIndex = 0;
			removeBtn.TabIndex = 1;
			repairBtn.TabIndex = 2;
			mainBtn.TabIndex = 3;
			closeBtn.TabIndex = 4;
			link.TabIndex = 5;

			anim.Interval = 15;
			anim.Tick += delegate { Animate(); };
			fade.Interval = 15;
			fade.Tick += delegate
			{
				Opacity = Math.Min(1.0, Opacity + 0.1);
				if (Opacity >= 1.0) fade.Stop();
			};

			game = startPath != null ? Mod.Resolve(startPath) : Mod.FindGame();
			ShowState();
		}

		void Place(Control c, int x, int y, int w, int h)
		{
			c.SetBounds(Theme.S(x), Theme.S(y), Theme.S(w), Theme.S(h));
			Controls.Add(c);
		}

		protected override CreateParams CreateParams
		{
			get
			{
				CreateParams cp = base.CreateParams;
				cp.ClassStyle |= 0x20000;          // CS_DROPSHADOW
				cp.Style |= 0x20000 | 0x80000;     // WS_MINIMIZEBOX, WS_SYSMENU: minimize from the taskbar
				return cp;
			}
		}

		protected override void OnHandleCreated(EventArgs e)
		{
			base.OnHandleCreated(e);
			try
			{
				int round = 2;                              // Windows 11: rounded corners
				if (DwmSetWindowAttribute(Handle, 33, ref round, 4) == 0)
				{
					ownBorder = false;
					int border = 0x2A4A5C;                   // and a thin brass border (COLORREF 0xBBGGRR)
					DwmSetWindowAttribute(Handle, 34, ref border, 4);
				}
			}
			catch (Exception) { }
		}

		protected override void OnShown(EventArgs e)
		{
			base.OnShown(e);
			fade.Start();
			mainBtn.Focus();
		}

		// Drag the window by its header.
		protected override void WndProc(ref Message m)
		{
			base.WndProc(ref m);
			if (m.Msg == 0x84 && (int)m.Result == 1)   // WM_NCHITTEST on the client area
			{
				long lp = m.LParam.ToInt64();
				Point p = PointToClient(new Point((short)(lp & 0xFFFF), (short)((lp >> 16) & 0xFFFF)));
				if (p.Y < Theme.S(246)) m.Result = (IntPtr)2;   // HTCAPTION
			}
		}

		// ------------------------------------------------------------------ painting

		// Everything that never changes, painted once: background, light, grain, shells, title.
		void BuildBackdrop(Graphics screen)
		{
			backdrop = new Bitmap(ClientSize.Width, ClientSize.Height);
			backdrop.SetResolution(screen.DpiX, screen.DpiY);
			using (Graphics g = Graphics.FromImage(backdrop))
			{
				g.SmoothingMode = SmoothingMode.AntiAlias;
				g.TextRenderingHint = TextRenderingHint.AntiAliasGridFit;
				g.PixelOffsetMode = PixelOffsetMode.HighQuality;
				float f = Theme.K;
				using (SolidBrush b = new SolidBrush(Theme.Back)) g.FillRectangle(b, 0, 0, backdrop.Width, backdrop.Height);
				Theme.Glow(g, new RectangleF(f * (W - 360), f * -90, f * 420, f * 380), Theme.Alpha(Theme.Brass, 52));
				Theme.Glow(g, new RectangleF(f * -160, f * -160, f * 520, f * 340), Color.FromArgb(16, 120, 150, 255));
				using (SolidBrush b = new SolidBrush(Theme.Foot)) g.FillRectangle(b, 0, f * 468, backdrop.Width, backdrop.Height);
				using (Pen p = new Pen(Theme.Line, 1F)) g.DrawLine(p, 0, f * 468, backdrop.Width, f * 468);
				using (TextureBrush grain = new TextureBrush(Theme.Grain)) g.FillRectangle(grain, 0, 0, backdrop.Width, backdrop.Height);

				// three shells, like the shell display of the mod: blank, live, blank
				float floor = f * 214;
				Theme.Glow(g, new RectangleF(f * (W - 262), floor - f * 14, f * 224, f * 30), Color.FromArgb(200, 0, 0, 0));
				Theme.Shell(g, f * (W - 198), floor, f * 40, f * 116, -15F, Theme.Blank);
				Theme.Shell(g, f * (W - 98), floor, f * 40, f * 116, 15F, Theme.Blank);
				Theme.Shell(g, f * (W - 148), floor + f * 4, f * 47, f * 138, 0F, Theme.Live);

				// header text
				Theme.Tracked(g, "BUCKSHOT ROULETTE", Theme.Kicker, Theme.Dim, f * 42, f * 46, f * 3.4F);
				using (GraphicsPath title = Theme.TrackedPath(g, "MOD MENU", Theme.Title, f * 37, f * 60, f * 2.5F))
				{
					RectangleF tb = title.GetBounds();
					using (Matrix down = new Matrix())
					{
						down.Translate(0, f * 3);
						using (GraphicsPath shadow = (GraphicsPath)title.Clone())
						{
							shadow.Transform(down);
							using (SolidBrush sb = new SolidBrush(Color.FromArgb(150, 0, 0, 0))) g.FillPath(sb, shadow);
						}
					}
					using (LinearGradientBrush b = new LinearGradientBrush(tb, Theme.BrassLight, Theme.BrassDark, LinearGradientMode.Vertical))
					{
						ColorBlend cb = new ColorBlend();
						cb.Colors = new[] { Color.FromArgb(255, 236, 190), Theme.BrassLight, Theme.Brass, Theme.BrassDark };
						cb.Positions = new[] { 0F, 0.3F, 0.65F, 1F };
						b.InterpolationColors = cb;
						g.FillPath(b, title);
					}
					// the version as a small pill next to the title
					string v = "v" + Mod.Version;
					Size vs = TextRenderer.MeasureText(g, v, Theme.Kicker, Size.Empty, TextFormatFlags.NoPadding);
					RectangleF pill = new RectangleF(tb.Right + f * 16, tb.Top + tb.Height / 2 - f * 11, vs.Width + f * 20, f * 22);
					using (GraphicsPath pp = Theme.Round(pill, f * 11))
					{
						using (SolidBrush pb = new SolidBrush(Theme.Alpha(Theme.Brass, 26))) g.FillPath(pb, pp);
						using (Pen pen = new Pen(Theme.Alpha(Theme.Brass, 150), 1F)) g.DrawPath(pen, pp);
					}
					TextRenderer.DrawText(g, v, Theme.Kicker, Rectangle.Round(pill), Theme.BrassLight,
						TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPadding);
				}
				TextRenderer.DrawText(g, "Unofficial fan mod by Rheinwolf, not by the game's developer.", Theme.Body,
					new Point(Theme.S(40), Theme.S(132)), Theme.Dim, TextFormatFlags.NoPadding);
				if (ownBorder)
					using (Pen p = new Pen(Color.FromArgb(70, 60, 40), 1F)) g.DrawRectangle(p, 0, 0, backdrop.Width - 1, backdrop.Height - 1);
			}
		}

		protected override void OnPaint(PaintEventArgs e)
		{
			Graphics g = e.Graphics;
			if (backdrop == null) BuildBackdrop(g);
			g.DrawImage(backdrop, new Rectangle(0, 0, backdrop.Width, backdrop.Height));
			g.SmoothingMode = SmoothingMode.AntiAlias;
			g.TextRenderingHint = TextRenderingHint.AntiAliasGridFit;
			DrawSteps(g, Theme.F(40), Theme.F(226));
			if (progress >= 0)
			{
				RectangleF track = new RectangleF(Theme.F(40), Theme.F(456), Theme.F(W - 80), Theme.F(3));
				using (SolidBrush b = new SolidBrush(Color.FromArgb(16, 255, 255, 255))) g.FillRectangle(b, track);
				RectangleF bar = new RectangleF(track.X, track.Y, Math.Max(1F, track.Width * progress), track.Height);
				using (LinearGradientBrush b = new LinearGradientBrush(new RectangleF(track.X - 1, track.Y, track.Width + 2, track.Height),
					Theme.BrassDark, Theme.BrassLight, LinearGradientMode.Horizontal)) g.FillRectangle(b, bar);
			}
		}

		// FIND THE GAME - INSTALL - PLAY, the current step in brass, the ones before with a check.
		void DrawSteps(Graphics g, float x, float y)
		{
			string[] names = { "FIND THE GAME", "INSTALL", "PLAY" };
			for (int i = 0; i < 3; i++)
			{
				int n = i + 1;
				bool done = n < step, active = n == step;
				Color c = done ? Theme.Ok : active ? Theme.Brass : Theme.Faint;
				RectangleF dot = new RectangleF(x, y - Theme.F(12), Theme.F(24), Theme.F(24));
				if (active)
				{
					Theme.Glow(g, RectangleF.Inflate(dot, Theme.F(10), Theme.F(10)), Theme.Alpha(Theme.Brass, 70));
					using (SolidBrush b = new SolidBrush(c)) g.FillEllipse(b, dot);
				}
				else
					using (Pen p = new Pen(c, Theme.F(1.4F))) g.DrawEllipse(p, dot);
				if (done)
					using (Pen p = new Pen(c, Theme.F(2)))
					{
						p.StartCap = p.EndCap = LineCap.Round;
						float cx = dot.X + dot.Width / 2, cy = dot.Y + dot.Height / 2, u = dot.Width / 2;
						g.DrawLines(p, new[] { new PointF(cx - u * 0.38F, cy), new PointF(cx - u * 0.08F, cy + u * 0.3F), new PointF(cx + u * 0.4F, cy - u * 0.28F) });
					}
				else
					TextRenderer.DrawText(g, n.ToString(), Theme.Step, Rectangle.Round(dot), active ? Color.FromArgb(28, 20, 6) : Theme.Faint,
						TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPadding);
				x = Theme.Tracked(g, names[i], Theme.Step, active ? Theme.Fore : done ? Theme.Dim : Theme.Faint,
					x + Theme.F(34), y - Theme.F(8), Theme.F(1.8F));
				if (i < 2)
				{
					using (Pen p = new Pen(done ? Theme.Alpha(Theme.Ok, 110) : Theme.Line, Theme.F(1)))
						g.DrawLine(p, x + Theme.F(16), y, x + Theme.F(56), y);
					x += Theme.F(72);
				}
			}
		}

		// ------------------------------------------------------------------ states

		// What is in the chosen folder, and what the buttons do.
		void ShowState()
		{
			next = Next.Install;
			mainBtn.Look = FancyButton.Kind.Primary;
			mainBtn.Text = "Install";
			mainBtn.Enabled = game != null;
			closeBtn.Text = "Close";
			closeBtn.Enabled = true;
			card.Change.Enabled = true;
			removeBtn.Visible = repairBtn.Visible = false;
			card.PathText = game ?? "";
			if (game == null)
			{
				step = 1;
				status.Show(StatusCard.Mood.Warn, "Buckshot Roulette was not found automatically.",
					"Click Change... and choose \"Buckshot Roulette.exe\" in the game folder. In Steam you find the folder "
					+ "with a right-click on the game, then Manage > Browse local files.");
				Invalidate();
				return;
			}
			step = 2;
			string running = Mod.GameRunning(game) ? " The game is running right now: the change takes effect after a restart." : "";
			string have = Mod.InstalledVersion(game);
			bool ours = Mod.OverrideIsOurs(game);
			if (have == null && !ours)
				status.Show(StatusCard.Mood.Ok, "Game found. Ready to install.",
					"The mod goes into a \"mods\" folder next to the game, plus an override.cfg that tells the game to load it. "
					+ "No game files are changed." + running);
			else if (have == null || !ours)
			{
				removeBtn.Visible = true;
				mainBtn.Text = "Repair";
				status.Show(StatusCard.Mood.Warn, "The mod is only partly installed.", "Repair installs it again. Your settings stay." + running);
			}
			else if (have == Mod.Version)
			{
				step = 3;
				removeBtn.Visible = repairBtn.Visible = true;
				next = Next.StartGame;
				mainBtn.Text = "Start the game";
				status.ShowKey(StatusCard.Mood.Ok, "Version " + have + " is installed. You're up to date.",
					"In the game, press", "F1", "to open the menu.", "Repair writes the mod files again, your settings stay." + running);
			}
			else if (Mod.Compare(have, Mod.Version) > 0)
			{
				removeBtn.Visible = true;
				mainBtn.Text = "Install " + Mod.Version + " anyway";
				status.Show(StatusCard.Mood.Warn, "Version " + have + " is installed, newer than this setup.",
					"This setup brings " + Mod.Version + ". Better download the newest setup. Your settings stay either way." + running);
			}
			else
			{
				removeBtn.Visible = true;
				mainBtn.Text = "Update to " + Mod.Version;
				status.Show(StatusCard.Mood.Ok, "Update ready: " + have + "  >  " + Mod.Version,
					"Version " + have + " is installed. The update keeps your settings." + running);
			}
			Invalidate();
		}

		void Browse()
		{
			using (OpenFileDialog d = new OpenFileDialog())
			{
				d.Title = "Choose \"Buckshot Roulette.exe\" in the game folder";
				d.Filter = "Buckshot Roulette|" + Mod.ExeName + "|Programs (*.exe)|*.exe";
				d.CheckFileExists = true;
				if (game != null) d.InitialDirectory = game;
				if (d.ShowDialog(this) != DialogResult.OK) return;
				string picked = Mod.Resolve(d.FileName);
				if (picked == null)
				{
					status.Show(StatusCard.Mood.Warn, "That folder has no \"" + Mod.ExeName + "\".",
						"Please choose the exe in the folder of the game. In Steam: right-click the game, then Manage > Browse local files.");
					return;
				}
				game = picked;
				ShowState();
			}
		}

		void Main_Click()
		{
			if (next == Next.StartGame)
			{
				try { Process.Start("steam://rungameid/" + Mod.AppId); }
				catch (Exception) { }
				Close();
			}
			else if (next == Next.RunAsAdmin)
			{
				try
				{
					ProcessStartInfo psi = new ProcessStartInfo(Application.ExecutablePath, "--path \"" + game + "\"");
					psi.UseShellExecute = true;
					psi.Verb = "runas";
					Process.Start(psi);
					Close();
				}
				catch (Exception) { }   // the Windows prompt was cancelled
			}
			else if (next == Next.ConfirmRemove) Begin(false);
			else if (next == Next.Install) Begin(true);
		}

		void Close_Click()
		{
			if (next == Next.ConfirmRemove) ShowState();
			else if (next != Next.Busy) Close();
		}

		// Remove asks first, right here in the window.
		void AskRemove()
		{
			next = Next.ConfirmRemove;
			removeBtn.Visible = repairBtn.Visible = false;
			mainBtn.Look = FancyButton.Kind.Danger;
			mainBtn.Text = "Yes, remove it";
			closeBtn.Text = "Cancel";
			status.Show(StatusCard.Mood.Bad, "Remove the mod menu?",
				"This deletes the mod, its settings and its debug log. The game itself stays as it is.");
			closeBtn.Focus();
		}

		// Install (or remove) with a short progress bar; the work itself happens on the way.
		void Begin(bool install)
		{
			installing = install;
			before = Mod.InstalledVersion(game);
			next = Next.Busy;
			removeBtn.Visible = repairBtn.Visible = false;
			mainBtn.Enabled = closeBtn.Enabled = card.Change.Enabled = false;
			mainBtn.Look = FancyButton.Kind.Primary;
			status.Show(StatusCard.Mood.Busy, install ? (before == null ? "Installing..." : before == Mod.Version ? "Repairing..." : "Updating...") : "Removing...", "");
			log = new List<string>();
			workDone = false;
			progress = 0;
			t0 = Environment.TickCount;
			anim.Start();
			Invalidate();
		}

		void Animate()
		{
			float t = (Environment.TickCount - t0) / 750F;
			if (!workDone && t >= 0.45F)
			{
				workDone = true;
				if (!Run())
				{
					anim.Stop();
					progress = -1;
					Invalidate();
					return;
				}
			}
			float k = Math.Min(1F, t);
			progress = 1F - (1F - k) * (1F - k) * (1F - k);   // ease out
			status.Invalidate();
			Invalidate(new Rectangle(0, Theme.S(450), ClientSize.Width, Theme.S(14)));
			if (t < 1F) return;
			anim.Stop();
			progress = -1;
			if (installing)
			{
				step = 3;
				next = Next.StartGame;
				mainBtn.Text = "Start the game";
				mainBtn.Enabled = closeBtn.Enabled = true;
				string what = before == null ? "installed" : before == Mod.Version ? "repaired" : "updated to " + Mod.Version;
				status.ShowKey(StatusCard.Mood.Ok, "Done! The mod is " + what + ".", "Start the game and press", "F1",
					"to open the menu.", Notes());
				mainBtn.Focus();
			}
			else
			{
				ShowState();
				string notes = Notes();
				status.Show(StatusCard.Mood.Ok, "The mod is removed. The game is back to the original.",
					"The mod, its settings and its debug log are deleted." + (notes == "" ? "" : "\n" + notes));
			}
			Invalidate();
		}

		// Of what was done, only what concerns the user's own files (override.cfg).
		string Notes()
		{
			return string.Join("\n", log.FindAll(l => l.Contains("override.cfg") && !l.StartsWith("Wrote") && !l.StartsWith("Removed")));
		}

		// Does the install or remove step and shows what went wrong, if anything.
		bool Run()
		{
			try
			{
				if (installing) Mod.Install(game, log);
				else Mod.Uninstall(game, log);
				return true;
			}
			catch (UnauthorizedAccessException)
			{
				ShowState();
				next = Next.RunAsAdmin;
				mainBtn.Look = FancyButton.Kind.Primary;
				mainBtn.Text = "Run as administrator";
				mainBtn.Enabled = true;
				removeBtn.Visible = repairBtn.Visible = false;
				status.Show(StatusCard.Mood.Bad, "No write access to the game folder.",
					"Steam is often installed under C:\\Program Files (x86), where Windows asks for administrator rights. "
					+ "Click \"Run as administrator\" to try again with them.");
			}
			catch (Exception ex)
			{
				ShowState();
				status.Show(StatusCard.Mood.Bad, "That did not work.", ex.Message + " If the game is running, close it and try again.");
			}
			return false;
		}
	}

	static class Program
	{
		[DllImport("user32.dll")]
		static extern bool SetProcessDPIAware();

		[DllImport("kernel32.dll")]
		static extern bool AttachConsole(int pid);

		[STAThread]
		static int Main(string[] args)
		{
			string path = null;
			string action = null;
			for (int i = 0; i < args.Length; i++)
			{
				string a = args[i].ToLowerInvariant();
				if (a == "--path" && i + 1 < args.Length) path = args[++i];
				else if (a == "--install" || a == "--uninstall") action = a;
			}
			if (action != null) return Quiet(action, path);

			try { SetProcessDPIAware(); }
			catch (Exception) { }
			using (Graphics g = Graphics.FromHwnd(IntPtr.Zero)) Theme.K = g.DpiX / 96F;
			Application.EnableVisualStyles();
			Application.SetCompatibleTextRenderingDefault(false);
			Application.Run(new SetupForm(path));
			return 0;
		}

		// Without a window, for scripts. The output goes to the console it was started from, if any.
		static int Quiet(string action, string path)
		{
			AttachConsole(-1);
			string game = path != null ? Mod.Resolve(path) : Mod.FindGame();
			if (game == null)
			{
				Console.WriteLine("Game folder not found. Pass the folder that contains \"" + Mod.ExeName + "\" with --path.");
				return 1;
			}
			Console.WriteLine("Game folder: " + game);
			List<string> log = new List<string>();
			try
			{
				if (action == "--install") Mod.Install(game, log);
				else Mod.Uninstall(game, log);
			}
			catch (Exception ex)
			{
				foreach (string line in log) Console.WriteLine(line);
				Console.WriteLine("Error: " + ex.Message);
				return 1;
			}
			foreach (string line in log) Console.WriteLine(line);
			Console.WriteLine(action == "--install" ? "Done! Start the game and press F1." : "Done - the mod is uninstalled.");
			return 0;
		}
	}
}
