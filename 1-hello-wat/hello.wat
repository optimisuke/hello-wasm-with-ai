(module
  ;; JavaScriptからログを出力する関数をインポート
  (import "console" "log" (func $log (param i32)))

  ;; メモリを定義（1ページ = 64KB）
  (memory (export "memory") 1)

  ;; "Hello, WASM!" という文字列をメモリに配置
  (data (i32.const 0) "Hello, WASM!")

  ;; greet関数をエクスポート
  (func (export "greet")
    ;; メモリの0番地を渡してログ出力
    i32.const 0
    call $log
  )
)
