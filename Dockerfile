FROM eclipse-temurin:26-jre-ubi10-minimal

RUN groupadd -g 1000 app && adduser -u 1000 -g app app

WORKDIR /app
RUN chown app:app /app
USER app

COPY target/authserver*.jar ./authserver.jar


ENTRYPOINT ["java", "-jar", "authserver.jar"]
