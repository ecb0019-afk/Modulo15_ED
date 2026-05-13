param([Parameter(ValueFromRemainingArguments=$true)] $Args)

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
if (Get-Command mvn -ErrorAction SilentlyContinue) {
    mvn @Args
    exit $LASTEXITCODE
}

$mavenDir = Join-Path $root '.maven\apache-maven'
if (-not (Test-Path (Join-Path $mavenDir 'bin\mvn.cmd'))) {
    if (-not (Test-Path (Join-Path $root '.maven'))) { New-Item -ItemType Directory -Path (Join-Path $root '.maven') | Out-Null }
    $zip = Join-Path $root '.maven\apache-maven.zip'
    Invoke-WebRequest -Uri 'https://archive.apache.org/dist/maven/maven-3/3.9.4/binaries/apache-maven-3.9.4-bin.zip' -OutFile $zip -UseBasicParsing
    Expand-Archive -Path $zip -DestinationPath (Join-Path $root '.maven') -Force
    Rename-Item -Path (Join-Path $root '.maven\apache-maven-3.9.4') -NewName 'apache-maven' -Force
}
Start-Process -FilePath (Join-Path $mavenDir 'bin\mvn.cmd') -ArgumentList $Args -NoNewWindow -Wait
exit $LASTEXITCODE
