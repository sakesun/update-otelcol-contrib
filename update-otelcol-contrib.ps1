$apiUrl = "https://api.github.com/repos/open-telemetry/opentelemetry-collector-releases/releases/latest"
$response = Invoke-RestMethod -Uri $apiUrl -Method Get
$targetAsset = ($response.assets | Where-Object { $_.name -match "otelcol-contrib_.*_windows_amd64\.tar\.gz$" })
$downloadUrl = $targetAsset.browser_download_url
$tempFileName = New-TemporaryFile
try {
    Write-Host "Download from: $downloadUrl"
    Write-Host "Download to: $tempFileName"
    Invoke-WebRequest -Uri $downloadUrl -OutFile $tempFileName -UseBasicParsing
    if (-Not (Test-Path -Path "$PSScriptRoot\bin")) {
        mkdir "$PSScriptRoot\bin"
    }
    tar xvfz $tempFileName -C "$PSScriptRoot\bin"
}
finally {
    Write-Host "Remove: $tempFileName"
    rm $tempFileName
}
