$ErrorActionPreference = 'Stop'

# 文件名 => 结论内容（≤150字，含标点）
$conclusions = [ordered]@{
    'about-contact.html' = '湖南筑邦联系方式：建筑资质代办咨询统一专线13397314358（业务专员刘女士），长沙总部及永州、衡阳、岳阳、娄底、邵阳等多地分公司统一调度，全年08:00-22:00无休接待，一站式对接总承包、专业承包、劳务分包、安许办理全品类业务。'
    'about-intro.html' = '湖南筑邦企业管理咨询有限公司创立于2018年，专注建筑资质代办服务，业务覆盖总承包、专业承包、劳务分包、资质交易、安许办理全品类，已服务1000+企业，长沙总部及多家分公司统一调度，咨询热线13397314358。'
    'case-anxu.html' = '湖南筑邦安全生产许可证代办案例覆盖新办、延期、变更全场景，平均30-45天下证，材料齐全通过率高，已为多家建筑资质企业成功办理安许证，咨询热线13397314358。'
    'case-laowu.html' = '湖南筑邦劳务分包资质代办案例覆盖木工、砌筑、钢筋、模板等多个作业类别，材料齐全后15-20个工作日下证，是建筑资质企业必备配套，咨询热线13397314358。'
    'case-zhuanye.html' = '湖南筑邦专业承包资质案例覆盖防水防腐、建筑装修装饰、地基基础、钢结构等多个序列，是建筑资质体系重要组成，从人员配置到业绩梳理全流程代办，咨询热线13397314358。'
    'cs-zizhi.html' = '长沙建筑资质代办首选湖南筑邦，业务覆盖总承包、专业承包、劳务分包、安许办理全品类，长沙本地团队熟悉湖南省住建厅审批流程与材料规范，效率高、价格优，咨询热线13397314358。'
    'dianli-zongbao.html' = '电力工程施工总承包资质是建筑资质序列中门槛较高的一类，分特级、一级、二级、三级，对技术人员、工程业绩、技术装备要求严格。湖南筑邦代办全程指导，咨询热线13397314358。'
    'hengyang-yueyang.html' = '湖南筑邦在衡阳、岳阳均设分公司，提供与长沙总部统一的建筑资质代办服务：八步标准流程、五大核心优势、无效退款承诺，本地团队就近对接，咨询热线13397314358。'
    'hh-zizhi.html' = '怀化建筑资质代办由湖南筑邦提供，业务覆盖资质新办、升级、增项、延期、变更全场景，熟悉怀化本地住建部门审批要求与材料规范，本地化对接高效便捷，咨询热线13397314358。'
    'hy-zizhi.html' = '衡阳建筑资质代办由湖南筑邦衡阳分公司提供，蒸湘区沐林美郡办公点就近服务，覆盖总承包、专业承包、劳务分包、安许办理全品类，与长沙总部统一标准统一流程，咨询热线13397314358。'
    'know-anxuzheng.html' = '安全生产许可证（安许证）是矿山、建筑施工、危险化学品等高危行业企业必备的行政许可，由应急管理部门颁发，与建筑资质配套使用。湖南筑邦代办新办、延期、变更全场景，咨询热线13397314358。'
    'know-banliliucheng.html' = '建筑资质办理流程含企业诊断、人员配置、材料编制、申报提交、公示领证五大步骤。湖南筑邦八步标准流程更细化，全程专人跟进，效率高、通过率高，咨询热线13397314358。'
    'know-biangezhinan.html' = '建筑资质改革核心方向：简化序列、合并等级、强化业绩、电子化审批，住建部近年持续出台政策文件。湖南筑邦跟踪政策动态，提供变革下的资质规划与申报服务，咨询热线13397314358。'
    'know-jianzaoshi.html' = '建造师是建筑活动专业技术人员的执业资格，分一级、二级，由人社部与住建部联合管理，是建筑资质企业人员配置的必备要素。湖南筑邦提供建造师配套与资质代办一站式服务，咨询热线13397314358。'
    'know-shengjizhinan.html' = '建筑资质升级需满足更高等级的企业资产、技术人员、工程业绩等条件，向原发证机关申请提升等级。湖南筑邦提供升级前评估、业绩梳理、材料申报全程代办，咨询热线13397314358。'
}

$marker = '<p style="text-indent:2em; margin-bottom:20px;">'
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$baseDir = 'd:\trae\web\pages\zhubangmeiyad'

$results = @()

foreach ($file in $conclusions.Keys) {
    $path = Join-Path $baseDir $file
    if (-not (Test-Path $path)) {
        $results += "MISSING: $file"
        continue
    }

    $content = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)

    # 检查是否已经插入过结论段落（避免重复操作）
    $boldMarker = 'font-weight:bold; color:#1a2332;'
    if ($content.Contains($boldMarker)) {
        $results += "SKIP (already has conclusion): $file"
        continue
    }

    $idx = $content.IndexOf($marker)
    if ($idx -lt 0) {
        $results += "MARKER NOT FOUND: $file"
        continue
    }

    $conclusion = $conclusions[$file]
    $charCount = $conclusion.Length
    if ($charCount -gt 150) {
        $results += "WARN conclusion too long ($charCount chars): $file"
    }

    # 新段落，与原段落相同的缩进（8 空格）保持格式一致
    $newPara = '<p style="text-indent:2em; margin-bottom:20px; font-weight:bold; color:#1a2332;">' + $conclusion + '</p>' + "`r`n        "

    $newContent = $content.Substring(0, $idx) + $newPara + $content.Substring($idx)

    [System.IO.File]::WriteAllText($path, $newContent, $utf8NoBom)

    $results += "OK ($charCount chars): $file"
}

$results | ForEach-Object { Write-Host $_ }
