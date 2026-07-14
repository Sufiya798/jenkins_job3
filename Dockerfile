FROM maven:3.6.3-openjdk-17 AS builder
WORKDIR /Dock_proj
COPY . .
RUN mvn clean package -DskipTests

FROM eclipse-temurin:17-jre-alpine
WORKDIR /Dock_proj1
COPY --from=builder /Dock_proj/target/*.jar app.jar
CMD ["java", "-jar", "app.jar"]