$ErrorActionPreference = 'Stop'
$root = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
$oldWindows = $env:windir
$oldDrive = $env:SystemDrive
try {
    $env:windir = $root
    $env:SystemDrive = 'C:'
    $folder = Join-Path $PSScriptRoot '../Check-WinRE-Health'
    $xml = Join-Path $root 'System32/Recovery/ReAgent.xml'
    $null = New-Item -ItemType Directory -Path (Split-Path $xml) -Force
    $volume = Join-Path $root 'Volume'
    $null = New-Item -ItemType Directory -Path (Join-Path $volume 'Custom') -Force
    function Get-Partition($DriveLetter, $DiskNumber) {
        if ($DriveLetter -eq 'C') { return @{DiskNumber = 3} }
        if ($DiskNumber -ne 3) { throw 'Wrong disk' }
        return @{Offset = 1234}
    }
    function Get-Volume($Partition) { return @{Path=$volume} }
    function Check-Exit($Name, $Expected) {
        & (Join-Path $folder $Name)
        if ($LASTEXITCODE -ne $Expected) { throw "Unexpected exit for $Name" }
    }
    $health = 'Detection_Windows_11_RE_Health.ps1'
    $image = 'Detection_Windows_RE_Image_Detection.ps1'
    Check-Exit $health 1
    Set-Content $xml '<WindowsRE><InstallState state="1"/><WinreLocation offset="1234" path="\Custom"/></WindowsRE>'
    Check-Exit $health 0
    $enabled = Get-Content $xml -Raw
    Set-Content $xml ($enabled.Replace('state="1"', 'state="0"'))
    Check-Exit $health 1
    Set-Content $xml $enabled
    Check-Exit $image 1
    Set-Content (Join-Path $volume 'Custom/Winre.wim') 'synthetic'
    Check-Exit $image 0
    Write-Host 'PASS: WinRE configuration and image checks with synthetic files'
} finally {
    $env:windir = $oldWindows
    $env:SystemDrive = $oldDrive
    Remove-Item -LiteralPath $root -Recurse -Force
}
