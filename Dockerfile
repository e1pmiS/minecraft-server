# ----------------------------------------------------------
# Build a minimal image using the official OpenJDK 21 JDK
# Slim variant keeps the final image lightweight (~200 MB).
# ----------------------------------------------------------
FROM openjdk:21-jdk-slim

# ----------------------------------------------------------
# Set the working directory inside the container.
# All subsequent commands (COPY, RUN, CMD) run in /minecraft.
# ----------------------------------------------------------
WORKDIR /minecraft

# ----------------------------------------------------------
# Copy the official Minecraft server JAR from the build context
# into the container and rename it to server.jar for simplicity.
# ----------------------------------------------------------
COPY minecraft_server.jar server.jar

# ----------------------------------------------------------
# Auto-accept the EULA so the server can start without manual
# intervention.
# ----------------------------------------------------------
RUN echo "eula=true" > eula.txt

# ----------------------------------------------------------
# Expose the default Minecraft port.
# ----------------------------------------------------------
EXPOSE 25565

# ----------------------------------------------------------
# Launch the server with 1 GiB RAM min/max and disable the GUI
# (headless server mode).
# ----------------------------------------------------------
CMD ["java", "-Xmx1G", "-Xms1G", "-jar", "server.jar", "nogui"]
