# APEX — Study App (Web)

APEX by **Apurba Laskar** — a mobile-first study app that runs in the browser and
installs to the iPhone Home Screen like a real app. No App Store needed.

Rebuilt as a faithful replica of the APEX Android app (APEX 2.8.0) from its
APK strings/assets — see `APK_STRINGS.md` for the full inventory. Features:
Plan your Day (TASKS/NOTES), My Plan + Timetable, Focus/Pomodoro + Stopwatch,
Syllabus + Revision, Flashcards + MCQ quiz, Math workouts/tricks/tables/grid/
duel, Exams countdown (exact/tentative/TBA), Results, Accounts (Cash/Bank/UPI),
Attendance, To-Do/Reminders, Notes/Albums/photos, Analytics, Achievements,
backup export/import (JSON + clipboard), Recycle Bin, System/Light/Dark theme,
and APEX Account login with cloud sync (Supabase). Reminders use the web
Notification API and fire while the app is open.

The app works fully offline/local without logging in. Data is stored in the
browser (`localStorage`); when you log in, it syncs to your Supabase project
so phone and computer stay in step (last-write-wins).

## Files

| File | Purpose |
|---|---|
| `index.html` | The whole app (HTML/CSS/JS, Supabase JS via CDN) |
| `manifest.json` | PWA manifest (name, icon, standalone display) |
| `logo.png` | APEX logo / app icon (512×512) |
| `assets/` | APK assets: logo, profile, noData, Poppins fonts (+OFL) |
| `APK_STRINGS.md` | User-facing strings inventory extracted from the APK |
| `setup.sql` | One-time Supabase table + security policies |
| `README.md` | This file |

## 1. One-time Supabase step (needed for login sync)

The Supabase project is `https://qygsggrbjpltafarypel.supabase.co`, but the
sync table does not exist yet. Create it once:

1. Open the [Supabase Dashboard](https://supabase.com/dashboard) and select the project.
2. Go to **SQL Editor → New query**.
3. Paste the contents of `setup.sql` and click **Run**.
4. (Optional) In **Authentication → Providers → Email**, you can turn off
   "Confirm email" if you want sign-up to log you in instantly. Otherwise
   confirm via the email link, then log in.

That creates the `apex_state` table with Row Level Security so each user can
only read/write their own row. The publishable key embedded in `index.html`
is public by design — RLS is what protects the data.

Until this step is done, the app still works locally; the sync indicator will
say "Sync setup needed".

## 2. Publish on GitHub Pages

```bash
cd apex-web
git init
git add index.html manifest.json logo.png setup.sql README.md
git commit -m "APEX web app"
git branch -M main
git remote add origin https://github.com/Apurba003/apex-web.git
git push -u origin main
```

Then on GitHub: **repo → Settings → Pages → Build and deployment →
Source: Deploy from a branch → Branch: `main` / `(root)` → Save.**

After a minute the app is live at:

```
https://apurba003.github.io/apex-web/
```

Every future `git push` to `main` redeploys automatically.

## 3. Add to iPhone Home Screen

1. Open the GitHub Pages URL in **Safari** on the iPhone.
2. Tap **Share** (square with arrow) → **Add to Home Screen** → **Add**.
3. APEX now opens full-screen from its own icon, like a native app.

## Using sync

- **Settings tab → sign up / log in** with email + password.
- On login the app pulls your cloud data if it is newer, otherwise pushes
  your local data up. After that, every change syncs automatically
  (watch the pill at the top-right), and **Sync now** forces it.
- **Backup**: Settings → Export backup downloads `apex-backup.json`;
  Import restores it on any device — handy even without an account.

## Local test

```bash
cd apex-web
python3 -m http.server 8000
# open http://localhost:8000
```
