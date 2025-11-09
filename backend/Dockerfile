# backend/Dockerfile
FROM maven:3.9-eclipse-temurin-17-slim AS build
WORKDIR /build
COPY backend/pom.xml ./pom.xml
COPY backend/src ./src
RUN mvn -f pom.xml -DskipTests package
FROM eclipse-temurin:17-jre-jammy
RUN groupadd --system appgroup && useradd --system --gid appgroup --home /app --create-home appuser
WORKDIR /app
COPY --from=build /build/target/backend-0.0.1-SNAPSHOT.jar ./app.jar
RUN chown -R appuser:appgroup /app
USER appuser
ENV JAVA_OPTS=""
EXPOSE 8080
ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar /app/app.jar"]
