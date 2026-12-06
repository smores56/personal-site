# The static site image: docs/ is the whole artifact, and Caddy is the server.
# The tag this publishes is what homelab-apps' apps/personal-site/app.toml runs;
# the security headers that used to live in Cloudflare's docs/_headers are in
# Caddyfile beside this file.
FROM docker.io/library/caddy:2-alpine

COPY Caddyfile /etc/caddy/Caddyfile
COPY docs/ /srv/site/
