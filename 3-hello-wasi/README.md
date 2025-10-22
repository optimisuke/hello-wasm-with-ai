# 3. Hello WASI

WASI（WebAssembly System Interface）を使ったコマンドライン Hello World

## 概要

- **実行環境**: コマンドライン
- **言語**: Rust
- **ツール**: wasmtime、cargo-wasi
- **特徴**: ブラウザ外でWebAssemblyを実行できる

## ファイル構成

```
3-hello-wasi/
├── Cargo.toml     # Rustプロジェクト設定
├── src/
│   └── main.rs    # Rustソースコード
└── target/
    └── wasm32-wasi/
        └── release/
            └── hello-wasi.wasm  # ビルド成果物（生成される）
```

## 必要なもの

- **Rust**: Rustツールチェーン
- **wasmtime**: WASMランタイム

## セットアップ

```bash
# Rustをインストール（まだの場合）
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

# wasmtimeをインストール
brew install wasmtime

# WASIターゲットを追加
rustup target add wasm32-wasi
```

## ビルド

```bash
cd 3-hello-wasi
cargo build --target wasm32-wasi --release
```

## 実行

```bash
wasmtime target/wasm32-wasi/release/hello-wasi.wasm
```

または、cargo-wasiを使う簡単な方法:
```bash
# cargo-wasiをインストール（初回のみ）
cargo install cargo-wasi

# ビルド & 実行
cargo wasi run
```

## 動作の仕組み

1. 通常のRustプログラムと同じように `println!` を使用
2. `wasm32-wasi` ターゲットでコンパイルすると、WASI互換のWASMバイナリが生成される
3. wasmtimeがWASIの標準入出力APIを実装し、ホストシステムと橋渡し
4. WASMからファイルシステムやネットワークなどのシステムリソースにアクセス可能

## ユースケース

- CLIツール
- サーバーサイドアプリケーション
- プラグインシステム
- エッジコンピューティング
