# CAT 2027 Daily Practice & Mock Tracker

A clean, multi-user CAT 2027 preparation tracker with daily VARC/DILR/QA checklists, streak tracking, mock score progression graphs, and an essay reading library.

## Quick Deploy (GitHub + Vercel + Supabase)

1. **Supabase Setup (Optional for Cloud Sync & Google Sign-In)**
   - Create a free project at https://supabase.com
   - Open **SQL Editor** and run `supabase_setup.sql`
   - In **Project Settings -> API**, copy your **Project URL** and **anon public key**
   - Paste them into `SUPABASE_URL` and `SUPABASE_ANON_KEY` in `index.html`

2. **Push to GitHub**
   - Create a new repository on GitHub (e.g. `cat-2027-tracker`)
   - Upload `index.html`, `README.md`, and `supabase_setup.sql` (or push via `git`)

3. **Deploy on Vercel**
   - Import the GitHub repository at https://vercel.com and click **Deploy**
   - Add your live `.vercel.app` URL to Supabase **Authentication -> URL Configuration -> Site URL**
