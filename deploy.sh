#!/usr/bin/env bash
# greenlight 재배포 스크립트
# 사용법: ./deploy.sh [원본 HTML 경로]
#   기본 원본: /workspace/mini-apps/money-traffic-light/index.html
# GitHub Pages가 gh-pages 브랜치에서 게시되므로 main과 gh-pages 양쪽에 푸시한다.
set -euo pipefail
SRC="${1:-/workspace/mini-apps/money-traffic-light/index.html}"
cd "$(dirname "$0")"
cp "$SRC" index.html
git add -A
if git diff --cached --quiet; then
  echo "변경 없음 — 푸시 생략"
  exit 0
fi
git commit -m "update $(date '+%Y-%m-%d %H:%M')"
git push origin main
git push origin main:gh-pages
echo "푸시 완료 — https://haroxlee-png.github.io/greenlight/ (반영까지 15~60초)"
