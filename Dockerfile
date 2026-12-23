FROM maven:3.9.9-eclipse-temurin-17 AS build
WORKDIR /workspace
COPY java-backend/pom.xml .
COPY java-backend/src ./src
RUN mvn -q -DskipTests package

FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /workspace/target/vaultpay-1.0.0.jar app.jar
ENV PORT=8080
EXPOSE 8080
ENTRYPOINT ["sh", "-c", "java -jar app.jar --server.port=${PORT:-8080}"]
