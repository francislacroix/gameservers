ARG BASE_IMAGE=steamcmd:latest

FROM $BASE_IMAGE

# Arguments require to build the image
ARG SERVER_PORT_RANGE=2456-2457

# Install dependencies
RUN apt-get update && apt-get install -y libatomic1 libpulse-dev libc6

# Create a directory for the server
RUN mkdir -p /opt/valheim

# Create a user to run the server and provide it access to the server directory
RUN useradd -m valheim && chown -R valheim:valheim /opt/valheim

# Switch to the user that will run the server
USER valheim

# Clear the SteamCMD app cache to prevent issues with updates
RUN steamcmd +quit && rm -rf ~/.local/share/Steam/appcache/appinfo.vdf

# Install Valheim
RUN steamcmd +force_install_dir /opt/valheim +login anonymous +app_update 896660 +quit

# Set the working directory
WORKDIR /opt/valheim

# Make sure the server executable is executable
RUN chmod +x start_server.sh

# Copy the entrypoint script
COPY entrypoint.sh entrypoint.sh

# Make the entrypoint script executable
USER root
RUN chmod +x entrypoint.sh
USER valheim

# Set the volume for saved content for persistent storage
VOLUME ["/home/valheim/.config/unity3d/IronGate/Valheim/"]

# Expose the ports (N and N+1 are used for the server)
EXPOSE ${SERVER_PORT_RANGE}

# Run the Valheim server
ENTRYPOINT ["./entrypoint.sh"]