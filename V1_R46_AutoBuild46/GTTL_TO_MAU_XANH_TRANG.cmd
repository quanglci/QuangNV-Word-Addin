@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "QNV_BAND_SELF=%~f0"
powershell.exe -NoLogo -NoProfile -STA -Command "$t=[IO.File]::ReadAllText($env:QNV_BAND_SELF);$m=':QNV_'+'PS_BEGIN';$p=$t.IndexOf($m);if($p -lt 0){throw 'Missing script'}; & ([ScriptBlock]::Create($t.Substring($p+$m.Length)))"
set "RC=%ERRORLEVEL%"
if not "%RC%"=="0" pause
exit /b %RC%
:QNV_PS_BEGIN
param()
$ErrorActionPreference='Stop'
$xlsx=$null
$excel=$null
$book=$null
$ws=$null
$ok=$false
try {
    Add-Type -AssemblyName System.Windows.Forms
    $dlg=New-Object Windows.Forms.OpenFileDialog
    $dlg.Title='Chon file Excel goc Giay thoi tra luong (da dong Excel)'
    $dlg.Filter='Excel (*.xlsx)|*.xlsx'
    $dlg.Multiselect=$false
    if($dlg.ShowDialog() -ne [Windows.Forms.DialogResult]::OK){exit 0}
    $src=$dlg.FileName
    $dlg.Dispose()
    $dir=[IO.Path]::GetDirectoryName($src)
    $stem=[IO.Path]::GetFileNameWithoutExtension($src)
    $xlsx=Join-Path $dir ($stem+'_XANH_TRANG.xlsx')
    if([IO.File]::Exists($xlsx)){$xlsx=Join-Path $dir ($stem+'_XANH_TRANG_'+[DateTime]::Now.ToString('yyyyMMdd_HHmmss')+'_'+[Guid]::NewGuid().ToString('N').Substring(0,6)+'.xlsx')}
    Copy-Item -LiteralPath $src -Destination $xlsx
    Write-Host '1/3 Mo ban sao Excel, khong sua file goc...' -ForegroundColor Cyan
    $excel=New-Object -ComObject Excel.Application
    $excel.Visible=$false
    $excel.DisplayAlerts=$false
    $excel.EnableEvents=$false
    $excel.AskToUpdateLinks=$false
    $excel.AutomationSecurity=3
    $book=$excel.Workbooks.Open($xlsx,0,$false)
    if($book.ReadOnly){throw 'Ban sao dang bi khoa.'}
    $ws=$book.Worksheets.Item('Du_lieu')
    $list=$ws.ListObjects.Item('QuangNV_GTTL')
    if($list.Range.Row -ne 1 -or $list.Range.Column -ne 1 -or $list.Range.Columns.Count -ne 41 -or $list.ShowTotals){throw 'Khong phai bang Giay thoi tra luong V2/V5.'}
    if($ws.Range('A1').Value2 -cne 'HoTen' -or $ws.Range('M1').Value2 -cne 'CanCuDieuDong' -or $ws.Range('Z1').Value2 -cne 'TongLuongBangChu' -or $ws.Range('AO1').Value2 -cne 'QNV_TienSo'){throw 'Cot du lieu khong dung mau.'}
    $last=[int]$list.Range.Rows.Count
    if($last -lt 2 -or $last -gt 10000){throw 'So hang khong hop le.'}
    if(-not $ws.ProtectContents){throw 'File nay chua khoa cong thuc; can dung mau V5/V2 da khoa.'}
    $area=$ws.Range('A1:AO'+$last)
    $before=$area.Formula
    $prot=$ws.Protection
    $objects=[bool]$ws.ProtectDrawingObjects
    $contents=[bool]$ws.ProtectContents
    $scenarios=[bool]$ws.ProtectScenarios
    $mode=[bool]$ws.ProtectionMode
    $sel=[int]$ws.EnableSelection
    $fc=[bool]$prot.AllowFormattingCells
    $fcol=[bool]$prot.AllowFormattingColumns
    $fr=[bool]$prot.AllowFormattingRows
    $ic=[bool]$prot.AllowInsertingColumns
    $ir=[bool]$prot.AllowInsertingRows
    $ih=[bool]$prot.AllowInsertingHyperlinks
    $dc=[bool]$prot.AllowDeletingColumns
    $dr=[bool]$prot.AllowDeletingRows
    $sorting=[bool]$prot.AllowSorting
    $filter=[bool]$prot.AllowFiltering
    $pivot=[bool]$prot.AllowUsingPivotTables
    foreach($col in @('M','Z','AO')) {
        if($ws.Range($col+'2:'+$col+$last).Locked -ne $true){throw ('Cot cong thuc chua khoa: '+$col)}
    }
    $ws.Unprotect('')
    if($ws.ProtectContents){throw 'Sheet co mat khau, dung de bao toan du lieu.'}
    Write-Host '2/3 To xanh duong nhat - trang luan phien tung hang...' -ForegroundColor Cyan
    $blue=229+240*256+252*65536
    $white=16777215
    for($row=2;$row -le $last;$row++){
        $color=if(($row%2) -eq 0){$blue}else{$white}
        $ws.Range('A'+$row+':AO'+$row).Interior.Color=$color
    }
    $ws.Protect('',$objects,$contents,$scenarios,$mode,$fc,$fcol,$fr,$ic,$ir,$ih,$dc,$dr,$sorting,$filter,$pivot)
    $ws.EnableSelection=$sel
    if(-not $ws.ProtectContents){throw 'Khong khoi phuc duoc khoa sheet.'}
    foreach($col in @('M','Z','AO')){
        if($ws.Range($col+'2:'+$col+$last).Locked -ne $true){throw ('Mat khoa cot '+$col)}
    }
    $after=$area.Formula
    for($i=$before.GetLowerBound(0);$i -le $before.GetUpperBound(0);$i++){
        for($j=$before.GetLowerBound(1);$j -le $before.GetUpperBound(1);$j++){
            if($before.GetValue($i,$j) -cne $after.GetValue($i,$j)){throw 'Gia tri hoac cong thuc thay doi; huy ban sao.'}
        }
    }
    if([int]$ws.Range('A2:AO2').Interior.Color -ne $blue){throw 'Kiem tra hang xanh that bai.'}
    if($last -ge 3 -and [int]$ws.Range('A3:AO3').Interior.Color -ne $white){throw 'Kiem tra hang trang that bai.'}
    Write-Host '3/3 Luu va kiem tra tep Excel...' -ForegroundColor Cyan
    $book.Save()
    $book.Close($false)
    $book=$null
    $book=$excel.Workbooks.Open($xlsx,0,$true)
    $ws=$book.Worksheets.Item('Du_lieu')
    if(-not $ws.ProtectContents -or [int]$ws.Range('A2:AO2').Interior.Color -ne $blue){throw 'Doc lai tep khong dung.'}
    foreach($col in @('M','Z','AO')){if($ws.Range($col+'2:'+$col+$last).Locked -ne $true){throw ('Doc lai mat khoa: '+$col)}}
    if($last -ge 3 -and [int]$ws.Range('A3:AO3').Interior.Color -ne $white){throw 'Doc lai mat mau trang.'}
    $book.Close($false)
    $book=$null
    $ok=$true
    Write-Host ('DA TAO FILE: '+$xlsx) -ForegroundColor Green
    Start-Process explorer.exe -ArgumentList ('/select,"'+$xlsx+'"')
} catch {
    Write-Host ('LOI: '+$_.Exception.Message) -ForegroundColor Red
    exit 1
} finally {
    if($null -ne $book){try{$book.Close($false)}catch{}}
    if($null -ne $excel){try{$excel.Quit()}catch{}}
    if(-not $ok -and $xlsx -and [IO.File]::Exists($xlsx)){try{Remove-Item -LiteralPath $xlsx -Force}catch{}}
}
