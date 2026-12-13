# BBB FY27 · MBR2 — installable phone app (GitHub Pages)

## A. Supabase (once)
1. SQL Editor → run `database/schema.sql`.
2. Authentication → Users → Add user (tick **Auto Confirm User**) for each staff member.
3. **Authentication → Sign In / Providers → Email → turn OFF "Allow new users to sign up".**
   (The app key is public; with sign-ups open, a stranger could create an account and read student data.)
4. Table Editor → `bbb_rc` → Insert → Import data from CSV → `bbb_rc.csv` (kept OFF GitHub, see below).

## B. Put the app on GitHub Pages
1. github.com → New repository (e.g. `bbb-app`), Public (Pages on free plan needs public).
2. Upload ALL files in this folder (index.html, manifest.json, sw.js, icon-192.png, icon-512.png, database/, README.md).
3. Repository → Settings → Pages → Source: *Deploy from a branch* → `main` / `/ (root)` → Save.
4. After ~1 minute your app is at `https://YOUR-NAME.github.io/bbb-app/`.

## C. Install on a phone
- **Android (Chrome):** open the link → ⋮ menu → *Install app* (or *Add to Home screen*).
- **iPhone (Safari):** open the link → Share button → *Add to Home Screen*.
Sign in with the Supabase user. Updates: push a new `index.html`; the app picks it up the next time it is opened online.

## ⚠ Privacy
- NEVER upload `bbb_rc.csv`, rosters or any Excel with children's names to GitHub. Only the app files above.
- Student data lives only in Supabase, behind login. Use a strong password (not 123456).
- If your Supabase project changes, edit the `BUILT` line near the top of the script in `index.html`
  (or paste the new URL/key in the app: Settings → Save & reload).
