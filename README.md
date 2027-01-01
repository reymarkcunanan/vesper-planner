# Vesper Planner
A responsive midnight-glass daily planner for wall tablets and phones. Today, month navigation, editable agenda and shopping lists, and overdue tasks work immediately. Device mode includes sample entries and persists in this browser. Signed-in accounts open a separate, initially empty cloud planner.

## Run and publish
Run `python3 -m http.server 8080` from this directory and open localhost:8080. Publish the repository via GitHub Settings → Pages → Deploy from a branch → main → / (root). No build required.

## Private sync
Create a Supabase project and execute schema.sql once in its SQL editor. Enable email/password authentication, configure confirmation email delivery, and set the Site URL and allowed redirect URL to the published Pages URL. Put the project URL and its publishable key in config.js. Never include a service-role or secret key. Sign into the same account on both devices. Database policies isolate accounts. Realtime updates and reconnection refresh keep the two views current. Online access is required for cloud writes. Local sample data stays separate.

## Wall setup
Use the hosted HTTPS URL as the start URL in Fully Kiosk Browser on Android with Keep Screen On enabled. On iPad open the page from the Home Screen and configure Auto-Lock or Guided Access for the display. On your phone select Shopping for a focused checklist.

## Acceptance check
Add a shopping item on one device, complete it on the other, and verify the change after a reload. Sign in with a second account and verify its list is empty. Test account isolation before a public launch.
