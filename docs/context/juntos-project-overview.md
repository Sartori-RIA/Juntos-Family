# Project: Juntos

> Contexto fundacional do produto. Decisões derivadas em [`docs/adr/`](../adr/), plano MVP em [`docs/plans/01-mvp-product.md`](../plans/01-mvp-product.md).

---

## Overview

Juntos is a modern platform designed to organize gift exchanges and private events for families, friends, and groups who are physically distant from each other.

The idea started as a "Secret Santa" application but evolved into a broader concept focused on:

* family and social connection
* event organization
* gift exchange experiences
* maintaining traditions despite distance

The main goal is NOT to be just another random "Secret Santa generator," but rather a simple, beautiful, emotional, and modern social experience.

---

## Product Goals

### Primary Goals

* Extremely simple to use
* Mobile-first experience
* Very low friction onboarding
* Modern and welcoming UX
* Low infrastructure costs
* Fast MVP development
* Organic growth through invitations
* Ability to scale without requiring complex architecture initially

---

## Target Audience

### Primary Audience

* Families living apart
* Groups of friends
* Small private social groups

### Secondary Audience

* Small companies
* Remote teams
* Immigrant families
* International families

---

## Problems the Product Solves

* Disorganized event planning through WhatsApp
* Manual or confusing gift draws
* Poor participant management
* Difficulty sharing wishlists
* Lack of structure for family events
* Distance between family members and friends
* Existing tools with outdated UX and poor mobile experience

---

## Product Differentiators

### Not Just Another Secret Santa Tool

The product focuses on:

* emotional connection
* family traditions
* celebration
* simplicity
* private social experiences

### Modern Experience

* beautiful UI
* clean design
* elegant interactions
* mobile-first approach
* extremely fast onboarding

### Organic Growth

Each event naturally invites multiple new users into the platform.

---

## Product Positioning

### Messaging Ideas

"Together, even when apart."

or

"Celebrate with the people who matter."

---

## MVP Features

### Events

* create event
* event title
* optional description
* event date
* optional cover image

### Participants

* add participants
* invite via shareable link
* invite via email
* RSVP confirmation

### Secret Santa Draw

* automatic random draw
* anonymity
* simple restrictions:

  * users cannot draw themselves
  * couples cannot draw each other
  * custom exclusions

### Wishlists

* personal wishlist
* external product links:

  * Amazon
  * Mercado Livre
  * Shopee
* optional price range

### Communication

* automated emails
* reminders
* basic notifications

### UX

* mobile-first
* extremely fast flow
* event creation in just a few minutes

---

## Future Features

### Social & Family Features

* event photos
* private albums
* messages
* event history
* family memories

### Additional Event Types

* birthdays
* baby showers
* holiday dinners
* company celebrations
* recurring family events

### Premium Features

* multiple events
* advanced history
* custom themes
* event branding
* advanced restrictions
* smart reminders

### Potential Future Integrations

* WhatsApp
* Telegram
* Discord
* calendar integrations

---

## Monetization Strategy

### Initial Phase

Completely free during validation.

Goals:

* validate product demand
* validate user behavior
* validate organic growth
* validate UX

### Future Monetization

#### Freemium Model

Free:

* small groups
* basic event features

Premium:

* larger groups
* multiple events
* themes
* advanced history
* premium features

#### Possible Pricing

* $2–5/month equivalent
  or
* low-cost annual plan

### Alternative Pricing Model

Charge per event:

* free up to X participants
* small fee above that threshold

> **Nota:** Monetização via afiliados em wishlists é estratégia complementar documentada em [affiliate-wishlist-monetization.md](affiliate-wishlist-monetization.md), planejada para **após** validação do produto.

---

## Technical Strategy

### Philosophy

Prioritize:

* simplicity
* speed of development
* low operational cost
* low maintenance complexity

Avoid:

* microservices
* separated frontend/backend
* distributed systems
* premature scaling
* unnecessary realtime complexity

---

## Initial Tech Stack

### Backend + Frontend

* Ruby on Rails monolith
* Rails 8
* ERB
* Hotwire
* Turbo
* Stimulus
* TailwindCSS

### Database

* PostgreSQL

### Background Jobs

* Active Job
* Solid Queue initially

Possible future migration:

* Sidekiq + Redis

### Deployment Options

* Kamal
* Hatchbox
* Fly.io
* Railway
* Hetzner

### Email Providers

* Resend
* Postmark
* Amazon SES

---

## Initial Infrastructure

### Goal

Keep infrastructure costs extremely low during validation.

### Initial Setup

* single Rails application
* PostgreSQL database
* Solid Queue using the database
* simple object storage for images

### Estimated Initial Cost

~$10–40/month for MVP validation.

---

## Architecture

### Rails Monolith

No separation between:

* API
* frontend
* services

Everything should live in a single Rails application initially.

### Reasons

* faster development
* lower maintenance
* lower cost
* simpler deployment
* easier iteration

---

## UX Principles

### The Product Should Feel

* welcoming
* emotional
* modern
* elegant
* calm
* easy to use

### The Product Should Avoid

* corporate appearance
* childish appearance
* feature overload
* visually noisy interfaces

---

## Important Metrics

### Primary Metric

* number of invitations sent per event
* organic user growth

### Secondary Metrics

* events created
* completed draws
* seasonal retention
* returning users

---

## Project Risks

### Seasonality

The product will likely peak during:

* November
* December
* holiday seasons

### Mitigation Strategy

Expand beyond Secret Santa into:

* birthdays
* recurring family events
* celebrations
* private social gatherings

---

## MVP Goal

Launch a functional first version as quickly as possible in order to:

* validate demand
* validate sharing behavior
* validate user experience
* measure organic growth
* avoid overengineering

---

## Product Inspiration

The product should feel:

* modern
* human
* emotional
* minimal
* enjoyable to use

Closer to:

* a modern family/social experience

Rather than:

* a cold corporate tool
* an outdated random Secret Santa generator
