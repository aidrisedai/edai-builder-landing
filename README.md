# EdAI Builder Program landing page

One-screen landing page with a waitlist, plus a starter backend for the app.

- **Waitlist:** signups go to the `edai_waitlist` table in Supabase. See them under Table Editor.
- **Database setup:** `database.sql`, run once in the Supabase SQL Editor.
- **Keys:** `public/index.html` holds the project URL and the publishable key, which are meant to be public. Never add a secret or `service_role` key.
- **Hosting:** Render, set up by `render.yaml`. Pushing to `main` updates the live site.
- **Backend:** `api/server.js`, a small Node service with no packages yet. Run it with `cd api && npm start`. Secret keys go in Render's Environment settings, never in this public repository.
