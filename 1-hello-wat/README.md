# 1. Hello WAT

WebAssembly Text Format（WAT）を使った最もシンプルなHello World

## 概要

- **実行環境**: ブラウザ
- **言語**: WAT（WebAssembly Text Format）
- **ファイル数**: 2つ（hello.wat、index.html）
- **特徴**: WebAssemblyの基本を学ぶのに最適

## ファイル構成

```
1-hello-wat/
├── hello.wat      # WebAssemblyテキスト形式のソースコード
├── hello.wasm     # コンパイル済みバイナリ（生成される）
└── index.html     # WASMを読み込むHTMLページ
```

## 必要なもの

- **WABT（WebAssembly Binary Toolkit）**: WATをWASMに変換するツール

## セットアップ

```bash
# macOSの場合
brew install wabt
```

## ビルド

```bash
cd 1-hello-wat
wat2wasm hello.wat -o hello.wasm
```

## 実行

```bash
# ローカルサーバーを起動
python3 -m http.server 8080
```

ブラウザで `http://localhost:8080` を開いて、ボタンをクリック

## 動作の仕組み

1. `hello.wat` でメモリに "Hello, WASM!" という文字列を配置
2. JavaScriptの `console.log` 関数をインポート
3. `greet()` 関数がメモリから文字列を読み取ってログ出力
4. HTMLページがWASMを読み込んでボタンクリックで実行

## 次のステップ

より実用的なWebAssemblyを書くには [2-hello-rust](../2-hello-rust/) へ
