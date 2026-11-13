# Deploying Edge To-Go Supplies on edgetogosupply.com

Prepared 2026-11-12 (evening) so the site can go live the moment the domain purchase finishes.
The site is fully static — `index.html` + `assets/products/` (51 product photos) + `icon.webp` —
no build step, no server code, and no muse.ai references in the page. It can be hosted free.

## Step 1 — Finish the domain purchase (Anil only)
- Porkbun cart is already prepared: **edgetogosupply.com, $11.81 for 1 year**, renewal the same $11.81/yr.
- Checkout is paused at the Porkbun account create/sign-in step (secure card in the main chat,
  account under anildps09@gmail.com). Anil completes the payment himself — no payment has been entered yet.

## Step 2 — Free hosting on Cloudflare Pages (Muse can do this once the domain is active)
1. Create a free Cloudflare account under anildps09@gmail.com.
2. Workers & Pages → Create → Pages → Connect to Git → pick the GitHub repo
   **anildps09-svg/Edge-To-go-supplies** (public). No build command; output directory = `/` (root).
   Every future push to GitHub then redeploys automatically.
   (Fallback: "Upload assets" with the site zip Anil already has.)
3. The site gets a free `*.pages.dev` address first — verify it there before touching DNS.

## Step 3 — Point the domain at the site
1. In the Pages project: Custom domains → Set up a domain → `edgetogosupply.com` (and `www`).
2. Cloudflare shows the DNS record to add at Porkbun (a CNAME), or offers a nameserver transfer.
   Add exactly what Cloudflare shows in the Porkbun DNS panel for the domain.
3. Wait for the domain to show "Active" in Cloudflare (usually minutes, can take a few hours).
   HTTPS is automatic and free.

## Step 4 — Verify the live site
- https://edgetogosupply.com loads with **no Muse header bars** (the reason for moving to an own domain).
- Business name + phone **479.224.8530** prominent; 123 products, sizes/pack counts, Request List all work.
- Contact email shown: edgetogosupply@gmail.com.

## Step 5 — Update the public profiles to the new address
- Google Business Profile website: Muse share link → https://edgetogosupply.com
  (profile was verified 2026-11-12 and expected visible by ~Nov 17, 2026; a recheck is already
  scheduled for Nov 17, 09:10 CT — update the website field in the same pass if it is live).
- Nextdoor business page website: is.gd/edgetogo → https://edgetogosupply.com
  (page is live: https://nextdoor.com/page/edge-to-go-supplies-centerton-ar/)
- Keep https://is.gd/edgetogo working as a backup link; it can be re-pointed later.

## Notes
- Total ongoing cost after purchase: $11.81/yr for the domain; hosting $0.
- Muse retains no GitHub write credential (tokens from 2026-11-12 chat were one-time);
  future code pushes need a fresh token/connect from Anil.
