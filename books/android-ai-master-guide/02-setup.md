---
title: "第2章：TermuxとPRoot-Distroによる環境構築の全手順"
---

第2章では、Android端末上に最強のLinux開発環境を構築する手順を具体的に解説します。

## 1. Termuxのセットアップ
Google Play版のTermuxは更新が停止しているため、F-Droidなどの信頼できるソースから最新版のTermuxをインストールしてください。

## 2. Ubuntu環境の導入
Termuxターミナルを開き、以下のコマンドを実行してPRoot-Distro経由でUbuntuをデプロイします。

```bash
pkg update && pkg install proot-distro
proot-distro install ubuntu
proot-distro login ubuntu
```

これで、モバイル端末上でありながら本格的なUbuntu Linux環境が手に入ります。
