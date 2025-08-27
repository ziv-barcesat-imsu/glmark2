# PowerShell script to set up Gradle wrapper for GLMark2 Android project

Write-Host "Setting up Gradle wrapper for GLMark2 Android project..." -ForegroundColor Green

# Create gradle wrapper directory if it doesn't exist
if (!(Test-Path "gradle\wrapper")) {
    New-Item -ItemType Directory -Path "gradle\wrapper" -Force
    Write-Host "Created gradle\wrapper directory" -ForegroundColor Yellow
}

# Download gradle-wrapper.jar if it doesn't exist
$wrapperJarPath = "gradle\wrapper\gradle-wrapper.jar"
if (!(Test-Path $wrapperJarPath)) {
    Write-Host "Downloading gradle-wrapper.jar..." -ForegroundColor Yellow
    $url = "https://github.com/gradle/gradle/raw/v8.2.0/gradle/wrapper/gradle-wrapper.jar"
    try {
        Invoke-WebRequest -Uri $url -OutFile $wrapperJarPath
        Write-Host "Downloaded gradle-wrapper.jar successfully" -ForegroundColor Green
    }
    catch {
        Write-Host "Failed to download gradle-wrapper.jar. Please download it manually from:" -ForegroundColor Red
        Write-Host $url -ForegroundColor Red
        Write-Host "And place it in gradle\wrapper\gradle-wrapper.jar" -ForegroundColor Red
    }
}

Write-Host "Gradle wrapper setup complete!" -ForegroundColor Green
Write-Host "You can now open this project in Android Studio or run '.\gradlew.bat build' to build the project." -ForegroundColor Cyan
