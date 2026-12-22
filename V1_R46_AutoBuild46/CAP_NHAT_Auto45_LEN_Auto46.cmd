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
        $dlg.Description='Chon thu muc AutoBuild45 da giai nen (co TAO_EXE.cmd va Bo_dich)'
        $dlg.ShowNewFolderButton=$false
        if($dlg.ShowDialog() -ne [Windows.Forms.DialogResult]::OK){throw 'Da huy cap nhat'}
        $root=$dlg.SelectedPath
        $dlg.Dispose()
    }
    if(-not (IsParent $root $patch.parent)){throw 'Khong phai dung goi AutoBuild45. Khong thay doi tep nao.'}
    Write-Host '1/4 Kiem tra toan bo ma nguon Auto45...' -ForegroundColor Cyan
    CheckManifest $root
    $base=Split-Path -Parent $root
    $dest=Join-Path $base 'QuangNV_R46_AutoBuild46'
    if(Test-Path -LiteralPath $dest){$dest+='_'+[DateTime]::Now.ToString('yyyyMMdd_HHmmss')+'_'+[Guid]::NewGuid().ToString('N').Substring(0,6)}
    $stage=$dest+'.tam_'+[Guid]::NewGuid().ToString('N').Substring(0,6)
    [void][IO.Directory]::CreateDirectory($stage)
    Write-Host '2/4 Tao ban sao sach, khong sua Auto45...' -ForegroundColor Cyan
    foreach($f in ReadManifest $root) {
        $src=SafePath $root $f.Name
        $out=SafePath $stage $f.Name
        [void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($out))
        [IO.File]::Copy($src,$out,$false)
    }
    [IO.File]::Copy((Join-Path $root 'SHA256SUMS_ROOT'),(Join-Path $stage 'SHA256SUMS_ROOT'),$false)
    Write-Host '3/4 Ap dung ban va Auto46...' -ForegroundColor Cyan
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
    Write-Host '4/4 Kiem tra SHA256 toan bo Auto46...' -ForegroundColor Cyan
    if((Hash (Join-Path $stage 'SHA256SUMS_ROOT')) -ne $patch.target){throw 'Manifest Auto46 khong khop'}
    CheckManifest $stage
    Move-Item -LiteralPath $stage -Destination $dest
    $stage=$null
    Write-Host ('DA TAO AUTOBUILD46: '+$dest) -ForegroundColor Green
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
kPKTshIVqTiVKQh42uf//Pf/BTptlyXgrAAA
:QNV_DATA_END
