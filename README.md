# VoltQuote

VoltQuote is an installable, offline-first web app for preparing house-wiring, solar, CCTV, gate-automation and access-control quotations in Ghana cedis (GHS), Nigerian naira (NGN) or US dollars (USD).

## Included

- `index.html` — the application, based on the supplied VoltQuote HTML.
- `icon-192.png`, `icon-512.png` — supplied app mark in PWA sizes.
- `manifest.json` — installable-app metadata.
- `sw.js` — service worker that caches the app shell for offline reopening.
- `config.js` — optional Supabase connection settings (blank by default).
- `schema.sql` — database table and row-level security policies for cloud quote backup.
- `privacy.html` — in-app privacy notice.

## Run locally

A PWA service worker requires HTTPS or localhost. For a quick local test, run a static server in this folder, for example:

```bash
python -m http.server 8000
```

Then open `http://localhost:8000` in your browser. The browser's service-worker support is available on localhost.

## Publish for free with GitHub Pages

1. Create a free GitHub account and a new public repository named `voltquote`.
2. Upload all files in this folder to the repository root (not the enclosing folder).
3. In the repository, open **Settings → Pages**.
4. Under **Build and deployment**, choose **Deploy from a branch**, select `main` and `/ (root)`, then save.
5. Wait for GitHub Pages to publish the site. Open the published HTTPS address on your Android phone.
6. In Chrome, use **⋮ → Install app** or **Add to Home screen**. The app can then open from its own icon.

GitHub Pages is static hosting; it does not run a server. VoltQuote's core quoting and local history work in the browser. The first visit needs internet to load the page. After the app shell has been cached once, it can reopen offline. WhatsApp sharing and cloud sync need internet.

## Optional free cloud sync with Supabase

Cloud accounts are optional. Without configuration, VoltQuote works locally on that device and does not require an account.

1. Create a Supabase project on its free plan.
2. In the Supabase SQL Editor, run the contents of `schema.sql`.
3. In **Project Settings → API**, copy the Project URL and the anon/publishable key.
4. Edit `config.js` and paste those two values into `supabaseUrl` and `supabaseAnonKey`.
5. Upload the updated `config.js` to GitHub Pages and reload the app.
6. Create an account in VoltQuote, confirm your email if Supabase requests it, then sign in.

**Security:** only use the Supabase anon/publishable key in `config.js`. Never put a `service_role` or secret key in browser code. The supplied SQL enables row-level security and limits each authenticated user to their own quote record. Keep Supabase email-confirmation and authentication settings enabled as appropriate. Free-tier quotas and availability are controlled by Supabase and can change.

## Backups and device storage

- Local quote history is saved in browser storage on the device. Clearing browser/site data can erase it.
- When signed in and connected, the current VoltQuote data object is synchronized to the user's private Supabase row.
- Sign out does not delete the local quote history.
- Use **Delete my saved online data** to delete the cloud quote row. This is separate from deleting the Supabase login itself.
- For important business records, export/print quotations and maintain independent backups.

## Notes on estimates

Solar sizing is preliminary only. A qualified installer must verify the site survey, equipment datasheets, panel string voltage, controller limits, cable sizes, fuses, earthing and applicable standards before installation. House-wiring and other installation quotes are also estimates subject to site inspection and professional design/testing.

## Free-tier note

The app source, PWA installation and GitHub Pages hosting can be used without a paid plan. Supabase offers a free tier with quotas and possible project inactivity limits. Domain names, SMS/email delivery beyond provider allowances, or future services may incur costs; none are required for offline local quoting.
