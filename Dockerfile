# Etapa 1: Build do JAR
FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline -B
COPY src ./src
RUN mvn clean package -DskipTests -B

# Etapa 2: Imagem final leve para execução
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar

# Mantém o container ativo em idle (consumo mínimo de RAM) para o Schedule do Dokploy
CMD ["tail", "-f", "/dev/null"]