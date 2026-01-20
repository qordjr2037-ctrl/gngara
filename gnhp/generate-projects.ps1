# 강남하이퍼블릭 프로젝트 자동 생성 스크립트
# gnhp2 ~ gnhp1000까지 프로젝트 생성 (net1000 폴더에 모음)

$basePath = Split-Path -Parent $MyInvocation.MyCommand.Path
$templatePath = $basePath
$outputFolder = Join-Path $basePath "..\net1000"

Write-Host "강남하이퍼블릭 프로젝트 생성 시작..." -ForegroundColor Green
Write-Host "출력 폴더: $outputFolder" -ForegroundColor Cyan

# net1000 폴더 생성
if (-not (Test-Path $outputFolder)) {
    New-Item -ItemType Directory -Path $outputFolder -Force | Out-Null
    Write-Host "net1000 폴더 생성 완료" -ForegroundColor Green
}

# 템플릿 파일 목록
$filesToCopy = @("index.html", "styles.css", "script.js", "netlify.toml", ".gitignore", "robots.txt", "sitemap.xml", "p1.jpg", "p2.jpg", "p3.jpg", "p4.jpg", "p5.jpg", "p6.jpg")

# 2부터 1000까지 프로젝트 생성
for ($i = 2; $i -le 1000; $i++) {
    $projectName = "gnhp$i"
    $projectPath = Join-Path $outputFolder $projectName
    $domain = "https://$projectName.netlify.app"
    
    Write-Host "생성 중: $projectName ($i/999)" -ForegroundColor Yellow
    
    # 프로젝트 폴더 생성
    if (-not (Test-Path $projectPath)) {
        New-Item -ItemType Directory -Path $projectPath -Force | Out-Null
    }
    
    # 파일 복사
    foreach ($file in $filesToCopy) {
        $sourceFile = Join-Path $templatePath $file
        $destFile = Join-Path $projectPath $file
        
        if (Test-Path $sourceFile) {
            Copy-Item $sourceFile $destFile -Force
        }
    }
    
    # index.html의 도메인 변경
    $indexFile = Join-Path $projectPath "index.html"
    if (Test-Path $indexFile) {
        $content = Get-Content $indexFile -Raw -Encoding UTF8
        $content = $content -replace "https://gnhp1\.netlify\.app", $domain
        $content = $content -replace "gnhp1\.netlify\.app", "$projectName.netlify.app"
        Set-Content $indexFile $content -Encoding UTF8 -NoNewline
    }
    
    # robots.txt의 도메인 변경
    $robotsFile = Join-Path $projectPath "robots.txt"
    if (Test-Path $robotsFile) {
        $content = Get-Content $robotsFile -Raw -Encoding UTF8
        $content = $content -replace "https://gnhp1\.netlify\.app", $domain
        Set-Content $robotsFile $content -Encoding UTF8 -NoNewline
    }
    
    # sitemap.xml의 도메인 변경
    $sitemapFile = Join-Path $projectPath "sitemap.xml"
    if (Test-Path $sitemapFile) {
        $content = Get-Content $sitemapFile -Raw -Encoding UTF8
        $content = $content -replace "https://gnhp1\.netlify\.app", $domain
        Set-Content $sitemapFile $content -Encoding UTF8 -NoNewline
    }
}

Write-Host "`n완료! gnhp2 ~ gnhp1000 프로젝트가 생성되었습니다." -ForegroundColor Green
Write-Host "생성된 프로젝트 위치: $outputFolder" -ForegroundColor Cyan
Write-Host "총 999개 프로젝트가 net1000 폴더에 생성되었습니다." -ForegroundColor Green

