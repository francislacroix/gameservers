ARG BASE_IMAGE=wine:latest

FROM $BASE_IMAGE

ARG SERVER_NAME="Enshrouded Server"
ARG SAVE_DIRECTORY="/home/enshrouded/share/save"
ARG LOG_DIRECTORY="/home/enshrouded/share/logs"
ARG SERVER_PORT="15637"

ENV SERVER_NAME=${SERVER_NAME}
ENV SAVE_DIRECTORY=${SAVE_DIRECTORY}
ENV LOG_DIRECTORY=${LOG_DIRECTORY}
ENV SERVER_PORT=${SERVER_PORT}

# Create a directory for the server
RUN mkdir -p /opt/enshrouded

# Create a user to run the server and provide it access to the server directory
RUN useradd -m enshrouded && chown -R enshrouded:enshrouded /opt/enshrouded

# Switch to the user that will run the server
USER enshrouded

# Clear the SteamCMD app cache to prevent issues with updates
RUN steamcmd +quit && rm -rf ~/.local/share/Steam/appcache/appinfo.vdf

# Install Enshrouded
RUN steamcmd +@sSteamCmdForcePlatformType windows +force_install_dir /opt/enshrouded +login anonymous +app_update 2278520 +quit

# Set the working directory
WORKDIR /opt/enshrouded

# Update the settings in /opt/enshrouded/enshrouded_server.json
RUN sed -i 's|"name": ".*"|"name": "\$SERVER_NAME"|g' /opt/enshrouded/enshrouded_server.json \
    && sed -i 's|"saveDirectory": ".*"|"saveDirectory": "\$SAVE_DIRECTORY"|g' /opt/enshrouded/enshrouded_server.json \
    && sed -i 's|"logDirectory": ".*"|"logDirectory": "\$LOG_DIRECTORY"|g' /opt/enshrouded/enshrouded_server.json \
    && sed -i 's|"queryPort": ".*"|"queryPort": "\$SERVER_PORT"|g' /opt/enshrouded/enshrouded_server.json

# Create the shared folder
RUN mkdir -p /home/enshrouded/share/save && mkdir -p /home/enshrouded/share/logs

# Set the volume for saved content for persistent storage
VOLUME ["/home/enshrouded/share/"]

# Expose the ports (N and N+1 are used for the server)
EXPOSE ${SERVER_PORT}

# Run the Enshrouded server
ENTRYPOINT ["wine"]
CMD ["/opt/enshrouded/enshrouded_server.exe"]