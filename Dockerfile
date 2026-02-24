FROM nginx:alpine

COPY index.html /usr/share/nginx/html/
COPY style.css /usr/share/nginx/html/
COPY image.jpg /usr/share/nginx/html/

# Force Nginx to listen on 8085
RUN echo 'server { \
    listen 8085; \
    listen [::]:8085; \
    server_name localhost; \
    root /usr/share/nginx/html; \
    index index.html index.htm; \
}' > /etc/nginx/conf.d/default.conf

EXPOSE 8085

CMD ["nginx", "-g", "daemon off;"]