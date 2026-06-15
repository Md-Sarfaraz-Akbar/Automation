# Runtime image that expects the packaged jar from Stage 1 or a local `mvn package`.
FROM eclipse-temurin:17-jre-jammy AS runtime
WORKDIR /app

# Run the container as a non-root user for a safer default posture.
RUN useradd --create-home --shell /usr/sbin/nologin appuser
COPY target/*.jar /app/app.jar
RUN chown appuser:appuser /app/app.jar
USER appuser

EXPOSE 8080
ENV SERVER_PORT=8080

ENTRYPOINT ["java", "-jar", "/app/app.jar"]
