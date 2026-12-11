FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
COPY matrix /usr/share/nginx/html/matrix
COPY assets /usr/share/nginx/html/assets
EXPOSE 8080
RUN sed -i 's/listen       80;/listen       8080;/' /etc/nginx/conf.d/default.conf