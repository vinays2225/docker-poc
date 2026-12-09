ARG app_version
FROM almalinux:${app_version:-9}
ARG APP_USER=roboshop
ENV APP_USER=${APP_USER}
RUN useradd $APP_USER
USER $APP_USER
CMD ["sleep", "300"]