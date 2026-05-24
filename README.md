# MTA:SA Autoupdate Blocker

PowerShell scripts that block MTA:SA's auto-update mechanism by adding a Windows Firewall rule that prevents the game from reaching its update server.

## Why

MTA:SA forces automatic updates with no opt-out option. Version **1.6.0-9.23779** is stable — newer versions introduced bugs. These scripts let you lock the game at your current version by cutting off the update server at the network level.

The update server (`updatesa.multitheftauto.com`) resolves to a single IP. Blocking outbound TCP port 80 to that IP prevents both the version check and any update downloads, while leaving all other game traffic unaffected.

## Scripts

| Script | What it does |
|--------|-------------|
| `block.ps1` | Resolves the update server IP via DNS-over-HTTPS, then adds a Windows Firewall outbound block rule |
| `unblock.ps1` | Removes the firewall rule, restoring normal update server access |

## Requirements

- Windows 11 (untested on Windows 10)
- PowerShell 5.1 or newer
- Administrator privileges (both scripts enforce this)

## Usage

**One-time setup** (run PowerShell as Administrator):

```powershell
.\block.ps1
```

The firewall rule persists across reboots — you don't need to run this again.

**If MTA:SA starts auto-updating again** (team changed the update server IP), refresh the rule:

```powershell
.\unblock.ps1
.\block.ps1
```

**To permanently re-enable updates** (e.g. you want to upgrade):

```powershell
.\unblock.ps1
```

## Notes

- `block.ps1` is safe to re-run — it removes any existing rule before adding a fresh one
- The rule name is `mtasa-autoupdate-blocker` — visible in Windows Defender Firewall under Outbound Rules
- DNS resolution uses Cloudflare's DNS-over-HTTPS (`1.1.1.1`) to get the real IP regardless of any local hosts file modifications
