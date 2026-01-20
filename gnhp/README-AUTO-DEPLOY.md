# 자동 배포 가이드

999개 프로젝트를 자동으로 GitHub와 Netlify에 배포하는 방법입니다.

## 방법 1: 간단한 방법 (Netlify만 자동화)

### 준비사항
1. **Netlify CLI 설치**
   ```bash
   npm install -g netlify-cli
   ```

2. **Netlify 로그인**
   ```bash
   netlify login
   ```

### 사용 방법
1. `auto-deploy-simple.ps1` 파일 실행
2. 스크립트가 자동으로 모든 프로젝트를 Netlify에 배포
3. GitHub는 수동으로 업로드 (또는 방법 2 사용)

## 방법 2: 완전 자동화 (GitHub + Netlify)

### 준비사항
1. **GitHub CLI 설치**
   ```bash
   winget install GitHub.cli
   # 또는 https://cli.github.com/
   ```

2. **Netlify CLI 설치**
   ```bash
   npm install -g netlify-cli
   ```

3. **GitHub Personal Access Token 생성**
   - GitHub → Settings → Developer settings → Personal access tokens
   - `repo`, `gists` 권한 필요

4. **로그인**
   ```bash
   gh auth login
   netlify login
   ```

### 사용 방법
1. `auto-deploy.ps1` 파일 실행
2. GitHub 사용자명과 토큰 입력
3. 자동으로 모든 프로젝트 배포

## 방법 3: GitHub Actions 사용 (고급)

각 프로젝트의 `.github/workflows/deploy.yml` 파일을 생성하면 자동 배포됩니다.

## 추천 방법

**처음 배포**: 방법 2 (완전 자동화)
- 한 번에 모든 프로젝트 배포
- 시간 절약

**업데이트만**: 방법 1 (Netlify만)
- GitHub는 이미 업로드되어 있음
- Netlify만 재배포

## 주의사항

- 999개 프로젝트 배포에는 시간이 오래 걸립니다 (약 1-2시간)
- GitHub 무료 플랜은 시간당 API 요청 제한이 있습니다
- Netlify 무료 플랜은 사이트 수 제한이 있을 수 있습니다

## 문제 해결

### GitHub CLI 오류
```bash
gh auth refresh
```

### Netlify CLI 오류
```bash
netlify logout
netlify login
```

### 배포 실패 시
- 개별 프로젝트 폴더에서 수동 배포:
  ```bash
  cd net1000/gnhp2
  netlify deploy --prod
  ```




