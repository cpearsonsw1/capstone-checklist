# capstone-checklist
GitHub Pages site backed by a new Supabase project

A shared, live checklist for the 115812 Action Learning Project (Massey MBA capstone), used by Cameron and Ahmed to track tasks, owners and deadlines from set-up through to the client presentation.

**Live site:** https://cpearsonsw1.github.io/capstone-checklist/

## What it does

- Tasks grouped by project phase, each with an owner, due date, notes and a tick box
- Changes appear for everyone signed in within a second or two
- Header shows overall progress, days to the report deadline and the next task due
- Overdue tasks are highlighted, with filters for open, overdue and by owner
- Sign-in required, limited to the two team email addresses

## Files

| File | Purpose |
|---|---|
| `index.html` | The whole site: page, styles and script |
| `redeploy.ps1` | Moves a new `index.html` from Downloads and pushes it in one step |
| `setup.sql` | One-off Supabase setup: table, access policy, live updates and starting tasks (kept locally, not needed in the repo) |

## How it works

`index.html` is a static page served by GitHub Pages. It talks to a Supabase project (Postgres database, login and realtime updates) using the Supabase JavaScript library. All task data lives in Supabase, not in this repo.

## Setup (one-off)

1. Create a new Supabase project in the Sydney region.
2. In Authentication > Sign In / Providers, turn off "Allow new users to sign up".
3. Edit `setup.sql` to add the two team emails, then run it in the SQL Editor.
4. In Authentication > Users, add a login for each team member using those same emails.
5. Copy the Project URL and publishable key from Project Settings > API into the two lines at the top of the script in `index.html`.
6. Push to GitHub and turn on Pages (Settings > Pages > Deploy from a branch > `main`, `/ (root)`).

## Updating the site

Download the new `index.html`, then from this folder in PowerShell:

```powershell
.\redeploy.ps1 "what changed"
```

GitHub Pages updates within a minute or two.

## Security

- Only the **publishable** key goes in `index.html`. It is designed to be public.
- Never commit the `sb_secret_` key. It bypasses all access rules.
- Access is enforced in Supabase by a row-level security policy that only allows the two team emails to read, add, edit or delete tasks.
- Public sign-up is turned off, so nobody else can create an account.
- Do not put confidential client information in task titles or notes beyond what the team and client have agreed can be stored here.
