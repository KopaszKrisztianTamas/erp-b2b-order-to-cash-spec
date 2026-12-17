# hydrate_docs.ps1 - ERP B2B Docs-as-Code & Diagram Hydration Script
$RepoRoot = $PSScriptRoot
$OutDir = Join-Path $RepoRoot "Daily_Docs_Hydration"
if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory -Path $OutDir | Out-Null }

$Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$OutFile = Join-Path $OutDir "Napi_Docs_Allapot_$Timestamp.txt"

$TextFiles = Get-ChildItem -Path $RepoRoot -Recurse -Include *.md, *.yaml, *.yml, *.bpmn |
    Where-Object { $_.FullName -notmatch "\\(\.git|Daily_Docs_Hydration)\\" }

$Content = @("=== ERP B2B O2C DOCS HYDRATION ($Timestamp) ===`n")
$LastCommit = git -C $RepoRoot log -1 --oneline
$Content += "LAST COMMIT: $LastCommit`n"

foreach ($File in $TextFiles) {
    $RelPath = $File.FullName.Substring($RepoRoot.Length + 1)
    $Content += "`n=== FILE: $RelPath ==="
    $Content += Get-Content -Path $File.FullName -Raw -Encoding UTF8
}

# .drawio.svg fajlokbol kinyeri a diagram szoveges elemeit (nyers SVG path koordinatak nelkul)
$SvgFiles = Get-ChildItem -Path $RepoRoot -Recurse -Filter *.drawio.svg |
    Where-Object { $_.FullName -notmatch "\\(\.git|Daily_Docs_Hydration)\\" }

foreach ($Svg in $SvgFiles) {
    $RelPath = $Svg.FullName.Substring($RepoRoot.Length + 1)
    $RawXml = Get-Content -Path $Svg.FullName -Raw -Encoding UTF8
    $Labels = [regex]::Matches($RawXml, '(?<=value=")[^"]+(?=")') | ForEach-Object { $_.Value } | Where-Object { $_ -ne "" }
    $Content += "`n=== DIAGRAM LABELS: $RelPath ==="
    $Content += ($Labels -join " | ")
}

$Content | Out-File -FilePath $OutFile -Encoding UTF8
Write-Host "Kesz! Feltoltheto allapotfajl: $OutFile" -ForegroundColor Green