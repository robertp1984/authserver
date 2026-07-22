FROM eclipse-temurin:26-jre-ubi10-minimal

RUN groupadd app && adduser -g app app

WORKDIR /app
RUN chown app:app /app
USER app

COPY target/authserver*.jar ./authserver.jar


ENTRYPOINT ["java", "-jar", "authserver.jar"]
