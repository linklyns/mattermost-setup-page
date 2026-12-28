# Lyons Family Chat pages

Static pages for the family Mattermost server, served by one small nginx container:

- https://mattermost-setup.lyons.page: the setup guide (`index.html`), plus the Christmas page at a secret path (`christmas.html`, `memories-…/`).
- https://mattermost-tips.lyons.page: short how-to tips (`tips.html`). nginx picks the page by the address that was typed.

Files:
- `nginx.conf`: one server block per address. `headers.conf`: noindex, strict CSP, no access log, shared by both.
- `Dockerfile`: tiny unprivileged nginx on port 8080. Every page file must be listed in its COPY lines.

To update Hector's abilities, edit the list after the `HECTOR ABILITIES` comment in `index.html`.

## Adding a tip

The tips page shows a search box and big tiles grouped by topic. Each tile opens one tip on its own screen, with its own link (`https://mattermost-tips.lyons.page/#id`).

1. In `tips.html`, find the `TIPS` comment. Each tip is one `<article class="tip">…</article>`.
2. Copy an article and change:
   - `id`: short, lowercase, with dashes. It's the tip's link.
   - `data-title`: the question on its tile.
   - `data-topic`: the heading it goes under. Use the same words to join an existing group.
   - `data-icon`: video, shrink, poll, vote, flag, unread, folder or hector.
   - `data-k`: extra words people might search for.
3. Write a one-sentence answer, then up to 5 numbered steps. Put extras in a "More details" fold. For different phone and computer steps, add `<div class="dev"></div>` and wrap the steps in `<div class="phone">` and `<div class="pc">`.
4. Commit, push, and click Redeploy in Coolify.
