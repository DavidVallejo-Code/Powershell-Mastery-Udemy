function try-password{
    param([string]$u,[string]$p)
    $users = @(
        [PSCustomObject]@{ Username = "admin"; Password = "Pass123" }
        [PSCustomObject]@{ Username = "john";  Password = "Welcome1" }
    )


    $match = $users |
        Where-Object { $_.Username -eq $u -and $_.Password -eq $p }

    if ($match) {
        #Write-Host "Login successful!"
        return $true
    } else {
        #Write-Host "Invalid credentials"
        return $false
    }
}