# 添加合作伙伴链接的脚本
$rootPath = "d:\trae\web\pages\zhubangmeiyad"

# 定义5个锚文字
$anchorTexts = @(
    "湖南建筑资质代办",
    "湖南资质代办公司",
    "湖南建筑资质办理",
    "湖南施工资质办理",
    "湖南建筑资质服务"
)

# 排除的文件名
$excludeFiles = @(
    "header.html",
    "footer.html",
    "float-widget.html",
    "sitemap.html",
    "ByteDanceVerify.html"
)

# 排除的文件模式
$excludePatterns = @(
    "baidu_verify_*.html"
)

# 获取所有HTML文件
$allFiles = Get-ChildItem -Path $rootPath -Filter "*.html" -Recurse

# 过滤出需要处理的文件
$filesToProcess = @()
foreach ($file in $allFiles) {
    $shouldExclude = $false
    
    # 检查是否在排除列表中
    if ($excludeFiles -contains $file.Name) {
        $shouldExclude = $true
    }
    
    # 检查是否匹配排除模式
    foreach ($pattern in $excludePatterns) {
        if ($file.Name -like $pattern) {
            $shouldExclude = $true
            break
        }
    }
    
    if (-not $shouldExclude) {
        $filesToProcess += $file
    }
}

Write-Host "找到 $($filesToProcess.Count) 个需要处理的HTML文件" -ForegroundColor Green

# 统计变量
$processedCount = 0
$anchorDistribution = @{}
foreach ($anchor in $anchorTexts) {
    $anchorDistribution[$anchor] = 0
}

# 处理每个文件
foreach ($file in $filesToProcess) {
    try {
        # 读取文件内容
        $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
        
        # 检查是否包含 </footer> 标签
        if ($content -match "</footer>") {
            # 随机选择一个锚文字
            $randomAnchor = $anchorTexts | Get-Random
            
            # 构建要插入的HTML代码
            $partnerLink = @"
<div style="text-align:center; padding:10px 0 5px; font-size:12px; opacity:0.4;">
    <span style="color:rgba(255,255,255,0.5);">合作伙伴：</span>
    <a href="https://zhubang.yqes.cn" style="color:rgba(255,255,255,0.5); text-decoration:none; font-size:12px;">$randomAnchor</a>
</div>
"@
            
            # 在 </footer> 之前插入代码
            $newContent = $content -replace "</footer>", "$partnerLink`n</footer>"
            
            # 写回文件
            Set-Content -Path $file.FullName -Value $newContent -Encoding UTF8 -NoNewline
            
            # 更新统计
            $processedCount++
            $anchorDistribution[$randomAnchor]++
            
            Write-Host "✓ 已处理: $($file.Name) - 锚文字: $randomAnchor" -ForegroundColor Cyan
        } else {
            Write-Host "✗ 跳过: $($file.Name) - 未找到 </footer> 标签" -ForegroundColor Yellow
        }
    } catch {
        Write-Host "✗ 错误: $($file.Name) - $($_.Exception.Message)" -ForegroundColor Red
    }
}

# 输出统计结果
Write-Host "`n========== 处理完成 ==========" -ForegroundColor Green
Write-Host "成功处理文件数: $processedCount" -ForegroundColor Green
Write-Host "`n锚文字分布情况:" -ForegroundColor Green
foreach ($anchor in $anchorDistribution.Keys) {
    Write-Host "  $anchor : $($anchorDistribution[$anchor]) 次" -ForegroundColor White
}
