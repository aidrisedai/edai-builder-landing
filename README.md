# EdAI Builder Program landing page

One-screen landing page with a waitlist. No build step: everything in `public/` is the live site, and nothing outside it is served.

- **Waitlist:** signups go to the `edai_waitlist` table in Supabase. See them under Table Editor.
- **Database setup:** `database.sql`, run once in the Supabase SQL Editor.
- **Keys:** `public/index.html` holds the project URL and the publishable key, which are meant to be public. Never add a secret or `service_role` key.
- **Hosting:** Render, set up by `render.yaml`. Pushing to `main` updates the live site.
