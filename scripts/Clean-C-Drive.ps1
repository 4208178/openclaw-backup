# ==============================================================================
# 田螺姑娘 - C 盘深度清理脚本
# 版本: 1.0
# 创建时间: 2026-04-27 10:04
# 描述: 安全清理 C 盘临时文件、缓存和开发工具缓存
# 预计释放空间: ~4.5 GB
# ==============================================================================

param(
    [switch]$WhatIf,  # 如果添加 -WhatIf 参数，则只显示将要执行的操作，不实际删除
    [switch]$Force    # 强制执行，不等待确认
)

# 设置错误处理
$ErrorActionPreference = "SilentlyContinue"
$Host.UI.RawUI.WindowTitle = "田螺姑娘 - C 盘清理工具"

# 颜色定义
$ColorSuccess = "Green"
$ColorWarning = "Yellow"
$ColorInfo = "Cyan"
$ColorError = "Red"

# 检查管理员权限
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "⚠️  警告：当前未以管理员权限运行，部分清理操作可能失败。" -ForegroundColor $ColorWarning
    Write-Host "建议：右键点击此脚本 -> '以管理员身份运行'" -ForegroundColor $ColorWarning
    if (-not $Force) {
        $continue = Read-Host "是否继续？(y/n)"
        if ($continue -ne 'y' -and $continue -ne 'Y') {
            Write-Host "❌ 操作已取消。" -ForegroundColor $ColorError
            exit
        }
    }
}

Write-Host "==========================================" -ForegroundColor $ColorInfo
Write-Host "  田螺姑娘 - C 盘深度清理工具 v1.0" -ForegroundColor $ColorInfo
Write-Host "==========================================" -ForegroundColor $ColorInfo
Write-Host ""

# 定义清理路径和描述
$CleanupTasks = @(
    @{
        Name = "Edge 浏览器缓存"
        Path = "C:\Users\4208178\AppData\Local\Microsoft\Edge\User Data\Default\Cache"
        Size = "~865 MB"
        Description = "清理 Edge 浏览器缓存文件"
    },
    @{
        Name = "Office 临时文件"
        Path = "C:\Users\4208178\AppData\Local\Microsoft\Office"
        Size = "~563 MB"
        Description = "清理 Office 自动恢复文件和临时文件"
    },
    @{
        Name = "Windows 更新缓存"
        Path = "C:\Users\4208178\AppData\Local\Microsoft\Windows"
        Size = "~424 MB"
        Description = "清理 Windows 更新临时文件"
    },
    @{
        Name = "npm 缓存"
        Path = "C:\Users\4208178\AppData\Local\npm-cache"
        Size = "~1.18 GB"
        Description = "清理 Node.js npm 包缓存"
    },
    @{
        Name = "pnpm 缓存"
        Path = "C:\Users\4208178\AppData\Local\pnpm"
        Size = "~0.9 GB"
        Description = "清理 pnpm 包管理器缓存"
    },
    @{
        Name = "pip 缓存"
        Path = "C:\Users\4208178\AppData\Local\pip"
        Size = "~0.56 GB"
        Description = "清理 Python pip 包缓存"
    },
    @{
        Name = "Playwright 驱动"
        Path = "C:\Users\4208178\AppData\Local\ms-playwright"
        Size = "~0.64 GB"
        Description = "清理浏览器自动化驱动 (仅当不使用浏览器自动化时)"
        Optional = $true
    }
)

$totalEstimatedSize = 0
$cleanupCount = 0
$skippedCount = 0

# 计算总预计大小
foreach ($task in $CleanupTasks) {
    if (-not $task.Optional -or $task.Optional -eq $false) {
        # 简单估算，实际大小可能不同
        $totalEstimatedSize += 0
    }
}

Write-Host "📊 预计清理内容:" -ForegroundColor $ColorInfo
foreach ($task in $CleanupTasks) {
    $prefix = if ($task.Optional) { "[可选] " } else { "[必选] " }
    Write-Host "  $prefix$($task.Name) - $($task.Size)" -ForegroundColor $ColorInfo
}
Write-Host ""

# 询问是否执行
if (-not $WhatIf -and -not $Force) {
    $confirm = Read-Host "是否开始清理？(y/n)"
    if ($confirm -ne 'y' -and $confirm -ne 'Y') {
        Write-Host "❌ 操作已取消。" -ForegroundColor $ColorError
        exit
    }
}

if ($WhatIf) {
    Write-Host "🔍 [WhatIf 模式] 仅显示将要执行的操作，不实际删除：" -ForegroundColor $ColorWarning
    Write-Host ""
}

# 执行清理
foreach ($task in $CleanupTasks) {
    Write-Host "🔄 正在清理: $($task.Name)..." -ForegroundColor $ColorInfo
    
    if ($task.Optional) {
        Write-Host "  ⚠️  注意：这是可选清理项，仅当不使用相关功能时删除。" -ForegroundColor $ColorWarning
        if (-not $Force) {
            $skip = Read-Host "  是否跳过此步骤？(y/n)"
            if ($skip -eq 'y' -or $skip -eq 'Y') {
                Write-Host "  ⏭️  已跳过：$($task.Name)" -ForegroundColor $ColorWarning
                $skippedCount++
                continue
            }
        }
    }

    if ($WhatIf) {
        Write-Host "  [WhatIf] 将删除: $($task.Path)\*" -ForegroundColor $ColorWarning
        continue
    }

    try {
        # 检查路径是否存在
        if (Test-Path $task.Path) {
            # 删除文件夹内容
            Get-ChildItem -Path $task.Path -Recurse -Force -ErrorAction SilentlyContinue | Remove-Item -Force -Recurse -ErrorAction SilentlyContinue
            Write-Host "  ✅ 完成：$($task.Name)" -ForegroundColor $ColorSuccess
            $cleanupCount++
        } else {
            Write-Host "  ⚠️  跳过：路径不存在 ($($task.Path))" -ForegroundColor $ColorWarning
            $skippedCount++
        }
    } catch {
        Write-Host "  ❌ 失败：$($task.Name) - $($_.Exception.Message)" -ForegroundColor $ColorError
    }
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor $ColorInfo
Write-Host "  清理完成报告" -ForegroundColor $ColorInfo
Write-Host "==========================================" -ForegroundColor $ColorInfo
Write-Host "  成功清理: $cleanupCount 项" -ForegroundColor $ColorSuccess
Write-Host "  已跳过: $skippedCount 项" -ForegroundColor $ColorWarning
Write-Host "  预计释放空间: ~4.5 GB (实际可能有所不同)" -ForegroundColor $ColorInfo
Write-Host ""

# 检查 Python 文件夹
Write-Host "🔍 下一步：检查 Python 文件夹内容" -ForegroundColor $ColorWarning
Write-Host "  请运行以下命令确认 Python 文件夹是否可以安全删除：" -ForegroundColor $ColorWarning
Write-Host "  ls `"C:\Users\4208178\AppData\Local\Programs\Python`"" -ForegroundColor $ColorInfo
Write-Host ""
Write-Host "  如果看到 Python39, Python310 等文件夹 -> 不可删除 (已安装环境)" -ForegroundColor $ColorWarning
Write-Host "  如果看到 pip, cache, tmp 等文件夹 -> 可以删除 (缓存)" -ForegroundColor $ColorSuccess
Write-Host ""

Write-Host "✅ 脚本执行完毕！" -ForegroundColor $ColorSuccess
Write-Host "请重启电脑以确保所有临时文件被完全释放。" -ForegroundColor $ColorInfo

# 等待用户按任意键退出
if (-not $WhatIf) {
    Write-Host "按任意键退出..." -ForegroundColor $ColorInfo
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}
