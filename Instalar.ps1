# Melody Together | Windows PowerShell 5.1 y PowerShell 7
& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'
    $repo = 'Dywrench/MelodyTogether'
    $dir = Join-Path $env:LOCALAPPDATA 'MelodyTogether'
    $exe = Join-Path $dir 'MelodyTogether.exe'
    $release = Invoke-RestMethod -Uri "https://api.github.com/repos/$repo/releases/latest" -TimeoutSec 20
    $tag = $release.tag_name
    if ($release.draft -or $release.prerelease -or $tag -notmatch '^v[0-9]+\.[0-9]+\.[0-9]+$') { throw 'Version no valida.' }
    $asset = $release.assets | Where-Object { $_.name -ceq 'MelodyTogether.exe' }
    $url = "https://github.com/$repo/releases/download/$tag/MelodyTogether.exe"
    if ($asset.browser_download_url -cne $url -or $asset.digest -notmatch '^sha256:[a-fA-F0-9]{64}$' -or $asset.size -lt 1024 -or $asset.size -gt 96MB) { throw 'No se pudo validar la descarga.' }
    $hash = $asset.digest.Substring(7)
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
    if (!(Test-Path -LiteralPath $exe) -or (Get-FileHash -LiteralPath $exe -Algorithm SHA256).Hash -ne $hash) {
        if (Get-Process -Name MelodyTogether -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $exe }) { throw 'Cierra Melody Together y vuelve a intentarlo.' }
        $tmp = Join-Path $dir ([guid]::NewGuid().ToString() + '.part')
        try {
            Write-Host "Descargando Melody Together $tag..."
            Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $tmp -TimeoutSec 120
            if ((Get-Item -LiteralPath $tmp).Length -ne $asset.size -or (Get-FileHash -LiteralPath $tmp -Algorithm SHA256).Hash -ne $hash) { throw 'Descarga incompleta o SHA-256 incorrecto.' }
            if (Test-Path -LiteralPath $exe) {
                [IO.File]::Replace($tmp, $exe, "$exe.bak")
            } else {
                [IO.File]::Move($tmp, $exe)
            }
        } finally {
            if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp }
        }
    }
    Write-Host "Melody Together $tag disponible en $exe"
    $menu = [Environment]::GetFolderPath('Programs')
    if ($menu -and (Test-Path -LiteralPath $menu)) {
        $link = Join-Path $menu 'Melody Together.lnk'
        $shortcut = (New-Object -ComObject WScript.Shell).CreateShortcut($link)
        if (!(Test-Path -LiteralPath $link) -or $shortcut.TargetPath -eq $exe) {
            $shortcut.TargetPath = $exe
            $shortcut.WorkingDirectory = $dir
            $shortcut.Save()
        }
    }
    Write-Host 'Abre Melody Together desde Inicio.'
}
