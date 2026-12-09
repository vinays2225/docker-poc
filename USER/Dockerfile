FROM almalinux:9
RUN dnf install -y nginx
EXPOSE 80
RUN useradd roboshop
USER roboshop 
CMD ["sleep", "300"]