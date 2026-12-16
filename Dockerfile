# ==================================
# ETAPA 1: COMPILAR CON MAVEN
# ==================================

FROM maven:3.9-eclipse-temurin-21 AS build

WORKDIR /app

# Copiar pom.xml
COPY pom.xml .

# Descargar dependencias
RUN mvn dependency:go-offline

# Copiar código fuente
COPY src ./src

# Compilar proyecto
RUN mvn clean package -DskipTests


# ==================================
# ETAPA 2: EJECUTAR SPRING BOOT
# ==================================

FROM eclipse-temurin:21-jre

WORKDIR /app

# Copiar JAR generado
COPY --from=build /app/target/coches-0.0.1-SNAPSHOT.jar app.jar

# Puerto de la aplicación
EXPOSE 8080

# Ejecutar aplicación
ENTRYPOINT ["java", "-jar", "app.jar"]