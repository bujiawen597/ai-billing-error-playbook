#!/usr/bin/env bash
# check_ai_billing_env.sh — Non-destructive local audit for Claude Code & OpenAI API billing conflicts.
# Never prints full API key values.

set -euo pipefail

echo "=== AI CLI & API Billing Environment Audit ==="

if [[ -n "${ANTHROPIC_API_KEY:-}" ]]; then
  echo "[WARN] ANTHROPIC_API_KEY is set in your environment (prefix: ${ANTHROPIC_API_KEY:0:10}***)."
  echo "       If you intend to use Claude Pro / Max 5x / Max 20x subscription quota in Claude Code,"
  echo "       this variable overrides OAuth subscription billing and can trigger 'credit balance is too low'."
  echo "       Fix: unset ANTHROPIC_API_KEY && claude login"
else
  echo "[OK]   ANTHROPIC_API_KEY is not set (Claude Code will use subscription OAuth if logged in)."
fi

if [[ -n "${OPENAI_API_KEY:-}" ]]; then
  echo "[INFO] OPENAI_API_KEY is set (prefix: ${OPENAI_API_KEY:0:7}***)."
  echo "       Remember: ChatGPT Plus/Pro web subscriptions do NOT fund platform.openai.com API credits."
else
  echo "[INFO] OPENAI_API_KEY is not set."
fi

if [[ -f ".env" ]]; then
  if grep -qE "^(ANTHROPIC_API_KEY|OPENAI_API_KEY)=" .env; then
    echo "[WARN] Found AI API key definitions inside local .env — verify they match your intended billing lane."
  fi
fi

echo "=== Audit Complete ==="
