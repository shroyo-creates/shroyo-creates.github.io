# shroyo-creates.github.io

My personal portfolio website: an interactive 3D bookshelf where each book is one of my projects.

Live at https://shroyo-creates.github.io

## How it's built

- `index.html` is the whole site. The shelf design, 3D scene and cover artwork come from
  **Working Volumes by [ThreeUI](https://threeui.com/hero/complete-shelf-landing-page)**
  (Three.js r165). I replaced the book content with my own projects.
- `assets/threeui/contact-button.html` is ThreeUI's liquid-chrome
  [Get Started button](https://threeui.com/buttons/get-started-button), relabelled CONTACT.
  It runs in a sandboxed iframe and tells the page it was clicked with `postMessage`.

## Editing content

- **Projects:** edit the `BOOKS` list near the top of the `<script type="module">` in `index.html`
  (`title`, `note`, `deck`, `metaLabels`, `link`, ...). Keep exactly 7 books; the cover artwork has 7 slots.
- **Contact links:** edit `CONTACT_LINKS` in the small `<script>` just above it. Empty links are hidden.

## Inquiry box and private inbox

Visitors can send a message from the CONTACT card. Messages are stored in a free
[Supabase](https://supabase.com) database, and only I can read them at `/inbox.html`.

- `assets/inquiry/supabase-setup.sql`: creates the `messages` table and its Row Level Security
  rules (anyone may send, only my account may read or delete).
- `assets/inquiry/config.js`: the Supabase project URL and **publishable** key. Until both are
  filled in, the form stays hidden and the inbox says it isn't connected.

One-time setup:
1. Create a free project on supabase.com.
2. SQL Editor → paste `supabase-setup.sql` → Run.
3. Authentication → Users → Add user → my email and a strong password (auto-confirm).
4. Authentication → Sign In / Providers → turn off "Allow new users to sign up".
5. Project Settings → API Keys: copy the project URL and the publishable key into `config.js`.
   Never use the secret / service_role key on the website.

## Running it locally

Open the folder in VS Code and use **Live Server** (the contact button won't load from `file://`).
