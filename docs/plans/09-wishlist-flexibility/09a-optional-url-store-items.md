# Sub-plan 09a — Optional URL and physical-store items

**#:** 09a  
**Epic:** [09 — Flexible wishlist](./README.md)  
**Status:** done  
**Priority:** P1  
**Depends on:** —  
**Branch:** `feature/wishlist-flexibility`

Allow a wishlist without a link — physical-store products described in text.

---

## Tasks

### Schema & model

- [x] Migration: `wishlist_items.description` string; `wishlist_items.url` nullable
- [x] `WishlistItem`: remove `validates :url, presence: true`
- [x] Validation: `description` required if `url` is blank
- [x] `url_must_be_safe` — skip if `url.blank?`

### Invite UI

- [x] Form: URL not required; description field with placeholder
- [x] List: if URL → external link; if description only → highlighted text
- [x] Hint: “Optional link — use a description for a physical store”

### i18n & specs

- [x] Locales `invites.wishlist.*`
- [x] Model spec: valid without URL with description; invalid without both
- [x] Request spec: POST item with description only

**Acceptance:** participant saves an item without a URL; whoever drew them sees a readable description on the wishlist.
