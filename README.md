# claude-skills

暮らしと仕事の作業を、質問に答えながら進められる Claude Code 用のスキル集です。

スキルは、Claude に作業の進め方を教える手順書です。入れておくと、「お出かけ先を提案して」のように話しかけるだけで、決まった手順で進めてくれます。スキルはすべて日本語で書いています。

## スキルの一覧

| スキル | できること | 話しかけ方の例 |
|---|---|---|
| [family-outing](family-outing/SKILL.md) | 家族の条件に合う外出先を5つ選び、1つずつ提案する | 「お出かけ先を提案して」 |
| [outing-plan](outing-plan/SKILL.md) | 残した候補とイベント情報から、1日のお出かけプランを作る | 「お出かけプランを作って」 |
| [shopping-support](shopping-support/SKILL.md) | 条件を整理しながら商品を探し、5件ほどに絞る | 「〇〇を探したい」 |
| [requirements-definition](requirements-definition/SKILL.md) | お客様の要望を整理し、質問リストと要件定義書を作る | 「要件定義書を作りたい」 |

`outing-plan` は、`family-outing` で残した候補を使います。2つを一緒に入れてください。

## 入れ方

必要なもの：[Claude Code](https://code.claude.com/docs/ja/overview) と Git

1. このリポジトリを手元にコピーします。

   ```
   git clone https://github.com/Ki2neudon/claude-skills.git
   ```

2. 使いたいスキルのフォルダを、次のどちらかに丸ごとコピーします。

   | 使いたい範囲 | コピー先 |
   |---|---|
   | すべての作業フォルダ | `~/.claude/skills/`（Windows は `C:\Users\<ユーザー名>\.claude\skills\`） |
   | 1つの作業フォルダだけ | `<作業フォルダ>/.claude/skills/` |

   コピー先のフォルダがなければ作ります。`.claude/skills/family-outing/SKILL.md` のような並びになれば完了です。

3. Claude Code を開き直し、上の例のように話しかけます。`/family-outing` のように、名前で呼び出すこともできます。

## 使う前に知っておいてほしいこと

- **保存先**：お出かけの2つのスキルは、作業中のフォルダに `お出かけ/` を作って保存します。変え方は、各 `SKILL.md` の「使うファイル」に書いています。
- **個人情報**：お出かけの2つのスキルが作るファイルには、家族の年齢や住んでいる市区町村が入ります。公開する場所には置かないでください。
- **お客様の情報**：`requirements-definition` を使う前に、資料を AI サービスで扱ってよいかを確かめてください。
- **情報の確認**：料金、営業時間、在庫などは変わります。行く前や買う前に、公式サイトや商品ページで確かめてください。
- **予約と購入**：お出かけと買い物のスキルは、予約や購入の操作をしません。ご自身で行ってください。
- **動作環境**：Windows 11 で作りました。Mac と Linux では試していません。`requirements-definition` の集計の道具は PowerShell 用です。使えないときは、手で数える手順に切り替わります。

## ライセンス

[MIT ライセンス](LICENSE)です。著作権の表示とライセンスの文を残せば、自由に使ったり、直したり、配ったりできます。
