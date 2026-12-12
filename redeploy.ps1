# Moves the latest downloaded index.html into this folder and pushes it to GitHub Pages.
# Usage, from PowerShell inside C:\Users\cam\capstone-checklist:
#   .\redeploy.ps1 "what changed"

param([string]$Message = "update checklist")

$here = $PSScriptRoot
$download = Join-Path $env:USERPROFILE "Downloads\index.html"

if (Test-Path $download) {
    Move-Item $download (Join-Path $here "index.html") -Force
    Write-Host "Moved new index.html from Downloads."
} else {
    Write-Host "No index.html in Downloads, pushing what is already here."
}

Set-Location $here
git add index.html
git commit -m $Message
git push
Write-Host "Pushed. GitHub Pages updates in a minute or two."
