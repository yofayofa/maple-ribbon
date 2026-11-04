# 結婚式 Web招待状

身内向けの結婚式Web招待状。HTML1枚（`index.html`）の静的サイトで、GitHub Pages（公開リポジトリ）で配信する。

## 構成

```
index.html          招待状本体。内容は <script> 内の CONFIG を編集する
images/             公開用画像（処理済みのみ置く）
videos/             公開用動画（処理済みのみ置く）
originals/          元の写真・動画（.gitignore 済み。絶対にコミットしない）
scripts/
  process-media.sh  originals/ → images/ videos/ へ変換（EXIF削除・リサイズ・圧縮）
  check-media.sh    コミット前チェック（GPS・サイズ・BGM確認の注意）
```

## 方針（必ず守る）

- **個人情報を保存しない**：出欠はフォーム入力 → LINE共有URL（`line.me/R/share?text=`）で新郎新婦に送る方式。サーバー・外部サービス・localStorage には何も保存しない。この方式を変えない
- **公開リポジトリ前提**：自宅住所・電話番号・メールアドレスはどこにも書かない
- **画像・動画は必ず `scripts/process-media.sh` を通してから images/ videos/ に置く**（EXIF/GPS削除のため）。originals/ のファイルを直接参照しない
- コミット前に `scripts/check-media.sh` を実行し、GPS情報が残っていないことを確認する
- 動画は1ファイル100MB未満（GitHubの上限）。長い場合はYouTube限定公開にして `CONFIG.video.youtubeId` を使う
- 動画BGMに市販曲は使わない（ネット公開は著作権的にNG）
- `<meta name="robots" content="noindex, nofollow">` は消さない
- 外部依存は Google Fonts のみ。ビルド工程は入れない（HTML1枚のまま）

## 編集時の注意

- `og:image` は JS では反映されないので `<head>` に公開後の絶対URLを直接書く
  - 形式: `https://<ユーザー名>.github.io/<リポジトリ名>/images/ogp.jpg`（1200×630推奨）
- スマホ表示が主。変更後は幅375px前後で崩れがないか確認する
- ローカル確認: `python3 -m http.server 8000` → http://localhost:8000

## git 設定

- コミットメールは GitHub の noreply アドレスを使う（リポジトリ単位で設定）
  ```bash
  git config user.email "<数字>+<ユーザー名>@users.noreply.github.com"
  ```
- 式が終わったらリポジトリごと削除する（履歴にも画像が残るため、ファイル削除では不十分）

## 公開手順

1. `gh repo create <推測されにくい名前> --public --source=. --push`
2. Settings → Pages → Branch: `main` / `(root)` → Save
3. 公開URLで表示・LINE回答ボタン・地図リンク・LINEプレビューを確認
