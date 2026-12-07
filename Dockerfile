# Serves the Hugo output. Two builds use it, both running `hugo` first to produce ./public:
#   preview-image.yml  -> sha-<short>, baseURL "/", for per-PR previews
#   publish-stuff.yml  -> prod-sha-<short>, the real baseURL, for koudijs.dev itself
# Pinned by version and digest, so Dependabot proposes (and the routing test
# gates) base image bumps. Since nginx 1.31.7 the image is published as
# nginx/nginx-unprivileged; the old nginxinc/nginx-unprivileged name no longer
# gets updates. See https://github.com/nginxinc/docker-nginx-unprivileged#readme
FROM nginx/nginx-unprivileged:1.31.10-alpine@sha256:0b6e0a5899ea3f5f9cb08ffa346501ffce05bc2e7b88f45e1289386667eaaf97
# Serve Hugo's pretty URLs for both /path and /path/ as a direct 200 (no
# redirect), so the container's internal :8080 never leaks into a Location
# header behind the preview reverse proxy. See nginx/default.conf.
COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY public/ /usr/share/nginx/html/
EXPOSE 8080
