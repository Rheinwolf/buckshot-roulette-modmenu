// Graphical installer for the unofficial Buckshot Roulette mod menu (fan mod, not by the game's
// developer). One exe with the mod script inside: it finds the game, then installs, updates or
// removes the mod. It does the same as install.ps1, keep the two in step. Build: setup\build.ps1
// (C# 5, .NET Framework 4, which every Windows 10 and 11 has).
//
// The window is drawn by hand (Theme, FancyButton, PathCard, StatusCard, SetupForm): no title bar
// of Windows, the shells of the mod's shell display in the header, three steps, rounded cards.
// It speaks the 16 languages of the game (texts in Strings.cs): the one set in the game, else the
// one of Windows, else English. The globe button in the corner switches it.
//
// Command line (optional):
//   --path "<game folder>"    use this folder instead of searching
//   --lang <code>             the language, a game code (DE, ES LATAM, ZHS) or a Windows one (de-DE)
//   --install | --uninstall   no window; exit code 0 = done, 1 = failed (the output is English)
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Text;
using System.Globalization;
using System.IO;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Text;
using System.Text.RegularExpressions;
using System.Windows.Forms;
using BuckshotModMenu;
using Microsoft.Win32;

// Windows DLLs only from System32, never from the folder the exe was downloaded to (a planted
// dwmapi.dll there must not run, above all not as administrator).
[assembly: DefaultDllImportSearchPaths(DllImportSearchPath.System32)]

namespace BuckshotModMenuSetup
{
	static class Mod
	{
		public const int AppId = 2835570;
		public const string ExeName = "Buckshot Roulette.exe";
		public const string ModFile = "buckshot_modmenu.gd";
		public const string Marker = "; buckshot-roulette-modmenu";
		public const string Site = "https://github.com/Rheinwolf/buckshot-roulette-modmenu";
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
			if (!IsPlainPath(steam, false)) return null;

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
				if (!IsPlainPath(lib, false)) continue;
				try
				{
					string manifest = Path.Combine(lib, @"steamapps\appmanifest_" + AppId + ".acf");
					if (!File.Exists(manifest)) continue;
					string installDir = "Buckshot Roulette";
					Match m = Regex.Match(File.ReadAllText(manifest), "\"installdir\"\\s+\"([^\"]+)\"");
					if (m.Success && IsPlainName(m.Groups[1].Value)) installDir = m.Groups[1].Value;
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
			try { picked = Path.GetFullPath(picked); }
			catch (Exception) { return null; }
			if (!IsPlainPath(picked, true)) return null;
			string dir = File.Exists(picked) ? Path.GetDirectoryName(picked) : picked;
			string found = FindExeBelow(dir, 2);
			return found == null ? null : RealPath(found);
		}

		// Paths that come from outside the setup (the registry, Steam's library list, AppData, the command
		// line) are only used when they are plain absolute ones: a drive letter (or a network share where
		// allowShare says so), no "." or ".." parts, no device prefix like \\?\ or \\.\, no stream name
		// after a colon, nothing that Windows would change when it normalizes the path. So a broken or
		// planted value can't send the setup somewhere unexpected. Steam folders must be on a local drive:
		// reading from a network share would make Windows log in there with the user's account.
		// install.ps1 checks the same in Test-PlainPath.
		public static bool IsPlainPath(string path, bool allowShare)
		{
			if (string.IsNullOrEmpty(path) || path.IndexOfAny(Path.GetInvalidPathChars()) >= 0 || path.IndexOfAny(new[] { '*', '?', '/' }) >= 0)
				return false;
			bool drive = path.Length >= 3 && path[1] == ':' && path[2] == '\\' && ((path[0] >= 'A' && path[0] <= 'Z') || (path[0] >= 'a' && path[0] <= 'z'));
			bool share = allowShare && path.Length > 2 && path[0] == '\\' && path[1] == '\\' && path[2] != '?' && path[2] != '.' && path[2] != '\\';
			if (!drive && !share) return false;
			if (path.IndexOf(':', 2) >= 0) return false;
			foreach (string part in path.Substring(drive ? 3 : 2).Split('\\'))
				if (part == "." || part == "..") return false;
			try { return string.Equals(Path.GetFullPath(path).TrimEnd('\\'), path.TrimEnd('\\'), StringComparison.OrdinalIgnoreCase); }
			catch (Exception) { return false; }
		}

		// A single folder name (like the game's installdir in Steam's manifest): no path, not "." or "..".
		public static bool IsPlainName(string name)
		{
			return !string.IsNullOrEmpty(name) && name.IndexOfAny(Path.GetInvalidFileNameChars()) < 0 && name == name.Trim()
				&& !name.EndsWith(".");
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

		// override.cfg holds the mod file's full path. After the game was moved (another drive or Steam
		// library), ours still names the old place and the game no longer loads the mod: true if the
		// mod file it names doesn't exist.
		public static bool OverrideStale(string game)
		{
			const string key = "BuckshotModMenu=";
			try
			{
				foreach (string line in File.ReadAllLines(Path.Combine(game, "override.cfg")))
				{
					string l = line.Trim();
					if (!l.StartsWith(key, StringComparison.Ordinal)) continue;
					string p = l.Substring(key.Length).Trim().Trim('"').TrimStart('*');
					return p.Length == 0 || !File.Exists(p.Replace('/', '\\'));
				}
			}
			catch (Exception) { }
			return false;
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

		// The file operations are BuckshotModMenu.ModFiles, the C# block in install.ps1 that
		// build.ps1 compiles in: both installers run the same code. It holds the folders open, works
		// on open handles, refuses links and never writes into an existing file, so it is safe to run
		// as administrator in a folder others can write to.
		public static void Install(string game, List<string> log)
		{
			ModFiles.Install(game, Script, log);
		}

		public static void Uninstall(string game, List<string> log)
		{
			ModFiles.Uninstall(game, Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), log);
		}
	}

	// ====================================================================== language

	// The texts are in Strings.cs. Code is the language in use, one of the game's codes.
	static partial class L
	{
		public static string Code = "EN";

		public static string Get(string key, params object[] args)
		{
			Dictionary<string, string> d;
			string s;
			if (!(T.TryGetValue(Code, out d) && d.TryGetValue(key, out s)) && !T["EN"].TryGetValue(key, out s)) s = key;
			return args.Length == 0 ? s : string.Format(s, args);
		}

		public static int Index { get { return Array.IndexOf(Codes, Code); } }

		// Japanese, Korean and Chinese need fonts of their own.
		public static bool Cjk { get { return Code == "JA" || Code == "KO" || Code == "ZHS" || Code == "ZHT"; } }

		// Two sentences in a row: Japanese and Chinese put no space between them.
		public static string Join(string a, string b)
		{
			if (string.IsNullOrEmpty(b)) return a;
			if (string.IsNullOrEmpty(a)) return b;
			return a + (Code == "JA" || Code == "ZHS" || Code == "ZHT" ? "" : " ") + b;
		}

		// The language the game is set to, else the one of Windows, else English.
		public static string Detect()
		{
			return FromGame() ?? FromCulture(CultureInfo.CurrentUICulture) ?? "EN";
		}

		// A code from the command line: a game code ("DE", "ES LATAM", "es-latam") or a Windows one ("de-DE").
		public static string Parse(string value)
		{
			string v = (value ?? "").Trim().ToUpperInvariant().Replace('-', ' ').Replace('_', ' ');
			if (v == "BR") v = "PT";
			if (Array.IndexOf(Codes, v) >= 0) return v;
			try { return FromCulture(new CultureInfo(value.Trim())); }
			catch (Exception) { return null; }
		}

		public static string FromCulture(CultureInfo c)
		{
			string name = c.Name.ToLowerInvariant();
			switch (c.TwoLetterISOLanguageName)
			{
				case "en": return "EN";
				case "et": return "EE";
				case "ru": return "RU";
				case "es": return name == "es" || name.StartsWith("es-es") ? "ES" : "ES LATAM";
				case "fr": return "FR";
				case "it": return "IT";
				case "ja": return "JA";
				case "ko": return "KO";
				case "pl": return "PL";
				case "pt": return "PT";
				case "de": return "DE";
				case "tr": return "TR";
				case "uk": return "UA";
				case "zh":
					return name.Contains("hant") || name.EndsWith("-tw") || name.EndsWith("-hk") || name.EndsWith("-mo") ? "ZHT" : "ZHS";
			}
			return null;
		}

		// The game keeps its options in buckshotroulette_options_<n>.shell, a Godot dictionary saved with
		// store_var: the key "setting_language" is followed by its value, a string like "DE".
		public static string FromGame()
		{
			try
			{
				// AppData may be on a network share (folder redirection in companies), so that is allowed here
				string dir = Path.GetDirectoryName(Mod.SettingsFile);
				if (!Mod.IsPlainPath(dir, true)) return null;
				string best = null;
				int bestN = -1;
				foreach (string f in Directory.GetFiles(dir, "buckshotroulette_options_*.shell"))
				{
					int n;
					string num = Path.GetFileNameWithoutExtension(f).Substring("buckshotroulette_options_".Length);
					if (int.TryParse(num, out n) && n > bestN)
					{
						bestN = n;
						best = f;
					}
				}
				if (best == null) return null;
				byte[] b = File.ReadAllBytes(best);
				byte[] key = Encoding.ASCII.GetBytes("setting_language");
				for (int i = 8; i + key.Length + 8 <= b.Length; i++)
				{
					int k = 0;
					while (k < key.Length && b[i + k] == key[k]) k++;
					if (k < key.Length || BitConverter.ToInt32(b, i - 4) != key.Length) continue;
					int p = i + key.Length + (4 - key.Length % 4) % 4;   // strings are padded to 4 bytes
					if (p + 8 > b.Length || (BitConverter.ToInt32(b, p) & 0xFF) != 4) return null;   // no string value
					int len = BitConverter.ToInt32(b, p + 4);
					if (len < 2 || len > 16 || p + 8 + len > b.Length) return null;
					string code = Encoding.UTF8.GetString(b, p + 8, len).Trim().ToUpperInvariant();
					if (code == "BR") code = "PT";
					return Array.IndexOf(Codes, code) >= 0 ? code : null;
				}
			}
			catch (Exception) { }
			return null;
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

		// The game's name and the version pill stay in Segoe UI; the other fonts follow the language.
		public static readonly Font Kicker = new Font("Segoe UI Semibold", 8.5F);
		public static Font Title, Body, Small, Label, Step, Heading, Button, ButtonBold, Key;
		public static float Tracking = 1F;   // letter spacing of the upper-case labels (little for CJK)

		public static float K = 1F;   // display scale, 1 = 96 dpi (100 %)

		static Theme() { UseFonts(); }

		// Segoe UI for the Latin and Cyrillic languages; Japanese, Korean and Chinese get the UI font of
		// Windows made for them, so their characters don't fall back to boxes in hand-drawn text.
		public static void UseFonts()
		{
			string[] cjk = null;
			switch (L.Code)
			{
				case "JA": cjk = new[] { "Yu Gothic UI", "Meiryo UI", "MS UI Gothic" }; break;
				case "KO": cjk = new[] { "Malgun Gothic", "Gulim" }; break;
				case "ZHS": cjk = new[] { "Microsoft YaHei UI", "Microsoft YaHei", "SimHei" }; break;
				case "ZHT": cjk = new[] { "Microsoft JhengHei UI", "Microsoft JhengHei", "PMingLiU" }; break;
			}
			if (cjk == null)
			{
				Title = Display(34F);
				Body = new Font("Segoe UI", 10F);
				Small = new Font("Segoe UI", 9F);
				Label = new Font("Segoe UI Semibold", 7.5F);
				Step = new Font("Segoe UI Semibold", 8F);
				Heading = new Font("Segoe UI Semibold", 12.5F);
				Button = new Font("Segoe UI", 10F);
				ButtonBold = new Font("Segoe UI Semibold", 10.5F);
				Key = new Font("Segoe UI Semibold", 9.5F);
				Tracking = 1F;
				return;
			}
			string face = "Segoe UI";
			foreach (string name in cjk)
				if (Installed(name)) { face = name; break; }
			Title = Make(face, 30F, true);
			Body = Make(face, 10F, false);
			Small = Make(face, 9F, false);
			Label = Make(face, 8.5F, true);
			Step = Make(face, 9F, true);
			Heading = Make(face, 12.5F, true);
			Button = Make(face, 10F, false);
			ButtonBold = Make(face, 10.5F, true);
			Key = new Font("Segoe UI Semibold", 9.5F);
			Tracking = 0.3F;
		}

		static bool Installed(string name)
		{
			using (Font f = new Font(name, 10F)) return f.Name == name;
		}

		// The semibold face if the family has one, else bold.
		static Font Make(string face, float pt, bool strong)
		{
			if (strong && Installed(face + " Semibold")) return new Font(face + " Semibold", pt);
			return new Font(face, pt, strong ? FontStyle.Bold : FontStyle.Regular);
		}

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

		// How wide Tracked draws the text.
		public static float TrackedWidth(Graphics g, string text, Font font, float tracking)
		{
			float w = 0;
			foreach (char c in text) w += g.MeasureString(c.ToString(), font, PointF.Empty, typo).Width + tracking;
			return text.Length == 0 ? 0 : w - tracking;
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

	// A button drawn by hand: brass (primary), outlined (ghost), red (danger), or a title-bar button
	// (minimize, close, and the language: a globe with the language's short name).
	class FancyButton : Control, IButtonControl
	{
		public enum Kind { Primary, Ghost, Danger, Minimize, Close, Lang }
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
				Font = value == Kind.Primary || value == Kind.Danger ? Theme.ButtonBold : value == Kind.Lang ? Theme.Kicker : Theme.Button;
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
			bool chrome = kind == Kind.Minimize || kind == Kind.Close || kind == Kind.Lang;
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
			if (kind == Kind.Lang)
			{
				Color col = !Enabled ? Theme.Faint : hover ? Color.White : Theme.Dim;
				float gx = Theme.F(20), gy = Height / 2F, gr = Theme.F(7.5F);
				using (Pen pen = new Pen(col, Theme.F(1.2F)))
				{
					g.DrawEllipse(pen, gx - gr, gy - gr, 2 * gr, 2 * gr);
					g.DrawEllipse(pen, gx - gr * 0.42F, gy - gr, gr * 0.84F, 2 * gr);
					g.DrawLine(pen, gx - gr, gy, gx + gr, gy);
					// a small chevron: this opens a list
					float vx = Width - Theme.F(15), vy = gy - Theme.F(1);
					g.DrawLines(pen, new[] { new PointF(vx - Theme.F(3.5F), vy - Theme.F(1.8F)), new PointF(vx, vy + Theme.F(1.8F)),
						new PointF(vx + Theme.F(3.5F), vy - Theme.F(1.8F)) });
				}
				TextRenderer.DrawText(g, Text, Font, new Rectangle(Theme.S(33), 0, Width - Theme.S(33), Height), col,
					TextFormatFlags.VerticalCenter | TextFormatFlags.Left | TextFormatFlags.NoPadding | TextFormatFlags.NoPrefix);
				return;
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
		public readonly FancyButton Change = new FancyButton("", FancyButton.Kind.Ghost);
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
				AccessibleName = L.Get("folder_acc", path == "" ? L.Get("not_found_yet") : path);
				Invalidate();
			}
		}

		// The texts in the language in use; the Change button grows with its word.
		public void ApplyLanguage()
		{
			Change.Look = Change.Look;
			Change.Text = L.Get("change");
			PathText = path;
			LayoutChange();
		}

		int ChangeWidth
		{
			get { return Math.Max(Theme.S(116), TextRenderer.MeasureText(Change.Text, Change.Font).Width + Theme.S(40)); }
		}

		void LayoutChange()
		{
			int w = ChangeWidth;
			Change.SetBounds(Width - Theme.S(12) - w, (Height - Theme.S(44)) / 2, w, Theme.S(44));
			Invalidate();
		}

		protected override void OnResize(EventArgs e)
		{
			base.OnResize(e);
			LayoutChange();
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
			Theme.Tracked(g, L.Get("game_folder"), Theme.Label, Theme.Dim, tx, Height / 2F - Theme.F(20), Theme.F(1.8F) * Theme.Tracking);
			Rectangle pr = new Rectangle(Theme.S(66), Height / 2 - Theme.S(4), Change.Left - Theme.S(14) - Theme.S(66), Theme.S(24));
			TextRenderer.DrawText(g, path == "" ? L.Get("not_found_yet") : path, Theme.Body, pr, path == "" ? Theme.Faint : Theme.Fore,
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

		const TextFormatFlags Wrap = TextFormatFlags.NoPrefix | TextFormatFlags.NoPadding | TextFormatFlags.WordBreak;

		// The height of the heading (it may take two lines) and where the text below it starts.
		static int HeadHeight(string head, int width)
		{
			return TextRenderer.MeasureText(head, Theme.Heading, new Size(width, 10000), Wrap).Height;
		}

		// How tall the card has to be for this heading and text (with the key cap line or not).
		public static int Needed(int cardWidth, string head, string detail, bool key)
		{
			int w = cardWidth - Theme.S(60);
			int y = Theme.S(2) + HeadHeight(head, w) + Theme.S(8) + (key ? Theme.S(34) : 0);
			if (!string.IsNullOrEmpty(detail)) y += TextRenderer.MeasureText(detail, Theme.Small, new Size(w, 10000), Wrap).Height;
			return Math.Max(Theme.S(44), y + Theme.S(4));
		}

		protected override void OnPaint(PaintEventArgs e)
		{
			Graphics g = e.Graphics;
			g.SmoothingMode = SmoothingMode.AntiAlias;
			Color c = mood == Mood.Ok ? Theme.Ok : mood == Mood.Warn ? Theme.Warn : mood == Mood.Bad ? Theme.Bad : Theme.Brass;
			Theme.Badge(g, new RectangleF(Theme.F(2), Theme.F(2), Theme.F(40), Theme.F(40)), c, mood);
			int x = Theme.S(60);
			int hh = HeadHeight(heading, Width - x);
			TextRenderer.DrawText(g, heading, Theme.Heading, new Rectangle(x, Theme.S(2), Width - x, hh), Theme.Fore, Wrap);
			int y = Theme.S(2) + hh + Theme.S(8);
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
				// a comma or period right after the key cap sits close to it
				bool punct = keyAfter.Length > 0 && ",.;:!?".IndexOf(keyAfter[0]) >= 0;
				kx = (int)kr.Right + Theme.S(punct ? 3 : 8);
				TextRenderer.DrawText(g, keyAfter, Theme.Body, new Point(kx, y + Theme.S(3)), Theme.Dim, flat);
				y += Theme.S(34);
			}
			TextRenderer.DrawText(g, detail, Theme.Small, new Rectangle(x, y, Width - x, Height - y), Theme.Dim, Wrap);
		}
	}

	// The language list in the colors of the window.
	class DarkMenu : ToolStripProfessionalRenderer
	{
		public DarkMenu() : base(new DarkMenuColors()) { RoundedEdges = false; }

		protected override void OnRenderItemText(ToolStripItemTextRenderEventArgs e)
		{
			e.TextColor = e.Item.Selected ? Color.White : Theme.Fore;
			base.OnRenderItemText(e);
		}

		protected override void OnRenderItemCheck(ToolStripItemImageRenderEventArgs e)
		{
			Graphics g = e.Graphics;
			g.SmoothingMode = SmoothingMode.AntiAlias;
			Rectangle r = e.ImageRectangle;
			float cx = r.X + r.Width / 2F, cy = r.Y + r.Height / 2F, u = Math.Min(r.Width, r.Height) / 2F;
			using (Pen p = new Pen(Theme.Brass, Theme.F(2)))
			{
				p.StartCap = p.EndCap = LineCap.Round;
				g.DrawLines(p, new[] { new PointF(cx - u * 0.55F, cy), new PointF(cx - u * 0.12F, cy + u * 0.42F),
					new PointF(cx + u * 0.6F, cy - u * 0.4F) });
			}
		}
	}

	class DarkMenuColors : ProfessionalColorTable
	{
		static readonly Color Back = Color.FromArgb(24, 24, 27), Hover = Color.FromArgb(56, 46, 26);
		public override Color ToolStripDropDownBackground { get { return Back; } }
		public override Color ImageMarginGradientBegin { get { return Back; } }
		public override Color ImageMarginGradientMiddle { get { return Back; } }
		public override Color ImageMarginGradientEnd { get { return Back; } }
		public override Color MenuBorder { get { return Theme.Line; } }
		public override Color MenuItemBorder { get { return Theme.BrassDark; } }
		public override Color MenuItemSelected { get { return Hover; } }
		public override Color MenuItemSelectedGradientBegin { get { return Hover; } }
		public override Color MenuItemSelectedGradientEnd { get { return Hover; } }
		public override Color CheckBackground { get { return Back; } }
		public override Color CheckSelectedBackground { get { return Hover; } }
		public override Color CheckPressedBackground { get { return Hover; } }
		public override Color ButtonSelectedBorder { get { return Theme.BrassDark; } }
	}

	class SetupForm : Form
	{
		const int W = 720, H = 556;   // at 100 % display scale; H grows for languages with longer texts
		const int DisclaimerWidth = 410;
		enum Next { Install, StartGame, RunAsAdmin, ConfirmRemove, Busy }

		readonly FancyButton langBtn = new FancyButton("", FancyButton.Kind.Lang);
		readonly FancyButton minBtn = new FancyButton("", FancyButton.Kind.Minimize);
		readonly FancyButton xBtn = new FancyButton("", FancyButton.Kind.Close);
		readonly PathCard card = new PathCard();
		readonly StatusCard status = new StatusCard();
		readonly FancyButton removeBtn = new FancyButton("", FancyButton.Kind.Danger);
		readonly FancyButton repairBtn = new FancyButton("", FancyButton.Kind.Ghost);
		readonly FancyButton mainBtn = new FancyButton("", FancyButton.Kind.Primary);
		readonly FancyButton closeBtn = new FancyButton("", FancyButton.Kind.Ghost);
		readonly LinkLabel link = new LinkLabel();
		readonly ContextMenuStrip langMenu = new ContextMenuStrip();
		readonly Timer anim = new Timer();
		readonly Timer fade = new Timer();
		Bitmap backdrop;
		bool ownBorder = true;
		string game, before;
		Next next = Next.Install;
		Action view;              // shows the current state again, after a language switch
		int step = 1;             // 1 find the game, 2 install, 3 play
		float progress = -1F;     // the thin bar while installing (-1 = hidden)
		int extra;                // more height for the texts of this language, at 100 %
		int t0;
		bool installing, workDone, showRemove, showRepair;
		List<string> log = new List<string>();

		const TextFormatFlags Wrap = TextFormatFlags.NoPrefix | TextFormatFlags.NoPadding | TextFormatFlags.WordBreak;

		[DllImport("dwmapi.dll")]
		static extern int DwmSetWindowAttribute(IntPtr hwnd, int attr, ref int value, int size);

		public SetupForm(string startPath)
		{
			SetStyle(ControlStyles.AllPaintingInWmPaint | ControlStyles.OptimizedDoubleBuffer | ControlStyles.UserPaint, true);
			AutoScaleMode = AutoScaleMode.None;
			FormBorderStyle = FormBorderStyle.None;
			MaximizeBox = false;
			StartPosition = FormStartPosition.CenterScreen;
			BackColor = Theme.Back;
			ForeColor = Theme.Fore;
			Opacity = 0;
			try { Icon = Icon.ExtractAssociatedIcon(Application.ExecutablePath); }
			catch (Exception) { }

			foreach (Control c in new Control[] { langBtn, minBtn, xBtn, link, card, status, removeBtn, repairBtn, mainBtn, closeBtn })
				Controls.Add(c);
			Place(langBtn, W - 14 - 46 - 46 - 4 - 74, 10, 74, 36);
			Place(minBtn, W - 14 - 46 - 46, 10, 46, 36);
			Place(xBtn, W - 14 - 46, 10, 46, 36);
			Place(card, 40, 262, W - 80, 76);
			minBtn.TabStop = xBtn.TabStop = false;
			minBtn.Click += delegate { WindowState = FormWindowState.Minimized; };
			xBtn.Click += delegate { Close(); };
			langBtn.Click += delegate { ShowLanguages(); };

			link.Text = Mod.Site.Replace("https://", "");
			link.LinkColor = link.VisitedLinkColor = Theme.Shade(Theme.Brass, 0.9F);
			link.ActiveLinkColor = Theme.BrassLight;
			link.LinkBehavior = LinkBehavior.HoverUnderline;
			link.BackColor = Color.Transparent;
			link.AutoSize = true;
			link.LinkClicked += delegate
			{
				try { Process.Start(Mod.Site); }
				catch (Exception) { }
			};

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
			langBtn.TabIndex = 6;

			langMenu.Renderer = new DarkMenu();
			langMenu.ShowImageMargin = false;
			langMenu.ShowCheckMargin = true;
			langMenu.Font = new Font("Segoe UI", 10F);
			for (int i = 0; i < L.Codes.Length; i++)
			{
				string code = L.Codes[i];
				ToolStripMenuItem item = new ToolStripMenuItem(L.Names[i]);
				item.ForeColor = Theme.Fore;
				item.Click += delegate { SetLanguage(code); };
				langMenu.Items.Add(item);
			}

			anim.Interval = 15;
			anim.Tick += delegate { Animate(); };
			fade.Interval = 15;
			fade.Tick += delegate
			{
				Opacity = Math.Min(1.0, Opacity + 0.1);
				if (Opacity >= 1.0) fade.Stop();
			};

			game = startPath != null ? Mod.Resolve(startPath) : Mod.FindGame();
			ApplyLanguage();
			ShowState();
		}

		// x, y, width and height at 100 % display scale
		static void Place(Control c, int x, int y, int w, int h)
		{
			c.SetBounds(Theme.S(x), Theme.S(y), Theme.S(w), Theme.S(h));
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

		// ------------------------------------------------------------------ language

		void ShowLanguages()
		{
			for (int i = 0; i < langMenu.Items.Count; i++)
				((ToolStripMenuItem)langMenu.Items[i]).Checked = L.Codes[i] == L.Code;
			langMenu.Show(langBtn, new Point(langBtn.Width - langMenu.PreferredSize.Width, langBtn.Height));
		}

		void SetLanguage(string code)
		{
			if (code == L.Code || next == Next.Busy) return;
			L.Code = code;
			Theme.UseFonts();
			ApplyLanguage();
			Present(view);
			langBtn.Focus();
		}

		// Fonts, fixed texts and sizes for the language in use. The window gets taller for a language
		// whose longest status text needs more room than English.
		void ApplyLanguage()
		{
			Text = L.Get("window_title");
			Font = Theme.Body;
			link.Font = Theme.Small;
			foreach (FancyButton b in new[] { removeBtn, repairBtn, mainBtn, closeBtn }) b.Look = b.Look;
			minBtn.Text = L.Get("minimize");
			xBtn.Text = L.Get("close_window");
			langBtn.Text = L.Short[L.Index];
			langBtn.AccessibleName = L.Get("language") + ": " + L.Names[L.Index];
			card.ApplyLanguage();

			extra = Math.Max(0, (int)Math.Ceiling(NeededStatus() / Theme.K) - 96);
			ClientSize = new Size(Theme.S(W), Theme.S(H + extra));
			Place(status, 40, 358, W - 80, 96 + extra);
			int dh = TextRenderer.MeasureText(L.Get("disclaimer"), Theme.Body, new Size(Theme.S(DisclaimerWidth), 10000), Wrap).Height;
			link.Location = new Point(Theme.S(40), Theme.S(132) + dh + Theme.S(10));
			if (IsHandleCreated)
			{
				Rectangle area = Screen.FromControl(this).WorkingArea;
				if (Bottom > area.Bottom) Top = Math.Max(area.Top, area.Bottom - Height);
			}
			if (backdrop != null)
			{
				backdrop.Dispose();
				backdrop = null;
			}
			Invalidate(true);
		}

		// The tallest status text this language can show: every state, the longest variant of each.
		int NeededStatus()
		{
			string v = Mod.Version, old = "1.0.0", run = L.Get("running");
			string path = @"C:\Program Files (x86)\Steam\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows\mods\buckshot_modmenu.old.log";
			int w = Theme.S(W - 80);
			string[][] cases =
			{
				new[] { L.Get("nf_head"), L.Get("nf_text", L.Get("change"), L.Get("steam_path")) },
				new[] { L.Get("ready_head"), L.Join(L.Get("ready_text"), run) },
				new[] { L.Get("partial_head"), L.Join(L.Get("partial_text"), run) },
				new[] { L.Get("newer_head", v), L.Join(L.Get("newer_text", v), run) },
				new[] { L.Get("update_head", old, v), L.Join(L.Get("update_text", old), run) },
				new[] { L.Get("wrong_head"), L.Get("wrong_text", L.Get("steam_path")) },
				new[] { L.Get("remove_head"), L.Get("remove_text") },
				new[] { L.Get("removed_head"), L.Get("removed_text") + "\n" + L.Get("note_foreign") },
				new[] { L.Get("noaccess_head"), L.Get("noaccess_text", L.Get("run_admin")) },
				new[] { L.Get("failed_head"), L.Get("failed_text", L.Get("err_link", path)) },
			};
			int need = 0;
			foreach (string[] c in cases) need = Math.Max(need, StatusCard.Needed(w, c[0], c[1], false));
			need = Math.Max(need, StatusCard.Needed(w, L.Get("uptodate_head", v), L.Join(L.Get("uptodate_text"), run), true));
			need = Math.Max(need, StatusCard.Needed(w, L.Get("done_updated", v), L.Get("note_backup"), true));
			return need;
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
				float foot = f * (468 + extra);
				using (SolidBrush b = new SolidBrush(Theme.Foot)) g.FillRectangle(b, 0, foot, backdrop.Width, backdrop.Height);
				using (Pen p = new Pen(Theme.Line, 1F)) g.DrawLine(p, 0, foot, backdrop.Width, foot);
				using (TextureBrush grain = new TextureBrush(Theme.Grain)) g.FillRectangle(grain, 0, 0, backdrop.Width, backdrop.Height);

				// three shells, like the shell display of the mod: blank, live, blank
				float floor = f * 214;
				Theme.Glow(g, new RectangleF(f * (W - 262), floor - f * 14, f * 224, f * 30), Color.FromArgb(200, 0, 0, 0));
				Theme.Shell(g, f * (W - 198), floor, f * 40, f * 116, -15F, Theme.Blank);
				Theme.Shell(g, f * (W - 98), floor, f * 40, f * 116, 15F, Theme.Blank);
				Theme.Shell(g, f * (W - 148), floor + f * 4, f * 47, f * 138, 0F, Theme.Live);

				// header text: the game's name, the mod's title in this language, the version
				Theme.Tracked(g, "BUCKSHOT ROULETTE", Theme.Kicker, Theme.Dim, f * 42, f * 46, f * 3.4F);
				using (GraphicsPath title = Theme.TrackedPath(g, L.Get("title"), Theme.Title, f * 37, f * 60, f * 2.5F * Theme.Tracking))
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
				// measured here, on the bitmap, so the link sits right below the lines as they are drawn
				int dh = TextRenderer.MeasureText(g, L.Get("disclaimer"), Theme.Body, new Size(Theme.S(DisclaimerWidth), 10000), Wrap).Height;
				TextRenderer.DrawText(g, L.Get("disclaimer"), Theme.Body,
					new Rectangle(Theme.S(40), Theme.S(132), Theme.S(DisclaimerWidth), dh), Theme.Dim, Wrap);
				link.Location = new Point(Theme.S(40), Theme.S(132) + dh + Theme.S(10));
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
				RectangleF track = new RectangleF(Theme.F(40), Theme.F(456 + extra), Theme.F(W - 80), Theme.F(3));
				using (SolidBrush b = new SolidBrush(Color.FromArgb(16, 255, 255, 255))) g.FillRectangle(b, track);
				RectangleF bar = new RectangleF(track.X, track.Y, Math.Max(1F, track.Width * progress), track.Height);
				using (LinearGradientBrush b = new LinearGradientBrush(new RectangleF(track.X - 1, track.Y, track.Width + 2, track.Height),
					Theme.BrassDark, Theme.BrassLight, LinearGradientMode.Horizontal)) g.FillRectangle(b, bar);
			}
		}

		// FIND THE GAME - INSTALL - PLAY, the current step in brass, the ones before with a check. The
		// lines between them get shorter when the words of a language are long.
		void DrawSteps(Graphics g, float x, float y)
		{
			string[] names = { L.Get("step_find"), L.Get("step_install"), L.Get("step_play") };
			float tracking = Theme.F(1.8F) * Theme.Tracking, words = 0;
			foreach (string n in names) words += Theme.TrackedWidth(g, n, Theme.Step, tracking);
			float gap = Math.Max(Theme.F(28), Math.Min(Theme.F(72), (Theme.F(W - 80) - 3 * Theme.F(34) - words) / 2));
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
					TextRenderer.DrawText(g, n.ToString(), Theme.Kicker, Rectangle.Round(dot), active ? Color.FromArgb(28, 20, 6) : Theme.Faint,
						TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPadding);
				x = Theme.Tracked(g, names[i], Theme.Step, active ? Theme.Fore : done ? Theme.Dim : Theme.Faint,
					x + Theme.F(34), y - Theme.Step.GetHeight(g) / 2F, tracking);
				if (i < 2)
				{
					if (gap - Theme.F(32) >= Theme.F(6))
						using (Pen p = new Pen(done ? Theme.Alpha(Theme.Ok, 110) : Theme.Line, Theme.F(1)))
							g.DrawLine(p, x + Theme.F(16), y, x + gap - Theme.F(16), y);
					x += gap;
				}
			}
		}

		// ------------------------------------------------------------------ states

		// Shows a state and remembers it, so a language switch can show it again in the new language.
		void Present(Action state)
		{
			view = state;
			state();
			LayoutButtons();
			Invalidate();
		}

		void ShowState() { Present(Base); }

		// What is in the chosen folder, and what the buttons do.
		void Base()
		{
			next = Next.Install;
			mainBtn.Look = FancyButton.Kind.Primary;
			mainBtn.Text = L.Get("install");
			mainBtn.Enabled = game != null;
			closeBtn.Text = L.Get("close");
			closeBtn.Enabled = true;
			card.Change.Enabled = langBtn.Enabled = true;
			removeBtn.Text = L.Get("remove");
			repairBtn.Text = L.Get("repair");
			SideButtons(false, false);
			card.PathText = game ?? "";
			if (game == null)
			{
				step = 1;
				status.Show(StatusCard.Mood.Warn, L.Get("nf_head"), L.Get("nf_text", L.Get("change"), L.Get("steam_path")));
				return;
			}
			step = 2;
			string running = Mod.GameRunning(game) ? L.Get("running") : "";
			string have = Mod.InstalledVersion(game);
			bool ours = Mod.OverrideIsOurs(game);
			if (have == null && !ours)
				status.Show(StatusCard.Mood.Ok, L.Get("ready_head"), L.Join(L.Get("ready_text"), running));
			else if (have == null || !ours)
			{
				SideButtons(true, false);
				mainBtn.Text = L.Get("repair");
				status.Show(StatusCard.Mood.Warn, L.Get("partial_head"), L.Join(L.Get("partial_text"), running));
			}
			else if (have == Mod.Version && Mod.OverrideStale(game))
			{
				// up to date in this folder, but the game looks for the mod in its old one
				SideButtons(true, false);
				mainBtn.Text = L.Get("repair");
				status.Show(StatusCard.Mood.Warn, L.Get("moved_head"), L.Join(L.Get("moved_text"), running));
			}
			else if (have == Mod.Version)
			{
				step = 3;
				SideButtons(true, true);
				next = Next.StartGame;
				mainBtn.Text = L.Get("start_game");
				status.ShowKey(StatusCard.Mood.Ok, L.Get("uptodate_head", have), L.Get("key_game_before"), "F1", L.Get("key_game_after"),
					L.Join(L.Get("uptodate_text"), running));
			}
			else if (Mod.Compare(have, Mod.Version) > 0)
			{
				SideButtons(true, false);
				mainBtn.Text = L.Get("install_anyway", Mod.Version);
				status.Show(StatusCard.Mood.Warn, L.Get("newer_head", have), L.Join(L.Get("newer_text", Mod.Version), running));
			}
			else
			{
				SideButtons(true, false);
				mainBtn.Text = L.Get("update_to", Mod.Version);
				status.Show(StatusCard.Mood.Ok, L.Get("update_head", have, Mod.Version), L.Join(L.Get("update_text", have), running));
			}
		}

		// Remove and Repair on the left. Kept in fields too: before the window is shown, Visible says
		// false for every button.
		void SideButtons(bool remove, bool repair)
		{
			showRemove = removeBtn.Visible = remove;
			showRepair = repairBtn.Visible = repair;
		}

		// The buttons at the bottom grow with their words: Remove and Repair on the left, the main
		// action and Close on the right.
		void LayoutButtons()
		{
			int y = 482 + extra, x = 37;
			if (showRemove)
			{
				int w = Fit(removeBtn, 146);
				Place(removeBtn, x, y, w, 52);
				x += w + 4;
			}
			if (showRepair)
			{
				int w = Fit(repairBtn, 110);
				Place(repairBtn, x, y, w, 52);
				x += w + 4;
			}
			int cw = Fit(closeBtn, 118), cx = W - 37 - cw;
			Place(closeBtn, cx, y, cw, 52);
			int room = cx - 6 - (x + 2);
			int mw = Math.Max(Fit(mainBtn, 0), Math.Min(Fit(mainBtn, 240), room));
			Place(mainBtn, cx - 6 - mw, y, mw, 52);
		}

		// The width a button needs for its words (at 100 %), at least min.
		static int Fit(FancyButton b, int min)
		{
			return Math.Max(min, (int)Math.Ceiling(TextRenderer.MeasureText(b.Text, b.Font).Width / Theme.K) + 44);
		}

		void Browse()
		{
			using (OpenFileDialog d = new OpenFileDialog())
			{
				d.Title = L.Get("browse_title");
				d.Filter = "Buckshot Roulette|" + Mod.ExeName + "|" + L.Get("filter_exe") + "|*.exe";
				d.CheckFileExists = true;
				if (game != null) d.InitialDirectory = game;
				if (d.ShowDialog(this) != DialogResult.OK) return;
				string picked = Mod.Resolve(d.FileName);
				if (picked == null)
				{
					Present(delegate
					{
						Base();
						status.Show(StatusCard.Mood.Warn, L.Get("wrong_head"), L.Get("wrong_text", L.Get("steam_path")));
					});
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
					ProcessStartInfo psi = new ProcessStartInfo(Application.ExecutablePath, "--path \"" + game + "\" --lang \"" + L.Code + "\"");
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
			Present(delegate
			{
				Base();
				next = Next.ConfirmRemove;
				SideButtons(false, false);
				mainBtn.Look = FancyButton.Kind.Danger;
				mainBtn.Text = L.Get("yes_remove");
				mainBtn.Enabled = true;
				closeBtn.Text = L.Get("cancel");
				status.Show(StatusCard.Mood.Bad, L.Get("remove_head"), L.Get("remove_text"));
			});
			closeBtn.Focus();
		}

		// Install (or remove) with a short progress bar; the work itself happens on the way.
		void Begin(bool install)
		{
			installing = install;
			before = Mod.InstalledVersion(game);
			next = Next.Busy;
			SideButtons(false, false);
			mainBtn.Enabled = closeBtn.Enabled = card.Change.Enabled = langBtn.Enabled = false;
			mainBtn.Look = FancyButton.Kind.Primary;
			string busy = !install ? "removing" : before == null ? "installing" : before == Mod.Version ? "repairing" : "updating";
			status.Show(StatusCard.Mood.Busy, L.Get(busy), "");
			LayoutButtons();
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
			Invalidate(new Rectangle(0, Theme.S(450 + extra), ClientSize.Width, Theme.S(14)));
			if (t < 1F) return;
			anim.Stop();
			progress = -1;
			List<string> notes = NoteKeys();
			if (installing)
			{
				string done = before == null ? "done_installed" : before == Mod.Version ? "done_repaired" : "done_updated";
				Present(delegate
				{
					Base();
					SideButtons(false, false);
					step = 3;
					next = Next.StartGame;
					mainBtn.Look = FancyButton.Kind.Primary;
					mainBtn.Text = L.Get("start_game");
					status.ShowKey(StatusCard.Mood.Ok, L.Get(done, Mod.Version), L.Get("key_start_before"), "F1",
						L.Get("key_start_after"), Notes(notes));
				});
				mainBtn.Focus();
			}
			else
				Present(delegate
				{
					Base();
					status.Show(StatusCard.Mood.Ok, L.Get("removed_head"),
						L.Get("removed_text") + (notes.Count == 0 ? "" : "\n" + Notes(notes)));
				});
		}

		// Of what was done, only what concerns the user's own override.cfg (the log lines are English,
		// for the console; the window shows them in its language).
		List<string> NoteKeys()
		{
			List<string> keys = new List<string>();
			foreach (string line in log)
			{
				if (line.StartsWith("Backed up your own override.cfg")) keys.Add("note_backup");
				else if (line.StartsWith("override.cfg was not written")) keys.Add("note_foreign");
				else if (line.StartsWith("Restored your own override.cfg")) keys.Add("note_restored");
			}
			return keys;
		}

		static string Notes(List<string> keys)
		{
			return string.Join("\n", keys.ConvertAll(k => L.Get(k)));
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
				Present(delegate
				{
					Base();
					next = Next.RunAsAdmin;
					mainBtn.Look = FancyButton.Kind.Primary;
					mainBtn.Text = L.Get("run_admin");
					mainBtn.Enabled = true;
					SideButtons(false, false);
					status.Show(StatusCard.Mood.Bad, L.Get("noaccess_head"), L.Get("noaccess_text", L.Get("run_admin")));
				});
			}
			catch (Exception ex)
			{
				LinkException refused = ex as LinkException;
				string message = ex.Message;
				Present(delegate
				{
					Base();
					status.Show(StatusCard.Mood.Bad, L.Get("failed_head"),
						L.Get("failed_text", refused != null ? L.Get("err_link", refused.Where) : message));
				});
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

		[DllImport("kernel32.dll")]
		static extern bool SetDefaultDllDirectories(uint flags);

		[STAThread]
		static int Main(string[] args)
		{
			// DLLs that Windows loads for this process from now on: only from System32, not from the
			// exe's folder (usually Downloads, where anyone could have put a DLL of the same name).
			try { SetDefaultDllDirectories(0x800); }   // LOAD_LIBRARY_SEARCH_SYSTEM32
			catch (Exception) { }
			string path = null;
			string action = null;
			string lang = null;
			for (int i = 0; i < args.Length; i++)
			{
				string a = args[i].ToLowerInvariant();
				if (a == "--path" && i + 1 < args.Length) path = args[++i];
				else if (a == "--lang" && i + 1 < args.Length) lang = L.Parse(args[++i]);
				else if (a == "--install" || a == "--uninstall") action = a;
			}
			if (action != null) return Quiet(action, path);

			// the language first: the fonts depend on it
			L.Code = lang ?? L.Detect();
			try { SetProcessDPIAware(); }
			catch (Exception) { }
			using (Graphics g = Graphics.FromHwnd(IntPtr.Zero)) Theme.K = g.DpiX / 96F;
			Theme.UseFonts();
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
