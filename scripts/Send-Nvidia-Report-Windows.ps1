# 田芯管家 - Windows 原生邮件发送脚本 (NVIDIA 报告)
# 运行方式：右键 -> 以管理员身份运行，或双击运行

$SmtpServer = "smtp.qq.com"
$SmtpPort = 465
$From = "4208178@qq.com"
$AuthCode = "pvbsaudtwasobhei"
$To = "4208178@qq.com"

# 读取报告内容
$ReportPath = "/mnt/c/Users/4208178/.openclaw/workspace/nvidia_models_report.txt"
# 注意：PowerShell 读取 WSL 路径可能需要转换，这里直接读取 Windows 副本
$ReportPathWin = "C:\Users\4208178\.openclaw\workspace\nvidia_models_report.txt"

if (Test-Path $ReportPathWin) {
    $Body = Get-Content $ReportPathWin -Raw -Encoding UTF8
} else {
    $Body = "完整报告文件未找到。`n`n请检查路径：$ReportPathWin`n`n摘要：共 135 个模型可用。"
}

$Subject = "[完整报告] NVIDIA API 可用模型列表 (135 个)"

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  田芯管家 - 邮件发送 (Windows 原生)" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "正在连接 SMTP 服务器..." -ForegroundColor Yellow
Write-Host "  服务器: $SmtpServer`:$SmtpPort"
Write-Host "  发件人: $From"
Write-Host "  收件人: $To"
Write-Host ""

try {
    $MailMessage = New-Object System.Net.Mail.MailMessage
    $MailMessage.From = $From
    $MailMessage.To.Add($To)
    $MailMessage.Subject = $Subject
    $MailMessage.Body = $Body
    $MailMessage.IsBodyHtml = $false
    $MailMessage.Priority = "High"

    $SmtpClient = New-Object System.Net.Mail.SmtpClient($SmtpServer, $SmtpPort)
    $SmtpClient.EnableSsl = $true
    $SmtpClient.Credentials = New-Object System.Net.NetworkCredential($From, $AuthCode)
    $SmtpClient.Timeout = 30000

    Write-Host "正在发送邮件..." -ForegroundColor Cyan
    $SmtpClient.Send($MailMessage)
    
    Write-Host "✅ 发送成功！" -ForegroundColor Green
    Write-Host "请检查收件箱。" -ForegroundColor Cyan
} catch {
    Write-Host "❌ 发送失败！" -ForegroundColor Red
    Write-Host "错误: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "请检查：1. 授权码是否正确 2. 网络是否通畅" -ForegroundColor Yellow
} finally {
    if ($MailMessage) { $MailMessage.Dispose() }
    if ($SmtpClient) { $SmtpClient.Dispose() }
}

Write-Host ""
Write-Host "按任意键退出..." -ForegroundColor Cyan
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
