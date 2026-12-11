FROM nginxinc/nginx-unprivileged:1.31.5-alpine3.24-slim

ARG UID=101
ARG GID=101

USER root

RUN apk update && apk upgrade zlib && \
    rm -rf /usr/share/nginx/html/* && \
    rm /etc/nginx/conf.d/default.conf

USER $UID

COPY --chown=$UID:$GID ./packages/portal-admin/build /usr/share/nginx/html/portal-admin
COPY --chown=$UID:$GID ./packages/portal-citizen/build /usr/share/nginx/html/portal-citizen
COPY --chown=$UID:$GID ./packages/portal-officer/build /usr/share/nginx/html/portal-officer
COPY --chown=$UID:$GID nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 8080

ENTRYPOINT ["nginx", "-g", "daemon off;"]
