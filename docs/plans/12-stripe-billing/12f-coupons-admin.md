# Sub-plan 12f — Coupons and gifts (Stripe + admin)

**#:** 12f  
**Epic:** [12 — Stripe billing](./README.md)  
**Status:** waiting  
**Priority:** P2  
**Depends on:** [12c](./12c-stripe-pay-per-event.md), [12d](./12d-stripe-subscription.md), [07 — Admin](../07-admin-analytics-dashboard/README.md)  
**Branch:** `feature/stripe-billing`

Discount coupons and gift subscriptions — created from the **admin dashboard** and applied on **Checkout** (promo code field) or via a link with a pre-filled code.

---

## Goal

The platform organizer (you) can:

1. **Discount** — % or fixed amount on a one-off event or annual subscription
2. **Gift** — 100% coupon (or fixed amount = price) for **1 unlimited year** without the recipient paying
3. **Campaign** — shareable code (e.g. `NATAL2026`) with usage limit and validity

---

## Product decisions

| Decision | Choice |
|----------|--------|
| Source of truth | **Stripe Coupons + Promotion Codes** — the app mirrors metadata for admin |
| Where to apply | Stripe Checkout with `allow_promotion_codes: true` + optional field on the paywall ([12b](./12b-event-creation-paywall.md)) |
| 100% annual gift | Coupon `percent_off: 100`, `duration: once`, restricted to the annual Price — **1 redemption** per promotion code |
| Partial discount | `percent_off` or `amount_off` (BRL); `duration: once` (one-off) or `once` on the first annual invoice |
| Who creates | **Admin** in the dashboard — no end-user self-service in v1 |
| Sync | Admin creates → Stripe API → persist local `billing_promotion_codes` (audit + listing) |
| Revocation | Deactivate the promotion code in Stripe + local flag `active: false` |
| Abuse | `max_redemptions`, `redeem_by`, rate limit on checkout ([Rack::Attack](../../AGENTS.md)) |

---

## Local model (mirror)

| Table / field | Use |
|---------------|-----|
| `billing_promotion_codes` | `stripe_promotion_code_id`, `code`, `coupon_type` (`percent` / `amount` / `gift_annual`), `percent_off`, `amount_off_cents`, `max_redemptions`, `times_redeemed`, `redeem_by`, `active`, `created_by_admin_id`, `note` (reason: “gift Maria”) |

Optional: `billing_coupon_redemptions` — `user_id`, `promotion_code_id`, `stripe_checkout_session_id`, `redeemed_at`.

---

## Admin dashboard

Route under the existing `admin/` namespace ([07a](../07-admin-analytics-dashboard/07a-admin-foundation.md)):

- [ ] `GET /admin/billing/promotion_codes` — listing (code, type, uses, validity, active)
- [ ] `GET /admin/billing/promotion_codes/new` — form
- [ ] `POST /admin/billing/promotion_codes` — creates Coupon + Promotion Code in Stripe
- [ ] `PATCH .../toggle` — activate/deactivate

**Admin form (fields):**

| Field | Use |
|-------|-----|
| Code | Friendly text (uppercase, no spaces) — or auto-generate `JUNTOS-XXXX` |
| Type | % discount · R$ discount · Annual gift (100%) |
| Value | % or BRL cents depending on type |
| Applies to | One-off event · Annual subscription · Both |
| Max uses | Number or unlimited |
| Valid until | Optional date |
| Internal note | Free text (e.g. “gift for João”) |

- [ ] CanCanCan: `admin?` only
- [ ] i18n `config/locales/views/admin/billing/`
- [ ] Link in the admin menu: “Coupons”

---

## Gift flow (1 year free subscription)

1. Admin creates a promotion code of type **annual gift** (100% off, 1 use, restricted to the annual price)
2. Admin copies the code or generates a link: `/billing/upgrade?promo=NATAL-PRESENTE` (signed in)
3. Recipient applies it on Checkout → annual subscription active with no charge on the 1st invoice
4. Renewal after 12 months: normal charge **or** coupon `duration: repeating` — **v1: `once`** (only first year free; renewal R$ 100 if they do not cancel)

Document the expectation in admin when creating a gift.

---

## Checkout integration ([12c](./12c-stripe-pay-per-event.md), [12d](./12d-stripe-subscription.md))

- [ ] `allow_promotion_codes: true` on Sessions
- [ ] Pass `discounts: [{ promotion_code: ... }]` when the URL has `?promo=`
- [ ] Validate the code is active and applicable to the `price_id` before creating the session
- [ ] i18n error message if the code is invalid/expired/exhausted

---

## Webhooks

- [ ] `customer.discount.created` / `checkout.session.completed` — increment local `times_redeemed`
- [ ] Idempotency with other Stripe events

---

## Tests

- [ ] Service spec: `Admin::Billing::CreatePromotionCode` with Stripe mock
- [ ] Request spec: admin CRUD + non-admin 403
- [ ] Request spec: checkout with a valid promo applies the discount (fixture)

**Acceptance:** admin creates a coupon without opening the Stripe Dashboard; user applies it on the paywall; 1-use annual gift works in test mode.

---

## Out of scope (12f v1)

- End user creating a coupon
- Referral program
- Stackable coupons
- CSV export of redemptions (admin sees a simple listing)
