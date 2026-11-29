[CmdletBinding()]
param(
    [Parameter(Mandatory=$true)][string]$RepositoryRoot,
    [Parameter(Mandatory=$true)][string]$TargetModDirectory
)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
if(Get-Process -Name 'RimWorld*' -ErrorAction SilentlyContinue){throw 'Close RimWorld before deployment.'}
$repo=(Resolve-Path -LiteralPath $RepositoryRoot).Path
$target=(Resolve-Path -LiteralPath $TargetModDirectory).Path
if($target -eq $repo){throw 'Target cannot be the source repository.'}
if((Get-Item -LiteralPath $target).Attributes.HasFlag([IO.FileAttributes]::ReparsePoint) -or
   @(Get-ChildItem -LiteralPath $target -Recurse -Force | Where-Object {$_.Attributes.HasFlag([IO.FileAttributes]::ReparsePoint)}).Count){throw 'Refusing a linked deployment target.'}
$id='About/PublishedFileId.txt'
foreach($root in @($repo,$target)){
    if((Get-Content -LiteralPath (Join-Path $root $id) -Raw).Trim() -ne '3777164660'){throw 'Workshop identity mismatch.'}
}
$dll=Join-Path $repo '1.7/Assemblies/NiceInventoryTabAddOnPreview.dll'
if(-not (Test-Path -LiteralPath $dll)){throw 'Build the 1.7 candidate first.'}
$stamp=Get-Date -Format 'yyyyMMdd-HHmmss-fff'
$backup=Join-Path $repo "dist/startup-backup-$stamp.zip"
Compress-Archive -LiteralPath $target -DestinationPath $backup
$saved=Join-Path $repo "dist/startup-rollback-$stamp"
New-Item -ItemType Directory -Path $saved | Out-Null
$had17=Test-Path -LiteralPath (Join-Path $target '1.7')
Copy-Item -LiteralPath (Join-Path $target 'LoadFolders.xml') -Destination $saved
if($had17){Copy-Item -LiteralPath (Join-Path $target '1.7') -Destination $saved -Recurse}
try{
    New-Item -ItemType Directory -Path (Join-Path $target '1.7/Assemblies') -Force | Out-Null
    Copy-Item -LiteralPath $dll -Destination (Join-Path $target '1.7/Assemblies/NiceInventoryTabAddOnPreview.dll') -Force
    Copy-Item -LiteralPath (Join-Path $repo 'LoadFolders.xml') -Destination (Join-Path $target 'LoadFolders.xml') -Force
    foreach($relative in @('LoadFolders.xml','1.7/Assemblies/NiceInventoryTabAddOnPreview.dll',$id)){
        if((Get-FileHash -LiteralPath (Join-Path $repo $relative)).Hash -ne (Get-FileHash -LiteralPath (Join-Path $target $relative)).Hash){throw "Deployed file mismatch: $relative"}
    }
}catch{
    $versionTarget=[IO.Path]::GetFullPath((Join-Path $target '1.7'))
    if($versionTarget -ne ($target.TrimEnd('\')+'\1.7')){throw 'Unsafe rollback path.'}
    if(Test-Path -LiteralPath $versionTarget){Remove-Item -LiteralPath $versionTarget -Recurse -Force}
    if($had17){Copy-Item -LiteralPath (Join-Path $saved '1.7') -Destination $target -Recurse}
    Copy-Item -LiteralPath (Join-Path $saved 'LoadFolders.xml') -Destination (Join-Path $target 'LoadFolders.xml') -Force
    throw
}
Write-Output "Candidate installed: $target"
Write-Output "Backup: $backup"
Write-Output 'Verified 1.7 DLL, LoadFolders and Workshop ID; previous 1.6 DLL untouched.'
