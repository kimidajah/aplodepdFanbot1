@echo off
echo ========================================
echo    Kotlin Hello World Application
echo ========================================
echo.
echo Starting application...
echo.

REM Check if Java is installed
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Java is not installed or not in PATH
    echo.
    echo Please install Java 17 or higher from:
    echo https://adoptium.net/
    echo.
    echo After installation, restart this script.
    pause
    exit /b 1
)

REM Check if gradle-wrapper.jar exists
if not exist "gradle\wrapper\gradle-wrapper.jar" (
    echo ERROR: gradle-wrapper.jar not found
    echo.
    echo Please download gradle-wrapper.jar from:
    echo https://github.com/gradle/gradle/raw/v8.5.0/gradle/wrapper/gradle-wrapper.jar
    echo.
    echo Save it to: gradle\wrapper\gradle-wrapper.jar
    pause
    exit /b 1
)

echo Java version:
java -version
echo.

echo Building and running application...
echo.

REM Run the application
call gradlew.bat bootRun

REM Wait a moment for the application to start
timeout /t 5 /nobreak >nul

REM Open Edge browser
echo Opening Microsoft Edge...
start msedge http://localhost:8080/

echo.
echo Application is running at: http://localhost:8080/
echo.
echo Available endpoints:
echo - Homepage: http://localhost:8080/
echo - Hello with name: http://localhost:8080/hello?name=Kotlin
echo - API Hello: http://localhost:8080/api/hello
echo.
echo Press Ctrl+C to stop the application
pause 