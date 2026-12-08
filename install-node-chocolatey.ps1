# Install Node.js using Chocolatey package manager
# This script will install Chocolatey first if it's not already installed

Write-Host "Installing Node.js using Chocolatey..." -ForegroundColor Green

# Check if Chocolatey is installed
if (Get-Command choco -ErrorAction SilentlyContinue) {
    Write-Host "Chocolatey found. Installing Node.js..." -ForegroundColor Yellow
}
else {
    Write-Host "Chocolatey not found. Installing Chocolatey first..." -ForegroundColor Yellow
    
    # Check execution policy
    $executionPolicy = Get-ExecutionPolicy
    if ($executionPolicy -eq 'Restricted') {
        Write-Host "Setting execution policy to allow script execution..." -ForegroundColor Yellow
        Set-ExecutionPolicy Bypass -Scope Process -Force
    }
    
    # Install Chocolatey
    try {
        [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
        iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
        Write-Host "✅ Chocolatey installed successfully!" -ForegroundColor Green
    }
    catch {
        Write-Host "❌ Failed to install Chocolatey. Error: $_" -ForegroundColor Red
        exit 1
    }
}

# Refresh environment variables to ensure choco is available
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

# Install Node.js using Chocolatey
Write-Host "Installing Node.js..." -ForegroundColor Yellow
try {
    choco install nodejs -y
    Write-Host "✅ Node.js installation completed!" -ForegroundColor Green
}
catch {
    Write-Host "❌ Failed to install Node.js. Error: $_" -ForegroundColor Red
    exit 1
}

# Verify installation
Write-Host "`nVerifying installation..." -ForegroundColor Yellow
Start-Sleep -Seconds 3

# Refresh environment variables again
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
