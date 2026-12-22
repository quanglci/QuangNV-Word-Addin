@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "QNV_PATCH_SELF=%~f0"
powershell.exe -NoLogo -NoProfile -STA -Command "$t=[IO.File]::ReadAllText($env:QNV_PATCH_SELF);$m=':QNV_'+'PS_BEGIN';$p=$t.IndexOf($m);if($p -lt 0){throw 'Missing script'};$s=$t.Substring($p+$m.Length);$m=':QNV_'+'DATA_BEGIN';$p=$s.IndexOf($m);if($p -lt 0){throw 'Missing data'};& ([ScriptBlock]::Create($s.Substring(0,$p))) ($s.Substring($p+$m.Length))"
set "RC=%ERRORLEVEL%"
if not "%RC%"=="0" pause
exit /b %RC%
:QNV_PS_BEGIN
param([string]$payload)
$ErrorActionPreference='Stop'
$stage=$null
function Hash([string]$path) { (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant() }
function SafePath([string]$root,[string]$rel) {
    if ([IO.Path]::IsPathRooted($rel) -or $rel -match '(^|[\\/])\.\.([\\/]|$)' -or $rel -match ':') { throw 'Unsafe relative path' }
    $full=[IO.Path]::GetFullPath((Join-Path $root ($rel -replace '/', '\')))
    $prefix=[IO.Path]::GetFullPath($root).TrimEnd('\')+'\'
    if(-not $full.StartsWith($prefix,[StringComparison]::OrdinalIgnoreCase)){throw 'Path outside folder'}
    $full
}
function ReadManifest([string]$root) {
    foreach($line in [IO.File]::ReadAllLines((Join-Path $root 'SHA256SUMS_ROOT'))) {
        if($line -notmatch '^([0-9a-f]{64})  \./(.+)$'){throw 'Invalid source manifest'}
        [PSCustomObject]@{Hash=$Matches[1];Name=$Matches[2]}
    }
}
function CheckManifest([string]$root) {
    foreach($f in ReadManifest $root) {
        $p=SafePath $root $f.Name
        if(-not [IO.File]::Exists($p) -or (Hash $p) -ne $f.Hash){throw ('File sai SHA256 hoac thieu: '+$f.Name)}
    }
}
function IsParent([string]$root,[string]$digest) {
    $p=Join-Path $root 'SHA256SUMS_ROOT'
    [IO.File]::Exists($p) -and (Hash $p) -eq $digest
}
try {
    $bin=[Convert]::FromBase64String($payload)
    $inputStream=[IO.MemoryStream]::new($bin)
    $gz=[IO.Compression.GZipStream]::new($inputStream,[IO.Compression.CompressionMode]::Decompress)
    $reader=[IO.StreamReader]::new($gz,[Text.Encoding]::UTF8)
    $patch=$reader.ReadToEnd() | ConvertFrom-Json
    $reader.Dispose()
    $root=Split-Path -Parent $env:QNV_PATCH_SELF
    if(-not (IsParent $root $patch.parent)) {
        Add-Type -AssemblyName System.Windows.Forms
        $dlg=New-Object Windows.Forms.FolderBrowserDialog
        $dlg.Description='Chon thu muc AutoBuild44 da giai nen (co TAO_EXE.cmd va Bo_dich)'
        $dlg.ShowNewFolderButton=$false
        if($dlg.ShowDialog() -ne [Windows.Forms.DialogResult]::OK){throw 'Da huy cap nhat'}
        $root=$dlg.SelectedPath
        $dlg.Dispose()
    }
    if(-not (IsParent $root $patch.parent)){throw 'Khong phai dung goi AutoBuild44. Khong thay doi tep nao.'}
    Write-Host '1/4 Kiem tra toan bo ma nguon Auto44...' -ForegroundColor Cyan
    CheckManifest $root
    $base=Split-Path -Parent $root
    $dest=Join-Path $base 'QuangNV_R46_AutoBuild45'
    if(Test-Path -LiteralPath $dest){$dest+='_'+[DateTime]::Now.ToString('yyyyMMdd_HHmmss')+'_'+[Guid]::NewGuid().ToString('N').Substring(0,6)}
    $stage=$dest+'.tam_'+[Guid]::NewGuid().ToString('N').Substring(0,6)
    [void][IO.Directory]::CreateDirectory($stage)
    Write-Host '2/4 Tao ban sao sach, khong sua Auto44...' -ForegroundColor Cyan
    foreach($f in ReadManifest $root) {
        $src=SafePath $root $f.Name
        $out=SafePath $stage $f.Name
        [void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($out))
        [IO.File]::Copy($src,$out,$false)
    }
    [IO.File]::Copy((Join-Path $root 'SHA256SUMS_ROOT'),(Join-Path $stage 'SHA256SUMS_ROOT'),$false)
    Write-Host '3/4 Ap dung ban va Auto45...' -ForegroundColor Cyan
    foreach($f in $patch.files) {
        $src=SafePath $root $f.path
        $out=SafePath $stage $f.path
        if($null -ne $f.old) {
            if((Hash $src) -ne $f.old){throw ('Ban goc khong khop: '+$f.path)}
            $bytes=[IO.File]::ReadAllBytes($src)
        } else {
            if([IO.File]::Exists($out)){throw 'File moi da ton tai'}
            $bytes=[byte[]]::new(0)
        }
        $ms=[IO.MemoryStream]::new()
        foreach($op in $f.ops) {
            if($null -ne $op.b) {
                $chunk=[Convert]::FromBase64String($op.b)
                $ms.Write($chunk,0,$chunk.Length)
            } else {
                $offset=[int]$op.o; $count=[int]$op.n
                if($offset -lt 0 -or $count -lt 0 -or [long]$offset+$count -gt $bytes.Length){throw 'Invalid patch range'}
                $ms.Write($bytes,$offset,$count)
            }
        }
        [void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($out))
        [IO.File]::WriteAllBytes($out,$ms.ToArray())
        $ms.Dispose()
        if((Hash $out) -ne $f.new){throw ('Ban va sai SHA256: '+$f.path)}
    }
    Write-Host '4/4 Kiem tra SHA256 toan bo Auto45...' -ForegroundColor Cyan
    if((Hash (Join-Path $stage 'SHA256SUMS_ROOT')) -ne $patch.target){throw 'Manifest Auto45 khong khop'}
    CheckManifest $stage
    Move-Item -LiteralPath $stage -Destination $dest
    $stage=$null
    Write-Host ('DA TAO AUTOBUILD45: '+$dest) -ForegroundColor Green
    Write-Host 'Dong Word va Excel truoc khi chay TAO_EXE.cmd.'
    Start-Process -FilePath explorer.exe -ArgumentList ('/select,"'+(Join-Path $dest 'TAO_EXE.cmd')+'"')
    exit 0
} catch {
    Write-Host ('LOI: '+$_.Exception.Message) -ForegroundColor Red
    if($null -ne $stage -and (Test-Path -LiteralPath $stage)){Remove-Item -LiteralPath $stage -Recurse -Force -ErrorAction SilentlyContinue}
    exit 1
}
:QNV_DATA_BEGIN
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
oyyAAAA=
