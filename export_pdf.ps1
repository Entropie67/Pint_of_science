$ErrorActionPreference = "Stop"
$src = "D:\Claude_CODE\Pint_of_science\comprendre_v5.pptx"
$dst = "D:\Claude_CODE\Pint_of_science\_qa_render.pdf"
if (Test-Path $dst) { Remove-Item $dst -Force }

$pp = New-Object -ComObject PowerPoint.Application
$pres = $pp.Presentations.Open($src, $true, $false, $false)
$pres.SaveAs($dst, 32)
$pres.Close()
$pp.Quit()
[System.Runtime.Interopservices.Marshal]::ReleaseComObject($pp) | Out-Null
Write-Output "Done: $dst"
