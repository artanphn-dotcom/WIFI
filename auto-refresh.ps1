# auto-refresh.ps1
$scriptPath = "C:\Users\ArtanV\Desktop\DESKTOP\wifi-lab\get-wifi-data.ps1"

Write-Host "Starting auto-refresh of Wi-Fi data every 30 seconds..."
while ($true) {
    try {
        & $scriptPath
        Start-Sleep -Seconds 30
    } catch {
        Write-Host "Error refreshing Wi-Fi data: $_"
    }
}
