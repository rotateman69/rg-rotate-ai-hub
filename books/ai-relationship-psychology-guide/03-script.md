# 第3章：Pythonスクリプトによる自動分析の実装

## メッセージ分析補助ツールのコード例
以下は、ローカル環境（TermuxやPython環境）で動作するシンプルなメッセージ分析補助スクリプトのサンプルです。

```python
import json

def analyze_message(text):
    # サンプルの簡易分析ロジック（実際にはLLM APIと連携可能）
    length = len(text)
    has_question = "?" in text or "？" in text
    score = "高" if has_question and length > 10 else "中"
    
    print(f"メッセージ文字数: {length}")
    print(f"疑問符の有無: {'あり' if has_question else 'なし'}")
    print(f"推奨アプローチ強度: {score}")

if __name__ == "__main__":
    sample_msg = "今度のお休み、どこかおすすめの場所ある？"
    analyze_message(sample_msg)
```

このスクリプトをベースに、自分だけのメッセージ分析アシスタントを構築してみましょう！
