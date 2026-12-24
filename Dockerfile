FROM nginxinc/nginx-unprivileged:stable-alpine-slim
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html christmas.html /usr/share/nginx/html/
COPY memories-490341571042992/ /usr/share/nginx/html/memories-490341571042992/
EXPOSE 8080
