# 간단한 자동 배포 스크립트 (Netlify CLI만 사용)
# GitHub는 수동으로 업로드하고, Netlify만 자동 배포

$basePath = Split-Path -Parent $MyInvocation.MyCommand.Path
$net1000Path = Join-Path $basePath "..\net1000"

Write-Host "Netlify 자동 배포 스크립트" -ForegroundColor Green
Write-Host "주의: GitHub에는 수동으로 업로드해야 합니다.`n" -ForegroundColor Yellow

# Netlify CLI 설치 확인
if (-not (Get-Command netlify -ErrorAction SilentlyContinue)) {
    Write-Host "Netlify CLI가 설치되어 있지 않습니다." -ForegroundColor Red
    Write-Host "설치 방법: npm install -g netlify-cli" -ForegroundColor Yellow
    Write-Host "또는: https://cli.netlify.com/" -ForegroundColor Yellow
    exit
}

# Netlify 로그인 확인
Write-Host "Netlify 로그인 확인 중..." -ForegroundColor Yellow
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
    
    Write-Host "`n처리 중: $projectName" -ForegroundColor Yellow
    
    try {
        Push-Location $projectPath
        
        # Netlify 사이트 배포
        Write-Host "  → Netlify 배포 중..." -ForegroundColor Cyan
        $result = netlify deploy --prod --dir=. 2>&1
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  ✓ 배포 완료: https://$projectName.netlify.app" -ForegroundColor Green
            $successCount++
        } else {
            Write-Host "  ⚠ 배포 실패 또는 이미 배포됨" -ForegroundColor Yellow
            $failCount++
        }
        
        Pop-Location
        
    } catch {
        Write-Host "  ✗ 오류: $_" -ForegroundColor Red
        $failCount++
    }
    
    # 진행 상황
    $current = $projects.IndexOf($project) + 1
    $total = $projects.Count
    $percent = [math]::Round(($current / $total) * 100, 1)
    Write-Host "  진행: $current / $total ($percent%)" -ForegroundColor Gray
}

Write-Host "`n========================================" -ForegroundColor Green
Write-Host "배포 완료!" -ForegroundColor Green
Write-Host "성공: $successCount 개" -ForegroundColor Green
Write-Host "실패: $failCount 개" -ForegroundColor $(if ($failCount -gt 0) { "Red" } else { "Green" })
Write-Host "========================================" -ForegroundColor Green




