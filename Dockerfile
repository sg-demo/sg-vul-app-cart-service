# syntax=docker/dockerfile:1
# Service: cart-service
# Owner: team-orders
# Image: registry.sg-vul-app.example/cart-service
ARG APP_VERSION=1.4.3
FROM amazoncorretto:21.0.5-alpine3.20
LABEL org.opencontainers.image.title="cart-service"
ENV JAVA_OPTS="-Xms256m -Xmx512m"
WORKDIR /opt/app
COPY target/cart-service.jar /opt/app/cart-service.jar
RUN useradd --system app && chown -R app /opt/app
USER app
EXPOSE 8080
ENTRYPOINT ["sh","-c","java $JAVA_OPTS -jar /opt/app/cart-service.jar"]
