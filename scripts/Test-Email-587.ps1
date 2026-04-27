# Test Email on Port 587 (STARTTLS)
$SmtpServer = "smtp.qq.com"
$SmtpPort = 587
$From = "4208178@qq.com"
$AuthCode = "pvbsaudtwasobhei"
$To = "4208178@qq.com"
$Subject = "[Test] Port 587"
$Body = "Testing port 587."

Write-Host "Connecting to $SmtpServer`:$SmtpPort (STARTTLS)..."
try {
    $Msg = New-Object System.Net.Mail.MailMessage
    $Msg.From = $From
    $Msg.To.Add($To)
    $Msg.Subject = $Subject
    $Msg.Body = $Body
    $Client = New-Object System.Net.Mail.SmtpClient($SmtpServer, $SmtpPort)
    $Client.EnableSsl = $true
    $Client.Credentials = New-Object System.Net.NetworkCredential($From, $AuthCode)
    $Client.Timeout = 30000
    Write-Host "Sending..."
    $Client.Send($Msg)
    Write-Host "SUCCESS on port 587!" -ForegroundColor Green
} catch {
    Write-Host "FAILED: $($_.Exception.Message)" -ForegroundColor Red
}
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
