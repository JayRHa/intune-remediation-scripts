<#
Version: 1.1
Author:
- Joey Verlinden (joeyverlinden.com)
- Andrew Taylor (andrewstaylor.com)
- Florian Slazmann (scloud.work)
- Jannik Reinhard (jannikreinhard.com)
Script: detection_Activate-Numlock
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
    if (($flags -band 2) -eq 2) {
        Write-Output 'Num Lock enabled for sign-in'
        exit 0
    }
    Write-Output 'Num Lock disabled for sign-in'
    exit 1
} catch {
    Write-Warning "Unable to verify keyboard settings: $_"
    exit 2
}
