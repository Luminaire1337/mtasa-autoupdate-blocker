#Requires -RunAsAdministrator

$ruleName = "mtasa-autoupdate-blocker"

netsh advfirewall firewall delete rule name=$ruleName | Out-Null
Write-Host "[FW] Removed firewall rule '$ruleName'"
