FROM eclipse-temurin:17-jdk

WORKDIR /app

COPY . /app

RUN ./mvnw -B clean package -DskipTests

EXPOSE 8080

CMD ["java", "-Dserver.port=$PORT", "-jar", "target/pmj-backend-0.0.1-SNAPSHOT.jar"]
