FROM tomcat:9.0-jdk17-temurin
WORKDIR /app

# Install Maven using apt-get
RUN apt-get update && \
    apt-get install -y maven && \
    rm -rf /var/lib/apt/lists/*

# Copy source code, build the WAR, and place it in Tomcat's webapps directory
COPY . .
RUN mvn clean package -DskipTests && \
    cp target/*.war /usr/local/tomcat/webapps/ROOT.war && \
    mvn clean

EXPOSE 8080
CMD ["catalina.sh", "run"]

