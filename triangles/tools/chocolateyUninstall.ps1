$ErrorActionPreference = 'Stop'

# Uninstall via the same NSIS installer with /S (silent uninstall).
$installDir = Join-Path $env:ProgramFiles 'Cryptographic Triangles'
$uninstExe  = Get-ChildItem -Path $installDir -Filter 'uninstall.exe' -ErrorAction SilentlyContinue | Select-Object -First 1

if ($uninstExe) {
    $packageArgs = @{
        packageName    = $env:ChocolateyPackageName
        fileType       = 'EXE'
        softwareName   = 'Cryptographic Triangles*'
        silentArgs     = '/S'
        validExitCodes = @(0, 3010, 1605, 1614, 1641)
        file           = $uninstExe.FullName
    }
    Uninstall-ChocolateyPackage @packageArgs
} else {
    Write-Warning "Could not locate uninstall.exe under '$installDir'. The package may have been partially installed."
}

# Remove the desktop shortcut if it still exists.
$shortcutPath = Join-Path ([Environment]::GetFolderPath('Desktop')) 'Cryptographic Triangles.lnk'
if (Test-Path $shortcutPath) {
    Remove-Item -Path $shortcutPath -Force -ErrorAction SilentlyContinue
}

# Remove the install directory from PATH.
if (Test-Path $installDir) {
    Uninstall-ChocolateyPath -PathToInstall $installDir -PathType 'Machine'
}
