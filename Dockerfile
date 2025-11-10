# Use modern Tomcat image
FROM tomcat:9.0.91-jdk17-temurin

LABEL maintainer="kushal@example.com"

# Clean default webapps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy your WAR file
COPY /webapp/target/*.war /usr/local/tomcat/webapps/ROOT.war

# Fix cgroupv2 issue + speed up startup
ENV JAVA_OPTS="--add-opens=java.base/java.lang=ALL-UNNAMED -Djava.security.egd=file:/dev/./urandom -Djdk.disableLastUsageTracking=true"

EXPOSE 8080

CMD ["catalina.sh", "run"]
