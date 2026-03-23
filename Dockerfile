FROM maven:3.9.9-eclipse-temurin-21 AS builder

WORKDIR /workspace

COPY pom.xml ./
RUN mvn -q -DskipTests dependency:go-offline

COPY src ./src
RUN mvn -q -DskipTests package

FROM scratch

WORKDIR /workspace

COPY --from=builder /workspace/target/*.jar /workspace/app.jar

USER 65532:65532
EXPOSE 8080
CMD ["java", "-jar", "/workspace/app.jar"]