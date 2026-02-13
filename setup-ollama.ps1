# Ollama Setup Script for Windows
# Run this script to check Ollama status and get setup instructions

Write-Host "`n=== AgroVision - Ollama AI Setup ===" -ForegroundColor Cyan
Write-Host ""

# Check if Ollama is installed
Write-Host "Checking Ollama installation..." -ForegroundColor Yellow
$ollamaInstalled = Get-Command ollama -ErrorAction SilentlyContinue

if ($ollamaInstalled) {
    Write-Host "✓ Ollama is installed!" -ForegroundColor Green
    
    # Check if Ollama service is running
    Write-Host "`nChecking if Ollama service is running..." -ForegroundColor Yellow
    try {
        $response = Invoke-WebRequest -Uri "http://localhost:11434/api/tags" -UseBasicParsing -TimeoutSec 2 -ErrorAction Stop
        Write-Host "✓ Ollama service is running!" -ForegroundColor Green
        
        # Check if llama3.2:3b model is available
        $models = $response.Content | ConvertFrom-Json
        $hasModel = $models.models | Where-Object { $_.name -like "*llama3.2:3b*" }
        
        if ($hasModel) {
            Write-Host "✓ llama3.2:3b model is installed!" -ForegroundColor Green
            Write-Host "`n=== Setup Complete! ===" -ForegroundColor Green
            Write-Host "Your Market Trends feature is ready to use AI-enhanced recommendations!" -ForegroundColor Green
            Write-Host "`nNext step: Restart your backend server (npm run server)" -ForegroundColor Cyan
        } else {
            Write-Host "✗ llama3.2:3b model not found" -ForegroundColor Red
            Write-Host "`nTo install the model, run:" -ForegroundColor Yellow
            Write-Host "  ollama pull llama3.2:3b" -ForegroundColor White
        }
    } catch {
        Write-Host "✗ Ollama service is not running" -ForegroundColor Red
        Write-Host "`nTo start Ollama, run:" -ForegroundColor Yellow
        Write-Host "  ollama serve" -ForegroundColor White
        Write-Host "`nOr Ollama should start automatically on system startup." -ForegroundColor Gray
    }
} else {
    Write-Host "✗ Ollama is not installed" -ForegroundColor Red
    Write-Host "`n=== Installation Instructions ===" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "1. Download Ollama from: https://ollama.com/download" -ForegroundColor White
    Write-Host "2. Run the installer" -ForegroundColor White
    Write-Host "3. After installation, run: ollama pull llama3.2:3b" -ForegroundColor White
    Write-Host "4. Restart your backend server: npm run server" -ForegroundColor White
    Write-Host ""
    Write-Host "Opening download page in browser..." -ForegroundColor Yellow
    Start-Process "https://ollama.com/download"
}

Write-Host "`n=== Current Status ===" -ForegroundColor Cyan
Write-Host "Market Trends: Working with statistical analysis" -ForegroundColor Green
Write-Host "AI Enhancement: " -NoNewline
if ($ollamaInstalled) {
    Write-Host "Available (Ollama installed)" -ForegroundColor Green
} else {
    Write-Host "Pending (Install Ollama to enable)" -ForegroundColor Yellow
}

Write-Host "`nPress any key to exit..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
