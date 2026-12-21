# Starts the local SQL model on http://127.0.0.1:8081 (llama.cpp, Vulkan on the RTX 4060).
# Leave this window open while using the app.
$root = Join-Path $HOME "ada-data"
& "$root\llama.cpp\llama-server.exe" `
  -m "$root\models\qwen2.5-coder-7b-instruct-q4_k_m.gguf" `
  --host 127.0.0.1 --port 8081 `
  -ngl 99 -c 16384 --alias qwen2.5-coder-7b-instruct-q4_k_m
