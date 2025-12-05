# --- STAGE 1: BUILD ---
# Використовуємо образ Maven для компіляції
FROM maven:3.8.7-jdk-17 AS builder
WORKDIR /app

# Копіюємо pom.xml для завантаження залежностей
COPY pom.xml .
RUN mvn dependency:go-offline

# Копіюємо решту коду та збираємо JAR
COPY src ./src
RUN mvn clean package -DskipTests

# --- STAGE 2: RUNTIME ---
# Використовуємо менший образ для запуску
FROM openjdk:17-jdk-slim
WORKDIR /app

# Копіюємо зібраний JAR з етапу 'builder'
# УВАГА: Замініть 'monitoring-1.0-SNAPSHOT.jar' на фактичну назву, якщо вона відрізняється
COPY --from=builder /app/target/monitoring-1.0-SNAPSHOT.jar app.jar

EXPOSE 8080

# Переконайтеся, що JVM використовує правильні параметри для контейнера
ENTRYPOINT ["java", "-Djava.security.egd=file:/dev/./urandom", "-jar", "app.jar"]
