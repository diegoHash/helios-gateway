FROM eclipse-temurin:21-jdk AS build
WORKDIR /app
COPY gradlew build.gradle ./
COPY gradle ./gradle
RUN chmod +x gradlew && ./gradlew --no-daemon dependencies
COPY src ./src
RUN ./gradlew --no-daemon clean test bootJar

FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build --chown=10001:10001 /app/build/libs/helios-gateway.jar /app/app.jar
USER 10001:10001
ENV SERVER_PORT=9590 SERVER_SSL_ENABLED=false
EXPOSE 9590
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
