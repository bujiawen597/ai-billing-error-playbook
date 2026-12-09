# AI Subscription & API Billing Error Playbook (2026)

A practical, developer-maintained reference for diagnosing checkout declines, Stripe Radar blocks, Google Payments profile mismatches, and CLI authentication conflicts across **OpenAI (ChatGPT / Platform API)**, **Anthropic (Claude / Claude Code / Console API)**, **Cursor**, **Midjourney**, and **Google AI Studio / Gemini**.

> Independent open-source troubleshooting reference. Not affiliated with OpenAI, Anthropic, Anysphere (Cursor), Midjourney, or Google.

---

## 1. Stripe & Payment Gateway Decline Code Matrix

| Error / Code | Platform(s) | Most Common Root Cause | Recommended Fix |
| :--- | :--- | :--- | :--- |
| `Your card has been declined` (`generic_decline`) | ChatGPT, Claude, Cursor, Midjourney | Issuing-country mismatch or silent Stripe Radar risk score | Stop retrying immediately (wait 24h); verify AVS postal code and card issuer support for US SaaS merchants |
| `Your card does not support this type of purchase` | Claude, OpenAI API, Cursor | Prepaid or consumer virtual card BIN rejected by merchant policy | Switch to a commercial-bank debit/credit card or compliant US billing method |
| `We are unable to authenticate your payment method` | OpenAI, Anthropic | 3DS2 challenge timeout or issuer blocking recurring USD mandates | Enable international recurring e-commerce charges in banking app before retrying |
| `OR-CCSEH-05` / `OR-HDT-01` | Google Gemini / AI Studio | Existing Google Payments profile country differs from card issuing region | Align Google Payments country or isolate billing on a clean profile |
| `Your credit balance is too low to access the Anthropic API` | Claude Code CLI / Console | `ANTHROPIC_API_KEY` env var overriding active Claude Pro/Max OAuth login, or $0 Console credits | Unset `ANTHROPIC_API_KEY` for subscription auth, or top up prepaid credits on `console.anthropic.com` |
| `HTTP 429: You exceeded your current quota` (`insufficient_quota`) | OpenAI API | ChatGPT Plus/Pro web subscription mistaken for Platform API credits | Fund `platform.openai.com/settings/organization/billing` separately (web subscriptions do not include API credits) |

---

## 2. Fixing the #1 Claude Code CLI Billing Bug (`credit balance is too low`)

If you have an active **Claude Pro**, **Claude Max 5x**, or **Claude Max 20x** subscription but Claude Code throws `credit balance is too low`, check whether an old API key environment variable is hijacking authentication:

```bash
# 1. Check if ANTHROPIC_API_KEY is set in your shell or project .env
env | grep -i ANTHROPIC

# 2. Unset it for the current session (and remove from ~/.zshrc, ~/.bashrc, or .env)
unset ANTHROPIC_API_KEY

# 3. Re-authenticate via your Claude subscription OAuth session
claude logout && claude login
```

You can also run the included [`check_ai_billing_env.sh`](./check_ai_billing_env.sh) helper to audit local shell environment variable conflicts without printing any secret key values.

---

## 3. OpenAI & Anthropic API Usage Tiers Quick Reference

Both OpenAI Platform and Anthropic Console enforce prepaid credit models where cumulative verified deposits unlock higher RPM (requests per minute) and TPM (tokens per minute) ceilings:

- **Tier 1**: Initial prepaid deposit ($5–$20 minimum) — suitable for prototyping and light personal scripts.
- **Tier 2–3**: Higher cumulative funding ($40–$200+) + account age window — required for multi-file agent loops and production SaaS concurrency.
- **Best Practice**: Keep **Auto-Recharge disabled** and configure a hard monthly spend limit (`Hard Limit`) inside Console Billing settings to prevent runaway agent loops from draining prepaid credits.

---

## 4. Velocity & Account Hygiene Checklist

1. **Never rapid-fire 4+ cards in one hour** — Stripe Radar escalates velocity flags and can freeze the customer billing profile for 24–72 hours.
2. **Separate web subscriptions from API credits** — ChatGPT Plus/Pro and Claude Pro/Max live in consumer billing; `platform.openai.com` and `console.anthropic.com` use separate prepaid ledgers.
3. **Avoid shared/pooled credentials** — Multi-user session sharing triggers automated account restrictions and exposes private chat/code history.

---

## Further Reading

- Full step-by-step Stripe decline walkthrough: [How to Fix OpenAI & Stripe Card Declined Errors (2026)](https://admallai.com/guides/fix-openai-stripe-card-declined-2026)
- Direct official developer console funding reference: [Official OpenAI & Anthropic API Credit Top-Up](https://admallai.com/ai-api-topup)

## License

MIT License — contributions, updated error codes, and pull requests are welcome.
