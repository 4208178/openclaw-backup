# Send NVIDIA Report on Port 587
$SmtpServer = "smtp.qq.com"
$SmtpPort = 587
$From = "4208178@qq.com"
$AuthCode = "pvbsaudtwasobhei"
$To = "4208178@qq.com"
$ReportPath = "C:\Users\4208178\.openclaw\workspace\nvidia_models_report.txt"

# 读取报告
if (Test-Path $ReportPath) {
    $Body = Get-Content $ReportPath -Raw -Encoding UTF8
} else {
    $Body = "Report file not found. Summary: 135 models available."
}

$Subject = "[Full Report] NVIDIA API Models (135)"

Write-Host "Sending NVIDIA Report via port 587..."
try {
    $Msg = New-Object System.Net.Mail.MailMessage
    $Msg.From = $From
    $Msg.To.Add($To)
    $Msg.Subject = $Subject
    $Msg.Body = $Body
    $Client = New-Object System.Net.Mail.SmtpClient($SmtpServer, $SmtpPort)
    $Client.EnableSsl = $true
    $Client.Credentials = New-Object System.Net.NetworkCredential($From, $AuthCode)
    $Client.Timeout = 60000
    Write-Host "Sending..."
    $Client.Send($Msg)
    Write-Host "SUCCESS: Report sent!" -ForegroundColor Green
} catch {
    Write-Host "FAILED: $($_.Exception.Message)" -ForegroundColor Red
}
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
