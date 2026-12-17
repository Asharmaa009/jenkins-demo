FROM nginx:alpine
COPY app.sh /app.sh
RUN sh /app.sh > /usr/share/nginx/html/index.html
