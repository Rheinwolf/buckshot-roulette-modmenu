<#
.SYNOPSIS
    Installs (or removes) the unofficial Buckshot Roulette mod menu.

.DESCRIPTION
    Copies mods\buckshot_modmenu.gd into the game folder and writes an override.cfg there,
    which Godot reads at startup to load the mod as well. No game files are changed or copied.
    The file operations are the C# block below; the graphical setup (setup\Setup.cs) compiles
    the same block, so both installers do exactly the same.

.PARAMETER GamePath
    Folder that contains "Buckshot Roulette.exe". If omitted, the Steam installation is
    found automatically (registry + all Steam libraries).

.PARAMETER Uninstall
    Removes the mod again (override.cfg, mod file, settings, debug log) and restores an
    override.cfg that was backed up during installation.

.EXAMPLE
    .\install.ps1
.EXAMPLE
    .\install.ps1 -GamePath "D:\SteamLibrary\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows"
.EXAMPLE
    .\install.ps1 -Uninstall
#>
param(
    [string]$GamePath,
    [switch]$Uninstall
)

$ErrorActionPreference = 'Stop'
$AppId    = 2835570
$ExeName  = 'Buckshot Roulette.exe'
$ModFile  = 'buckshot_modmenu.gd'

# ------------------------------------------------------------------ the file operations
# Shared with the graphical setup: setup\build.ps1 takes this block from here and compiles it into
# the exe, so the two installers can't drift apart. C# 5 and ASCII only.
$ModFilesCode = @'
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.IO;
using System.Runtime.InteropServices;
using System.Text;
using Microsoft.Win32.SafeHandles;

namespace BuckshotModMenu
{
    // A path the installers refuse because it is a link.
    public class LinkException : IOException
    {
        public readonly string Where;

        public LinkException(string path)
            : base(path + " is a link (symbolic link, junction or hard link). For safety, the installer does not touch links. "
                + "Please remove it and try again.")
        {
            Where = path;
        }
    }

    // Installs and removes the mod. Run as administrator in a folder that others can write to (Steam
    // libraries often are), nobody must be able to redirect it to other files:
    // - The game folder, mods\ and the settings folder are opened once and held open: while the
    //   installer works, they can't be renamed, deleted or swapped for a link. Every file is opened
    //   relative to them, so no path is looked up twice.
    // - Links are refused (symbolic links, junctions, hard links), checked on the open file itself.
    // - Nothing is written into an existing file. New content goes into a new file, which then takes
    //   the name; the old entry is replaced, never followed.
    // - override.cfg gets the game folder's real path, without any link in it.
    public static class ModFiles
    {
        public const string ModFile = "buckshot_modmenu.gd";
        public const string Marker = "; buckshot-roulette-modmenu";
        const string Override = "override.cfg";
        const string Backup = "override.cfg.bak";
        const string Settings = "buckshot_modmenu.cfg";
        static readonly string[] LogFiles = { "buckshot_modmenu.log", "buckshot_modmenu.old.log" };
        static readonly string[] SettingsDirs = { "Godot", "app_userdata", "Buckshot Roulette" };

        // The text of override.cfg. Godot needs an absolute path: a relative one would be looked up
        // inside the game archive.
        public static string OverrideText(string modPath)
        {
            return Marker + "\n"
                + "; Unofficial Buckshot Roulette mod menu (fan mod, not by the game's developer).\n"
                + "; Godot reads this file at startup and loads the mod as well.\n"
                + "; To remove it: run the setup (Remove mod) or uninstall.bat, or delete this file and mods\\" + ModFile + ".\n"
                + "\n"
                + "[autoload]\n"
                + "\n"
                + "BuckshotModMenu=\"" + modPath.Replace('\\', '/') + "\"\n";
        }

        public static void Install(string game, byte[] script, List<string> log)
        {
            using (SafeFileHandle g = OpenFolder(game))
            {
                string real = RealPath(g, game);
                string modsPath = Path.Combine(real, "mods");
                // everything is checked before anything is written
                Check(g, real, Override);
                Check(g, real, Backup);
                using (SafeFileHandle mods = OpenIn(g, real, "mods", FolderAccess, ShareRW, FILE_OPEN_IF, true))
                {
                    Check(mods, modsPath, ModFile);
                    Write(mods, modsPath, ModFile, script);
                    log.Add(@"Copied mods\" + ModFile + ".");
                }
                byte[] old = Read(g, real, Override);
                if (old != null && !Encoding.UTF8.GetString(old).Contains(Marker))
                {
                    Write(g, real, Backup, old);
                    log.Add("Backed up your own override.cfg as override.cfg.bak (it comes back when you remove the mod).");
                }
                Write(g, real, Override, new UTF8Encoding(false).GetBytes(OverrideText(Path.Combine(modsPath, ModFile))));
                log.Add("Wrote override.cfg.");
            }
        }

        // appData: the user's roaming application data folder, where Godot keeps the settings.
        public static void Uninstall(string game, string appData, List<string> log)
        {
            using (SafeFileHandle g = OpenFolder(game))
            {
                string real = RealPath(g, game);
                string modsPath = Path.Combine(real, "mods");
                Check(g, real, Override);
                Check(g, real, Backup);
                using (SafeFileHandle mods = OpenIn(g, real, "mods", FolderAccess | DELETE, ShareRW, FILE_OPEN, true))
                {
                    if (mods != null)
                    {
                        Check(mods, modsPath, ModFile);
                        foreach (string name in LogFiles) Check(mods, modsPath, name);
                    }
                    using (SafeFileHandle o = OpenIn(g, real, Override, GENERIC_READ | DELETE | SYNCHRONIZE, FILE_SHARE_READ, FILE_OPEN, false))
                    {
                        if (o != null)
                        {
                            if (Encoding.UTF8.GetString(ReadAll(o, Path.Combine(real, Override))).Contains(Marker))
                            {
                                Delete(o, Path.Combine(real, Override));
                                log.Add("Removed override.cfg.");
                            }
                            else log.Add("override.cfg was not written by this mod, so it stays as it is.");
                        }
                    }
                    if (!Exists(g, real, Override))
                    {
                        using (SafeFileHandle b = OpenIn(g, real, Backup, DELETE | FILE_READ_ATTRIBUTES | SYNCHRONIZE, ShareRWD, FILE_OPEN, false))
                        {
                            if (b != null)
                            {
                                Rename(b, g, Override, Path.Combine(real, Override), false);
                                log.Add("Restored your own override.cfg.");
                            }
                        }
                    }
                    if (mods != null)
                    {
                        if (Remove(mods, modsPath, ModFile)) log.Add(@"Removed mods\" + ModFile + ".");
                        // the debug log (only there if it was turned on in the menu)
                        foreach (string name in LogFiles)
                            if (Remove(mods, modsPath, name)) log.Add("Removed the debug log " + name + ".");
                        // mods\ itself, if nothing else is in it
                        try { Delete(mods, modsPath); }
                        catch (IOException) { }
                        catch (UnauthorizedAccessException) { }
                    }
                }
            }
            RemoveSettings(appData, log);
        }

        // The settings and the debug log in the user's own folder (the log lands there if mods\ is not
        // writable). Left in place, with a note, if a folder on the way there is a link.
        static void RemoveSettings(string appData, List<string> log)
        {
            if (string.IsNullOrEmpty(appData)) return;
            SafeFileHandle dir = null;
            string path = appData;
            try
            {
                // where Windows keeps the user's application data (it may be moved there by a link)
                dir = OpenFolder(appData, true);
                if (dir == null) return;
                foreach (string name in SettingsDirs)
                {
                    string parent = path;
                    path = Path.Combine(path, name);
                    SafeFileHandle sub = OpenIn(dir, parent, name, FolderAccess, ShareRW, FILE_OPEN, true);
                    dir.Dispose();
                    dir = sub;
                    if (dir == null) return;
                }
                foreach (string name in LogFiles)
                    if (Remove(dir, path, name)) log.Add("Removed the debug log " + name + ".");
                if (Remove(dir, path, Settings)) log.Add("Removed the mod settings.");
            }
            catch (LinkException e)
            {
                log.Add("Left the mod settings in place: " + e.Where + " is a link.");
            }
            finally
            {
                if (dir != null) dir.Dispose();
            }
        }

        // ------------------------------------------------------------------ files, by handle

        const uint FILE_READ_DATA = 0x1, FILE_WRITE_DATA = 0x2, FILE_TRAVERSE = 0x20, FILE_READ_ATTRIBUTES = 0x80;
        const uint DELETE = 0x10000, SYNCHRONIZE = 0x100000, GENERIC_READ = 0x80000000, GENERIC_WRITE = 0x40000000;
        const uint FolderAccess = FILE_READ_DATA | FILE_TRAVERSE | FILE_READ_ATTRIBUTES | SYNCHRONIZE;
        const uint FILE_SHARE_READ = 1, FILE_SHARE_WRITE = 2, FILE_SHARE_DELETE = 4;
        // A folder held with these can't be renamed or deleted by anyone else.
        const uint ShareRW = FILE_SHARE_READ | FILE_SHARE_WRITE;
        const uint ShareRWD = ShareRW | FILE_SHARE_DELETE;
        const uint FILE_OPEN = 1, FILE_CREATE = 2, FILE_OPEN_IF = 3;
        const uint FILE_DIRECTORY_FILE = 0x1, FILE_SYNCHRONOUS_IO_NONALERT = 0x20, FILE_NON_DIRECTORY_FILE = 0x40;
        const uint FILE_OPEN_REPARSE_POINT = 0x200000;
        const uint FILE_FLAG_BACKUP_SEMANTICS = 0x02000000, FILE_FLAG_OPEN_REPARSE_POINT = 0x00200000, OPEN_EXISTING = 3;
        const uint ATTRIBUTE_DIRECTORY = 0x10, ATTRIBUTE_REPARSE_POINT = 0x400;
        const int STATUS_OBJECT_NAME_NOT_FOUND = unchecked((int)0xC0000034);
        const int ERROR_FILE_NOT_FOUND = 2, ERROR_PATH_NOT_FOUND = 3, ERROR_ACCESS_DENIED = 5;

        // A folder by its full path, held open. The last part must not be a link (the ones before it
        // may be: RealPath tells where it really is). With follow, a link at the last part is followed
        // and null comes back if the folder isn't there.
        static SafeFileHandle OpenFolder(string path, bool follow = false)
        {
            SafeFileHandle h = Native.CreateFileW(path, FolderAccess, ShareRW, IntPtr.Zero, OPEN_EXISTING,
                FILE_FLAG_BACKUP_SEMANTICS | (follow ? 0 : FILE_FLAG_OPEN_REPARSE_POINT), IntPtr.Zero);
            if (h.IsInvalid)
            {
                int e = Marshal.GetLastWin32Error();
                if (follow && (e == ERROR_FILE_NOT_FOUND || e == ERROR_PATH_NOT_FOUND)) return null;
                throw Error(e, path);
            }
            Verify(h, path, true);
            return h;
        }

        // name inside the held folder dir, without following a link. Null if it isn't there (FILE_OPEN).
        static SafeFileHandle OpenIn(SafeFileHandle dir, string dirPath, string name, uint access, uint share,
            uint disposition, bool folder)
        {
            string path = Path.Combine(dirPath, name);
            Native.UNICODE_STRING us = new Native.UNICODE_STRING();
            us.Length = (ushort)(name.Length * 2);
            us.MaximumLength = (ushort)(us.Length + 2);
            us.Buffer = Marshal.StringToHGlobalUni(name);
            IntPtr pName = Marshal.AllocHGlobal(Marshal.SizeOf(typeof(Native.UNICODE_STRING)));
            bool added = false;
            try
            {
                dir.DangerousAddRef(ref added);
                Marshal.StructureToPtr(us, pName, false);
                Native.OBJECT_ATTRIBUTES oa = new Native.OBJECT_ATTRIBUTES();
                oa.Length = Marshal.SizeOf(typeof(Native.OBJECT_ATTRIBUTES));
                oa.RootDirectory = dir.DangerousGetHandle();
                oa.ObjectName = pName;
                oa.Attributes = 0x40;   // OBJ_CASE_INSENSITIVE
                SafeFileHandle h;
                Native.IO_STATUS_BLOCK io;
                uint options = FILE_SYNCHRONOUS_IO_NONALERT | FILE_OPEN_REPARSE_POINT
                    | (folder ? FILE_DIRECTORY_FILE : FILE_NON_DIRECTORY_FILE);
                // FILE_READ_ATTRIBUTES: Verify reads them from the handle
                int status = Native.NtCreateFile(out h, access | FILE_READ_ATTRIBUTES, ref oa, out io, IntPtr.Zero, 0x80,
                    share, disposition, options, IntPtr.Zero, 0);
                if (status < 0)
                {
                    if (h != null) h.Dispose();
                    if (status == STATUS_OBJECT_NAME_NOT_FOUND && disposition == FILE_OPEN) return null;
                    throw Error(Native.RtlNtStatusToDosError(status), path);
                }
                Verify(h, path, folder);
                return h;
            }
            finally
            {
                if (added) dir.DangerousRelease();
                Marshal.FreeHGlobal(pName);
                Marshal.FreeHGlobal(us.Buffer);
            }
        }

        // Refuses links: symbolic links and junctions (reparse points) and hard links (a file with
        // more than one name). Also refuses a folder where a file belongs, and the other way round.
        static void Verify(SafeFileHandle h, string path, bool folder)
        {
            Native.BY_HANDLE_FILE_INFORMATION info;
            if (!Native.GetFileInformationByHandle(h, out info))
            {
                int e = Marshal.GetLastWin32Error();
                h.Dispose();
                throw Error(e, path);
            }
            bool isFolder = (info.Attributes & ATTRIBUTE_DIRECTORY) != 0;
            if ((info.Attributes & ATTRIBUTE_REPARSE_POINT) != 0 || (!isFolder && info.Links > 1))
            {
                h.Dispose();
                throw new LinkException(path);
            }
            if (isFolder != folder)
            {
                h.Dispose();
                throw new IOException(path + (folder ? " is a file, not a folder." : " is a folder, not a file."));
            }
        }

        // Checks name in dir if it is there (whatever it is): no link.
        static void Check(SafeFileHandle dir, string dirPath, string name)
        {
            using (SafeFileHandle h = OpenIn(dir, dirPath, name, FILE_READ_ATTRIBUTES | SYNCHRONIZE, ShareRWD, FILE_OPEN, false)) { }
        }

        static bool Exists(SafeFileHandle dir, string dirPath, string name)
        {
            using (SafeFileHandle h = OpenIn(dir, dirPath, name, FILE_READ_ATTRIBUTES | SYNCHRONIZE, ShareRWD, FILE_OPEN, false))
                return h != null;
        }

        // The content of name in dir, or null if it isn't there.
        static byte[] Read(SafeFileHandle dir, string dirPath, string name)
        {
            using (SafeFileHandle h = OpenIn(dir, dirPath, name, GENERIC_READ | SYNCHRONIZE, FILE_SHARE_READ, FILE_OPEN, false))
                return h == null ? null : ReadAll(h, Path.Combine(dirPath, name));
        }

        static byte[] ReadAll(SafeFileHandle h, string path)
        {
            MemoryStream m = new MemoryStream();
            byte[] buf = new byte[65536];
            int n;
            do
            {
                if (!Native.ReadFile(h, buf, buf.Length, out n, IntPtr.Zero)) throw Error(Marshal.GetLastWin32Error(), path);
                m.Write(buf, 0, n);
            }
            while (n > 0);
            return m.ToArray();
        }

        // Puts data under name in dir: into a new file first, which then replaces the old name.
        static void Write(SafeFileHandle dir, string dirPath, string name, byte[] data)
        {
            string path = Path.Combine(dirPath, name);
            string temp = "~" + name + "." + Guid.NewGuid().ToString("N").Substring(0, 8) + ".tmp";
            using (SafeFileHandle h = OpenIn(dir, dirPath, temp, GENERIC_WRITE | DELETE | SYNCHRONIZE, 0, FILE_CREATE, false))
            {
                bool done = false;
                try
                {
                    int written;
                    if (!Native.WriteFile(h, data, data.Length, out written, IntPtr.Zero) || written != data.Length)
                        throw Error(Marshal.GetLastWin32Error(), path);
                    Rename(h, dir, name, path, true);
                    done = true;
                }
                finally
                {
                    if (!done)
                    {
                        try { Delete(h, Path.Combine(dirPath, temp)); }
                        catch (Exception) { }
                    }
                }
            }
        }

        // Removes name from dir if it is there. True if it was.
        static bool Remove(SafeFileHandle dir, string dirPath, string name)
        {
            using (SafeFileHandle h = OpenIn(dir, dirPath, name, DELETE | FILE_READ_ATTRIBUTES | SYNCHRONIZE, ShareRWD, FILE_OPEN, false))
            {
                if (h == null) return false;
                Delete(h, Path.Combine(dirPath, name));
                return true;
            }
        }

        // Gives the open file h the name newName in folder dir (replacing a file of that name if replace).
        static void Rename(SafeFileHandle h, SafeFileHandle dir, string newName, string path, bool replace)
        {
            // FILE_RENAME_INFORMATION: a BOOLEAN (padded to a pointer), the folder handle, the name's
            // length in bytes, the name. NtSetInformationFile, as only it takes a folder handle here.
            int rootAt = IntPtr.Size, lengthAt = 2 * IntPtr.Size, nameAt = lengthAt + 4;
            int size = nameAt + newName.Length * 2 + 2;
            IntPtr buf = Marshal.AllocHGlobal(size);
            bool added = false;
            try
            {
                dir.DangerousAddRef(ref added);
                for (int i = 0; i < size; i++) Marshal.WriteByte(buf, i, 0);
                Marshal.WriteByte(buf, 0, (byte)(replace ? 1 : 0));
                Marshal.WriteIntPtr(buf, rootAt, dir.DangerousGetHandle());
                Marshal.WriteInt32(buf, lengthAt, newName.Length * 2);
                Marshal.Copy(newName.ToCharArray(), 0, new IntPtr(buf.ToInt64() + nameAt), newName.Length);
                Native.IO_STATUS_BLOCK io;
                int status = Native.NtSetInformationFile(h, out io, buf, (uint)size, 10);   // FileRenameInformation
                if (status < 0) throw Error(Native.RtlNtStatusToDosError(status), path);
            }
            finally
            {
                if (added) dir.DangerousRelease();
                Marshal.FreeHGlobal(buf);
            }
        }

        // Deletes the open file or (empty) folder h.
        static void Delete(SafeFileHandle h, string path)
        {
            IntPtr buf = Marshal.AllocHGlobal(4);
            try
            {
                Marshal.WriteInt32(buf, 0, 1);
                if (!Native.SetFileInformationByHandle(h, 4, buf, 1))   // FileDispositionInfo: delete
                    throw Error(Marshal.GetLastWin32Error(), path);
            }
            finally
            {
                Marshal.FreeHGlobal(buf);
            }
        }

        // Where the held folder really is, without any link on the way (for override.cfg).
        static string RealPath(SafeFileHandle h, string path)
        {
            StringBuilder sb = new StringBuilder(1024);
            uint n = Native.GetFinalPathNameByHandleW(h, sb, (uint)sb.Capacity, 0);
            if (n >= sb.Capacity)
            {
                sb = new StringBuilder((int)n + 1);
                n = Native.GetFinalPathNameByHandleW(h, sb, (uint)sb.Capacity, 0);
            }
            if (n == 0 || n >= sb.Capacity) throw Error(Marshal.GetLastWin32Error(), path);
            string s = sb.ToString();
            if (s.StartsWith(@"\\?\UNC\")) return @"\\" + s.Substring(8);
            if (s.StartsWith(@"\\?\")) return s.Substring(4);
            return s;
        }

        static Exception Error(int code, string path)
        {
            string message = new Win32Exception(code).Message + " (" + path + ")";
            if (code == ERROR_ACCESS_DENIED) return new UnauthorizedAccessException(message);
            return new IOException(message);
        }

        static class Native
        {
            [StructLayout(LayoutKind.Sequential)]
            public struct UNICODE_STRING
            {
                public ushort Length;
                public ushort MaximumLength;
                public IntPtr Buffer;
            }

            [StructLayout(LayoutKind.Sequential)]
            public struct OBJECT_ATTRIBUTES
            {
                public int Length;
                public IntPtr RootDirectory;
                public IntPtr ObjectName;
                public uint Attributes;
                public IntPtr SecurityDescriptor;
                public IntPtr SecurityQualityOfService;
            }

            [StructLayout(LayoutKind.Sequential)]
            public struct IO_STATUS_BLOCK
            {
                public IntPtr Status;
                public IntPtr Information;
            }

            [StructLayout(LayoutKind.Sequential)]
            public struct BY_HANDLE_FILE_INFORMATION
            {
                public uint Attributes;
                public uint CreatedLow, CreatedHigh, AccessedLow, AccessedHigh, WrittenLow, WrittenHigh;
                public uint VolumeSerial, SizeHigh, SizeLow, Links, IndexHigh, IndexLow;
            }

            [DllImport("ntdll.dll"), DefaultDllImportSearchPaths(DllImportSearchPath.System32)]
            public static extern int NtCreateFile(out SafeFileHandle handle, uint access, ref OBJECT_ATTRIBUTES attributes,
                out IO_STATUS_BLOCK io, IntPtr allocationSize, uint fileAttributes, uint share, uint disposition,
                uint options, IntPtr eaBuffer, uint eaLength);

            [DllImport("ntdll.dll"), DefaultDllImportSearchPaths(DllImportSearchPath.System32)]
            public static extern int NtSetInformationFile(SafeFileHandle handle, out IO_STATUS_BLOCK io, IntPtr info,
                uint length, int infoClass);

            [DllImport("ntdll.dll"), DefaultDllImportSearchPaths(DllImportSearchPath.System32)]
            public static extern int RtlNtStatusToDosError(int status);

            [DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true), DefaultDllImportSearchPaths(DllImportSearchPath.System32)]
            public static extern SafeFileHandle CreateFileW(string name, uint access, uint share, IntPtr security,
                uint disposition, uint flags, IntPtr template);

            [DllImport("kernel32.dll", SetLastError = true), DefaultDllImportSearchPaths(DllImportSearchPath.System32)]
            public static extern bool GetFileInformationByHandle(SafeFileHandle h, out BY_HANDLE_FILE_INFORMATION info);

            [DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true), DefaultDllImportSearchPaths(DllImportSearchPath.System32)]
            public static extern uint GetFinalPathNameByHandleW(SafeFileHandle h, StringBuilder path, uint size, uint flags);

            [DllImport("kernel32.dll", SetLastError = true), DefaultDllImportSearchPaths(DllImportSearchPath.System32)]
            public static extern bool SetFileInformationByHandle(SafeFileHandle h, int infoClass, IntPtr info, uint size);

            [DllImport("kernel32.dll", SetLastError = true), DefaultDllImportSearchPaths(DllImportSearchPath.System32)]
            public static extern bool ReadFile(SafeFileHandle h, byte[] buffer, int count, out int read, IntPtr overlapped);

            [DllImport("kernel32.dll", SetLastError = true), DefaultDllImportSearchPaths(DllImportSearchPath.System32)]
            public static extern bool WriteFile(SafeFileHandle h, byte[] buffer, int count, out int written, IntPtr overlapped);
        }
    }
}
'@

# Paths from the registry and from Steam's library list are only used when they are plain local ones:
# a drive letter, no "." or ".." parts, no device prefix like \\?\, no stream name after a colon, nothing
# that Windows would change when it normalizes the path (a network share would get the user's login).
# The setup checks the same (Mod.IsPlainPath in setup\Setup.cs).
function Test-PlainPath([string]$Path) {
    if (-not $Path -or $Path -notmatch '^[A-Za-z]:\\' -or $Path.IndexOf(':', 2) -ge 0) { return $false }
    if ($Path.IndexOfAny([IO.Path]::GetInvalidPathChars()) -ge 0 -or $Path.IndexOfAny([char[]]'*?/') -ge 0) { return $false }
    if (@($Path.Substring(3).Split('\') | Where-Object { $_ -eq '.' -or $_ -eq '..' }).Count) { return $false }
    try { return [IO.Path]::GetFullPath($Path).TrimEnd('\') -eq $Path.TrimEnd('\') } catch { return $false }
}

# A single folder name, like the game's installdir in Steam's manifest: no path, not "." or ".."
function Test-PlainName([string]$Name) {
    $Name -and $Name.IndexOfAny([IO.Path]::GetInvalidFileNameChars()) -lt 0 -and $Name -eq $Name.Trim() -and -not $Name.EndsWith('.')
}

function Find-GamePath {
    $steam = $null
    foreach ($key in 'HKCU:\Software\Valve\Steam', 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam', 'HKLM:\SOFTWARE\Valve\Steam') {
        $p = Get-ItemProperty -Path $key -ErrorAction SilentlyContinue
        if ($p -and $p.SteamPath)   { $steam = $p.SteamPath; break }
        if ($p -and $p.InstallPath) { $steam = $p.InstallPath; break }
    }
    if (-not $steam) { return $null }
    $steam = $steam -replace '/', '\'
    if (-not (Test-PlainPath $steam)) { return $null }

    # Collect all Steam libraries
    $libs = @($steam)
    $vdf = Join-Path $steam 'steamapps\libraryfolders.vdf'
    if (Test-Path -LiteralPath $vdf) {
        foreach ($m in [regex]::Matches((Get-Content -LiteralPath $vdf -Raw), '"path"\s+"([^"]+)"')) {
            $libs += ($m.Groups[1].Value -replace '\\\\', '\')
        }
    }

    foreach ($lib in ($libs | Select-Object -Unique)) {
        if (-not (Test-PlainPath $lib)) { continue }
        $manifest = Join-Path $lib "steamapps\appmanifest_$AppId.acf"
        if (-not (Test-Path -LiteralPath $manifest)) { continue }
        $installDir = 'Buckshot Roulette'
        $m = [regex]::Match((Get-Content -LiteralPath $manifest -Raw), '"installdir"\s+"([^"]+)"')
        if ($m.Success -and (Test-PlainName $m.Groups[1].Value)) { $installDir = $m.Groups[1].Value }
        $base = Join-Path $lib "steamapps\common\$installDir"
        foreach ($cand in @($base, (Join-Path $base 'Buckshot Roulette_windows'))) {
            if (Test-Path -LiteralPath (Join-Path $cand $ExeName)) { return $cand }
        }
        if (Test-Path -LiteralPath $base) {
            $hit = Get-ChildItem -LiteralPath $base -Filter $ExeName -Recurse -Depth 2 -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($hit) { return $hit.DirectoryName }
        }
    }
    return $null
}

# ------------------------------------------------------------------ find the game folder
if (-not $GamePath) { $GamePath = Find-GamePath }
if (-not $GamePath -or -not (Test-Path -LiteralPath (Join-Path $GamePath $ExeName))) {
    Write-Host ''
    Write-Host 'Game folder not found.' -ForegroundColor Yellow
    Write-Host 'Please pass the folder that contains "Buckshot Roulette.exe", for example:'
    Write-Host '  .\install.ps1 -GamePath "D:\SteamLibrary\steamapps\common\Buckshot Roulette\Buckshot Roulette_windows"'
    exit 1
}
$GamePath = (Resolve-Path -LiteralPath $GamePath).Path
Write-Host "Game folder: $GamePath"

if (Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path -like "$GamePath\*" }) {
    Write-Host 'Note: the game is running right now. The change takes effect after a restart.' -ForegroundColor Yellow
}

$log = New-Object 'System.Collections.Generic.List[string]'
try {
    if (-not ('BuckshotModMenu.ModFiles' -as [type])) { Add-Type -TypeDefinition $ModFilesCode }

    if ($Uninstall) {
        [BuckshotModMenu.ModFiles]::Uninstall($GamePath, $env:APPDATA, $log)
        $done = 'Done - the mod is uninstalled.'
    } else {
        $src = Join-Path $PSScriptRoot "mods\$ModFile"
        if (-not (Test-Path -LiteralPath $src)) { throw "Mod file missing: $src" }
        [BuckshotModMenu.ModFiles]::Install($GamePath, [IO.File]::ReadAllBytes($src), $log)
        $done = 'Done! Start the game and press F1.'
    }
    foreach ($line in $log) {
        if ($line -match '^(Backed up|override\.cfg was not|Left the)') { Write-Host $line -ForegroundColor Yellow } else { Write-Host $line }
    }
    Write-Host ''
    Write-Host $done -ForegroundColor Green
    exit 0
}
catch {
    foreach ($line in $log) { Write-Host $line }
    $e = $_.Exception
    while ($e.InnerException -and -not ($e -is [UnauthorizedAccessException])) { $e = $e.InnerException }
    Write-Host ''
    if ($e -is [UnauthorizedAccessException]) {
        Write-Host 'No write access to the game folder. Please run the installer as administrator.' -ForegroundColor Red
    } else {
        Write-Host "Error: $($e.Message)" -ForegroundColor Red
    }
    exit 1
}
