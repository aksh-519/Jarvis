#!/usr/bin/sh

prompt="$*"

curl -s http://localhost:11434/api/generate \
  -H "Content-Type: application/json" \
  -d "{
    \"model\": \"qwen3.5:0.8b\",
    \"prompt\": \"$prompt\",
    \"think\" : true
  }" | jq -rj '.response' | tee /dev/tty | espeak


