# Install Node.js using Windows Package Manager (winget)
# This is the recommended method for Windows 11

Write-Host "Installing Node.js using winget..." -ForegroundColor Green

# Check if winget is available
if (Get-Command winget -ErrorAction SilentlyContinue) {
    Write-Host "winget found. Installing Node.js..." -ForegroundColor Yellow
    
    # Install the latest LTS version of Node.js
    winget install OpenJS.NodeJS
    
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
}
else {
    Write-Host "❌ winget not found. Please make sure you're running Windows 10 (version 1809 or later) or Windows 11." -ForegroundColor Red
    Write-Host "You can also try the Chocolatey installation script instead." -ForegroundColor Yellow
}

Write-Host "`nInstallation script completed!" -ForegroundColor Green
