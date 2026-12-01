FROM eclipse-temurin:25.0.5.1_2-jdk-alpine-3.23@sha256:6170e653e8d7077550dbbd75efa3a45c4828272474665bd1580f6300e5a0430f

VOLUME /data
VOLUME /conf

RUN apk add --no-cache rsync

ARG JAR_FILE
COPY ${JAR_FILE} /rsyncit.jar

COPY docker/run.sh run.sh

RUN chmod +x /run.sh
RUN mkdir -p /var/log/rsyncd/

EXPOSE 8080
EXPOSE 873
EXPOSE 5005

CMD [ "/run.sh" ]
