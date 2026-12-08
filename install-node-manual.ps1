# Download and install Node.js manually from the official website
# This script downloads the Windows installer and runs it

Write-Host "Downloading and installing Node.js from official website..." -ForegroundColor Green

# Define download URL for the latest LTS version
$nodeUrl = "https://nodejs.org/dist/v20.11.0/node-v20.11.0-x64.msi"
$installerPath = "$env:TEMP\nodejs-installer.msi"

Write-Host "Downloading Node.js installer..." -ForegroundColor Yellow
try {
    # Download the installer
    Invoke-WebRequest -Uri $nodeUrl -OutFile $installerPath -UseBasicParsing
    Write-Host "✅ Download completed!" -ForegroundColor Green
}
catch {
    Write-Host "❌ Failed to download Node.js installer. Error: $_" -ForegroundColor Red
    exit 1
}

Write-Host "Running Node.js installer..." -ForegroundColor Yellow
try {
    # Run the installer silently
    Start-Process msiexec.exe -Wait -ArgumentList "/i `"$installerPath`" /quiet /norestart"
    Write-Host "✅ Installation completed!" -ForegroundColor Green
}
catch {
    Write-Host "❌ Failed to run installer. Error: $_" -ForegroundColor Red
    exit 1
}

# Clean up the installer file
Remove-Item $installerPath -Force -ErrorAction SilentlyContinue

# Verify installation
Write-Host "`nVerifying installation..." -ForegroundColor Yellow
Start-Sleep -Seconds 3

# Refresh environment variables
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

try {
    $nodeVersion = node --version
    $npmVersion = npm --version
    Write-Host "✅ Node.js installed successfully!" -ForegroundColor Green
    Write-Host "Node.js version: $nodeVersion" -ForegroundColor Cyan
    Write-Host "npm version: $npmVersion" -ForegroundColor Cyan
}
catch {
    Write-Host "⚠️  Installation completed but verification failed. You may need to restart your terminal." -ForegroundColor Yellow
    Write-Host "Try running 'node --version' in a new terminal window." -ForegroundColor Yellow
}

Write-Host "`nInstallation script completed!" -ForegroundColor Green
Write-Host "You can now create and test web applications using Node.js!" -ForegroundColor Cyan
