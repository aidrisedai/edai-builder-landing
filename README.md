# EdAI Builder Program landing page

One-screen landing page with a waitlist. No build step: `index.html` and `fonts/` are the whole site.

- **Waitlist:** signups go to the `edai_waitlist` table in Supabase. See them under Table Editor.
- **Database setup:** `database.sql`, run once in the Supabase SQL Editor.
- **Keys:** `index.html` holds the project URL and the publishable key, which are meant to be public. Never add a secret or `service_role` key.
