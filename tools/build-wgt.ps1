param([Parameter(Mandatory=$true)][string]$CertificateProfile,[string]$TizenCli="tizen")
$ErrorActionPreference="Stop"
$Root=Split-Path -Parent $PSScriptRoot
$Config=Get-Content (Join-Path $Root "config.xml") -Raw
if($Config -match "YOUR_PACKAGE_ID"){throw "Nahraďte YOUR_PACKAGE_ID v config.xml ID balíčku z Tizen Certificate Manageru."}
Push-Location $Root
try { & $TizenCli package -t wgt -s $CertificateProfile -- .; if($LASTEXITCODE -ne 0){throw "Tizen package selhal: $LASTEXITCODE"} }
finally { Pop-Location }
