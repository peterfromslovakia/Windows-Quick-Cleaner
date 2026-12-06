![Build](https://github.com/peterfromslovakia/Windows-Quick-Cleaner/actions/workflows/release.yml/badge.svg)
![License](https://img.shields.io/badge/license-MIT-blue)
![Platform](https://img.shields.io/badge/platform-Windows%2010%20%7C%2011-lightgrey)
![.NET](https://img.shields.io/badge/.NET-8.0-purple)
![Last commit](https://img.shields.io/github/last-commit/peterfromslovakia/Windows-Quick-Cleaner)
[![Release](https://img.shields.io/github/v/release/peterfromslovakia/Windows-Quick-Cleaner)](https://github.com/peterfromslovakia/Windows-Quick-Cleaner/releases)
[![Downloads](https://img.shields.io/github/downloads/peterfromslovakia/Windows-Quick-Cleaner/total)](https://github.com/peterfromslovakia/Windows-Quick-Cleaner/releases)

[English](#english) · [Slovensky](#slovensky)

---

<a name="english"></a>
# Windows Quick Cleaner

A lightweight desktop utility for cleaning temporary files on Windows 10 and 11. Built with C# and WPF (MahApps.Metro UI).

No installation required — download, run as administrator, done.

![Screenshot](screenshot.png)

---

## Download

Go to [Releases](https://github.com/peterfromslovakia/Windows-Quick-Cleaner/releases) and download `SafeCleaner.exe`.

**Requirement:** [.NET 8 Desktop Runtime (x64)](https://dotnet.microsoft.com/en-us/download/dotnet/8.0/runtime?cid=getdotnetcore) must be installed. If you don't have it, Windows will prompt you automatically on first run.

---

## Features

- Clean Windows Update cache (`C:\Windows\SoftwareDistribution`)
- Clean system temporary files (`C:\Windows\Temp`)
- Clean user temporary files (`AppData\Local\Temp`)
- Select which locations to clean using checkboxes
- Progress indicator during cleanup
- Log of deleted and skipped (locked) files
- Portable — runs directly from USB, no installation needed

## CMD version

For quick cleanup without a GUI, use `clean_update.bat` from the source code:

- Cleans the same locations as the GUI version
- Run as administrator (right-click → Run as admin)

![CMD Screenshot](screenshot_for_cmd.png)

## How to use

1. Download `SafeCleaner.exe` from [Releases](https://github.com/peterfromslovakia/Windows-Quick-Cleaner/releases)
2. Right-click → Run as administrator
3. Select the locations to clean
4. Click Clean Selected
5. View the log with Show Log

## Security

The app requests administrator rights on launch, which is required to delete files in system directories. No network access, no telemetry.

## Building from source

Requirements: .NET 8 SDK, Visual Studio 2022 or later.

```
git clone https://github.com/peterfromslovakia/Windows-Quick-Cleaner.git
cd Windows-Quick-Cleaner
dotnet build SafeCleaner.csproj
```

Publish as a single-file executable:

```
dotnet publish SafeCleaner.csproj -c Release -r win-x64 --self-contained false -p:PublishSingleFile=true -o publish/
```

## License

MIT — see [LICENSE](LICENSE).

---

<a name="slovensky"></a>
# Windows Quick Cleaner

Jednoduchy desktopovy nastroj na cistenie docasnych suborov vo Windows 10 a 11. Vytvoreny v C# a WPF (MahApps.Metro).

Bez instalácie — stiahni, spusti ako spravca, hotovo.

---

## Stiahnutie

Prejdi na [Releases](https://github.com/peterfromslovakia/Windows-Quick-Cleaner/releases) a stiahni `SafeCleaner.exe`.

**Poziadavka:** Musi byt nainstalovany [.NET 8 Desktop Runtime (x64)](https://dotnet.microsoft.com/en-us/download/dotnet/8.0/runtime?cid=getdotnetcore). Ak ho nemas, Windows ta pri prvom spusteni automaticky vyzve na instaláciu.

---

## Funkcie

- Cistenie cache Windows Update (`C:\Windows\SoftwareDistribution`)
- Cistenie systemovych docasnych suborov (`C:\Windows\Temp`)
- Cistenie pouzivatelskych docasnych suborov (`AppData\Local\Temp`)
- Vyber lokacii na cistenie cez zaskrtavacie polia
- Indikator priebehu pocas cistenia
- Log vymazanych a preskocených (zamknutych) suborov
- Prenosny — spustitelny priamo z USB, bez instalácie

## Pouzitie

1. Stiahni `SafeCleaner.exe` z [Releases](https://github.com/peterfromslovakia/Windows-Quick-Cleaner/releases)
2. Pravym tlacidlom mysi → Spustit ako spravca
3. Zaskrtni lokácie na cistenie
4. Klikni na Clean Selected
5. Log zobrazis tlacidlom Show Log

## Licencia

MIT — pozri [LICENSE](LICENSE).
