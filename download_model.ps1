<#
This PowerShell script downloads the Whisper Large V3 Turbo model.
#>

$downloadUrl = "https://example.com/path/to/whisper-large-v3-turbo.zip"
$destinationPath = "C:\Models\whisper-large-v3-turbo.zip"

try {
    Invoke-WebRequest -Uri $downloadUrl -OutFile $destinationPath
    Write-Host "Download complete! Model saved to: $destinationPath"
} catch {
    Write-Host "An error occurred while downloading the model: $_"
}