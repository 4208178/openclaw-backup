#!/usr/bin/env python3
import smtplib
import json
import os
from email.mime.text import MIMEText
from email.header import Header

# 加载配置
CONFIG_PATH = os.path.expanduser("~/.openclaw/config/email_config.json")
with open(CONFIG_PATH, 'r', encoding='utf-8') as f:
    config = json.load(f)['email']

smtp_server = config['smtp_server']
smtp_port = config['smtp_port']
sender = config['sender']
auth_code = config['authorization_code']
receiver = "4208178@qq.com"

# 读取报告内容
with open('/home/myuser/.openclaw/workspace/nvidia_models_report.txt', 'r', encoding='utf-8') as f:
    report_body = f.read()

# 构建邮件
msg = MIMEText(report_body, 'plain', 'utf-8')
msg['From'] = sender
msg['To'] = receiver
msg['Subject'] = Header("[完整报告] NVIDIA API 可用模型列表 (2026-04-27)", 'utf-8')

try:
    print("🚀 正在发送完整报告邮件...")
    server = smtplib.SMTP_SSL(smtp_server, smtp_port)
    server.login(sender, auth_code)
    server.sendmail(sender, [receiver], msg.as_string())
    server.quit()
    print("✅ 完整报告邮件发送成功！")
    print("请检查邮箱收件箱（包括垃圾邮件箱）。")
except Exception as e:
    print(f"❌ 发送失败: {e}")
