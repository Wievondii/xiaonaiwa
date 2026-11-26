$ErrorActionPreference = 'Stop'

$root = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $env:USERPROFILE '.codex' }
$pets = Join-Path $root 'pets'
$source = Join-Path $PSScriptRoot 'xiaonaiwa'
$target = Join-Path $pets 'xiaonaiwa'
$assets = @('pet.json', 'spritesheet.png')

foreach ($name in $assets) {
    if (-not (Test-Path -LiteralPath (Join-Path $source $name) -PathType Leaf)) {
        throw "安装包缺少 $name。请先解压整个安装包。"
    }
}

$expected = (Get-Content -LiteralPath (Join-Path $PSScriptRoot 'spritesheet.sha256') -Raw).Trim()
$actual = (Get-FileHash -LiteralPath (Join-Path $source 'spritesheet.png')).Hash
if ($expected -ne $actual) { throw '图集校验失败，请重新下载安装包。' }

if (Test-Path -LiteralPath $target) {
    foreach ($name in $assets) {
        $new = Join-Path $source $name
        $old = Join-Path $target $name
        if (-not (Test-Path -LiteralPath $old -PathType Leaf) -or
            (Get-FileHash -LiteralPath $old).Hash -ne (Get-FileHash -LiteralPath $new).Hash) {
            throw "此电脑已经有另一份小奶娃：$target。请先备份并移走该文件夹，再重新安装。"
        }
    }
    Write-Output "小奶娃已安装：$target"
    return
}

New-Item -ItemType Directory -Path $pets -Force | Out-Null
$stage = Join-Path $pets ('.xiaonaiwa-' + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $stage | Out-Null
try {
    foreach ($name in $assets) {
        Copy-Item -LiteralPath (Join-Path $source $name) -Destination $stage
    }
    [System.IO.Directory]::Move($stage, $target)
} finally {
    foreach ($name in $assets) {
        $staged = Join-Path $stage $name
        if (Test-Path -LiteralPath $staged) { Remove-Item -LiteralPath $staged }
    }
    if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage }
}

Write-Output "小奶娃已安装：$target。请到 Codex 的外观设置中选择它。"
