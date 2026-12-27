---
title: "第2章：PythonとLLMでメッセージのトーン＆心理を分析する"
---

## チャット分析スクリプトの基本

相手との過去のメッセージや直近のやり取りを入力すると、AIが「トーン（丁寧／フランク／冷淡など）」「相手の感情状態」「次に返信すべきおすすめの方向性」を判定してくれるPythonスクリプトの実装例です。

```python
import os
import json

def analyze_message(chat_text):
    """
    メッセージのトーンや心理状態を分析するモジュール（概念コード）
    """
    prompt = f\"\"\"
以下のチャット履歴を分析し、JSON形式で結果を返してください。
【分析項目】
- tone: チャットのトーン（例: friendly, cautious, cold, enthusiastic）
- sentiment: 相手の感情（例: positive, neutral, defensive）
- suggested_approach: 次に返信すべきアドバイスや方向性

チャット履歴:
{chat_text}
\"\"\"
    # ここにLLM API呼び出しやローカルモデルの処理を組み込む
    print("Analyzing chat context...")
    return {
        "tone": "friendly",
        "sentiment": "positive",
        "suggested_approach": "共感を示しつつ、ライトな質問で話を広げる"
    }

if __name__ == "__main__":
    sample_chat = "最近どう？」「まあまあかな、忙しい」"
    result = analyze_message(sample_chat)
    print(json.dumps(result, ensure_ascii=False, indent=2))
```

## 使い方のポイント
- 個人のプライベートなチャットログを生のまま外部APIに送信しないよう、名前や固有情報はマスク（匿名化）して利用するのが安全です。
- 定期的にやり取りの傾向を振り返ることで、自分のコミュニケーションのクセも発見できます。
