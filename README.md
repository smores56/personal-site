Personal Site
=============

My personal website, a single static page at <https://sammohr.dev/>.

The site is plain HTML and CSS in `docs/`, with no build step. `Containerfile`
builds the static image `ghcr.io/smores56/personal-site:latest`: Caddy serves
`docs/` on port 8080 and carries the security headers that used to live in
Cloudflare's `docs/_headers`. The image runs in the `apps` tenant on smortress
through `homelab-apps`' `apps/personal-site/app.toml`; the edge Caddy terminates
TLS for the apex and proxies to it. The keyboard index lives at
<https://github.com/smores56/keyboards>; <https://keyboards.sammohr.dev> is a
redirect to it.

Preview locally with `podman build -t personal-site . && podman run --rm -p
8080:8080 personal-site`, or `python3 -m http.server -d docs` for the content
alone. Edit `docs/index.html` or `docs/style.css`, commit, and push to `main`;
the `publish-image` workflow builds and pushes the image, and the tenant floats
its tag.

The resume is a separate generated artifact at <https://resume.sammohr.dev> and
is not part of this repository.
