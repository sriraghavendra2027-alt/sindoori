# Sindoori Accessories — shop management app

Mobile-first business app for **Sindoori Accessories, Vikarabad, Rangareddy, Telangana**: products with photos, stock, purchases from suppliers, sales bills (PDF and WhatsApp), returns and cancellations, expenses, profit and loss, and 13 reports with PDF and Excel export. It installs on the phone's home screen and opens without internet.

It is plain HTML and JavaScript. There is nothing to build, so it runs on GitHub Pages as-is.

## 1. Put it on GitHub Pages

1. Create a new repository on GitHub, for example `sindoori-accessories`.
2. Upload **all** the files and folders in this zip to the repository (keep `vendor/` and `icons/` as folders).
3. In the repository go to **Settings → Pages**. Under *Build and deployment* choose **Deploy from a branch**, branch **main**, folder **/ (root)**, then **Save**.
4. After a minute the site is live at `https://YOUR-USERNAME.github.io/sindoori-accessories/`.

At this point the app works, but each phone keeps **its own separate data**. To have one shop that everyone shares, do step 2.

## 2. One shared shop for everyone (Supabase, free)

1. Sign up at **supabase.com** and create a new project (choose the **Mumbai** region, closest to Vikarabad).
2. Open **SQL Editor → New query**, paste the whole of `supabase.sql`, and click **Run**.
3. Go to **Authentication → Sign In / Providers** and turn **off** “Allow new users to sign up”. Only accounts you create can then open the shop.
4. Go to **Authentication → Users → Add user** and create an account (email + password) for yourself and for each staff member. Tick *Auto confirm*.
5. Go to **Authentication → URL Configuration** and set **Site URL** to your GitHub Pages address. Password-reset emails link back there.
6. Go to **Project Settings → API** and copy the **Project URL** and the **anon public** key.
7. In GitHub, open `config.js`, click the pencil to edit, paste the two values between the quotes, and commit.

Everyone now signs in with their email and password and sees the same products, bills and stock, updated live. Every saved entry records who made it (see Settings → Activity log).

## 3. Install on phones

- **Android (Chrome):** open the site, then menu ⋮ → **Install app**.
- **iPhone (Safari):** open the site, tap **Share → Add to Home Screen**.

## First run

The first screen offers **Try it with sample data**, **Start with my own data**, or **Restore from backup file**. Sample records are tagged *Sample* and can be removed from **Settings → Remove all sample data** before real trading starts.

## Backups

**Settings → Download backup** saves one `.json` file with every record and photo. **Restore from backup** brings it back on any phone. The dashboard reminds you if no backup has been saved for 7 days.

## Files

| File | What it is |
|---|---|
| `index.html` | The whole app |
| `config.js` | Your Supabase settings (empty = data stays on each phone) |
| `supabase.sql` | Database setup for the shared shop |
| `sw.js`, `manifest.webmanifest`, `icons/` | Home-screen install and offline support |
| `vendor/` | Supabase, PDF and Excel libraries (kept in the repo so nothing depends on other websites) |
| `seed.json` | The sample shop data |
