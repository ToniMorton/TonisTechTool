$ErrorActionPreference = 'Stop'

# Configuration
$AppUrl       = 'https://github.com/ToniMorton/TonisTechTool/releases/download/Release/TonisTechTool.exe'
$ExpectedHash = 'c727263b5d9a3da86965f34506208c78cd8a5d9760412164acaa14b37b7e78b9'
$DestPath     = Join-Path $env:TEMP 'TonisTechTool.exe'

try {
    # Enforce TLS 1.2 for GitHub compatibility on older Windows builds
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

    # Download binary without UI progress overhead
    $ProgressPreference = 'SilentlyContinue'
    Invoke-WebRequest -Uri $AppUrl -OutFile $DestPath -UseBasicParsing

    # Validate SHA-256 checksum
    $ActualHash = (Get-FileHash -Path $DestPath -Algorithm SHA256).Hash
    if ($ActualHash -ne $ExpectedHash.ToUpper().Trim()) {
        Remove-Item -Path $DestPath -Force
        throw "SHA-256 verification failed. Expected: $ExpectedHash | Actual: $ActualHash"
    }

    # Launch executable
    Start-Process -FilePath $DestPath
}
catch {
    Write-Host "Deployment Error: $_" -ForegroundColor Red
    pause
}