<#
Version: 1.1
Author:
- Joey Verlinden (joeyverlinden.com)
- Andrew Taylor (andrewstaylor.com)
- Florian Slazmann (scloud.work)
- Jannik Reinhard (jannikreinhard.com)
Script: remediation_Activate-Numlock
Description:
Hint: This is a community script. There is no guarantee for this. Please check thoroughly before running.
Version 1.0: Init
Run as: System
Context: 64 Bit
#>

$key = 'Registry::HKEY_USERS\.DEFAULT\Control Panel\Keyboard'
$name = 'InitialKeyboardIndicators'
try {
    $flags = [uint32](Get-ItemPropertyValue -LiteralPath $key -Name $name -ErrorAction Stop)
    $updated = [string]($flags -bor 2)
    if ($updated -ne [string]$flags) {
        Set-ItemProperty -LiteralPath $key -Name $name -Value $updated -ErrorAction Stop
    }
    if ((Get-ItemPropertyValue -LiteralPath $key -Name $name -ErrorAction Stop) -ne $updated) {
        throw 'Verification failed'
    }
    Write-Output 'Num Lock enabled for sign-in'
    exit 0
} catch {
    Write-Warning "Unable to verify keyboard settings: $_"
    exit 2
}
