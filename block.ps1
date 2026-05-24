#Requires -RunAsAdministrator

$domain = "updatesa.multitheftauto.com"
$ruleName = "mtasa-autoupdate-blocker"

Write-Host "[DNS] Resolving $domain via DoH..."
$response = Invoke-RestMethod -Uri "https://1.1.1.1/dns-query?name=$domain&type=A" -Headers @{ Accept = "application/dns-json" }
$ip = $response.Answer[0].data

if (-not $ip) {
    Write-Error "[DNS] Failed to resolve $domain"
    exit 1
}

Write-Host "[DNS] Resolved $domain -> $ip"

netsh advfirewall firewall delete rule name=$ruleName | Out-Null

netsh advfirewall firewall add rule `
    name=$ruleName `
    dir=out `
    action=block `
    remoteip=$ip `
    remoteport=80 `
    protocol=tcp `
    enable=yes | Out-Null

Write-Host "[FW] Blocked outbound $ip`:80"
