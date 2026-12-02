# Static portfolio served by unprivileged nginx (port 8080). What ships is
# controlled by .dockerignore, which mirrors .vercelignore.
FROM nginxinc/nginx-unprivileged:1.27-alpine
COPY deploy/nginx.conf /etc/nginx/conf.d/default.conf
COPY --chown=nginx:nginx . /usr/share/nginx/html
# The server config is in the build context only so the COPY above can use
# it; it must not be downloadable from the site.
USER root
RUN rm -rf /usr/share/nginx/html/deploy
USER nginx
EXPOSE 8080
