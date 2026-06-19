FROM amazoncorretto:26.0.0

RUN yum -y install shadow-utils

RUN groupadd app && adduser -g app app

WORKDIR /app
RUN chown app:app /app
USER app

COPY target/authserver*.jar ./authserver.jar


ENTRYPOINT ["java", "-jar", "authserver.jar"]
