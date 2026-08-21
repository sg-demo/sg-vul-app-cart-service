# syntax=docker/dockerfile:1
# Service: cart-service
# Owner: team-orders
FROM amazoncorretto:21.0.8-al2023
LABEL org.opencontainers.image.title="cart-service-test"
ENV CI=true MAVEN_OPTS=-Xmx1g
WORKDIR /build
COPY . /build
RUN mkdir -p /build/reports
USER 10001
VOLUME /build/reports
ENTRYPOINT ["sh","-c","./mvnw -B verify"]
