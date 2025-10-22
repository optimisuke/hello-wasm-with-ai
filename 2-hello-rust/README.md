# 2. Hello Rust

Rustとwasm-packを使った実用的なWebAssembly Hello World

## 概要

- **実行環境**: ブラウザ
- **言語**: Rust
- **ツール**: wasm-pack、wasm-bindgen
- **特徴**: 実際のプロジェクトで使われる標準的な構成

## ファイル構成

```
2-hello-rust/
├── Cargo.toml     # Rustプロジェクト設定
├── src/
│   └── lib.rs     # Rustソースコード
├── index.html     # WASMを読み込むHTMLページ
└── pkg/           # ビルド成果物（生成される）
    ├── hello_wasm.js
    └── hello_wasm_bg.wasm
```

## 必要なもの

- **Rust**: Rustツールチェーン
- **wasm-pack**: RustからWASMへのビルドツール

## セットアップ

```bash
# Rustをインストール（まだの場合）
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

# wasm-packをインストール
cargo install wasm-pack
```

## ビルド

```bash
cd 2-hello-rust
wasm-pack build --target web
```

## 実行

```bash
# ローカルサーバーを起動
python3 -m http.server 8080
```

ブラウザで `http://localhost:8080` を開いて、ボタンをクリック

## 動作の仕組み

1. Rustの `greet()` 関数が `#[wasm_bindgen]` でJavaScriptに公開される
2. JavaScriptの `alert()` 関数をRustから呼び出せるようにインポート
3. wasm-packが自動的にJavaScriptバインディングを生成
4. HTMLページがESモジュールとしてWASMを読み込み

## 次のステップ

サーバーサイドで動くWASMは [3-hello-wasi](../3-hello-wasi/) へ
