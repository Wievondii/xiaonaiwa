param([switch]$UpdateChecksum)

$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$codex = Join-Path $repo 'codex'
$sprite = Join-Path $codex 'xiaonaiwa/spritesheet.png'
$checksum = Join-Path $codex 'spritesheet.sha256'
$current = (Get-FileHash -LiteralPath $sprite).Hash.ToLowerInvariant()

$stream = [System.IO.File]::OpenRead($sprite)
try {
    $reader = New-Object System.IO.BinaryReader($stream)
    $signature = [BitConverter]::ToString($reader.ReadBytes(8))
    $stream.Position = 12
    $header = [Text.Encoding]::ASCII.GetString($reader.ReadBytes(4))
    $width = $reader.ReadBytes(4)
    $height = $reader.ReadBytes(4)
    [Array]::Reverse($width)
    [Array]::Reverse($height)
    if ($signature -ne '89-50-4E-47-0D-0A-1A-0A' -or $header -ne 'IHDR' -or
        [BitConverter]::ToUInt32($width, 0) -ne 1536 -or [BitConverter]::ToUInt32($height, 0) -ne 2288) {
        throw '图片必须是 1536 × 2288 的 Codex v2 PNG 图集。'
    }
} finally {
    $stream.Dispose()
}

if ($UpdateChecksum) { Set-Content -LiteralPath $checksum -Encoding ascii -Value $current }
if ((Get-Content -LiteralPath $checksum -Raw).Trim() -ne $current) {
    throw '图集与校验清单不一致。确认图集后，传入 -UpdateChecksum 重新生成清单。'
}

$dist = Join-Path $repo 'dist'
New-Item -ItemType Directory -Force -Path $dist | Out-Null
$zip = Join-Path $dist 'xiaonaiwa-codex-windows.zip'
$items = @('xiaonaiwa', 'Install.cmd', 'Install.ps1', 'spritesheet.sha256')
$paths = $items | ForEach-Object { Join-Path $codex $_ }
Compress-Archive -LiteralPath $paths -DestinationPath $zip -Force
Write-Output $zip
