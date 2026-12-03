param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]] $MavenArgs
)

$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$version = "3.9.11"
$baseDir = Join-Path $env:USERPROFILE ".m2\wrapper\dists\apache-maven-$version"
$mavenHome = Join-Path $baseDir "apache-maven-$version"
$mavenExe = Join-Path $mavenHome "bin\mvn.cmd"
$zipPath = Join-Path $baseDir "apache-maven-$version-bin.zip"
$downloadUrl = "https://archive.apache.org/dist/maven/maven-3/$version/binaries/apache-maven-$version-bin.zip"

if (-not (Test-Path $mavenExe)) {
    New-Item -ItemType Directory -Force -Path $baseDir | Out-Null
    Write-Host "Downloading Apache Maven $version (first run only)..."
    Invoke-WebRequest -Uri $downloadUrl -OutFile $zipPath
    Expand-Archive -Path $zipPath -DestinationPath $baseDir -Force
    Remove-Item $zipPath -Force
}

& $mavenExe @MavenArgs
exit $LASTEXITCODE
