# Static portfolio served by unprivileged nginx (port 8080). What ships is
# controlled by .dockerignore, which mirrors .vercelignore.
FROM nginxinc/nginx-unprivileged:1.27-alpine
COPY deploy/nginx.conf /etc/nginx/conf.d/default.conf
COPY --chown=nginx:nginx . /usr/share/nginx/html
EXPOSE 8080
