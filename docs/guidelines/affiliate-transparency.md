# Affiliate transparency

How to communicate affiliate-link use honestly and without being intrusive.

## Obligation

Users and visitors should be able to understand that **some links may generate a commission** to keep Juntos free. That sets expectations and reduces reputational/regulatory risk.

## Recommended copy (MVP)

**Portuguese (primary):**

> Alguns links da wishlist podem usar programas de afiliados para ajudar a manter o Juntos gratuito.

**English (reference):**

> Some wishlist links may use affiliate programs to help keep Juntos free.

## Where to display

| Place | MVP priority | Notes |
|-------|--------------|-------|
| Footer or wishlist page section | High | Discreet, small text, optional "Learn more" link |
| Modal on first wishlist visit | Low | Avoid in the MVP — adds friction |
| Per individual item | No | Excessive and breaks subtlety |

## What NOT to do

- Hide disclosure only in inaccessible legal terms
- Use language that downplays it ("may contain" in an overly evasive way)
- Show a "sponsored link" badge on every item (MVP)

## "Learn more" (phase 2)

A short page or modal explaining:

- What affiliate programs are
- That the price for the buyer does not change
- That Juntos receives a commission from the store
- That items are chosen by the wishlist owner, not by Juntos

## Compliance (notes for future implementation)

- Review affiliate-program requirements (Amazon Associates, Mercado Livre, Shopee)
- Consider LGPD (Brazilian data-protection law) if click tracking is added
- Document in an ADR if a cookie/analytics policy is needed

## References

- [Context — Transparency](../context/affiliate-wishlist-monetization.md)
- [Monetization UX](monetization-ux.md)
