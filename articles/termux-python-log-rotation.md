---
title: "TermuxでPython自動化スクリプトを安定運用するログローテーション実践ガイド"
emoji: "🐍"
type: "tech"
topics: ["android", "python", "termux", "automation"]
published: false
---

## はじめに

Android端末上でTermuxを使い、Pythonスクリプトによる自動化タスクを24時間365日実行する場合、最も厄介な問題の一つが「ディスク容量の枯渇」です。多くの失敗事例は、ログファイルが無限に肥大化し、最終的に`OSError: [Errno 28] No space left on device`エラーでスクリプトがクラッシュするケースです。

本記事では、Termux環境でPythonの標準ライブラリのみを用いて、ログを自動でローテーションし、ディスク容量を管理する方法を解説します。

## 問題の背景

Pythonの`logging`モジュールをデフォルト設定で使用していると、ログはファイルに追記され続けます。5秒間隔でログ出力を行うスクリプトでは、数日で数GBに達することもあります。Androidの内部ストレージは限られており、特に古い端末では残り容量が少なくなるとシステム自体が不安定になります。

## 解決策: RotatingFileHandler

Pythonには、ファイルサイズが閾値を超えた際にログファイルをローテーションする`RotatingFileHandler`が組み込まれています。これにより、外部ツール（例: `logrotate`）やCronジョブは不要です。

### 設定例

```python
import logging
from logging.handlers import RotatingFileHandler

# ロガーの作成
logger = logging.getLogger('termux_automation')
logger.setLevel(logging.INFO)

# RotatingFileHandlerの設定
# maxBytes: 10MB (10 * 1024 * 1024)
# backupCount: 5 (最大5つのバックアップファイル)
handler = RotatingFileHandler(
    'automation.log',
    maxBytes=10 * 1024 * 1024,
    backupCount=5
)

# フォーマットの設定
formatter = logging.Formatter('%(asctime)s - %(levelname)s - %(message)s')
handler.setFormatter(formatter)

# ハンドラーの追加
logger.addHandler(handler)

# テスト
logger.info('ローテーション設定が完了しました')
```

## 効果と利点

1.  **ディスク使用量の予測可能性**: 上記設定では、最大でも約50MB（アクティブログ10MB + バックアップ50MB）しか消費しません。これはAndroid端末にとって無視できるレベルです。
2.  **シンプルさ**: 標準ライブラリのみで実装できるため、依存関係のインストールが不要です。
3.  **透明性**: ローテーションはスクリプト実行中に自動で行われるため、処理の中断やファイルハンドルの再オープンが不要です。

## 補足: ディスク使用量の監視

さらに安全策として、`shutil`モジュールを使い、ディスク空き容量が閾値を下回った場合に警告を出す処理を追加すると、より堅牢になります。

```python
import shutil

def check_disk_space(path='/data/data/com.termux/files/usr', threshold=0.1):
    total, used, free = shutil.disk_usage(path)
    percent_free = free / total
    if percent_free < threshold:
        logger.warning(f'ディスク空き容量が不足しています: {percent_free*100:.1f}%')
```

## まとめ

ログローテーションは、24時間稼働する自動化システムにおいて、最小限の変更で最大の安定性をもたらす手法です。TermuxでPythonスクリプトを長時間実行する際は、必ずログのローテーション設定を検討してください。これにより、深夜のクラッシュを防止し、リグを安定して維持できます。

---

## あわせて読みたい実践有料ガイド（Zenn）
- [Android & Termux AI Agent Master Guide（¥500）](https://zenn.dev/link/books/android-ai-master-guide)
- [AIとPythonで攻略する現代の恋愛・メッセージ分析術（¥300）](https://zenn.dev/link/books/ai-romance-hacking-master)
- [Android Automation Best Practices（¥300）](https://zenn.dev/link/books/android-automation-best-practices)
