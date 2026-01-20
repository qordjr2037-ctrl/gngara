# 강남하이퍼블릭 웹사이트

강남하이퍼블릭 소개 및 정보 제공을 위한 정적 웹사이트 프로젝트입니다.

## 프로젝트 정보

- **사이트**: https://gnhp1.netlify.app/
- **언어**: 한국어
- **기술 스택**: HTML, CSS, JavaScript
- **배포**: Netlify

## 주요 기능

- 반응형 디자인
- SEO 최적화 (메타 태그, 구조화된 데이터)
- Google Search Console 연동 준비
- 사진 갤러리
- FAQ 섹션
- 용어 정리 섹션

## 파일 구조

```
gnhp/
├── index.html          # 메인 HTML 파일
├── styles.css          # 스타일시트
├── script.js           # JavaScript 파일
├── robots.txt          # 검색 엔진 크롤러 설정
├── sitemap.xml         # 사이트맵
├── netlify.toml        # Netlify 배포 설정
├── p1.jpg ~ p6.jpg     # 갤러리 이미지
└── README.md           # 이 파일
```

## 로컬 개발

이 프로젝트는 정적 웹사이트이므로 간단한 HTTP 서버로 실행할 수 있습니다:

```bash
# Python 3 사용 시
python -m http.server 8000

# Node.js (http-server) 사용 시
npx http-server

# 또는 VS Code의 Live Server 확장 사용
```

브라우저에서 `http://localhost:8000` 접속

## 배포

### Netlify 배포

1. Netlify CLI 설치:
   ```bash
   npm install -g netlify-cli
   ```

2. Netlify 로그인:
   ```bash
   netlify login
   ```

3. 배포:
   ```bash
   netlify deploy --prod
   ```

### GitHub Pages 배포

1. GitHub 저장소에 코드 업로드
2. Settings → Pages → Source에서 브랜치 선택
3. 자동으로 배포됩니다

## Google Search Console 설정

`index.html` 파일의 `<head>` 섹션에 Google Search Console 인증 코드를 추가하세요:

```html
<meta name="google-site-verification" content="YOUR_VERIFICATION_CODE" />
```

## 라이선스

© 2024 강남하이퍼블릭. All rights reserved.
