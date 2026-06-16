#!/bin/bash
# BlueEagle AI Gateway - cURL Examples
# 蓝鹰AI网关 cURL 调用示例

API_KEY="YOUR_API_KEY"
BASE_URL="https://ahg.codes/v1"

echo "=============================================="
echo "BlueEagle AI Gateway - cURL Examples"
echo "=============================================="

# Example 1: Basic Chat Completion (GPT-4o)
echo ""
echo "--- Example 1: GPT-4o Chat Completion ---"
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "system", "content": "You are a helpful assistant."},
      {"role": "user", "content": "Hello, BlueEagle!"}
    ],
    "max_tokens": 1024,
    "temperature": 0.7
  }' | python3 -m json.tool

# Example 2: Claude 3.5 Sonnet
echo ""
echo "--- Example 2: Claude 3.5 Sonnet ---"
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "claude-3-5-sonnet-20241022",
    "messages": [
      {"role": "user", "content": "What are the key principles of software engineering?"}
    ],
    "max_tokens": 2048
  }' | python3 -m json.tool

# Example 3: Gemini 2.5 Pro
echo ""
echo "--- Example 3: Gemini 2.5 Pro ---"
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gemini-2.5-pro",
    "messages": [
      {"role": "user", "content": "Explain the theory of relativity."}
    ],
    "max_tokens": 2048
  }' | python3 -m json.tool

# Example 4: Streaming Response
echo ""
echo "--- Example 4: Streaming Response ---"
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "user", "content": "Count from 1 to 10."}
    ],
    "stream": true
  }'

# Example 5: List Models
echo ""
echo "--- Example 5: List Available Models ---"
curl -s "${BASE_URL}/models" \
  -H "Authorization: Bearer ${API_KEY}" | python3 -m json.tool

echo ""
echo "Get your API key at: https://ahg.codes"
