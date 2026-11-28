<h1 align="center">ShpakOS</h1>
<p align="center">A clean, private and fast Windows 10 / 11 — an <a href="https://ameliorated.io">AME Wizard</a> playbook.</p>

---

## Download

### Only the Toolbox (works on any Windows 10 / 11)

1. Download **[ShpakOS-Toolbox-v1.3.zip](https://github.com/001masonik/ShpakOS/releases/latest/download/ShpakOS-Toolbox-v1.3.zip)** (or from [Releases](../../releases/latest)).
2. Unpack it anywhere (keep the `Wallpapers` folder next to the exe).
3. Run **`ShpakOS Toolbox.exe`** and allow admin rights.

> The exe is not code-signed, so SmartScreen may say *"Windows protected your PC"* — click **More info → Run anyway**.

### Full ShpakOS playbook

Grab **`ShpakOS_v1.3.apbx`** from [Releases](../../releases/latest) and open it with **AME Wizard**.

Supported: Windows 10 22H2, Windows 11 23H2 / 24H2 / 25H2 / **26H2**. AME Wizard can also inject the playbook into a Windows ISO.

> Always try it in a virtual machine first.

## What it does

| | |
|---|---|
| **Privacy** | Telemetry, diagnostics and ads off; Copilot, Recall, Click to Do and AI features in apps off |
| **Debloat** | Edge (WebView2 kept and updated), OneDrive, Teams, optional Xbox, 80+ preinstalled apps |
| **Gaming** | Graphics driver from Windows Update, network latency tweaks, full set of game runtimes |
| **Look** | Black theme, dark cursor, ShpakOS wallpaper, clean Start and taskbar, Explorer opens *This PC* |
| **Apps** | Pick software in the installer (winget): browsers, Discord, Telegram, Steam, OBS, VS Code... |
| **Toolbox** | One app on the desktop to change or undo any ShpakOS setting (UA / EN) |

## ShpakOS Toolbox

- Own title bar, follows the Windows light / dark theme (or pick one), UA / EN
- **Monitor** — live CPU, GPU, RAM, disk and network graphs, top memory users
- **Hardware** — CPU, RAM modules, GPU + VRAM, drives with SMART (temperature, wear), battery health
- **Profiles** — Gaming / Laptop / Study in one click
- **Privacy & AI, System, Gaming, Look** — switches that apply instantly
- **Windows components** — bring back Store, Xbox, Edge, OneDrive, Photos, Calculator... or remove them
- **Startup** — turn autostart entries on/off
- **Uninstall** — every installed program with search
- **Install and update** — 35 programs via winget, list of available updates with checkboxes
- **Disk and cleanup** — what uses space (drill down), quick cleanup of temp, update, shader and browser caches
- **Personalisation** — Windows accent colours, ShpakOS wallpaper gallery (7 wallpapers)
- **Context menu** — Copy path, Take ownership, PowerShell here (admin)
- Export / import all settings to a file
- **Maintenance** — repair Settings/Start, cleanup, DISM + SFC, restore point
- Checks this repository for new releases
- Single `ShpakOS Toolbox.exe` (source in `ShpakOS-source-v1.3.zip` from Releases: `src/Executables/Toolbox`, UI in `ShpakOS-Toolbox.ps1`, launcher in `src/ShpakOSToolbox.cs`)

## Build from source

Download `ShpakOS-source-v1.3.zip` from [Releases](../../releases/latest) and unpack it.

```
build.cmd          -> rebuilds ShpakOS Toolbox.exe, then ShpakOS_v1.3.apbx   (needs 7-Zip)
publish.cmd        -> pushes to GitHub and creates the release (needs git + GitHub CLI, installs them if missing)
```

`src/Executables/Runtimes/*.exe` (DirectX, VC++, .NET redistributables) are not in git because of their size;
`publish.cmd` unpacks them from the `.apbx`.

## Credits

Based on the AME Wizard playbook format by [Ameliorated](https://ameliorated.io).
