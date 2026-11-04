# Wedding Invitation

## 使い方

1. `index.html` の `CONFIG` を書き換える
2. 写真・動画を `originals/` に入れて `./scripts/process-media.sh`
3. `./scripts/check-media.sh` で GPS 等が残っていないか確認
4. `python3 -m http.server 8000` でローカル確認
5. GitHub に push して Pages を有効化

詳細は CLAUDE.md を参照。
