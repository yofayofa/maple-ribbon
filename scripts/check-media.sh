#!/usr/bin/env bash
# コミット前チェック：公開ファイルに位置情報などが残っていないか確認
# 必要: exiftool
set -uo pipefail
cd "$(dirname "$0")/.."

ng=0
shopt -s nullglob nocaseglob
files=(images/*.{jpg,jpeg,png,webp} videos/*.{mp4,mov})

if [ ${#files[@]} -eq 0 ]; then
  echo "images/ videos/ に対象ファイルなし"; exit 0
fi

for f in "${files[@]}"; do
  if exiftool -q -q -GPS:all -Keys:GPSCoordinates -UserData:GPSCoordinates "$f" | grep -q .; then
    echo "✗ GPS情報あり: $f"; ng=1
  fi
  size=$(du -m "$f" | cut -f1)
  if [ "$size" -ge 100 ]; then
    echo "✗ 100MB以上（GitHubに置けない）: $f"; ng=1
  fi
done

# 自宅情報っぽい文字列が index.html に無いか（簡易）
if grep -nE '[0-9]{2,4}-[0-9]{2,4}-[0-9]{4}|@[a-z0-9.-]+\.(com|jp|net)' index.html | grep -v noreply; then
  echo "✗ 電話番号/メールらしき文字列が index.html にあります"; ng=1
fi

if [ $ng -eq 0 ]; then
  echo "✓ OK（${#files[@]} ファイル）"
  echo "  目視でも確認: 背景に自宅外観・表札・車のナンバー等が写っていないか / 動画BGMは市販曲でないか"
fi
exit $ng
