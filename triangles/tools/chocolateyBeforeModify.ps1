$ErrorActionPreference = 'Stop'

# Runs before upgrade or uninstall. Stop any running daemon so the installer
# can replace the binaries without file-lock errors on Windows.
$processNames = @('trianglesd', 'triangles-qt')

foreach ($name in $processNames) {
    Get-Process -Name $name -ErrorAction SilentlyContinue | ForEach-Object {
        Write-Host "Stopping process: $($_.ProcessName) (PID $($_.Id))"
        try {
            $_.CloseMainWindow() | Out-Null
            if (-not $_.WaitForExit(5000)) {
                $_.Kill()
                $_.WaitForExit(5000) | Out-Null
            }
        } catch {
            Write-Warning "Could not stop $($_.ProcessName) (PID $($_.Id)): $_"
        }
    }
}
