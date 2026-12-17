# Pehle GitHub par EMPTY repo banayein (naam: devops-lab-3, Public). Phir:  .\scripts\git_init_push.ps1
param([string]$RepoUrl = "https://github.com/Zain-Qureshi-AI/devops-lab-3.git")
if (-not (Test-Path .git)) { git init }
if (-not (git config user.name)) { git config user.name "fa23-bai-003"; git config user.email "fa23-bai-003@students.local" }
git branch -M main
git add .
git commit -m "Initial commit: portal, tests, Jenkinsfile, receiver"
git remote remove origin 2>$null
git remote add origin $RepoUrl
git push -u origin main
