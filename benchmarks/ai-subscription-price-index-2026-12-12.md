# GPT-6.3 Astra Release Snapshot — AI Subscription & API Real Price Index (`2026-12-12`)

Updated immediately after OpenAI's December 2026 launch of **GPT-6.3 Astra** (`gpt-6.3-astra`: rolling out to Plus, Pro, Business, Edu, and Enterprise with 3x GPT-6.2 Astra usage on Plus, Pro, and Business — Free and Go not on the rollout list as of 2026-12-12; standard API `$8 / $0.40 / $40` per 1M tokens per `openai.com/index/introducing-gpt-6-3-astra/` and `developers.openai.com/api/docs/pricing`). A lightweight, primary-source-verified benchmark tracking official consumer AI subscriptions, developer API tier thresholds, and cross-border checkout fees. Every figure links directly to vendor documentation; unverified tiers are marked for live verification rather than estimated.

- **Snapshot Date:** `2026-12-12`
- **FX Reference (CBR Official):** `1 USD = 82.7937 RUB` (`https://www.cbr.ru/currency_base/daily/`)
- **Full Interactive Table & Changelog:** [Admall AI (admallai.com/ai-subscription-price-index)](https://admallai.com/ai-subscription-price-index?utm_source=github&utm_medium=referral&utm_campaign=price_index_20261213)

## 1. Consumer & Developer Official Benchmarks (`2026-12-12`)

| Vendor / Product | Official Tier & Price | Key Verified Scope | Official Source |
| :--- | :--- | :--- | :--- |
| **OpenAI ChatGPT** | Go `$8/mo` (US baseline) · Plus `$20/mo` · Pro (verify live) | India web checkout supports INR + UPI for Go/Plus only (`10421635`) | `https://openai.com/index/introducing-chatgpt-go/` · `https://chatgpt.com/pricing` |
| **OpenAI GPT-6.3 Astra (API)** | `$8 / $0.40 cached / $40` per 1M tokens (same as GPT-6.2 Astra) | ChatGPT rollout Plus/Pro/Business/Edu/Enterprise; 3x usage on Plus/Pro/Business (Free/Go not on rollout list as of 2026-12-12) | `https://developers.openai.com/api/docs/pricing` · `https://openai.com/index/introducing-gpt-6-3-astra/` |
| **OpenAI API Tiers** | Free `$0` (`$100/mo` cap, allowed regions) · Build `$5` (`$500/mo`) · Launch `$100` (`$5,000/mo`) · Grow `$500` (`$200,000/mo`) | Cumulative prepaid spend; Tier 1–5 retired; `gpt-4o-mini` deprecated `2026-10-14` | `https://developers.openai.com/api/docs/guides/rate-limits` |
| **Google AI** | Pro `$19.99/mo` (`$199.99/yr`) · Ultra mid tier `$99.99/mo` (5x Google AI Pro) · Ultra top tier `$200/mo` (20x Google AI Pro) | Pro storage 5 TB or 10 TB (`14534406`); Ultra top tier cut from `$250` to `$200` | `https://one.google.com/about/google-ai-plans/` · `https://blog.google/products-and-platforms/products/google-one/google-ai-subscriptions/` |
| **Grok / Grok Build** | Free `$0` · Plus `$8` · Premium `$30` · Super `$100` · Ultra `$200/mo` | Cursor transitioned to Grok Build (`2026-11-30` announcement); 3rd-party models billed separately | `https://grok.com/pricing` |
| **Anthropic Claude** | Pro · Max (`5x` Pro) · Ultra *(formerly Max 20x, `10x` Pro weekly, no 5h cap on verified accounts)* | Consumer subscription prices omitted here — verify live on `claude.com/pricing` | `https://support.claude.com/en/articles/17728952` |
| **Anthropic API (Reference)** | Sonnet 5.5 `$2/$10` · Opus 5.5 `$4/$20` · Haiku 5.5 `$0.10/$0.50` (`<=100K`) per 1M tokens | Official metered Console rates; Admall AI does not offer Anthropic API top-ups | `https://platform.claude.com/docs/en/about-claude/pricing` |

## 2. Payment Rail Fee Benchmark (`JSON` Snapshot)

```json
{
  "snapshot_date": "2026-12-12",
  "cbr_usd_rub": 82.7937,
  "openrouter": {
    "crypto_fee_pct": 5.0,
    "card_fee_pct": 5.5,
    "card_min_usd": 0.80,
    "token_markup_pct": 0.0,
    "crypto_refundable": false,
    "card_refund_window_hours": 24,
    "platform_fee_refundable": false,
    "source": "https://openrouter.ai/docs/faq"
  },
  "openai_gift_cards": {
    "denomination_usd": "15-250",
    "region": "US purchase and redeem only",
    "redeem_url": "https://chatgpt.com/redeem",
    "refundable": false,
    "app_store_play_eligible": false,
    "source": "https://help.openai.com/en/articles/20001491-buying-and-redeeming-openai-gift-cards"
  }
}
```

## 3. Maintenance Policy

- Verified weekly against primary vendor pricing and documentation pages.
- No affiliate links, no unverified rumor numbers, no paid placements.
- Independent dataset published by Admall AI; not affiliated with OpenAI, Anthropic, Google, SpaceXSI, or OpenRouter.
