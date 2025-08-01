FROM maven:3.9.11-amazoncorretto-24-al2023 AS builder
WORKDIR /app
COPY . .
RUN mvn clean package

FROM tomcat:jre21-temurin-noble
COPY --from=builder /app/target/*.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080
CMD ["catalina.sh", "run"]

