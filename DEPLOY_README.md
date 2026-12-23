# Deploying PyMastery to Netlify + Supabase Database

## Files Included
- `index.html` — Complete PyMastery app (40 Python & OOPs lessons, Pyodide Python 3.12 compiler + micropip packages, OOPs Lab, Quizzes, Cheat Sheet, Master Admin Login, Sign Up / Sign In approval flow, and per-user Progress Calculator).
- `config.js` — Paste your Supabase URL and Anon Key here.
- `supabase_schema.sql` — Database tables (`app_users` & `user_progress`).
- `netlify.toml` — Netlify deploy & routing config.

## Step 1: Create Your Free Database (Supabase)
1. Go to https://supabase.com and create a free project.
2. Open **SQL Editor** -> **New Query**, paste the contents of `supabase_schema.sql`, and click **Run**.
3. Go to **Project Settings** -> **API** and copy:
   - **Project URL** (`https://xxxxx.supabase.co`)
   - **anon public key**

## Step 2: Connect the Database
Open `config.js` and paste your two values:
```js
window.PYMASTERY_CONFIG = {
  SUPABASE_URL: "https://xxxxx.supabase.co",
  SUPABASE_ANON_KEY: "your-anon-public-key"
};
```
*(If you leave them blank, the site still works using browser `localStorage`.)*

## Step 3: Deploy on Netlify
- **Option A (Fastest — Drag & Drop):** Go to https://app.netlify.com/drop and drag the extracted `pymastery-netlify` folder onto the page.
- **Option B (GitHub):** Push these files to a GitHub repo -> Netlify -> **Add new site** -> **Import an existing project** -> Deploy.

## Production Security Note
The included `supabase_schema.sql` uses simple demo policies so static Netlify deployment works immediately without a backend server. Before opening to public real-world users, switch to **Supabase Auth** (`auth.users`) and tighten Row Level Security (RLS) policies to `auth.uid()` so users can only modify their own progress and only admins can approve accounts.
