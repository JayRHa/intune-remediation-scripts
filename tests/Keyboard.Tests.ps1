$ErrorActionPreference = 'Stop'
# Registry cmdlets are replaced locally. No device configuration is read or written.
function Get-ItemPropertyValue($LiteralPath,$Name,$ErrorAction) {
    return $mock.value
}
function Set-ItemProperty($LiteralPath,$Name,$Value,$ErrorAction) {
    $mock.value = $Value
}
$mock = @{ value = $null }
$dir = Join-Path $PSScriptRoot '../Activate-Numlock'
foreach ($flags in @('0','1','2','2147483648','2147483650')) {
    $mock.value = $flags
    & "$dir/detection_Activate-Numlock.ps1"
    if (($LASTEXITCODE -eq 0) -ne (([uint32]$flags -band 2) -eq 2)) { throw "Detection for $flags" }
    & "$dir/remediation_Activate-Numlock.ps1"
    if ($LASTEXITCODE -ne 0 -or $mock.value -ne [string]([uint32]$flags -bor 2)) { throw "Remediation for $flags" }
    & "$dir/detection_Activate-Numlock.ps1"
    if ($LASTEXITCODE -ne 0) { throw 'Postcondition failed' }
}
Write-Host 'PASS: Num Lock detection and preservation of other flags'
