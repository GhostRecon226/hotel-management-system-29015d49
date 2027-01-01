# Roadmap: the one page

Last updated 1 Jan 2027. This is the first page to open. It says what is done, what is in progress and what is left. Each line points to the file that holds the detail. When something changes, change it here first.

Where the detail lives:

- Requirements and their status: `docs/requirements.csv` (the register; `docs/HMS_R1_Requirements.xlsx` is built from it).
- Decisions: `docs/decisions.md`.
- Ideas we chose to do later: `docs/backlog.md`.
- Faults we know about: `docs/known-issues.md`.
- Latest audit (1 Jan 2027): kept in Peter's Claude project (`audit-2027-01-01`) with the shared to-do list, which numbers every open item TD-001 to TD-100. The audit of 2 Nov 2026 is `docs/audit-2026-11-02.md` (older).
- Dry run steps: `docs/pilot-dry-run.md`.
- Setup and launch steps: `docs/setup-checklist.md`, `docs/deployment-plan.md`.

## 1. Done

- 201 of 203 requirements are built and tested (1 is database only, 1 has a known limit). The other 2 are in section 3.
- Practice and live databases are both at 89 migrations, with identical version lists (read 1 Jan 2027, after the platform console merge).
- Day 61 after the trial (PLT-018): the hotel moves to the cheapest plan that fits, has 14 days to pay, then becomes read-only. Plan prices are entered (Starter ₦30,000, Standard ₦45,000, Pro ₦80,000 a month; yearly is 10 months).
- Offline mode stages 1, 2, 3a and 3b: saved lists readable with no connection, and charges, payments, housekeeping, check-out, room moves and check-in wait on the device and send when the connection returns. An ID number typed offline stays on the device only until it is sent. Walk-in is not built.
- Website: the contact form sends through the server (PLT-019; sending works on practice since 1 Jan 2027), security headers on every page (PLT-020), and a web app manifest so Zikora can be added to a phone home screen (PLT-021).
- Owner summary at the top of the platform console (PLT-024): hotels by status, new hotels this week and month with a change on the week before, trials ending within 14 days, hotels gone quiet, and the monthly list price of Active hotels. Account data only. Merged 13 Oct 2026.
- Home page weight (PLT-023): the first page load went from 823 KB to 456 KB of script (243 KB to 142 KB compressed). CI fails a build that goes over the limit.
- QA audit, phone layout fixes, Load more on long lists, top-bar search and one rule for money collected are done.
- Demo hotels and the old platform operator were removed on practice and live on 13 Oct (PLT-025). Both projects hold 0 hotels and 0 operators. Backups are in `~/hotel-desk-backups`.
- Sign-up safety check (PLT-026) is switched on: site key in Vercel, CAPTCHA protection on in practice and live Supabase (14 Oct).
- Screens redone by role, all merged: front desk (#127), housekeeping (#128), the soft light look across the app (#129), cashier (#130), owner and manager (#131), maintenance (#132) and the platform console (#133, 1 Jan 2027). Setup, Guests, Reservations, Admin subpages, folio detail, Reports detail and the print layouts are not redone yet (to-do items TD-068 to TD-074).
- Mail (1 Jan 2027, to-do TD-006 to TD-010): the hello@zikorahq.com mailbox is on Zoho Mail and works both ways. The Resend key and sender are set in Vercel. On practice a real trial reminder and a contact form message both arrived. Resend stays on the Free plan for the pilots. Live has not been tested.

## 2. In progress (this week)

| Item | Who | State |
|---|---|---|
| Test the staff screens on a real iPhone and an Android phone, including Add to Home Screen and an ID photo | Peter | Not started |
| Platform operator on practice, then live. Nobody can open `/platform` until one exists. The hello@ mailbox now exists. | Peter, with Claude | Not started (to-do TD-017, TD-018, TD-022) |
| Test hotel and staff on practice for the dry run | Peter, with Claude | Not started. Overdue (was 14 Oct). |
| Dry run of one hotel day (`docs/pilot-dry-run.md`) | Peter and a second person | Overdue (was 14 Oct). New date to be set. |
| Paystack test mode on `practice.zikorahq.com`, then live (`docs/setup-checklist.md` section I) | Peter, then Claude tests | Waiting on the test key in Vercel |
| Fixes from the dry run | Claude | Keep a day free after the run |
| Questions to the pilot hotel on kitchen and store | Peter sends | Draft ready |
| Tax questions to the accountant | Peter sends | Draft ready |
| Legal pack to counsel | Peter sends | Draft ready |
| Error and uptime monitoring (Sentry, UptimeRobot) | Peter | Decided 1 Jan 2027: set up in the week before the first client is onboarded (to-do TD-012 to TD-014) |

## 3. Left to build or settle

### Before the first pilot hotel
Nothing blocks the pilot in code. Four steps block it in practice: a platform operator, a working hello@ mailbox, the Resend key and sender in Vercel, and the test hotel for the dry run. New ideas go in `docs/backlog.md`.

### Before the first paying hotel
| Item | Owner | Source |
|---|---|---|
| Switch billing on (Paystack key, webhook). Built; Paystack account approved. Test mode on a practice address first, then live. Steps in setup-checklist section I. Until then payment is arranged by email to hello@zikorahq.com | Peter and Claude | PLT-012, PLT-017, A13 |
| Tax rates signed off: service charge 10%, VAT 7.5%, levy 0% are unverified. Also fees, discounts, and tax on food and drink | Accountant | A11 |
| Email sending: Resend key and sender in Vercel (also starts the contact form). Resend is on the Free plan, 30 emails an hour | Peter | Done on practice 1 Jan 2027. The app sends only when someone clicks Run now until Vercel Pro turns the 5-minute job on. Live not tested. |
| Vercel Pro (turns the 5-minute email job back on), Supabase Pro and backups check | Peter | D5 |
| Sentry, UptimeRobot, GitHub Pro | Peter | Sentry and UptimeRobot: the week before onboarding. GitHub Pro and a private repository: held until the first client is onboarded (decision TD-003, 1 Jan 2027). `docs/safety-net.md` |
| Live Supabase Site URL. (CRON_SECRET is set for Production, read 2 Nov.) | Peter | QA-03 |
| Confirm hello@zikorahq.com is a real mailbox | Peter | Done 1 Jan 2027 (Zoho Mail, mail in and out checked) |
| Legal pages (14 stand-ins, Terms section 4, the FAQ offline answer), then switch off the Vercel build override | Peter and counsel | QA-24 |
| Full script policy (CSP) | Claude, after phone tests | audit |

### Asked for by a pilot hotel (not built)
| Item | Size | State |
|---|---|---|
| Store and stock (items, receive, issue, counts, variances) | About 1 week | Scoped. Waits for the hotel's answers. |
| Restaurant and point of sale (orders, kitchen tickets, room charge or pay at table) | About 2 weeks | Scoped. Waits for the hotel's answers. |
| Night audit and stock audit upgrades | A few days | Scoped. |

### Not built, by choice (R2 or later)
| Item | Why it waits | Source |
|---|---|---|
| Offline walk-in | Needs a new guest made on the device (client ids, a database change) | decision A12 |
| Night audit gate (stop the roll while a shift is open) | A hard stop could freeze a small hotel | DAY-005 |
| Overbooking allowance | Changes how rooms are sold; no pilot hotel has asked | SET-002, QA-17 |
| Company accounts as a real record | Corporate is a booking source and a free-text name for now | decision A3 |
| Daily owner summary by email | Needs email first | backlog |
| Recipes, batches and expiry, supplier orders, room service | After store and restaurant | scope doc |
| Property photo, weather, "up 12%" on the dashboard | Nice to have | backlog |
| Photos on damage reports and service requests | Maintenance tickets are done | backlog |
| Google sign-in, dark theme | Nice to have | QA-19 |
| SMS and WhatsApp messages | Screens say not available yet | QA-20 |

## 4. Open decisions for Peter

| Decision | Recommendation |
|---|---|
| Pilot hotels: set to Active, or let day 61 run. (The demo hotels were removed on 13 Oct.) | Set pilot hotels to Active once they start. |
| Make the GitHub repository private and buy GitHub Pro (to-do TD-003, TD-020) | Held by Peter on 1 Jan 2027 until the first client is ready to onboard. Scan the full history for keys first. Do it before go-live. |
| Outside penetration test (to-do TD-005) | Decided yes on 1 Jan 2027: Claude writes the scope, Peter collects 2 to 3 quotes, and the test is booked for the weeks before the first client. Run it on practice, never live. |
| Build kitchen, store and restaurant, and in what order | Ask the pilot hotel the 8 questions first. Store first, then restaurant. |
| Offline walk-in | Ask the pilot hotels how often the connection drops. The downtime pack (`/downtime`) covers longer outages. |
| Sign-up safety check (PLT-026): on in both Supabase projects since 14 Oct. | Done. Check it again on the first real sign-up. |
| Fix the last-room test so it runs on any machine | Needs Peter's yes, because it changes an existing test. I show before and after. |
| Make the offline check-in browser test stand alone (`e2e/offline-stage3.spec.ts`, "a check-in entered with no connection") | Known limit, not a fault in the app. Run alone it fails, even on main; in the full suite it passes. Leave as is for the pilot. A fix changes an existing test, so it needs Peter's yes, with before and after. |
| Overbooking allowance (QA-17) | Skip for the pilot. |

## 5. Offline mode, in plain terms

- Built: a signed-in device keeps reading its last loaded lists with no connection. Charges, payments, housekeeping updates, check-out, room moves and check-in wait on the device and send when the connection returns. Every money write has an idempotency key, so a repeat never posts twice.
- Not built: walk-in, sign-in itself, and everything else not listed above. They still need internet.
- A printable downtime pack covers longer outages.
