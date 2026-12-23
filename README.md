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

## Running it locally

Open the folder in VS Code and use **Live Server** (the contact button won't load from `file://`).
