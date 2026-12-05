# Brewster

Never fly solo. Landing page for Brewster, the rooster with a mug.

Plain static site: `index.html` plus images. No build step, no dependencies.

## Layout
- `index.html` is the whole site (HTML, CSS, JS in one file).
- `img/` holds the web-sized images the page loads (WebP).
- `art/badges/` has the full-size shirt and social badges (transparent PNG, 1254px).
- `art/mascot/` has the six mascot poses (1024px PNG, white background).
- `art/` also has the arched wordmark and the mascot head logo.

## Run it locally
Open `index.html` in a browser. Or `python3 -m http.server` and visit http://localhost:8000.

## Brand
- Navy `#14284b`, amber `#f5a623`, red `#d62d20`, cream `#fff4d9`.
- Headline font: Bowlby One. Body font: Nunito (both Google Fonts).

## Deploy with GitHub Pages
1. Repo Settings > Pages > Source: "Deploy from a branch", branch `main`, folder `/ (root)`.
2. The site goes live at `https://<owner>.github.io/<repo>/`.

## Point brewster.beer at it
1. Make sure the domain is registered and renewed with a registrar you can log into. (It is not hosted anywhere right now.)
2. In the registrar's DNS, add four `A` records for the bare domain: `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153`. Add a `CNAME` for `www` pointing to `<owner>.github.io`.
3. Add a file named `CNAME` at the repo root containing one line: `brewster.beer`. (Or set the custom domain in Settings > Pages, which creates it.)
4. Wait for DNS, then tick "Enforce HTTPS" in Settings > Pages.
Check GitHub's current Pages docs before step 2 in case the addresses have changed.

## Merch interest (Supabase)
- The merch page saves "I'd buy this" taps and "notify me" emails to a Supabase table, `merch_interest`.
- Schema: `supabase/schema.sql`. Visitors can only insert; read the data in the Supabase dashboard (Table Editor).
- The project URL and the publishable key are in `merch.html`. They are meant to be public. Never put the secret or service_role key in this repo.
- Anyone can post to the table, so expect some junk rows. Filter or delete them in the dashboard.

## Before launch
- Swap in the final "Brewster's Rules" list.
- Decide on the innuendo lines ("Not Your Average Cock Tale", "Where the Cocks Hang Out") for social and merch. Fine for the site; check platform and print-on-demand policies.
- Email signup needs somewhere to store addresses (a form service or a small backend).
- Keep 21+ and drink-responsibly language on the page.
