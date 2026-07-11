$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"
$url64    = 'https://github.com/SamiAhmed7777/triangles_v5/releases/download/v6.1.7/Cryptographic-Triangles-6.1.7-win-x64-setup.exe'
$checksum64     = '23e97cf4d1f688cfa23de67285d9a8c185582d5f17b6a7eb00cabcac145e5ab3'
$checksumType64 = 'sha256'

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    fileType       = 'EXE'
    url64bit       = $url64
    softwareName   = 'Cryptographic Triangles*'
    checksum64     = $checksum64
    checksumType64 = $checksumType64
    silentArgs     = '/S'
    validExitCodes = @(0, 3010, 1641)
}

# Download and run the NSIS installer with /S (silent).
Install-ChocolateyPackage @packageArgs

# After install: ensure the install directory is on PATH (NSIS installer
# handles the registry addition, but we add it explicitly as a safety net).
$installDir = Join-Path $env:ProgramFiles 'Cryptographic Triangles'
if (Test-Path $installDir) {
    Install-ChocolateyPath -PathToInstall $installDir -PathType 'Machine'
}

# Desktop shortcut for the Qt GUI wallet.
$desktopPath = [Environment]::GetFolderPath('Desktop')
$targetExe   = Join-Path $installDir 'triangles-qt.exe'
if (Test-Path $targetExe) {
    Install-ChocolateyShortcut `
        -ShortcutFilePath "$desktopPath\Cryptographic Triangles.lnk" `
        -TargetPath $targetExe
}
