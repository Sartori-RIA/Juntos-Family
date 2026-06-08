# Additional Context — Affiliate Wishlist Monetization

> Fonte de contexto do stakeholder. Visão geral do produto: [juntos-project-overview.md](juntos-project-overview.md). Decisões derivadas em [`docs/adr/`](../adr/) e planos em [`docs/plans/`](../plans/).

---

## Affiliate-Based Monetization Strategy

One of the core monetization opportunities for Juntos is integrating affiliate links into user wishlists in a natural and non-intrusive way.

The goal is to create a sustainable revenue stream without relying exclusively on subscriptions or aggressive monetization.

---

## Wishlist Affiliate System

### Core Concept

Users can add product links from supported marketplaces directly into their wishlist.

Examples:

* Amazon
* Mercado Livre
* Shopee

When a user adds a product link:

1. The platform detects the marketplace
2. The original URL is transformed into an affiliate URL
3. Other participants purchase normally
4. Juntos receives affiliate commissions from completed purchases

This process should be seamless and invisible to most users.

---

## Product Philosophy

The platform should NOT become:

* an ecommerce app
* a shopping marketplace
* an ad-heavy experience

The emotional and social aspects of the platform must remain the primary focus.

Affiliate monetization should feel:

* subtle
* natural
* contextual
* helpful

---

## Transparency

The platform may include a lightweight transparency notice such as:

> "Some wishlist links may use affiliate programs to help keep Juntos free."

This should be simple and non-intrusive.

---

## Initial Technical Scope

### MVP Wishlist Flow

#### Users Can:

* add wishlist items
* paste external product URLs
* optionally define price range
* optionally add notes

#### System Responsibilities:

* detect marketplace domain
* generate affiliate URL
* store normalized affiliate link
* render product previews later if desired

---

## Initial Supported Platforms

### Brazil-Focused

* Mercado Livre
* Shopee
* Amazon Brasil

These are prioritized because:

* large Brazilian user base
* accessible affiliate programs
* high gift purchase frequency

---

## Future Wishlist Enhancements

### Possible Features

#### Product Preview Cards

* image
* title
* estimated price
* store name

#### Gift Suggestions

Users can:

* define interests
* define hobbies
* define budget

The platform can:

* suggest affiliate products
* generate curated gift ideas

#### Smart Wishlist Organization

* categories
* priority levels
* "most wanted" items

---

## Business Impact

### Benefits of Affiliate Monetization

* reduces pressure on subscription revenue
* allows free tier to remain attractive
* scales naturally with platform growth
* especially strong during holiday seasons
* aligns with user behavior

---

## Revenue Model Strategy

### Hybrid Monetization

#### Revenue Sources

1. Affiliate commissions
2. Optional premium subscriptions

#### Premium Features May Include

* advanced event customization
* multiple simultaneous events
* premium themes
* advanced exclusions
* historical memories/albums
* event branding

Affiliate monetization should support the free user base while premium plans support power users.

---

## UX Principles for Monetization

The platform should never feel:

* spammy
* ad-driven
* sales-focused

The emotional and social experience must always remain the core product identity.

Wishlist monetization should enhance convenience rather than distract from the experience.

---

## Technical Notes

### Affiliate URL Processing

Initially, the system only needs:

* marketplace detection
* affiliate parameter injection
* safe URL normalization

Complex ecommerce integrations are NOT required for MVP.

---

## Long-Term Opportunity

Wishlist affiliate monetization may become one of the strongest revenue streams for the platform, especially during:

* Christmas
* birthdays
* holiday seasons
* recurring family celebrations

This creates a scalable monetization model without requiring aggressive subscription pricing.
