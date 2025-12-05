# --- STAGE 1: BUILD ---
FROM maven:3.8.7-jdk-17 AS builder
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline
COPY src ./src
RUN mvn clean package -DskipTests

# --- STAGE 2: RUNTIME ---
FROM openjdk:17-jdk-slim
WORKDIR /app
COPY --from=builder /app/target/monitoring-1.0-SNAPSHOT.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-Djava.security.egd=file:/dev/./urandom", "-jar", "app.jar"]
