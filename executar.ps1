# Sobe a API da Baozi Store no Windows sem precisar instalar nada.
# Baixa (uma unica vez) um JDK 17 portatil, se necessario, e o Maven para a pasta .tools
$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Set-Location $PSScriptRoot
$tools = Join-Path $PSScriptRoot ".tools"
New-Item -ItemType Directory -Force -Path $tools | Out-Null

function Get-JavaMajor {
    try {
        $v = (& java -version 2>&1 | Out-String)
        if ($v -match 'version "(\d+)') { return [int]$Matches[1] }
    } catch { }
    return 0
}

$jdkDir = Get-ChildItem $tools -Directory -Filter "jdk-*" -ErrorAction SilentlyContinue | Select-Object -First 1
if ($jdkDir) {
    $env:JAVA_HOME = $jdkDir.FullName
    $env:Path = "$($jdkDir.FullName)\bin;$env:Path"
} elseif ((Get-JavaMajor) -lt 17) {
    Write-Host "Baixando JDK 17 portatil (so na primeira vez)..."
    $zip = Join-Path $tools "jdk.zip"
    Invoke-WebRequest "https://api.adoptium.net/v3/binary/latest/17/ga/windows/x64/jdk/hotspot/normal/eclipse" -OutFile $zip
    Expand-Archive $zip -DestinationPath $tools -Force
    Remove-Item $zip
    $jdkDir = Get-ChildItem $tools -Directory -Filter "jdk-*" | Select-Object -First 1
    $env:JAVA_HOME = $jdkDir.FullName
    $env:Path = "$($jdkDir.FullName)\bin;$env:Path"
}

$mvnDir = Join-Path $tools "apache-maven-3.9.9"
if (-not (Test-Path $mvnDir)) {
    Write-Host "Baixando Maven (so na primeira vez)..."
    $zip = Join-Path $tools "maven.zip"
    Invoke-WebRequest "https://archive.apache.org/dist/maven/maven-3/3.9.9/binaries/apache-maven-3.9.9-bin.zip" -OutFile $zip
    Expand-Archive $zip -DestinationPath $tools -Force
    Remove-Item $zip
}

$ErrorActionPreference = "Continue"
Write-Host "Java: $env:JAVA_HOME"
Write-Host "Iniciando a API em http://localhost:8080 ..."
& "$mvnDir\bin\mvn.cmd" spring-boot:run
