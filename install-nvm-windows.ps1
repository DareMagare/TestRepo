# Install Node Version Manager for Windows (nvm-windows)
# This allows you to install and switch between multiple Node.js versions

Write-Host "Installing Node Version Manager for Windows (nvm-windows)..." -ForegroundColor Green

# Check if nvm is already installed
if (Get-Command nvm -ErrorAction SilentlyContinue) {
    Write-Host "nvm-windows is already installed!" -ForegroundColor Yellow
    nvm list
}
else {
    Write-Host "Downloading nvm-windows installer..." -ForegroundColor Yellow
    
    # Define download URL for the latest nvm-windows release
    $nvmUrl = "https://github.com/coreybutler/nvm-windows/releases/download/1.1.11/nvm-setup.exe"
    $installerPath = "$env:TEMP\nvm-setup.exe"
    
    try {
        # Download the installer
        Invoke-WebRequest -Uri $nvmUrl -OutFile $installerPath -UseBasicParsing
        Write-Host "✅ Download completed!" -ForegroundColor Green
        
        Write-Host "Running nvm-windows installer..." -ForegroundColor Yellow
        Write-Host "⚠️  The installer will open a GUI. Please follow the installation wizard." -ForegroundColor Yellow
        
        # Run the installer (GUI mode)
        Start-Process $installerPath -Wait
        
        # Clean up
        Remove-Item $installerPath -Force -ErrorAction SilentlyContinue
        
        Write-Host "✅ nvm-windows installation completed!" -ForegroundColor Green
        Write-Host "⚠️  Please restart your terminal or PowerShell session to use nvm commands." -ForegroundColor Yellow
        
    }
    catch {
        Write-Host "❌ Failed to download or install nvm-windows. Error: $_" -ForegroundColor Red
        exit 1
    }
}

Write-Host "`nAfter restarting your terminal, you can use these commands:" -ForegroundColor Cyan
Write-Host "  nvm list available    # Show available Node.js versions" -ForegroundColor White
Write-Host "  nvm install latest    # Install the latest Node.js version" -ForegroundColor White
Write-Host "  nvm install lts       # Install the latest LTS version" -ForegroundColor White
Write-Host "  nvm use <version>     # Switch to a specific version" -ForegroundColor White
Write-Host "  nvm list              # Show installed versions" -ForegroundColor White

Write-Host "`nExample usage after restart:" -ForegroundColor Cyan
Write-Host "  nvm install lts" -ForegroundColor White
Write-Host "  nvm use lts" -ForegroundColor White
