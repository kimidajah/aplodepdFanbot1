# Kotlin Hello World Application Runner
# PowerShell Script

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Kotlin Hello World Application" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Java is installed
try {
    $javaVersion = java -version 2>&1
    Write-Host "✓ Java found:" -ForegroundColor Green
    Write-Host $javaVersion[0] -ForegroundColor Yellow
    Write-Host ""
} catch {
    Write-Host "❌ ERROR: Java is not installed or not in PATH" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Java 17 or higher from:" -ForegroundColor Yellow
    Write-Host "https://adoptium.net/" -ForegroundColor Blue
    Write-Host ""
    Write-Host "After installation, restart this script." -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

# Check if gradle-wrapper.jar exists
if (-not (Test-Path "gradle\wrapper\gradle-wrapper.jar")) {
    Write-Host "❌ ERROR: gradle-wrapper.jar not found" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please download gradle-wrapper.jar from:" -ForegroundColor Yellow
    Write-Host "https://github.com/gradle/gradle/raw/v8.5.0/gradle/wrapper/gradle-wrapper.jar" -ForegroundColor Blue
    Write-Host ""
    Write-Host "Save it to: gradle\wrapper\gradle-wrapper.jar" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "✓ gradle-wrapper.jar found" -ForegroundColor Green
Write-Host ""

Write-Host "Building and running application..." -ForegroundColor Yellow
Write-Host ""

# Run the application in background
$gradleProcess = Start-Process -FilePath ".\gradlew.bat" -ArgumentList "bootRun" -PassThru -NoNewWindow

# Wait for application to start
Write-Host "Waiting for application to start..." -ForegroundColor Yellow
Start-Sleep -Seconds 10

# Check if application is running
try {
    $response = Invoke-WebRequest -Uri "http://localhost:8080/" -TimeoutSec 5 -ErrorAction Stop
    Write-Host "✓ Application is running successfully!" -ForegroundColor Green
    Write-Host ""
    
    # Open Edge browser
    Write-Host "Opening Microsoft Edge..." -ForegroundColor Yellow
    Start-Process "msedge" -ArgumentList "http://localhost:8080/"
    
    Write-Host ""
    Write-Host "🎉 Application is running at: http://localhost:8080/" -ForegroundColor Green
    Write-Host ""
    Write-Host "Available endpoints:" -ForegroundColor Cyan
    Write-Host "• Homepage: http://localhost:8080/" -ForegroundColor White
    Write-Host "• Hello with name: http://localhost:8080/hello?name=Kotlin" -ForegroundColor White
    Write-Host "• API Hello: http://localhost:8080/api/hello" -ForegroundColor White
    Write-Host ""
    Write-Host "Press Ctrl+C to stop the application" -ForegroundColor Yellow
    
    # Keep the script running
    while ($true) {
        Start-Sleep -Seconds 1
    }
    
} catch {
    Write-Host "❌ Application failed to start or is not responding" -ForegroundColor Red
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please check:" -ForegroundColor Yellow
    Write-Host "1. Port 8080 is not used by another application" -ForegroundColor White
    Write-Host "2. All dependencies are downloaded correctly" -ForegroundColor White
    Write-Host "3. Java version is 17 or higher" -ForegroundColor White
    Write-Host ""
    
    # Stop the gradle process if it's still running
    if (-not $gradleProcess.HasExited) {
        Stop-Process -Id $gradleProcess.Id -Force
    }
    
    Read-Host "Press Enter to exit"
    exit 1
} 