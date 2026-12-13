param([string]$EdaPath)
$ErrorActionPreference = 'Stop'
if (-not $EdaPath) {
    $EdaPath = Get-Process -Name lceda-pro,easyeda-pro -ErrorAction SilentlyContinue |
        Select-Object -ExpandProperty Path -ErrorAction SilentlyContinue |
        Where-Object { $_ } | Select-Object -First 1
}
if (-not $EdaPath) {
    $EdaPath = (Get-Command lceda-pro,easyeda-pro -CommandType Application -ErrorAction SilentlyContinue |
        Select-Object -First 1).Source
}
if (-not $EdaPath -or !(Test-Path -LiteralPath $EdaPath -PathType Leaf)) {
    throw '未找到专业版程序，请启动客户端或用 -EdaPath 指定路径。'
}
$raw = & $EdaPath doctor | Out-String
$code = $LASTEXITCODE
if ([string]::IsNullOrWhiteSpace($raw)) { throw 'doctor 无输出，请确认程序路径和 CLI 支持情况。' }
try { $r = $raw | ConvertFrom-Json } catch { throw 'doctor 未返回有效 JSON。' }
if ($code -ne 0 -or !$true.Equals($r.ok)) { throw "doctor 失败 (exit $code) $($r.error.message)" }
if (!$true.Equals($r.value.connected)) { throw '未确认连接，请打开专业版客户端后重试。' }
if (!$true.Equals($r.value.versionMatch)) { throw '未确认版本匹配，请使用当前客户端自带的 CLI。' }
if ($false.Equals($r.value.resultChannel)) { throw '结果通道不可用，请检查客户端状态。' }
'CLI 已连接嘉立创 EDA / EasyEDA 专业版，版本匹配。'
