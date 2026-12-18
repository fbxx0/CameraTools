param([string]$VodkaDir)
$ErrorActionPreference='Stop'
if(Get-Process vodka -ErrorAction SilentlyContinue){throw 'Close the game before installing.'}
if([string]::IsNullOrWhiteSpace($VodkaDir)){
    if(Test-Path -LiteralPath (Join-Path $PSScriptRoot 'vodka.exe')){$VodkaDir=$PSScriptRoot}
    else{
        Add-Type -AssemblyName System.Windows.Forms
        $picker=New-Object System.Windows.Forms.OpenFileDialog
        $picker.Title='Select vodka.exe in your Vodka installation'
        $picker.Filter='Vodka runtime (vodka.exe)|vodka.exe'
        if($picker.ShowDialog() -ne [System.Windows.Forms.DialogResult]::OK){Write-Host 'Installation cancelled.';return}
        $VodkaDir=[IO.Path]::GetDirectoryName($picker.FileName)
        $picker.Dispose()
    }
}
$root=[IO.Path]::GetFullPath($VodkaDir)
if(!(Test-Path -LiteralPath (Join-Path $root 'vodka.exe')) -or !(Test-Path -LiteralPath (Join-Path $root 'vise_core.dll'))){throw 'This folder does not contain Vodka and VISE.'}
$plugins=Join-Path $root 'plugins'
$backups=Join-Path $root 'CameraToolsByFBX-backups'
New-Item -ItemType Directory -Force -Path $plugins,$backups | Out-Null
$stamp=Get-Date -Format 'yyyyMMdd-HHmmss-fff'
$source=Join-Path $PSScriptRoot 'CameraToolsByFBX.asi'
$target=Join-Path $plugins 'CameraToolsByFBX.asi'
$oldPlugin=Join-Path $plugins 'HeadDrive.asi'
$config=Join-Path $root 'CameraToolsByFBX.ini'
$oldConfig=Join-Path $root 'HeadDrive.ini'
$stage=$target+'.pending'
$configStage=$config+'.pending'
$previousTarget=Join-Path $backups ('CameraToolsByFBX-'+$stamp+'.asi')
$previousOld=Join-Path $backups ('HeadDrive-'+$stamp+'.asi')
$previousConfig=Join-Path $backups ('CameraToolsByFBX-'+$stamp+'.ini')
$hadTarget=Test-Path -LiteralPath $target
$hadConfig=Test-Path -LiteralPath $config
if($hadTarget){Copy-Item -LiteralPath $target -Destination $previousTarget}
if($hadConfig){Copy-Item -LiteralPath $config -Destination $previousConfig}
if($hadConfig){$body=Get-Content -LiteralPath $config -Raw}
elseif(Test-Path -LiteralPath $oldConfig){$body=Get-Content -LiteralPath $oldConfig -Raw}
else{$body=Get-Content -LiteralPath (Join-Path $PSScriptRoot 'CameraToolsByFBX.ini') -Raw}
$body=$body -replace '(?m)^\[HeadDrive\]\s*$', '[CameraToolsByFBX]'
if($body -notmatch '(?m)^\[CameraToolsByFBX\]') {throw 'Invalid configuration section.'}
foreach($entry in @(@('DriftCamera','0'),@('DriftStrength','1'),@('DriftMaxDegrees','60'),@('DriftSmoothingSeconds','0.15'),@('DriftMinSpeedKmh','15'),@('LockToHorizon','0'),@('HorizonStrength','0.75'),@('HorizonPitch','1'),@('HorizonRoll','1'),@('GForceMotion','0'),@('GForceSensitivity','1'),@('GForceSmoothingSeconds','0.12'),@('GForceLimitMetres','0.08'),@('GForceTiltDegrees','2'),@('GForceLongitudinal','1'),@('GForceLateral','1'),@('GForceVertical','1'),@('R3CenterEnabled','1'),@('TrackingEnabled','1'),@('AutoCenterOnVehicleEntry','1'),@('CameraHeight','0'),@('CameraLateral','0'),@('CameraForward','0'),@('CameraTiltDegrees','0'),@('AxisYaw','1'),@('AxisPitch','1'),@('AxisRoll','0'),@('AxisX','1'),@('AxisY','0'),@('AxisZ','1'),@('LeanGain','0.4'),@('LeanLimitMetres','0.10'))){
    $pattern='(?m)^\s*'+$entry[0]+'\s*='
    if($body -notmatch $pattern){$body=$body -replace '(?m)^\[CameraToolsByFBX\]\s*$',("[CameraToolsByFBX]`r`n"+$entry[0]+'='+$entry[1])}
}
Set-Content -LiteralPath $configStage -Value $body -Encoding unicode
Copy-Item -LiteralPath $source -Destination $stage -Force
if((Get-FileHash -LiteralPath $source).Hash -ne (Get-FileHash -LiteralPath $stage).Hash){throw 'The staged plugin failed hash verification.'}
$movedOld=$false
try {
    # Keep only one plugin attached to the native camera-input function.
    if(Test-Path -LiteralPath $oldPlugin){Move-Item -LiteralPath $oldPlugin -Destination $previousOld;$movedOld=$true}
    Move-Item -LiteralPath $stage -Destination $target -Force
    Move-Item -LiteralPath $configStage -Destination $config -Force
} catch {
    if($hadTarget){Copy-Item -LiteralPath $previousTarget -Destination $target -Force}
    elseif(Test-Path -LiteralPath $target){Remove-Item -LiteralPath $target}
    if($movedOld){Copy-Item -LiteralPath $previousOld -Destination $oldPlugin -Force}
    if($hadConfig){Copy-Item -LiteralPath $previousConfig -Destination $config -Force}
    throw
}
Write-Host "Installed Camera Tools by FBX 0.9.3 in $root. Menu: F11 or RB/R1 + D-pad Right. Recenter: tap R3. Backups: $backups"

