---
title: "TermuxとPythonで実現する！Android端末のメモリ使用量監視と自動再起動スクリプト"
emoji: "📊"
type: "tech"
topics: ["android", "termux", "python", "automation"]
published: false
---

# TermuxとPythonで実現する！Android端末のメモリ使用量監視と自動再起動スクリプト

Android端末上でPythonスクリプトや常駐型の自動化プロセスを24時間稼働させていると、メモリリークや予期せぬリソース消費によってプロセスが強制終了させられることがあります。本記事では、Termux環境のPythonからシステムメモリを定期的に監視し、閾値を超えた場合に安全にスクリプトを再起動する軽量な仕組みを紹介します。

## 1. 必要なライブラリと前提条件

Termux環境でシステムのメモリ情報を取得するには、標準ライブラリの `os` や `subprocess` を利用するか、`psutil` パッケージをインストールします。

```bash
pkg update && pkg install python
pip install psutil
```

## 2. メモリ監視スクリプトの実装

以下は、特定の子プロセスのメモリ使用量を監視し、設定した制限値を超えた場合に安全に再起動を行うPythonスクリプトの基本形です。

```python
import psutil
import time
import subprocess
import sys

MEMORY_LIMIT_MB = 350  # 制限値（MB）
TARGET_SCRIPT = "worker.py"

def get_process_memory(proc_name):
    total_mem = 0
    for proc in psutil.process_iter(['name', 'cmdline', 'memory_info']):
        try:
            cmdline = proc.info.get('cmdline')
            if cmdline and any(TARGET_SCRIPT in arg for arg in cmdline):
                total_mem += proc.info['memory_info'].rss
        except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
            pass
    return total_mem / (1024 * 1024)

def main():
    print(f"Starting watcher for {TARGET_SCRIPT}...")
    while True:
        mem_usage = get_process_memory(TARGET_SCRIPT)
        if mem_usage > MEMORY_LIMIT_MB:
            print(f"Memory limit exceeded: {mem_usage:.2f}MB. Restarting...")
            # 再起動処理のトリガー
        time.sleep(60)

if __name__ == "__main__":
    main()
```

## まとめ

古いAndroid端末をエッジサーバーや常駐型オートメーションリグとして活用する場合、このような軽量な監視レイヤーを挟むことで、長期間の安定稼働を実現できます。

---

## あわせて読みたい実践有料ガイド（Zenn）
- [Android & Termux AI Agent Master Guide（¥500）](https://zenn.dev/link/books/android-ai-master-guide)
- [AIとPythonで攻略する現代の恋愛・メッセージ分析術（¥300）](https://zenn.dev/link/books/ai-romance-hacking-master)
- [Android Automation Best Practices（¥300）](https://zenn.dev/link/books/android-automation-best-practices)
