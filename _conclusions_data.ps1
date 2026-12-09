# 结论前置段落批量插入脚本
# 仅在 article-meta div 之后插入新段落，不修改任何已有正文

$conclusions = @{
  "know-shenmeshizizhi" = "建筑资质是建筑业企业承接工程的法定资格凭证，由住建部门按《建筑业企业资质标准》认定颁发，分施工总承包、专业承包、施工劳务三大序列，无资质不得承接工程。湖南筑邦专业代办建筑资质，咨询13397314358。"
  "know-yanqizhinan" = "建筑资质证书有效期5年，企业应在到期前60日提交延期申请，逾期未办将自动失效。延期需核查净资产、人员、业绩等条件。湖南筑邦提供建筑资质延期全流程代办，专员对接13397314358。"
  "know-zengxiangzhinan" = "资质增项是企业在已有资质基础上增加新类别，扩大承包范围。增项需满足相应类别的人员、净资产、业绩要求，按新办流程申报。湖南筑邦提供建筑资质增项代办，专线13397314358。"
  "ld-zizhi" = "娄底建筑资质代办首选湖南筑邦，专注娄底本地建企，提供总承包、专业承包、劳务分包资质新办、延期、增项、升级一站式代办服务，熟悉娄底住建审批流程。咨询13397314358。"
  "sy-zizhi" = "邵阳建筑资质代办找湖南筑邦，服务邵阳本地建企，覆盖总承包、专业承包、劳务分包资质新办、延期、增项全流程代办，熟悉邵阳审批要求。咨询专线13397314358。"
  "yy-zizhi" = "岳阳建筑资质代办湖南筑邦专业服务，覆盖岳阳市及下辖县区建企，提供总承包、专业承包、劳务分包资质新办、延期、增项代办，熟悉岳阳审批流程。咨询13397314358。"
  "yz-zizhi" = "永州建筑资质代办就找湖南筑邦，深耕永州本地市场，提供总承包、专业承包、劳务资质新办、延期、增项全流程代办，熟悉永州各区县审批要求。咨询专线13397314358。"
  "zizhi-anxuzheng" = "安全生产许可证是建筑企业施工必备证件，与建筑资质配套使用，无安许证不得施工。湖南筑邦提供建筑资质安许证新办、延期全流程代办，熟悉申报材料与审批流程。咨询13397314358。"
  "zizhi-biange" = "资质变革包括名称、地址、法人、注册资本等事项变更，需在变更后30日内办理资质证书变更手续。湖南筑邦提供建筑资质变革代办，全程专人对接。咨询13397314358。"
  "zizhi-jiaoyi" = "建筑资质交易需通过整体股权转让方式实现，涉及工商变更、资质变更、安许变更等多环节，操作复杂风险大。湖南筑邦提供建筑资质交易全流程代办与合规咨询，专线13397314358。"
  "zizhi-laowufenbao" = "劳务分包资质不分类别等级，企业取得后可承担各类劳务作业，是建筑劳务公司必备资质。湖南筑邦提供建筑劳务资质新办、延期全流程代办，熟悉备案制要求。咨询13397314358。"
  "zizhi-zengxiang" = "建筑资质增项是企业扩大承包范围的常用方式，需按新类别标准准备人员、业绩、净资产材料申报。湖南筑邦提供资质增项方案规划与全流程代办，专线13397314358。"
  "zizhi-zhuanyechengbao" = "专业承包资质共36个类别，分一级、二级、三级，企业可按业务方向选择申报。湖南筑邦提供建筑专业承包资质新办、延期、增项、升级全流程代办，熟悉各专业审批要求。咨询13397314358。"
  "zizhi-zongchengbao" = "施工总承包资质设12个类别，分特级、一级、二级、三级，是企业承接总包工程的法定凭证。湖南筑邦提供建筑总承包资质新办、升级、延期全流程代办，专线13397314358。"
}

$baseDir = "d:\trae\web\pages\zhubangmeiyad"
$utf8NoBom = New-Object System.Text.UTF8Encoding $false
$results = @()

foreach ($name in $conclusions.Keys) {
  $path = Join-Path $baseDir "$name.html"
  if (-not (Test-Path $path)) { $results += "[SKIP] $name - 文件不存在"; continue }

  # 用 ReadAllText 读取，保留原始换行符
  $content = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)

  # 防止重复插入：检查是否已有"结论前置"标记
  $marker = 'class="article-meta"'
  $metaPos = $content.IndexOf($marker)
  if ($metaPos -eq -1) { $results += "[SKIP] $name - 未找到 article-meta"; continue }

  # 找到 article-meta 行的结束 </div>
  $divClosePos = $content.IndexOf("</div>", $metaPos)
  if ($divClosePos -eq -1) { $results += "[SKIP] $name - 未找到 </div>"; continue }
  $afterDiv = $divClosePos + "</div>".Length

  # 判断换行符
  $eol = ""
  if ($content.Length -gt $afterDiv + 1 -and $content[$afterDiv] -eq "`r" -and $content[$afterDiv + 1] -eq "`n") {
    $eol = "`r`n"
  } elseif ($content.Length -gt $afterDiv -and $content[$afterDiv] -eq "`n") {
    $eol = "`n"
  } elseif ($content.Length -gt $afterDiv -and $content[$afterDiv] -eq "`r") {
    $eol = "`r"
  } else {
    $results += "[SKIP] $name - 未找到换行符"; continue
  }

  # 验证 article-meta 行之后紧跟的下一行是否是 <p 标签
  $lineStart = $afterDiv + $eol.Length
  $rest = $content.Substring($lineStart)
  $trimRest = $rest.TrimStart()
  if (-not $trimRest.StartsWith("<p")) {
    $results += "[SKIP] $name - article-meta 后不是 <p>: $($trimRest.Substring(0, [Math]::Min(50, $trimRest.Length)))"
    continue
  }

  # 防止重复：检查 article-meta 行之后是否已有结论段（font-weight:bold; color:#1a2332）
  $checkWindow = $content.Substring($afterDiv, [Math]::Min(500, $content.Length - $afterDiv))
  if ($checkWindow -match 'font-weight:bold;\s*color:#1a2332') {
    $results += "[SKIP] $name - 已存在结论段，跳过重复插入"
    continue
  }

  # 构造新段落（缩进与已有 <p> 一致：8 空格）
  $conclusion = $conclusions[$name]
  $newPara = "        <p style=""text-indent:2em; margin-bottom:20px; font-weight:bold; color:#1a2332;"">$conclusion</p>"

  # 在 article-meta 行的换行符之后插入新段落（保留原文换行符）
  $newContent = $content.Substring(0, $lineStart) + $newPara + $eol + $content.Substring($lineStart)

  # 验证字数（含标点）
  $charCount = $conclusion.Length
  $results += "[OK] $name - 字符数:$charCount - 已插入"

  [System.IO.File]::WriteAllText($path, $newContent, $utf8NoBom)
}

$results | ForEach-Object { Write-Host $_ }
