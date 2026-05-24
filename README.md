# MTA:SA Autoupdate Blocker

PowerShell scripts that block MTA:SA's auto-update mechanism by adding a Windows Firewall rule that prevents the game from reaching its update server.

## Why

MTA:SA forces automatic updates with no opt-out option. Version **1.6.0-9.23779** is stable — newer versions introduced bugs. These scripts let you lock the game at your current version by cutting off the update server at the network level.

The update server (`updatesa.multitheftauto.com`) resolves to a single IP. Blocking outbound TCP port 80 to that IP prevents both the version check and any update downloads, while leaving all other game traffic unaffected.

> **Disclaimer:** Using these scripts may violate MTA:SA's Terms of Service. Use at your own risk.

## Scripts

| Script | What it does |
|--------|-------------|
| `block.ps1` | Resolves the update server IP via DNS-over-HTTPS, then adds a Windows Firewall outbound block rule |
| `unblock.ps1` | Removes the firewall rule, restoring normal update server access |

## Requirements

- Windows 10 or newer
- PowerShell 5.1 or newer
- Administrator privileges (both scripts enforce this)

## Usage

**1. Download the scripts**

Click **Code → Download ZIP** at the top of this page, extract it somewhere, then continue below.

**2. Open PowerShell as Administrator in the script folder**

Search for **PowerShell** in the Start menu, right-click it, and choose **Run as administrator**. Then navigate to the extracted folder:

```powershell
cd "C:\path\to\extracted\folder"
```

**3. Run the block script**

```powershell
powershell -ExecutionPolicy Bypass -File .\block.ps1
```

The firewall rule persists across reboots — you don't need to run this again.

**If MTA:SA starts auto-updating again** (update server IP changed), just rerun the script — it removes the old rule automatically.

**To permanently re-enable updates** (e.g. you want to upgrade):

```powershell
powershell -ExecutionPolicy Bypass -File .\unblock.ps1
```

## Manually upgrading MTA:SA

If you ever want to upgrade to a newer version manually, the MTA:SA installer works fine with the block rule still enabled — no need to unblock first. The installer may show an extra firewall warning screen during installation; you can safely ignore it.

![Firewall warning screen during MTA:SA installation](images/installer.jpg)

## Notes

- The firewall rule is named `mtasa-autoupdate-blocker` — visible in Windows Defender Firewall under Outbound Rules
- DNS resolution uses Cloudflare's DNS-over-HTTPS (`1.1.1.1`) to avoid local hosts file interference
