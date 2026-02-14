Add-Type -AssemblyName System.Net.HttpListener

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:8080/")
$listener.Start()

Write-Host "Server running at http://localhost:8080"
Write-Host "Press CTRL+C to stop."

while ($listener.IsListening) {

    $context = $listener.GetContext()
    $request = $context.Request
    $response = $context.Response

    if ($request.Url.AbsolutePath -eq "/wifi") {

        $wifiData = & ".\get-wifi-data.ps1"
        $buffer = [System.Text.Encoding]::UTF8.GetBytes($wifiData)

        $response.ContentType = "application/json"
        $response.ContentLength64 = $buffer.Length
        $response.OutputStream.Write($buffer, 0, $buffer.Length)
    }
    else {
        $html = Get-Content ".\index.html" -Raw
        $buffer = [System.Text.Encoding]::UTF8.GetBytes($html)

        $response.ContentType = "text/html"
        $response.ContentLength64 = $buffer.Length
        $response.OutputStream.Write($buffer, 0, $buffer.Length)
    }

    $response.OutputStream.Close()
}
