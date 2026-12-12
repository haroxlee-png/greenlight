# greenlight — 돈의 신호등

Where choices become results.

바다정원 & 태류 제작. 시장 4대 지표(VIX, WTI, 미 국채 10년물, 원/달러)를 묶어
100점 만점 자체 모델로 판정하는 신호등 웹앱입니다. 단일 HTML 파일, 외부 의존 없음.

- 공개 주소: https://haroxlee-png.github.io/greenlight/
- 원본: `mini-apps/money-traffic-light/index.html` (Pickle 미니앱)

## 수정·재배포

GitHub Pages는 이 저장소의 **`gh-pages` 브랜치**에서 게시됩니다.
그래서 `main`과 `gh-pages`를 같은 내용으로 함께 올려야 공개 주소에 반영됩니다.
`deploy.sh`가 두 브랜치 푸시를 한 번에 처리합니다.

```bash
# 1) 원본을 고친 뒤 (또는 고친 파일을 인자로 넘겨)
cd repos/greenlight && ./deploy.sh
#    다른 파일을 배포하려면: ./deploy.sh <HTML 경로>
```

수동으로 할 때:

```bash
cp mini-apps/money-traffic-light/index.html repos/greenlight/index.html
cd repos/greenlight && git add -A && git commit -m "update"
git push origin main && git push origin main:gh-pages
```

반영까지 보통 15~60초 걸립니다.
