# سایت از روی یک فایل zip ساخته می‌شود (کنار همین Dockerfile فقط یک فایل zip بگذار).
FROM nginx:alpine

COPY *.zip /tmp/site.zip

RUN set -e; \
    mkdir /tmp/site; \
    unzip -q /tmp/site.zip -d /tmp/site; \
    SRC="$(dirname "$(find /tmp/site -name index.html | head -n 1)")"; \
    test -f "$SRC/index.html"; \
    cp "$SRC/nginx.conf" /etc/nginx/store.conf.template; \
    cp "$SRC/docker-entrypoint.d/40-store-config.sh" /docker-entrypoint.d/40-store-config.sh; \
    chmod +x /docker-entrypoint.d/40-store-config.sh; \
    rm -f /etc/nginx/conf.d/default.conf; \
    cp -r "$SRC"/. /usr/share/nginx/html/; \
    cd /usr/share/nginx/html; \
    rm -rf Dockerfile nginx.conf docker-entrypoint.d README.md tools; \
    chmod -R u=rwX,go=rX /usr/share/nginx/html; \
    rm -rf /tmp/site /tmp/site.zip

EXPOSE 80
