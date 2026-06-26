# jacynthjoyce.com — static site

A hand-built, zero-dependency static website for Dr. Jacynth Joyce. No build step, no
Node/npm required. Plain HTML + CSS + vanilla JS. Deploys to any static host
(Vercel, Netlify, GitHub Pages, GoDaddy).

## Deploy

This whole folder **is** the site — no build command, no framework. Two easy paths:

**A) Vercel via GitHub (recommended)**
1. Create a new GitHub repo, then from this folder:
   ```bash
   git init && git add -A && git commit -m "Initial site"
   git branch -M main
   git remote add origin https://github.com/<you>/jacynthjoyce-site.git
   git push -u origin main
   ```
2. On vercel.com → **Add New → Project → Import** that repo.
   - Framework Preset: **Other**
   - Build Command: *(leave empty)*
   - Output Directory: *(leave empty / `.`)*
   - Deploy.
3. In Vercel → **Settings → Domains**, add `jacynthjoyce.com` + `www.jacynthjoyce.com`,
   then add the DNS records Vercel shows you over at **GoDaddy**. SSL is automatic.

**B) Drag-and-drop (no GitHub)**
- Go to **vercel.com/new** (or **app.netlify.com/drop**) and drag this `jacynthjoyce-site`
  folder onto the page. It deploys instantly.

**After it's live (one-time):** submit any form once and click the confirmation email
FormSubmit sends to `info@jacynthjoyce.com` — that switches on form delivery for good.

## Still to wire (when ready)
- **Book "Buy" buttons** (`shop.html`, `data-buy="…"`, currently `#`) → drop in the
  purchase links once Jas picks a platform (Amazon / Payhip / Gumroad / Stripe).
- **Submissions inbox** → `FORM_RECIPIENT` near the top of `assets/js/main.js`.

## View it locally

Two options:

1. **Just open it.** Double-click `index.html`. (Carousels, menu, and forms all work
   from `file://` — header/footer are inlined into every page so there's no fetch.)
2. **Serve it** (nicer URLs, exactly how a host will serve it):
   ```bash
   cd ~/Desktop/jacynthjoyce-site
   python3 -m http.server 8800
   # open http://localhost:8800
   ```

## Pages

| File | Page |
|------|------|
| `index.html` | Home (9 sections, locked copy) |
| `about.html` | About — full bio + the four roles |
| `speaking.html` | Speaking — engagements, topics, photo carousel |
| `for-schools.html` | For Schools & Districts (full 9-section copy) |
| `impact.html` | Impact — videos, numbers, testimonials, 36-photo gallery |
| `shop.html` | Shop — the 3-book series + Virtual Academy |
| `educator-assessment.html` | Educator Thriving Assessment (coming-soon) |
| `school-audit.html` | School Culture & Educator Capacity Audit (coming-soon) |

## Design system

Strict **black + gold + white. No red.** Gold is `#e3bf53` (sampled from the JJ logo).
Type pairing: **Fraunces** (high-contrast editorial serif) for display headings +
**Inter** for body/UI — the serif/sans contrast is the brand's signature. Subtle film
grain + a gold hero glow add richness. All tokens live at the top of
`assets/css/styles.css`.

## Carousels & marquees

- **Photo carousels** (`assets/js/main.js`): touch/drag, dots, **autoplay**, pause on
  hover, responsive slides-per-view. Used on Speaking, Impact (peek gallery), and Media.
- **Auto-marquees** (CSS, continuous scroll, pause on hover): homepage stat bar and the
  For-Schools partner logo wall (two rows scrolling opposite directions).

## Videos (Impact page)

The 4 YouTube testimonials use a **click-to-play facade** (thumbnail + play button) so
there's no embed error on page load. On click they load the real embed inline. If a
specific video still errors after clicking, its uploader has embedding disabled — enable
it in YouTube Studio → Content → that video → Show more → "Allow embedding".

## Partner logos (For Schools)

Real partner logos (from Jas's "Partner School Logos" folder) live in
`assets/img/partners/` (`logo-01`…`logo-17`) and scroll in two white-tile marquee rows.
White tiles are used so every logo — colored crests, dark wordmarks — reads cleanly on
the dark theme. To add/remove, edit the `.logo-tile` list in `for-schools.html`.

## Booking

All "Book Dr. Joyce" / "Schedule a Strategy Call" CTAs point to her Calendly:
`https://calendly.com/jjoycellc/30min?month=2026-06`. The `?month=` param just preselects
a month — fine to drop it so it always opens the current month.

## Removed

The Media and Contact pages were removed at the client's request; booking now runs
through Calendly and the newsletter signup lives in the footer (`#community`).

## Images

`process-images.sh` is the script that compressed the source photos from
`~/Desktop/Jas Website/` (≈300 MB) down to web-ready JPEGs (26 MB total, longest edge
1800px, q80) using macOS `sips`. Re-run it if source photos change.

## TODO before launch (placeholders left as `href="#"`)

- **Shop buy buttons** (`data-buy="student|teacher|teen|series"`) → drop in Stripe
  Payment Link URLs.
- **Press kit downloads** on `media.html` → real PDF/ZIP links (EPK already points to
  the Canva link from the brief).
- **Forms** post nowhere yet — they show a success message client-side
  (`form[data-stub]` in `main.js`). Wire to a backend / form service (Formspree,
  Resend, etc.) when ready.
- **Social URLs** are best-guess from the brief's handles — confirm Instagram
  `@drjacynthjoyce`, LinkedIn `thejacynthjoyce`, YouTube `@drjacynthjoyce`. TikTok
  intentionally omitted.
- **Book covers:** Student & Teacher currently share the one mockup that existed
  (`assets/img/shop/teacher-student.jpg`); swap in a dedicated student cover when
  available.
- Optional: a 1200×630 `og.png` for social sharing, and a favicon.

## Deploy (quickest path)

Drag the `jacynthjoyce-site` folder into Netlify Drop, or push to GitHub and import to
Vercel. Then point the GoDaddy DNS for `jacynthjoyce.com` at the host. SSL is automatic
on both.
