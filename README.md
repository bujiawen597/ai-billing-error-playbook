# AI Subscription & API Billing Error Playbook (2026)

A developer-maintained reference for diagnosing checkout declines, billing profile mismatches, and CLI authentication conflicts across **OpenAI (ChatGPT / Platform API)**, **Anthropic (Claude / Claude Code / Console API)**, **Midjourney**, and **Google AI Studio / Gemini**.

> Maintained by **Admall AI** (`admallai.com`) — an independent service not affiliated with, endorsed by, or sponsored by OpenAI, Anthropic, Google, or Midjourney. Product names are trademarks of their respective owners.

---

## 1. Common Checkout & API Error Matrix

| Error / Code | Platform(s) | Common Root Cause | Recommended Check |
| :--- | :--- | :--- | :--- |
| `Your card has been declined` (`generic_decline`) | ChatGPT, Claude, Midjourney | Issuing bank decline or merchant payment check | Contact your issuing bank or choose another payment method shown on the provider's checkout page |
| `Your card does not support this type of purchase` | Claude, OpenAI API | Card type unsupported for recurring SaaS billing | Check supported payment methods shown on the provider's checkout page |
| `We are unable to authenticate your payment method` | OpenAI, Anthropic | 3DS2 challenge timeout or issuer blocking recurring USD mandates | Enable international recurring e-commerce charges with your issuing bank before retrying |
| `OR-CCSEH-05` / `OR-HDT-01` | Google Gemini / AI Studio | Billing profile verification mismatch or temporary payment hold | Review Google Payments alerts and verify payment profile details |
| `Your credit balance is too low to access the Anthropic API` | Claude Code CLI / Console | `ANTHROPIC_API_KEY` env var overriding active Claude Pro/Max/Ultra OAuth login, or $0 Console credits | Unset `ANTHROPIC_API_KEY` for subscription auth, or check Console billing at `console.anthropic.com` |
| `HTTP 429: You exceeded your current quota` (`insufficient_quota`) | OpenAI API | ChatGPT Plus/Pro web subscription mistaken for Platform API credits | Fund `platform.openai.com/settings/organization/billing` separately |

---

## 2. Fixing the #1 Claude Code CLI Billing Bug (`credit balance is too low`)

If you have an active **Claude Pro**, **Claude Max** (5x Pro usage), or **Claude Ultra** ([formerly Max 20x](https://support.claude.com/en/articles/17728952)) subscription but Claude Code throws `credit balance is too low`, check whether an old API key environment variable is set without printing its secret value:

```bash
# 1. Check whether ANTHROPIC_API_KEY is set (never print secret values)
[ -n "$ANTHROPIC_API_KEY" ] && echo SET || echo not_set

# 2. Unset it for the current session (and remove from ~/.zshrc, ~/.bashrc, or .env)
unset ANTHROPIC_API_KEY

# 3. Re-authenticate via your Claude subscription OAuth session
claude logout && claude login
```

You can also run the included [`check_ai_billing_env.sh`](./check_ai_billing_env.sh) helper to audit local shell environment variable conflicts without printing any secret key values.

---

## 3. OpenAI API Usage Tiers Quick Reference (Verified Dec 2026)

Per [OpenAI Rate Limits documentation](https://developers.openai.com/api/docs/guides/rate-limits), OpenAI API uses **Free** (eligible regions, $100/mo cap) plus three paid prepaid usage tiers with no waiting period:

- **Build**: $5 cumulative spend ($500/mo spend cap).
- **Launch**: $100 cumulative spend ($5,000/mo spend cap).
- **Grow**: $500 cumulative spend ($200,000/mo spend cap).
- **Best Practice**: Configure a hard monthly spend limit inside Console Billing settings to prevent runaway agent loops from draining prepaid credits.

---

## 4. Account Hygiene Checklist

1. **Avoid repeated back-to-back failed checkout retries** — contact your issuing bank first or select another supported payment option on the provider's checkout page.
2. **Separate web subscriptions from API credits** — Consumer subscriptions and developer API consoles maintain separate billing ledgers.
3. **Review vendor Terms of Use** — Multi-user account sharing violates provider Terms of Use and can trigger automated restrictions.

---

## Reference

Maintained by [Admall AI (admallai.com)](https://admallai.com/guides/fix-openai-stripe-card-declined-2026?utm_source=github&utm_medium=referral&utm_campaign=billing_playbook_20261215) — independent billing troubleshooting reference. Admall AI does not top up Anthropic/Claude API.

## License

MIT License — contributions, updated error codes, and pull requests are welcome.
