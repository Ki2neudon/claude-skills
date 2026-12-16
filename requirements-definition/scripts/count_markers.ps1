# 要件定義書の確定度を章ごとに数える道具
# 使い方: powershell -ExecutionPolicy Bypass -File count_markers.ps1 -Path <要件定義書.md>
# 数え方:
#   - 「## 0.」〜「## 7.」の章の中だけを数える（付録・凡例・前提の文は数えない）
#   - 表の行（見出し行と区切り行は除く）と、「- 」で始まる箇条書きを1項目とする
#   - 図（``` で囲んだ部分）は数えない
#   - 【要確認】【仮】は印の数を数え、印のない項目を「確定」とする
#   - 表の行で、1列目（項目名）以外がすべて空のものは「未記入」とする
#   - 優先度Aの未確定は、付録「未確定事項の一覧」の優先度列が A の行を数える
param([Parameter(Mandatory = $true)][string]$Path)

$lines = Get-Content -Encoding utf8 $Path
$chap = $null; $inCode = $false; $inAppendix = $false; $aCount = 0
$res = [ordered]@{}
$sep = '^\|[\s\-:\|]+$'

for ($i = 0; $i -lt $lines.Count; $i++) {
  $l = $lines[$i]
  if ($l -match '^## ([0-7])\.') { $chap = $Matches[1]; $inAppendix = $false; $res[$chap] = @{k = 0; p = 0; u = 0; e = 0}; continue }
  if ($l -match '^## 付録') { $chap = $null; $inAppendix = $true; continue }
  if ($l -match '^## ') { $chap = $null; $inAppendix = $false; continue }

  if ($inAppendix -and $l -match '^\|' -and $l -notmatch $sep) {
    $cells = $l.Trim('|').Split('|') | ForEach-Object { $_.Trim() }
    if ($cells -contains 'A') { $aCount++ }
    continue
  }
  if ($null -eq $chap) { continue }
  if ($l -match '^```') { $inCode = -not $inCode; continue }
  if ($inCode) { continue }

  $isItem = $false
  if ($l -match '^\|') {
    if ($l -match $sep) { continue }
    if ($i + 1 -lt $lines.Count -and $lines[$i + 1] -match $sep) { continue }
    $cells = @($l.Trim().Trim('|').Split('|') | ForEach-Object { $_.Trim() })
    $filled = @($cells | Select-Object -Skip 1 | Where-Object { $_ -ne '' })
    if ($filled.Count -eq 0) { $res[$chap].e += 1; continue }   # 項目名だけで中身が空の行
    $isItem = $true
  } elseif ($l -match '^- ') { $isItem = $true }
  if (-not $isItem) { continue }

  $u = ([regex]::Matches($l, '【要確認】')).Count
  $p = ([regex]::Matches($l, '【仮】')).Count
  $res[$chap].u += $u; $res[$chap].p += $p
  if ($u -eq 0 -and $p -eq 0) { $res[$chap].k += 1 }
}

$tk = 0; $tp = 0; $tu = 0; $te = 0
"| 章 | 確定 | 仮 | 未確定 | 未記入 |"
"|---|---|---|---|---|"
foreach ($c in $res.Keys) {
  "| {0}. | {1} | {2} | {3} | {4} |" -f $c, $res[$c].k, $res[$c].p, $res[$c].u, $res[$c].e
  $tk += $res[$c].k; $tp += $res[$c].p; $tu += $res[$c].u; $te += $res[$c].e
}
"| 合計 | $tk | $tp | $tu | $te |"
"（未記入：表の行で、項目名だけ書かれて中身が空のもの。ひな形のまま残っている箇所）"
""
"優先度Aの未確定（付録の一覧より）: $aCount 件"
$all = Get-Content -Raw -Encoding utf8 $Path
$qs = ([regex]::Matches($all, 'Q-(\d+)') | ForEach-Object { [int]$_.Groups[1].Value }) | Sort-Object -Unique
"本文に出てくる質問番号: " + ($qs -join ',')
