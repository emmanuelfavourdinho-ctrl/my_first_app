# my_first_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


# Connect — Flutter architecture reference

This document translates the product vision and MVP scope into an architecture
you can actually build in Flutter/Dart. It's meant to live in your repo
(e.g. `docs/ARCHITECTURE.md`) as the thing you and your AI assistant both
point to instead of re-deciding things mid-session.

---

## 0. Standing guardrail — sequencing, not exclusion

**Update: all five items below are confirmed in scope**, required by the
internship supervisor. This section no longer means "don't build" — it
means "don't build yet, and here's why the order matters."

- Social feed
- Followers/following
- Recommendation algorithm
- Notification infrastructure
- Admin dashboard

Every one of these consumes data the core loop produces: a feed needs
completed orders to post about, notifications need order/application status
changes to trigger from, an admin dashboard needs real listings and
disputes to moderate, a recommendation service needs order/search history
to personalize against. Building any of them before the core loop (discover
→ evaluate → request/apply → transact → track → communicate → review →
verify) works end to end means building against fake data — you'd rebuild
the logic once real data exists anyway. Section 16 below gives each of
these five its own lightweight architecture and a place in the build order.

The discipline that stays true regardless: don't gold-plate any one of
these five beyond what section 16 specifies until the whole loop —
including these five — works end to end once. Depth comes in a later pass,
for all features at once, not one feature at a time.

---

## 1. The flow that drives everything — now two paths, one shell

Scope just expanded from local services only to four listing types:
**service, product, job, internship.** That's not four separate apps — it's
one discovery and evaluation experience (Home, Explore, Listing detail,
Profile, Messages, Activity) feeding into **two different action paths**,
because "hire an electrician" and "apply to an internship" are genuinely
different transactions and it would be dishonest to force them through the
same status flow.

**Path A — Transact** (services, products)

```
Customer discovers provider
  → Views provider profile → views a listing
  → Requests the service / buys the product
  → Provider accepts or declines
  → If accepted, an Order becomes active
  → Customer pays (held, not released)
  → Provider completes the work / ships the product
  → Customer confirms completion
  → Payment releases to provider
  → Customer leaves a review
  → Provider's successful-job count increases
  → At 4 successful jobs → provider becomes Verified
```

**Path B — Apply** (jobs, internships)

```
Applicant discovers opportunity
  → Views the poster's profile → views the listing
  → Applies (submits application, optional note/attachment)
  → Poster reviews, updates status
  → Applicant sees status change in Activity
  → If accepted, both parties can message to coordinate next steps
```

Both paths share the same discovery surface and the same trust signals
(verification, ratings), but they are backed by **two different models**
(`Order` and `Application`, see section 4) with two different status
enums — not one enum trying to mean both things.

Nine core experiences still hold: **Welcome → Auth → Home → Explore →
Profile (provider or poster) → Act (Request/Buy/Apply) → Activity →
Messages → Profile.** "Act" is now type-aware rather than a single screen.

---

## 2. ⚠️ ARCHITECTURE DECISION REVERSED — backend is Firebase, confirmed

**Update: this is no longer an open decision.** You have a working Firebase
project — Auth and a real-time Firestore chat system are already live. The
earlier recommendation to use Supabase is retracted. A senior engineer's job
here isn't to pick the "cleanest" stack on paper — it's to build on what's
already proven and working, and Firebase is already proven and working for
you.

This has real consequences for everything below, and they need an honest
callout rather than a quiet find-and-replace:

| Was written for | Now needs to become |
|---|---|
| Postgres relational tables with foreign keys | Firestore collections/subcollections, denormalized where reads need speed |
| Row-level security policies (SQL) | Firestore Security Rules |
| A single transactional `UPDATE` for verification | A Firestore transaction or Cloud Function, since Firestore doesn't have SQL-style multi-table transactions across arbitrary writes the same way |
| `supabase_flutter` | `firebase_auth`, `cloud_firestore`, already in your `pubspec.yaml` presumably |

Section 4 below still describes the *shape* of the data (what fields exist,
what's derived vs. stored, what's separate from what) — that reasoning
doesn't change based on database engine. But the exact collection structure
needs to be reconciled against what you already have in Firestore, which
I haven't seen yet (more on that at the end of this document).

### State management: still recommend Riverpod

Unaffected by the backend — same reasoning as before.

### Navigation: still recommend go_router

Unaffected by the backend — same reasoning as before.

### Future migration path: Firestore now, Postgres later if ever needed

This is documented so it's a deliberate decision, not something forgotten
about. Firestore is not being treated as inferior or temporary — it's the
confirmed backend for this build. But if a future version genuinely needs
relational integrity (e.g. guaranteeing a `Payment` can never reference a
nonexistent `Order` at the database level, not just in application code),
Postgres/Supabase remains an option later, not now.

**The one rule that keeps this door open without walking through it now:**
every Firestore call goes through a `Repository`/`Service` class
(`AuthService`, `ChatService`, and everything added later) — never call
`FirebaseFirestore.instance` directly from a screen or widget. This is
what makes a future backend swap a data-access-layer rewrite instead of a
full application rewrite, if it's ever actually needed.

---

## 3. Folder structure (feature-first)

```
lib/
  core/
    router/          — go_router config, auth guards
    theme/            — colors, typography, spacing (from our design system)
    network/          — Supabase client setup, API error handling
    constants/
  features/
    auth/
      data/           — AuthRepository, models
      presentation/   — screens, widgets, Riverpod providers
    onboarding/        — welcome, capability selection (not single role pick)
    home/
    explore/           — search, type-aware filters, results
    people_profile/     — provider or opportunity poster
    listings/            — type-aware listing detail (service/product/job/internship)
    orders/               — order creation, detail, status tracking (services/products)
    applications/          — application submission, detail, status tracking (jobs/internships)
    activity/               — tabbed: Orders | Applications
    messages/
    profile/
    verification/           — badge logic, unlock screen
  shared/
    widgets/           — VerificationBadge, RatingStars, ProfileCard, ListingCard,
                          OrderStatusBadge, ApplicationStatusBadge, EmptyState,
                          LoadingState, AppButton
    models/             — shared enums (OrderStatus, ApplicationStatus, PaymentStatus)
  main.dart
```

Each feature is self-contained: its own data layer and its own screens. This
keeps you from having one giant `screens/` folder with 40 files in it by
month two.

---

## 4. Data models

Field lists, not full Dart code yet — this is the contract, implementation
comes next. The guiding principle from the source doc, worth repeating
because it's exactly what makes this scale cleanly: separate **identity**
(who), **capability** (what they offer/post), **activity** (what they've
done), and **transaction** (what's happening right now).

**AppUser** — identity
`id, name, email, avatarUrl, bio, location, createdAt`

Note `role` is gone as a single field. A user's roles are a **set**, not a
category — the same person can be a customer, a provider, and a job
applicant. Don't gate the schema on "pick one role at signup."

**UserCapability** — capability (one row per role a user has activated)
`id, userId, type (provider | opportunityPoster), category, subcategory, bio, verified (derived, never client-set), successfulJobCount, avgResponseMinutes, availability, createdAt`

A "provider" (offers services/products) and an "opportunity poster" (posts
jobs/internships) use the same table with a `type` discriminator rather
than two near-identical tables — they share verification, rating, and
job-count logic even though what they're offering differs.

**Listing** — capability, polymorphic by `type`
```
id, ownerId, type (service | product | job | internship),
title, description, category, images[], status (active | paused | closed),
createdAt
```

Type-specific fields live in a linked detail record rather than one table
with 20 mostly-null columns:

- `ServiceListingDetails` — `listingId, priceFrom, currency`
- `ProductListingDetails` — `listingId, price, currency, condition, quantity`
- `JobListingDetails` — `listingId, employmentType, experienceLevel, location`
- `InternshipListingDetails` — `listingId, field, duration, location, stipend`

In Dart, model this as a sealed class (`ServiceListing`, `ProductListing`,
`JobListing`, `InternshipListing` all implementing a common `Listing`
interface) so the UI can pattern-match on type with the compiler enforcing
you've handled every case — this is one of Dart's genuine strengths over
loosely-typed alternatives, worth learning early.

**The action verb is derived from listing type, never hardcoded per screen:**
`service → "Request service"`, `product → "Buy"`, `job → "Apply"`,
`internship → "Apply"`.

---

**Order** — transaction, for `service` and `product` listings
`id, customerId, providerId, listingId, description, desiredDate, status, agreedPrice, currency, createdAt, updatedAt`

`status`: `pending | accepted | rejected | cancelled | inProgress | completed | disputed`

**Application** — transaction, for `job` and `internship` listings
`id, applicantId, posterId, listingId, note, attachmentUrl (nullable), status, createdAt, updatedAt`

`status`: `submitted | underReview | shortlisted | accepted | rejected | withdrawn`

These are deliberately **separate models with separate status enums** —
resist the urge to merge them into one "Engagement" table with a giant
shared status field. An `Order` needs `disputed`; an `Application` doesn't
and shouldn't be able to reach it. Different domains, different rules.

**Payment** — only ever attached to an `Order`, never an `Application`
`id, orderId, amount, currency, status (initiated | held | released | refunded), providerReference, createdAt`

**Conversation** — can link to either transaction type
`id, participantAId, participantBId, orderId (nullable), applicationId (nullable), createdAt`

**Message**
`id, conversationId, senderId, content, readAt (nullable), createdAt`

**Review** — only ever attached to a completed `Order`
`id, orderId, reviewerId, revieweeId, rating, comment, createdAt`

Applications don't generate reviews in this MVP — "how was your internship
interview" isn't the trust signal this platform is built around; completed
paid work is. Only creatable when `orderId` points to a `completed` order —
enforce server-side (Supabase row-level security policy), not just in UI.

---

## 5. Verification badge — business rule

```
verified = (successfulJobCount >= 4)
```

Two things matter here, both from the original doc and worth repeating:

1. **Never let the client set `verified` directly.** It's derived from
   `successfulJobCount` on `UserCapability`, which itself only increments
   when an `Order` transitions to `completed` — server-side, inside the
   same transaction that marks the order complete. If a provider could
   patch their own profile with `verified: true`, the whole trust system
   is worthless.
2. **This applies to providers only, not opportunity posters.** A company
   posting internships doesn't accumulate a "successful job count" the same
   way — if you want trust signals for posters later (e.g. "responds
   quickly," "hires from Connect"), that's a separate metric, not this one.
3. **The badge shows consistently everywhere** a provider appears — search
   results, profile, listings, messages, activity, orders, reviews. One
   `VerificationBadge` widget, used everywhere, driven by the same field.

---

## 6. Payment states (escrow-style)

```
initiated → held → released
                 ↘ refunded (if cancelled/disputed before completion)
```

Do not collapse this into "paid: true/false." A customer's money needs to be
demonstrably held, not paid out, until they confirm the work — that's the
whole trust promise of an escrow-style flow.

---

## 7. Application lifecycle (jobs and internships)

```
submitted → underReview → shortlisted → accepted
                        ↘ rejected
submitted/underReview → withdrawn (applicant can pull out any time before a decision)
```

The applicant should never have to guess what happened — this is the exact
principle the source doc calls out, and it's easy to violate if `Application`
status updates aren't pushed to the Activity screen in real time (or close
to it). A Supabase realtime subscription on the applicant's own
`Application` rows is the simplest way to get "status changed" without
building custom notification infrastructure (see the guardrail in section
0 — this is the "simple in-app notice," not the "rules engine").

---

## 8. Routing structure (go_router)

```
/welcome
/auth/login
/auth/register
/auth/role-select

/app                        — shell route, requires auth
  /home
  /explore
  /profile/:id                — provider or opportunity poster, same route
  /listing/:id                 — renders differently based on Listing.type
  /order/new/:listingId        — service or product listings
  /order/:id
  /apply/:listingId            — job or internship listings
  /application/:id
  /activity                    — tabs: Orders | Applications
  /messages
  /messages/:conversationId
  /profile
  /profile/edit
  /verification/unlocked       — the celebratory unlock screen
```

`/welcome` supports guest browsing (the pre-signup preview screen we
designed) — auth only gates messaging, ordering, and applying, not browsing.
`/listing/:id` stays one route, not four — it reads `Listing.type` and
renders the right detail layout and CTA, same pattern as the sealed-class
approach in section 4.

---

## 9. Shared component library

Matches what we've already designed visually, plus what the expanded scope
needs — build these once, reuse everywhere:

`ProfileCard` (works for provider or poster), `ListingCard` (renders per
type — price pill for service/product, "Apply" tag for job/internship),
`VerificationBadge`, `RatingStars`, `OrderStatusBadge`,
`ApplicationStatusBadge` (deliberately separate from `OrderStatusBadge` —
different enums, different colors, don't force one component to branch on
two unrelated status types), `OrderCard`, `ApplicationCard`, `ActivityItem`,
`MessageBubble`, `ConversationTile`, `EmptyState`, `LoadingSkeleton`,
`PrimaryButton` / `SecondaryButton` (press-scale animation baked in once).

---

## 10. Every screen needs four states

Loading, empty, error, success — no blank screens, ever. Example empty-state
copy to match (sentence case, no apology):

- "No providers found nearby yet."
- "No active orders."
- "No applications yet."
- "No messages yet."
- "Couldn't load this profile. Retry."

---

## 11. Build phases

1. **Foundation** — Supabase project, auth (register/login, capability
   selection instead of a single role pick), go_router shell, theme system
   from our design tokens.
2. **Discovery** — Home, Explore/search with type-aware filters, profile
   (provider/poster), listing detail (type-aware, all four types, seed data
   is fine here).
3. **Transact path** — Order creation, provider accept/decline, order status
   tracking, payment state machine (stub the actual payment integration
   initially — the states and transitions matter more than a real charge
   going through yet).
4. **Apply path** — Application submission, poster review/status update
   screen, applicant-facing status tracking. Build after the transact path
   is solid, not in parallel — they'll share components but you'll make
   fewer mistakes doing one lifecycle at a time.
5. **Communication** — Conversations, messages, linked to either an order
   or an application.
6. **Trust** — Reviews (gated to completed orders only), successful-job
   counting, verification badge, the unlock screen.
7. **Polish** — Loading/empty/error states everywhere, the motion system
   (page transitions, staggered reveals, button feedback), responsive
   checks, accessibility pass.

Each phase should leave you with something that runs end to end, even if
later phases are stubbed — never a pile of disconnected screens. Notice the
transact and apply paths are still sequential phases, not simultaneous —
expanding scope doesn't mean building everything at once.

---

## 12. Scope note

The exclusion list that used to live here is gone — see section 0 for why,
and section 16 for how each of the five features is actually built. This
section is intentionally short now: there's nothing left to defer without a
supervisor conversation first.

---

## 13. Location hierarchy (new requirement)

Location is now a structured hierarchy, not a text field:

```
Country → Region → Division → Subdivision → City/Town → Locality/Neighborhood
```

Firestore modeling approach: a `locations` collection where each document
has a `level` field (`country | region | division | subdivision | city |
locality`) and a `parentId` pointing to its parent — a self-referencing
tree, not nested subcollections five levels deep (which gets painful to
query). A user or listing then stores a `locationId` pointing to its most
specific known level, plus `latitude`/`longitude` for actual proximity
math.

Don't hardcode Cameroon-specific logic anywhere in application code — no
`if (country == 'Cameroon')`. The country's administrative data is just the
first row set in the `locations` collection; the app logic only ever asks
"what's near this lat/lng, bounded by this administrative level," never
"is this Cameroon."

## 14. Ranking (new requirement)

Search results must be ranked, not just filtered. Build one dedicated
`RankingService` function — never scatter scoring logic across widgets —
that takes a query and a user location and returns an ordered list based
on:

```
query/category match + location proximity + rating + completed jobs
+ availability + verification
```

Phase 1 doesn't need the exact weights to be perfect — it needs the
function to exist as a single, testable, adjustable unit rather than
inline sort logic buried in a `ListView` builder. That's what makes it
possible to tune later without touching UI code.

---

## 16. The five required features — architecture

Each of these gets its own model and service, kept as lean as it can be
while still being real, not a stub. None of them are personalization/ML
projects for Phase 1 — they're structured, rule-based, and extensible.

### Social feed

`FeedPost` — `id, authorId, type (jobCompleted | newListing | milestone | text), relatedOrderId (nullable), relatedListingId (nullable), content, imageUrl (nullable), createdAt, likeCount, commentCount`

The feed is sourced **from real platform activity**, not freeform posting —
a completed order can auto-generate a "milestone" post, a new listing can
generate a "newListing" post, and users can add a short text post on top.
This keeps the feed meaningful (evidence of real work, per your trust
principle) instead of becoming generic social media, which your own docs
explicitly warn against. Phase 1 feed query: posts from providers/posters
the user follows, chronological — no ranking algorithm needed here, that's
a different piece (see Recommendations below).

### Followers / following

`Follow` — `followerId, followingId, createdAt`

Powers the feed query above and lets a user get a lightweight "new listing
from someone you follow" notification. Keep the UI minimal: a follow
button on a profile, follower/following counts — no follower lists with
their own social graph browsing UI in Phase 1.

### Recommendation service

Rule-based, not ML — you don't have the usage volume for ML to outperform
rules yet, and a transparent rule-based score is easier to defend in a
project review than a black-box model anyway.

```
RecommendationScore =
  categoryAffinity (from the user's past orders/searches)
  + locationProximity
  + popularity (order count / rating)
```

Build this as its own `RecommendationService`, structurally identical to
the `RankingService` from section 14 but personalized per user rather than
per query. Same principle: one testable function, not logic buried in a
widget. This also means swapping in a real ML model later is a service
substitution, not a UI rewrite.

### Notification infrastructure

`Notification` — `id, userId, type (orderStatusChanged | newMessage | applicationStatusChanged | newFollowedPost), payload, read, createdAt`

Delivery: Firebase Cloud Messaging (FCM) for push, plus the `Notification`
Firestore doc for an in-app notification center. Triggers live in Cloud
Functions listening to the relevant Firestore writes (an order status
change writes a notification doc and sends a push) — not scattered
`sendNotification()` calls sprinkled through client code. Include basic
per-category preferences (orders, messages, applications, social) as
booleans on the user doc — structured, but still simple.

### Admin dashboard

Build this as a **separate surface**, not a hidden screen inside the
consumer app — a small Flutter Web admin panel reusing the same Firebase
project, gated by a custom claim (`admin: true`) on the Firebase Auth
token, checked both client-side and in Firestore Security Rules /
Cloud Functions (never trust a client-side-only check for admin access).

Minimum viable scope: users list (search/suspend), listings moderation
(remove/flag), a disputes queue (view + resolve), and basic counts
(users, listings, orders, applications) — not a full analytics product.

---

## 17. Updated build phases

Phases 1–7 are unchanged from section 11. These come after:

8. **Social layer** — Follow model, feed generation from real order/listing
   events, feed screen.
9. **Notifications** — Cloud Functions triggers, FCM setup, in-app
   notification center, preferences.
10. **Recommendations** — `RecommendationService`, a "Recommended for you"
    section on Home fed by it.
11. **Admin** — separate Flutter Web admin panel, custom claims, core
    moderation screens.

Building these last isn't a way of quietly deprioritizing them — it's the
sequence that lets each one be built against real data instead of
placeholders, which is faster overall and means less gets rebuilt later.

---

## 18. Before any code gets written — the actual audit

Everything above is target-state architecture. It cannot become real code
yet, because a real audit — the Step 1 both source documents insist on —
requires seeing your actual project. Specifically useful to share:

- `pubspec.yaml` (dependencies already in use)
- `lib/` folder structure (a directory listing is enough to start)
- Your existing user model / auth service files
- Your existing chat/message/conversation model files
- Firestore structure — a screenshot of your collections in the Firebase
  console, or your security rules file, if you have one

Once I can see these, I'll give you the same kind of honest report the
source doc asks for: what exists, what's reusable as-is, what needs
extending, and what (if anything) should be refactored — before a single
line of new code gets written.