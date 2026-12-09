FROM almalinux:9
RUN dnf install -y nginx
EXPOSE 80
RUN rm -rf /usr/share/nginx/html/*
ONBUILD COPY src/ /usr/share/nginx/html/
RUN useradd roboshop
USER roboshop
CMD ["sleep", "300"]