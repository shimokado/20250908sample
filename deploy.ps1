param(
  [string]$resourceGroup = "shimokado-private",
  [string]$appName = "20250908sample",
  [string]$zipName = "app.zip",
  [switch]$setLinuxFxVersion
)

# Create zip excluding node_modules and .git
Write-Host "Creating zip package $zipName ..."
if (Test-Path $zipName) { Remove-Item $zipName -Force }
Add-Type -AssemblyName System.IO.Compression.FileSystem
function Add-FilesToZip($zipPath, $sourcePath) {
    [System.IO.Compression.ZipFile]::CreateFromDirectory($sourcePath, $zipPath)
}

# Create a temp folder without node_modules
$temp = Join-Path $env:TEMP ([System.IO.Path]::GetRandomFileName())
New-Item -ItemType Directory -Path $temp | Out-Null
Write-Host "Copying files..."
robocopy . $temp /E /XD node_modules .git .vscode | Out-Null
# Remove robocopy return code bits
if (Test-Path $zipName) { Remove-Item $zipName -Force }
Write-Host "Zipping..."
[System.IO.Compression.ZipFile]::CreateFromDirectory($temp, $zipName)

# Clean up temp
Remove-Item -Recurse -Force $temp

# Ensure az is logged in
Write-Host "Checking Azure CLI login..."
try {
  az account show > $null 2>&1
} catch {
  Write-Host "Not logged in. Opening az login..."
  az login
}

if ($setLinuxFxVersion) {
  Write-Host "Setting LinuxFxVersion to NODE|22-lts"
  az webapp config set --resource-group $resourceGroup --name $appName --linux-fx-version "NODE|22-lts"
}

Write-Host "Uploading zip to Web App..."
$fullZip = Join-Path (Get-Location) $zipName
az webapp deploy --resource-group $resourceGroup --name $appName --src-path $fullZip

Write-Host "Setting WEBSITE_RUN_FROM_PACKAGE=1"
az webapp config appsettings set --resource-group $resourceGroup --name $appName --settings "WEBSITE_RUN_FROM_PACKAGE=1"

Write-Host "Restarting Web App"
az webapp restart --resource-group $resourceGroup --name $appName

Write-Host "Deployment finished. Visit: https://$appName.azurewebsites.net/"
