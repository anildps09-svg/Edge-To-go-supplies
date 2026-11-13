# Edge To-Go Supplies — Website

Official website code for **Edge To-Go Supplies**, a wholesale restaurant & to-go
packaging supplier in Bentonville / Centerton, Arkansas.

- Phone: **479.224.8530**
- Email: edgetogosupply@gmail.com
- Domain: **edgetogosupply.com** (chosen 2026-11-12; purchase at Porkbun for $11.81/yr still pending as of 2026-11-13 — not yet registered)
- Catalog: 123 products in 21 categories, with SKUs, full-case and small-pack options,
  and a Request List that ends in a "Call 479.224.8530 to Order" button.

## Files

- `index.html` — the complete website (all pages/UI in one file: HTML + CSS + JavaScript,
  product catalog embedded). No build step, no server code, no database.
- `assets/products/` — the 51 product photos the page loads.
- `icon.webp` — site icon.

Keep `index.html` and the `assets` folder together — the page loads its photos from
`assets/products/`.

## Run it locally

Open `index.html` in any browser. Everything works offline except the product photos
are local files, so it works fully offline too.

## Deploy it (free options)

**Cloudflare Pages (recommended, works with the custom domain):**
1. Push this repo to GitHub.
2. In Cloudflare → Pages → Create → connect this repo (or drag-and-drop upload this folder).
3. No build command, output = the repo root.
4. Add the custom domain `edgetogosupply.com` in the Pages project; Cloudflare updates DNS
   automatically if the domain is on Cloudflare, or add the CNAME it shows at Porkbun.

**GitHub Pages:**
1. Repo Settings → Pages → deploy from `main` branch, root folder.
2. Add `edgetogosupply.com` as the custom domain and point the DNS at Porkbun to GitHub Pages.

## Notes

- Prices were added 2026-11-13: case price = WebstaurantStore match − $1, 3+ cases = Webstaurant − $3 per case; 116 of 123 products priced, 7 show "Call for price" (no Webstaurant match). Full price table: `prices-2026-11-13.csv`. Customers build a Request List (totals shown) and call to order.
- This repo is the backup of record for the site code (created 2026-11-12 so the code is
  never lost). The live Muse-hosted copy stays at the is.gd/edgetogo short link until the
  domain deployment is switched over.
