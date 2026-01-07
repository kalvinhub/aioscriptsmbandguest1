# 1. Prepare the secure password
$Password = ConvertTo-SecureString "8090" -AsPlainText -Force

# 2. Create the user with "Password Never Expires" set to ON
New-LocalUser -Name "guest1" -Password $Password -Description "Local user created via script" -PasswordNeverExpires

# 3. Add the user to the Administrators group
Add-LocalGroupMember -Group "Administrators" -Member "guest1"

# 4. Verify the result using net user
Write-Host "User created successfully! Verifying details below..." -ForegroundColor Green
net user guest1