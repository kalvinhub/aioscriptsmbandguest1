# --- Section 1: SMB & Network Security Settings ---
Write-Host "Configuring SMB settings..." -ForegroundColor Cyan
Set-SmbClientConfiguration -EnableInsecureGuestLogons $true -Force
Set-SmbClientConfiguration -RequireSecuritySignature $false -Force