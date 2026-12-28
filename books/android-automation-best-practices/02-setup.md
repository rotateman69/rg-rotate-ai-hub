---
title: "安定稼働させる基本セットアップ"
---

## 1. スリープ・Wi-Fi 切断を防ぐ
Termux 上で常駐させる前に、最低限以下を有効化します。

- バッテリー最適化の除外（Termux / Termux:Boot / Termux:API）
- `termux-wake-lock` の起動スクリプト組み込み
- 開発者向けオプション／ADB で Wi-Fi スリープポリシーを「常に接続」に維持

```bash
termux-wake-lock
```

## 2. 自動復旧ループを組む
プロセスが落ちたときのために、無限ループ＋短い待機で再起動する薄いラッパーを用意します。

```sh
#!/data/data/com.termux/files/usr/bin/sh
while true; do
  python3 "$HOME/status_server.py" >> "$HOME/monitor.log" 2>&1
  sleep 3
done
```

## 3. ログの肥大化を防ぐ
長期間回すと数 GB まで膨らむことがあるため、専用ログは常に最新 N 行だけ残すローテーションを入れます。

```bash
if [ "$(wc -l < "$RUN_LOG")" -gt 50 ]; then
  tail -n 50 "$RUN_LOG" > "${RUN_LOG}.tmp" && mv "${RUN_LOG}.tmp" "$RUN_LOG"
fi
```
