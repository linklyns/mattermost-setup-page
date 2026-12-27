# Lyons Family Chat pages

Static pages for the family Mattermost server, served by one small nginx container:

- https://mattermost-setup.lyons.page: the setup guide (`index.html`), plus the Christmas page at a secret path (`christmas.html`, `memories-…/`).
- https://mattermost-tips.lyons.page: short how-to tips (`tips.html`). nginx picks the page by the address that was typed.

Files:
- `nginx.conf`: one server block per address. `headers.conf`: noindex, strict CSP, no access log, shared by both.
- `Dockerfile`: tiny unprivileged nginx on port 8080. Every page file must be listed in its COPY lines.

To update Hector's abilities, edit the list after the `HECTOR ABILITIES` comment in `index.html`.

## Adding a tip

1. In `tips.html`, find the `TIPS` comment. Each tip is one `<article class="tip" id="..." data-title="...">…</article>`.
2. Copy an article, give it a new `id` (short, lowercase, with dashes) and a `data-title`, and write the tip. The buttons at the top of the page are made from `data-title` by themselves.
3. Commit, push, and click Redeploy in Coolify.
