$root = Split-Path $PSScriptRoot -Parent
$files = Get-ChildItem -Path (Join-Path $root 'iocs') -Recurse -Filter '*.json'
$merged = @()

foreach ($f in $files) {
    $data = Get-Content $f.FullName -Raw | ConvertFrom-Json
    foreach ($item in $data) {
        $merged += $item
    }
}

$out = Join-Path $root 'feeds' 'combined.json'
if (-not (Test-Path (Split-Path $out))) { New-Item -ItemType Directory -Path (Split-Path $out) | Out-Null }

[ordered]@{
    generated = (Get-Date -Format 'o')
    count     = $merged.Count
    iocs      = $merged
} | ConvertTo-Json -Depth 6 | Set-Content $out -Encoding UTF8

Write-Host "[+] Wrote $($merged.Count) IOCs to $out"
