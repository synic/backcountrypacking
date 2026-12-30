FROM nginx:stable-alpine-slim

COPY nginx.conf /etc/nginx/nginx.conf
COPY web/ /web/

EXPOSE 8080

# Skips the stock entrypoint, which tries to edit files under /etc/nginx.
ENTRYPOINT ["nginx", "-e", "stderr", "-g", "daemon off;"]
CMD []
