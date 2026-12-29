#Requires -Version 7.4
[CmdletBinding()]
param([Parameter(Mandatory)][string]$Version)

$ErrorActionPreference = 'Stop'
if ($Version -cnotmatch '^[0-9]+\.[0-9]+\.[0-9]+$') { throw 'Invalid plugin version.' }
if ((Get-Content -LiteralPath "$PSScriptRoot/../../RELEASE.md" -TotalCount 1) -cne "## $Version") {
    throw 'Update RELEASE.md for this plugin version.'
}
$plugin = "$PSScriptRoot/../../plugins/drift"
foreach ($path in 'plugin.json','.codex-plugin/plugin.json','.claude-plugin/plugin.json') {
    $manifest = Get-Content -LiteralPath "$plugin/$path" -Raw | ConvertFrom-Json
    if ($manifest.name -cne 'drift' -or $manifest.version -cne $Version) { throw "Check $path" }
}

$skills = @(Get-ChildItem -LiteralPath "$plugin/skills" -Directory -Force)
if ($skills.Count -ne 1 -or $skills[0].Name -cne 'the-file-explorer') { throw 'Unexpected Drift skills.' }
$skill = Get-Content -LiteralPath "$plugin/skills/the-file-explorer/SKILL.md" -Raw
if ($skill -cnotmatch '(?m)^name: the-file-explorer\r?$') { throw 'Check skill name.' }

$exe = Get-Item -LiteralPath "$plugin/bin/drift-mcp.exe"
$serverVersion = $exe.VersionInfo.ProductVersion
if ($exe.VersionInfo.ProductName -cne 'Drift MCP' -or $serverVersion -cnotmatch '^[0-9]+\.[0-9]+\.[0-9]+$') {
    throw 'Invalid Drift MCP server.'
}
if ([version]$serverVersion -lt [version]'0.6.0') {
    throw 'This plugin requires Drift MCP 0.6.0 or later for tool completion, progress and cancellation.'
}
# Only the public point for the Drift Actions signer is needed here.
$key = [Convert]::FromHexString('047E948CA6696F4A49C73B713E65D24C0EBDB1B9E6254D3EA728A73EAA0CACE90F1899362F271466B1A38C9F89B7420D09B1283B0155E19A6DA05195C3A6D33089')
$params = [Security.Cryptography.ECParameters]@{
    Curve = [Security.Cryptography.ECCurve+NamedCurves]::nistP256
    Q = [Security.Cryptography.ECPoint]@{ X = $key[1..32]; Y = $key[33..64] }
}
$hash = [Convert]::FromHexString((Get-FileHash -LiteralPath $exe.FullName).Hash)
$message = [byte[]]([Text.Encoding]::ASCII.GetBytes('Drift.Plugin.Windows.x64.v1') + 0 + $hash)
$signature = [IO.File]::ReadAllBytes("$($exe.FullName).sig")
$verifier = [Security.Cryptography.ECDsa]::Create($params)
try {
    if (!$verifier.VerifyData($message, $signature, [Security.Cryptography.HashAlgorithmName]::SHA256,
            [Security.Cryptography.DSASignatureFormat]::IeeeP1363FixedFieldConcatenation)) {
        throw 'Untrusted Drift MCP server.'
    }
} finally {
    $verifier.Dispose()
}
$serverVersion
