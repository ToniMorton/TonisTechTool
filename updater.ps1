$ErrorActionPreference = 'Stop'

# Configuration
$AppUrl       = 'https://github.com/ToniMorton/TonisTechTool/releases/download/Release/TonisTechTool.exe'
$ExpectedHash = 'c727263b5d9a3da86965f34506208c78cd8a5d9760412164acaa14b37b7e78b9'
$DestDir      = Join-Path $env:LOCALAPPDATA 'TonisTechTool\Binaries'
$DestPath     = Join-Path $DestDir 'TonisTechTool.exe'

$VcUrl        = 'https://aka.ms/vc14/vc_redist.x64.exe'
$VcDllPath    = Join-Path $env:SystemRoot 'System32\msvcp140.dll'
$VcInstaller  = Join-Path $env:TEMP 'vc_redist.x64.exe'

try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $ProgressPreference = 'SilentlyContinue'

    # 1. Check for VC++ 2015-2022 x64 Runtime (msvcp140.dll)
    if (-not (Test-Path -Path $VcDllPath)) {
        Write-Host 'Visual C++ Redistributable missing. Downloading and installing...' -ForegroundColor Yellow
        Invoke-WebRequest -Uri $VcUrl -OutFile $VcInstaller -UseBasicParsing
        
        $proc = Start-Process -FilePath $VcInstaller -ArgumentList '/install', '/quiet', '/norestart' -Wait -PassThru
        Remove-Item -Path $VcInstaller -Force -ErrorAction SilentlyContinue

        # Exit code 0 = success, 3010 = success (reboot requested)
        if ($proc.ExitCode -notin 0, 3010) {
            throw "VC++ Redistributable installation failed with exit code $($proc.ExitCode)."
        }
    }

    # 2. Create target directory if it does not exist
    if (-not (Test-Path -Path $DestDir)) {
        New-Item -ItemType Directory -Path $DestDir -Force | Out-Null
    }

    # 3. Download binary
    Invoke-WebRequest -Uri $AppUrl -OutFile $DestPath -UseBasicParsing

    # 4. Validate SHA-256 checksum
    $ActualHash = (Get-FileHash -Path $DestPath -Algorithm SHA256).Hash
    if ($ActualHash -ne $ExpectedHash.ToUpper().Trim()) {
        Remove-Item -Path $DestPath -Force
        throw "SHA-256 verification failed. Expected: $ExpectedHash | Actual: $ActualHash"
    }

    # 5. Launch executable
    Start-Process -FilePath $DestPath
}
catch {
    Write-Host "Deployment Error: $_" -ForegroundColor Red
    pause
}
