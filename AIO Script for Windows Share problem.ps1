# --- Section 1: SMB & Network Security Settings ---
Write-Host "Configuring SMB settings..." -ForegroundColor Cyan
Set-SmbClientConfiguration -EnableInsecureGuestLogons $true -Force
Set-SmbClientConfiguration -RequireSecuritySignature $false -Force

# --- Section 2: Printer RPC Settings (Fixing 0x0000011b error) ---
Write-Host "Configuring Print Registry settings..." -ForegroundColor Cyan
# Check if key exists, if not, create it (prevents errors on some systems)
if (!(Test-Path "HKLM:\System\CurrentControlSet\Control\Print")) {
    New-Item -Path "HKLM:\System\CurrentControlSet\Control\Print" -Force | Out-Null
}
Set-ItemProperty -Path "HKLM:\System\CurrentControlSet\Control\Print" -Name "RpcAuthnLevelPrivacyEnabled" -Value 0 -Type DWord -Force
Restart-Service spooler

# --- Section 3: User Creation ---
Write-Host "Creating User 'guest1'..." -ForegroundColor Cyan

# 1. Prepare the secure password
$Password = ConvertTo-SecureString "8090" -AsPlainText -Force

# 2. Check if user exists to avoid red errors
$UserExists = Get-LocalUser -Name "guest1" -ErrorAction SilentlyContinue

if ($UserExists) {
    Write-Host "User 'guest1' already exists. Updating settings..." -ForegroundColor Yellow
    Set-LocalUser -Name "guest1" -Password $Password -Description "Local user created via script" -PasswordNeverExpires $true
} else {
    # Create new user if they don't exist
    New-LocalUser -Name "guest1" -Password $Password -Description "Local user created via script" -PasswordNeverExpires
}

# 3. Add the user to the Administrators group
Add-LocalGroupMember -Group "Administrators" -Member "guest1" -ErrorAction SilentlyContinue

# --- Section 4: Verification ---
Write-Host "--------------------------------------------" -ForegroundColor Green
Write-Host "Script Complete! Verifying details below:" -ForegroundColor Green
Write-Host "--------------------------------------------" -ForegroundColor Green
net user guest1