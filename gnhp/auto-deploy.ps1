# 자동 배포 스크립트 - GitHub + Netlify
# 모든 프로젝트를 자동으로 GitHub에 업로드하고 Netlify에 배포

$basePath = Split-Path -Parent $MyInvocation.MyCommand.Path
$net1000Path = Join-Path $basePath "..\net1000"
$githubUsername = Read-Host "GitHub 사용자명을 입력하세요"
$githubToken = Read-Host "GitHub Personal Access Token을 입력하세요 (gists, repo 권한 필요)"

Write-Host "`n자동 배포 시작..." -ForegroundColor Green
Write-Host "GitHub 사용자명: $githubUsername" -ForegroundColor Cyan

# GitHub CLI 설치 확인
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    Write-Host "`nGitHub CLI가 설치되어 있지 않습니다." -ForegroundColor Red
    Write-Host "설치 방법: winget install GitHub.cli" -ForegroundColor Yellow
    Write-Host "또는: https://cli.github.com/" -ForegroundColor Yellow
    exit
}

# GitHub 로그인 확인
Write-Host "`nGitHub 로그인 확인 중..." -ForegroundColor Yellow
gh auth status 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) {
    Write-Host "GitHub에 로그인합니다..." -ForegroundColor Yellow
    gh auth login
}

# Netlify CLI 설치 확인
if (-not (Get-Command netlify -ErrorAction SilentlyContinue)) {
    Write-Host "`nNetlify CLI가 설치되어 있지 않습니다." -ForegroundColor Red
    Write-Host "설치 방법: npm install -g netlify-cli" -ForegroundColor Yellow
    exit
}

# Netlify 로그인 확인
Write-Host "`nNetlify 로그인 확인 중..." -ForegroundColor Yellow
netlify status 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) {
    Write-Host "Netlify에 로그인합니다..." -ForegroundColor Yellow
    netlify login
}

if (-not (Test-Path $net1000Path)) {
    Write-Host "오류: net1000 폴더를 찾을 수 없습니다." -ForegroundColor Red
    exit
}

$projects = Get-ChildItem $net1000Path -Directory | Where-Object { $_.Name -match '^gnhp\d+$' } | Sort-Object { [int]($_.Name -replace 'gnhp', '') }

Write-Host "`n총 $($projects.Count) 개 프로젝트를 배포합니다." -ForegroundColor Green
$confirm = Read-Host "계속하시겠습니까? (Y/N)"
if ($confirm -ne 'Y' -and $confirm -ne 'y') {
    Write-Host "취소되었습니다." -ForegroundColor Yellow
    exit
}

$successCount = 0
$failCount = 0

foreach ($project in $projects) {
    $projectName = $project.Name
    $projectPath = $project.FullName
    $repoName = $projectName
    
    Write-Host "`n========================================" -ForegroundColor Cyan
    Write-Host "처리 중: $projectName" -ForegroundColor Yellow
    Write-Host "========================================" -ForegroundColor Cyan
    
    try {
        # 1. GitHub 저장소 생성
        Write-Host "[1/3] GitHub 저장소 생성 중..." -ForegroundColor Yellow
        gh repo create $repoName --private --source=$projectPath --remote=origin --push 2>&1 | Out-Null
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✓ GitHub 저장소 생성 완료" -ForegroundColor Green
        } else {
            Write-Host "⚠ 저장소가 이미 존재하거나 오류 발생" -ForegroundColor Yellow
        }
        
        # 2. Netlify 사이트 생성 및 배포
        Write-Host "[2/3] Netlify 배포 중..." -ForegroundColor Yellow
        Push-Location $projectPath
        
        # netlify.toml이 있는지 확인
        if (-not (Test-Path "netlify.toml")) {
            Write-Host "⚠ netlify.toml 파일이 없습니다. 생성합니다..." -ForegroundColor Yellow
            @"
[build]
  publish = "."
  
[[redirects]]
  from = "/*"
  to = "/index.html"
  status = 200
"@ | Out-File -FilePath "netlify.toml" -Encoding UTF8
        }
        
        # Netlify 사이트 초기화 및 배포
        netlify deploy --prod --dir=. --site=$projectName 2>&1 | Out-Null
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✓ Netlify 배포 완료: https://$projectName.netlify.app" -ForegroundColor Green
            $successCount++
        } else {
            Write-Host "⚠ Netlify 배포 실패 또는 이미 배포됨" -ForegroundColor Yellow
            $failCount++
        }
        
        Pop-Location
        
    } catch {
        Write-Host "✗ 오류 발생: $_" -ForegroundColor Red
        $failCount++
    }
    
    # 진행 상황 표시
    $current = $projects.IndexOf($project) + 1
    $total = $projects.Count
    Write-Host "`n진행 상황: $current / $total" -ForegroundColor Cyan
}

Write-Host "`n========================================" -ForegroundColor Green
Write-Host "배포 완료!" -ForegroundColor Green
Write-Host "성공: $successCount 개" -ForegroundColor Green
Write-Host "실패: $failCount 개" -ForegroundColor $(if ($failCount -gt 0) { "Red" } else { "Green" })
Write-Host "========================================" -ForegroundColor Green




