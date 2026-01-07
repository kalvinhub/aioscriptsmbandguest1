$credentials = @(
    @{Target="tp1"; Username="guest"; Password=""}
    @{Target="tp2"; Username="guest"; Password=""}
    @{Target="tp3"; Username="guest"; Password=""}
    @{Target="desktop-hvo2dlp"; Username="guest"; Password=""}
)

foreach ($cred in $credentials) {
    cmdkey /add:$($cred.Target) /user:$($cred.Username) /pass:$($cred.Password)
}