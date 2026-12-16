FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /src
COPY pom.xml ./
COPY api-gateway/ api-gateway/
COPY search-service/ search-service/
COPY catalog-service/ catalog-service/
COPY config-server/ config-server/
COPY discovery-server/ discovery-server/
COPY identity-service/ identity-service/
COPY order-service/ order-service/
COPY security-common/ security-common/
RUN --mount=type=cache,target=/root/.m2 mvn -T 3 -B -ntp package
FROM eclipse-temurin:21-jre
ADD --checksum=sha256:53b34ae7a9ac9497ac16607fc6c74f10bb3cf818dc241789a067c47b0bdc2ea0 https://repo.maven.apache.org/maven2/io/opentelemetry/javaagent/opentelemetry-javaagent/2.22.0/opentelemetry-javaagent-2.22.0.jar /opt/otel.jar
ARG APP
COPY --from=build /src/${APP}/target/${APP}-1.0.jar /app.jar
ENTRYPOINT ["java","-jar","/app.jar"]
