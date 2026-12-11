FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /proyecto
COPY Mery-Web-Render.zip /tmp/Mery-Web-Render.zip
RUN jar xf /tmp/Mery-Web-Render.zip && mvn -B -f server-java/pom.xml -Dmaven.test.skip=true package

FROM eclipse-temurin:17-jre
WORKDIR /app/server-java
COPY --from=build /proyecto/server-java/target/mery-web-1.0.0.jar app.jar
COPY --from=build /proyecto/client/dist/ /app/client/dist/
ENV JAVA_TOOL_OPTIONS="-Xmx256m -XX:+ExitOnOutOfMemoryError"
EXPOSE 10000
ENTRYPOINT ["java", "-jar", "app.jar"]
