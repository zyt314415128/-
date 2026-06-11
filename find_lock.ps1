foreach ($p in (Get-Process python -ErrorAction SilentlyContinue)) {
    try {
        $p.Modules | ForEach-Object {
            if ($_.FileName -match 'cowcat|dyberpet|桌面宠物') {
                Write-Output "$($p.Id) $($_.FileName)"
            }
        }
    } catch {}
}
