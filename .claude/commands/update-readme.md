# Update README Formulae Table

`Formula/` ディレクトリ内のすべての `.rb` ファイルを走査し、README.md の `## Formulae` テーブルを最新の状態に同期する。

## 手順

1. `Formula/*.rb` を Glob で列挙する
2. 各ファイルを Read し、以下のフィールドを抽出する
   - **formula name**: ファイル名のベース（拡張子なし）
   - **desc**: `desc "..."` の値
   - **version**: `version "..."` の値
3. formula name のアルファベット順にソートする
4. README.md を Read し、`## Formulae` セクションのテーブル（ヘッダー行 + データ行）を特定する
5. 抽出した情報から新しいテーブルを生成する

   テーブル形式:
   ```
   | Formula | Description | Version |
   | --- | --- | --- |
   | [<name>](Formula/<name>.rb) | <desc> | <version> |
   ```

6. Edit で README.md のテーブル部分のみを置換する（それ以外のセクションは変更しない）

## Definition of Done（終了条件）

以下をすべて満たしたら作業完了とする。

- [ ] README.md の `## Formulae` テーブルに、`Formula/` 配下の **全 `.rb` ファイル** に対応する行が存在する
- [ ] テーブルの行数（ヘッダー2行を除く）が `Formula/*.rb` のファイル数と一致する
- [ ] 各行の formula リンク `[<name>](Formula/<name>.rb)` が実際のファイルパスと一致する
- [ ] 各行の description が対応する formula の `desc` フィールドと完全一致する
- [ ] 各行の version が対応する formula の `version` フィールドと完全一致する
- [ ] テーブル行が formula name のアルファベット順に並んでいる
- [ ] `## Formulae` セクション以外（Usage セクション等）は変更されていない
- [ ] Bash で `grep -c '^|' README.md` の結果が「formulaファイル数 + 2（ヘッダー行）」と一致する

## 注意事項

- formula ファイルを削除した場合も、対応するテーブル行を削除して同期すること
- `version` が `on_macos`/`on_linux` ブロック内にある場合はトップレベルの `version "..."` を使用する
- ファイル名とクラス名が異なっていても、ファイル名ベースをリンクに使う
