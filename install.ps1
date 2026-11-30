# Hexaphase installer for Windows - no Node, Python or other runtime needed.
#
#   Current folder:
#     irm https://divyekksoni.github.io/hexaphase/install.ps1 | iex
#
#   Into a new folder:
#     & ([scriptblock]::Create((irm https://divyekksoni.github.io/hexaphase/install.ps1))) my-project
#
# Existing files are never overwritten.
param([string]$Target = ".")

$ErrorActionPreference = "Stop"
$Repo   = if ($env:HEXAPHASE_REPO)   { $env:HEXAPHASE_REPO }   else { "divyekksoni/hexaphase" }
$Branch = if ($env:HEXAPHASE_BRANCH) { $env:HEXAPHASE_BRANCH } else { "main" }
$Source = if ($env:HEXAPHASE_SOURCE) { $env:HEXAPHASE_SOURCE } else { "https://codeload.github.com/$Repo/zip/refs/heads/$Branch" }

$Tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("hexaphase-" + [guid]::NewGuid())
New-Item -ItemType Directory -Path $Tmp | Out-Null

try {
    Write-Host "Downloading Hexaphase template..."
    $Zip = Join-Path $Tmp "hexaphase.zip"
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest -Uri $Source -OutFile $Zip -UseBasicParsing
    Expand-Archive -Path $Zip -DestinationPath $Tmp -Force

    # The archive unpacks to <repo>-<branch>\; the structure lives in its template\ folder.
    $Src = Get-ChildItem -Path $Tmp -Directory |
           ForEach-Object { Join-Path $_.FullName "template" } |
           Where-Object { Test-Path $_ } | Select-Object -First 1
    if (-not $Src) { throw "template folder not found in $Repo@$Branch." }

    New-Item -ItemType Directory -Path $Target -Force | Out-Null
    $TargetFull = (Resolve-Path $Target).Path
    Write-Host ""
    Write-Host "Hexaphase ready in $TargetFull" -ForegroundColor Green
    Write-Host ""

    Get-ChildItem -Path $Src -Recurse -Directory | ForEach-Object {
        $rel = $_.FullName.Substring($Src.Length).TrimStart('\', '/')
        New-Item -ItemType Directory -Path (Join-Path $TargetFull $rel) -Force | Out-Null
    }
    Get-ChildItem -Path $Src -Recurse -File | Sort-Object FullName | ForEach-Object {
        $rel  = $_.FullName.Substring($Src.Length).TrimStart('\', '/')
        $dest = Join-Path $TargetFull $rel
        if (Test-Path $dest) {
            Write-Host "  = $rel (exists, kept)"
        } else {
            Copy-Item $_.FullName $dest
            Write-Host "  + $rel"
        }
    }

    Write-Host @"

Next steps:
  1. Open the project in your AI tool (Claude Code, Cursor, Copilot, ...)
  2. Tell the AI: "Hexaphase Session Start"
  3. Start planning in 1-Planning\

Docs: https://github.com/$Repo
"@
}
finally {
    Remove-Item -Recurse -Force $Tmp -ErrorAction SilentlyContinue
}
