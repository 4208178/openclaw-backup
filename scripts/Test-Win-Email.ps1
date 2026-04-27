# Test Windows Native Email
$SmtpServer = "smtp.qq.com"
$SmtpPort = 465
$From = "4208178@qq.com"
$AuthCode = "pvbsaudtwasobhei"
$To = "4208178@qq.com"
$Subject = "[Test] Tian Xin Guan Jia Windows Native Email"
$Body = "This is a test email sent from Windows native PowerShell.`n`nIf received, it means:`n1. Auth code is valid`n2. Windows SMTP client works`n3. Tian Xin Guan Jia can send email natively`n`n-- Tian Xin Guan Jia"

Write-Host "=== Tian Xin Guan Jia - Windows Native Email Test ==="
Write-Host "Connecting to $SmtpServer`:$SmtpPort ..."

try {
    $Msg = New-Object System.Net.Mail.MailMessage
    $Msg.From = $From
    $Msg.To.Add($To)
    $Msg.Subject = $Subject
    $Msg.Body = $Body
    $Msg.Priority = "High"

    $Client = New-Object System.Net.Mail.SmtpClient($SmtpServer, $SmtpPort)
    $Client.EnableSsl = $true
    $Client.Credentials = New-Object System.Net.NetworkCredential($From, $AuthCode)
    $Client.Timeout = 30000

    Write-Host "Sending..."
    $Client.Send($Msg)
    $Client.Dispose()
    $Msg.Dispose()

    Write-Host "SUCCESS: Email sent from Windows native environment!" -ForegroundColor Green
    Write-Host "Please check your inbox."
} catch {
    Write-Host "FAILED: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "Check network or auth code."
}

Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
