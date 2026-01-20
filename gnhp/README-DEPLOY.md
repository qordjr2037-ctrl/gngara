# 강남하이퍼블릭 프로젝트 배포 가이드

## 프로젝트 자동 생성 방법

### 방법 1: PowerShell 스크립트 실행 (권장)

1. `generate-projects.ps1` 파일을 우클릭
2. "PowerShell로 실행" 선택
3. 또는 PowerShell에서 실행:
   ```powershell
   .\generate-projects.ps1
   ```

### 방법 2: 배치 파일 실행

1. `generate-projects.bat` 파일을 더블클릭
2. 자동으로 모든 프로젝트가 생성됩니다

## 생성되는 프로젝트

- gnhp2 ~ gnhp1000 (총 999개 프로젝트)
- 각 프로젝트는 독립적인 Netlify 사이트로 배포 가능
- 도메인: https://gnhp2.netlify.app ~ https://gnhp1000.netlify.app

## GitHub에 업로드하는 방법

### 각 프로젝트를 개별 저장소로 업로드

1. GitHub에서 새 저장소 생성 (예: gnhp2, gnhp3, ...)
2. 각 프로젝트 폴더를 해당 저장소에 업로드
3. Netlify에서 GitHub 저장소 연결
4. 자동 배포 완료

### 또는 단일 저장소에 모든 프로젝트 업로드

1. GitHub에 하나의 저장소 생성
2. 각 프로젝트를 하위 폴더로 업로드
3. Netlify에서 각 폴더를 개별 사이트로 설정

## Netlify 배포 설정

각 프로젝트를 Netlify에 배포할 때:

1. **새 사이트 추가** → **GitHub에서 가져오기**
2. 저장소 선택
3. **빌드 설정**:
   - 빌드 명령: (비워두기)
   - 게시 디렉토리: `/` (또는 프로젝트 폴더명)
4. **사이트 이름**: gnhp2, gnhp3, ... (자동으로 도메인 생성)

## 주의사항

- 각 프로젝트는 약 300KB ~ 1MB 정도의 용량을 차지합니다
- 999개 프로젝트 = 약 300MB ~ 1GB의 저장 공간 필요
- GitHub 무료 플랜은 저장소당 1GB 제한이 있습니다

## 빠른 배포 팁

Netlify CLI를 사용하면 더 빠르게 배포할 수 있습니다:

```bash
npm install -g netlify-cli
cd gnhp2
netlify deploy --prod
```




