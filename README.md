# Lyons Family Chat pages

Static pages for the family Mattermost server, served by one small nginx container:

- https://mattermost-setup.lyons.page: the setup guide (`index.html`), plus the Christmas page at a secret path (`christmas.html`, `memories-…/`).
- https://mattermost-tips.lyons.page: short how-to tips (`tips.html`). nginx picks the page by the address that was typed.

Files:
- `nginx.conf`: one server block per address. `headers.conf`: noindex, strict CSP, no access log, shared by both.
- `Dockerfile`: tiny unprivileged nginx on port 8080. Every page file must be listed in its COPY lines.

To update Hector's abilities, edit the list after the `HECTOR ABILITIES` comment in `index.html`.

## Adding a tip

The tips page is a search box above a list of questions grouped by topic. Tapping a question opens its answer, and opening one puts its link in the address bar (`https://mattermost-tips.lyons.page/#id`).

1. In `tips.html`, find the `TIPS` comment. Each topic is a `<section class="grp">`, and each question is a `<details class="tip">`.
2. Copy a `<details>` block and change:
   - `id`: short, lowercase, with dashes. It's the question's link.
   - `<summary>`: the question.
   - `data-k`: extra words people might search for.
3. Write a one-sentence answer (`class="ans"`), then up to 5 numbered steps. Extras go in the `good` list underneath.
   For different phone and computer steps, add `data-both` to the `<details>`, put `<div class="devs"></div>` under the answer, and wrap the steps in `<div class="phone">` and `<div class="pc">`.
4. For a new topic, copy a whole `<section>`.
5. Commit, push, and click Redeploy in Coolify.
