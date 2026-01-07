$credentials = @(
    @{Target="desktop-tbnlnch"; Username="guest"; Password=""}
)

foreach ($cred in $credentials) {
    cmdkey /add:$($cred.Target) /user:$($cred.Username) /pass:$($cred.Password)
}