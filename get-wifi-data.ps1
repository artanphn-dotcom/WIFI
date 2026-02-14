# get-wifi-data.ps1
$wifiList = @()

$profiles = netsh wlan show profiles |
    Select-String "All User Profile" |
    ForEach-Object { ($_ -split ":")[1].Trim() }

foreach ($profile in $profiles) {

    $profileInfo = netsh wlan show profile name="$profile" key=clear

    $passwordLine = $profileInfo | Select-String "Key Content"
    $authLine     = $profileInfo | Select-String "Authentication"
    $cipherLine   = $profileInfo | Select-String "Cipher"

    $password = if ($passwordLine) { ($passwordLine -split ":")[1].Trim() } else { "Open / No password" }
    $auth     = if ($authLine) { ($authLine -split ":")[1].Trim() } else { "Unknown" }
    $cipher   = if ($cipherLine) { ($cipherLine -split ":")[1].Trim() } else { "Unknown" }

    $wifiList += [PSCustomObject]@{
        SSID           = $profile
        Password       = $password
        Authentication = $auth
        Cipher         = $cipher
    }
}

# Export JSON to file
$wifiList | ConvertTo-Json -Depth 3 | Set-Content -Encoding UTF8 "wifi-data.json"
Write-Host "Wi-Fi data exported to wifi-data.json"
