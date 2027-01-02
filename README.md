# K386 Apps — Homebrew tap

macOS 用の無料アプリ [K386 Apps](https://k386.sub.jp/) を Homebrew で入れるための tap です。

```sh
brew tap kenji-miygauchi/apps
brew install --cask whisper-local
```

| cask | アプリ | 対応 |
|---|---|---|
| `claudeck` | [ClauDeck](https://k386.sub.jp/ClauDeck/) — Claude Code・Codex の承認を Stream Deck のキーで | macOS 13+・Apple シリコン |
| `maildeck` | [MailDeck](https://k386.sub.jp/MailDeck/) — 複数の Google アカウントを同時に | macOS 13+・Apple シリコン |
| `icrec` | [icRec](https://k386.sub.jp/icRec/) — 録音の取り込み・文字起こし・整理 | macOS 14+ |
| `whisper-local` | [Whisper Local](https://k386.sub.jp/whisper/) — Mac の中だけで文字起こし | macOS 14+・Apple シリコン |
| `soundswitch` | [SoundSwitch](https://k386.sub.jp/SoundSwitch/) — スピーカー・マイクの切り替え | macOS 14+ |
| `refocus` | [Refocus](https://k386.sub.jp/Refocus/) — 20 分ごとの目の休憩タイマー | macOS 12+ |
| `quotadesk` | [Quota Desk](https://k386.sub.jp/QuotaDesk/) — Codex・Claude・Antigravity の残り枠をウィジェットで | macOS 14+・Apple シリコン |
| `mouse-halo` | [Mouse Halo](https://k386.sub.jp/MouseHalo/) — マウスポインターのまわりに光の輪 | macOS 14+・Apple シリコン |
| `honyaku` | [Honyaku](https://k386.sub.jp/Honyaku/) — 選んだ文章や画面の一部をメニューバーで翻訳 | macOS 15+・Apple シリコン |
| `kotobasync` | [ことばシンク](https://k386.sub.jp/KotobaSync/) — 動画の文字起こしから日本語字幕への翻訳・見直しまで | macOS 15+・Apple シリコン |
| `picklio` | [Picklio](https://k386.sub.jp/Picklio/) — YouTube・YouTube Music・TVer・ABEMA・radiko を見る・聴くプレイヤー | macOS 14+・Apple シリコン |
| `movie-metadata` | [Movie Metadata](https://k386.sub.jp/MovieMetadata/) — 映画や番組の情報を探して動画（MP4）に書き込む | macOS 14+・Apple シリコン |
| `aimccap` | [AIMCCap](https://k386.sub.jp/AIMCCap/) — SwitchBot AIマインドクリップの録音を Mac に保存（非公式） | macOS 14+・Apple シリコン |
| `screenreader` | [ScreenReader](https://k386.sub.jp/ScreenReader/) — 画面の範囲を囲んで、その中の文字を読み上げ | macOS 14+・Apple シリコン |
| `scwcap` | [SCWCap](https://k386.sub.jp/SCWCap/) — Anker soundcore Work の録音を Mac に保存（非公式） | macOS 14+・Apple シリコン |
| `musicdeck` | [MusicDeck](https://k386.sub.jp/MusicDeck/) — 言葉から、Mac の中の ACE Music で曲を作る | macOS 15+・Apple シリコン |
| `screencap` | [ScreenCap](https://k386.sub.jp/ScreenCap/) — 画面を録画し、クリックに合わせて自動ズーム | macOS 15+・Apple シリコン |
| `macmuse` | [MacMuse](https://k386.sub.jp/MacMuse/) — 自分のミューズと、クリックか呼びかけですぐ声で話す（非公式） | macOS 14+・Apple シリコン |
| `touchsync` | [TouchSync](https://k386.sub.jp/TouchSync/) — 外付けタッチディスプレイの操作を、触れた画面に合わせる | macOS 13+・Apple シリコン |

どのアプリも Apple の公証を受けた DMG を、公式サイト（k386.sub.jp）から取得します。Mac でやりたいことから方法を比べるときは、[Mac の使い方の手引き](https://k386.sub.jp/howto/)をご覧ください。

## English

A Homebrew tap for [K386 Apps](https://k386.sub.jp/en/), free macOS apps by independent developer K386 (Japan). All apps are free, with no ads, no paid tiers and no account. Each cask downloads an Apple-notarized DMG from the official site, k386.sub.jp. Most apps can switch their interface between English and Japanese (the ones made for Japanese content stay Japanese); every app has an English overview page.

```sh
brew tap kenji-miygauchi/apps
brew install --cask whisper-local
```

| cask | App | Requires |
|---|---|---|
| `claudeck` | [ClauDeck](https://k386.sub.jp/ClauDeck/en/) — see Claude Code, Codex and Antigravity status on Elgato Stream Deck keys and approve with a key | macOS 13+, Apple silicon |
| `maildeck` | [MailDeck](https://k386.sub.jp/MailDeck/en/) — keep Gmail, Calendar, Keep and Contacts of several Google accounts open at once | macOS 13+, Apple silicon |
| `icrec` | [icRec](https://k386.sub.jp/icRec/en/) — import IC recorder and Voice Memos recordings, transcribe and summarize them on your Mac | macOS 14+ |
| `whisper-local` | [Whisper Local](https://k386.sub.jp/whisper/en/) — on-device transcription and dictation; speak prompts to ChatGPT or Claude, cleaned up by Apple Intelligence | macOS 14+, Apple silicon |
| `soundswitch` | [SoundSwitch](https://k386.sub.jp/SoundSwitch/en/) — switch speakers, headphones and microphones from the menu bar or with a keyboard shortcut | macOS 14+ |
| `refocus` | [Refocus](https://k386.sub.jp/Refocus/en/) — eye-break reminders every 20 minutes | macOS 12+ |
| `quotadesk` | [Quota Desk](https://k386.sub.jp/QuotaDesk/en/) — remaining Codex, Claude and Antigravity usage limits in desktop widgets | macOS 14+, Apple silicon |
| `mouse-halo` | [Mouse Halo](https://k386.sub.jp/MouseHalo/en/) — a glowing ring around the mouse pointer and ripples on clicks | macOS 14+, Apple silicon |
| `honyaku` | [Honyaku](https://k386.sub.jp/Honyaku/en/) — translate selected text or any area of the screen on your Mac with Apple's translation | macOS 15+, Apple silicon |
| `kotobasync` | [KotobaSync](https://k386.sub.jp/KotobaSync/en/) — make Japanese subtitles for videos, from transcription to translation and review | macOS 15+, Apple silicon |
| `picklio` | [Picklio](https://k386.sub.jp/Picklio/en/) — a player for watching and listening to YouTube, YouTube Music, TVer, ABEMA and radiko | macOS 14+, Apple silicon |
| `movie-metadata` | [Movie Metadata](https://k386.sub.jp/MovieMetadata/en/) — look up film and show details and write them into your MP4 videos | macOS 14+, Apple silicon |
| `aimccap` | [AIMCCap](https://k386.sub.jp/AIMCCap/en/) — save SwitchBot AI MindClip recordings to your Mac (unofficial) | macOS 14+, Apple silicon |
| `screenreader` | [ScreenReader](https://k386.sub.jp/ScreenReader/en/) — box an area of the screen and hear its text read aloud | macOS 14+, Apple silicon |
| `scwcap` | [SCWCap](https://k386.sub.jp/SCWCap/en/) — save Anker soundcore Work recordings to your Mac (unofficial) | macOS 14+, Apple silicon |
| `musicdeck` | [MusicDeck](https://k386.sub.jp/MusicDeck/en/) — make music from words with ACE Music on your Mac | macOS 15+, Apple silicon |
| `screencap` | [ScreenCap](https://k386.sub.jp/ScreenCap/en/) — record the screen with automatic zooms on your clicks | macOS 15+, Apple silicon |
| `macmuse` | [MacMuse](https://k386.sub.jp/MacMuse/en/) — talk with your own Muse by voice, with a click or a phrase (unofficial) | macOS 14+, Apple silicon |
| `touchsync` | [TouchSync](https://k386.sub.jp/TouchSync/en/) — make a USB touch display control the screen you touch (interface in Japanese) | macOS 13+, Apple silicon |

To compare ways of getting things done on a Mac (built-in features, free apps and paid services), see the [Mac how-to guides](https://k386.sub.jp/howto/en/).

## 更新のしかた（管理者向け）

アプリを公開したあと、サイトのフォルダーの `api/version.json` と DMG から版と SHA-256 を読み直します。

```sh
./update.sh            # 変わったものだけ書き換える
brew style Casks/*.rb  # 書き方の確認
```
