# --- Section 2: Printer RPC Settings (Fixing 0x0000011b error) ---
Write-Host "Configuring Print Registry settings..." -ForegroundColor Cyan
# Check if key exists, if not, create it (prevents errors on some systems)
if (!(Test-Path "HKLM:\System\CurrentControlSet\Control\Print")) {
    New-Item -Path "HKLM:\System\CurrentControlSet\Control\Print" -Force | Out-Null
}
Set-ItemProperty -Path "HKLM:\System\CurrentControlSet\Control\Print" -Name "RpcAuthnLevelPrivacyEnabled" -Value 0 -Type DWord -Force
Restart-Service spooler