#!/usr/bin/env bash
# Vercel pose-only build: keep the full app framework, ship only the pose library.
# Character / costume / portrait images and data are intentionally not copied to dist/.
set -euo pipefail

cd "$(dirname "$0")/.."

if command -v pnpm >/dev/null 2>&1; then
  pnpm build
else
  npm run build
fi

mkdir -p dist/thumbs dist/img dist/data/i18n/en dist/data/i18n/th
cp robots.txt sitemap.xml dist/

# Pose thumbnails/originals live as files directly under thumbs/ and img/,
# with depth maps under thumbs/depth/ and img/depth/.
find thumbs -maxdepth 1 -type f -exec cp {} dist/thumbs/ \;
cp -R thumbs/depth dist/thumbs/
find img -maxdepth 1 -type f -exec cp {} dist/img/ \;
cp -R img/depth dist/img/

cp data/pose-zh.json dist/data/
cp data/i18n/en/poses.json data/i18n/en/terms.json dist/data/i18n/en/
cp data/i18n/th/poses.json data/i18n/th/terms.json dist/data/i18n/th/

echo "dist ready (pose-only):"
du -sh dist
find dist -type f | wc -l
