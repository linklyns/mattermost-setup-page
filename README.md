# Lyons Family Chat setup page

Static setup guide for the family Mattermost server, served at https://mattermost-setup.lyons.page.

- `index.html`: the whole page (no external requests).
- `nginx.conf` + `Dockerfile`: tiny unprivileged nginx on port 8080, with noindex and security headers.

To update Hector's abilities, edit the list after the `HECTOR ABILITIES` comment in `index.html`.
