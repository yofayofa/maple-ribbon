#!/usr/bin/env bash
# originals/ の写真・動画を公開用に変換して images/ videos/ に出力する
#   - 画像: EXIF(GPS含む)削除、長辺1600px、JPEG品質80
#   - 動画: メタデータ削除、720p、H.264/AAC、faststart
# 必要: ImageMagick (magick), ffmpeg
#   macOS: brew install imagemagick ffmpeg exiftool
set -euo pipefail
cd "$(dirname "$0")/.."

shopt -s nullglob nocaseglob

for f in originals/*.{jpg,jpeg,png,heic,webp}; do
  name="$(basename "${f%.*}")"
  out="images/${name}.jpg"
  magick "$f" -auto-orient -strip -resize '1600x1600>' -quality 80 "$out"
  echo "image: $f -> $out"
done

for f in originals/*.{mp4,mov,m4v}; do
  name="$(basename "${f%.*}")"
  out="videos/${name}.mp4"
  ffmpeg -y -loglevel error -i "$f" \
    -map_metadata -1 -vf "scale=-2:720" \
    -c:v libx264 -preset veryfast -crf 28 \
    -c:a aac -b:a 128k -movflags +faststart "$out"
  size=$(du -m "$out" | cut -f1)
  echo "video: $f -> $out (${size}MB)"
  if [ "$size" -ge 95 ]; then
    echo "  ⚠ 100MB上限に近い/超過。CRFを上げるか YouTube限定公開を検討" >&2
  fi
done

echo "完了。続けて scripts/check-media.sh を実行してください"
