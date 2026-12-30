FROM nginx:1.30.9-alpine3.24
COPY html/ /usr/share/nginx/html/
RUN date > /usr/share/nginx/html/buildtime.txt
