ARG BASE_IMAGE=wine:latest

FROM $BASE_IMAGE

ARG BASE_SHARE="~/share/"
ARG SAVE_DIRECTORY="${BASE_SHARE}/save"
ARG LOG_DIRECTORY="${BASE_SHARE}/logs"
ARG SERVER_PORT="15637"
ARG SLOT_COUNT="16"

ENV SAVE_DIRECTORY=${SAVE_DIRECTORY}
ENV LOG_DIRECTORY=${LOG_DIRECTORY}
ENV SERVER_PORT=${SERVER_PORT}
ENV SLOT_COUNT=${SLOT_COUNT}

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

# Create the shared folder
RUN mkdir -p ~/${SAVE_DIRECTORY} && mkdir -p ~/${LOG_DIRECTORY}

# Set the volume for saved content for persistent storage
VOLUME ["${BASE_SHARE}"]

# Copy the entrypoint script
COPY entrypoint.sh entrypoint.sh

# Make the entrypoint script executable
USER root
RUN chmod +x entrypoint.sh
USER enshrouded

# Expose the ports (N and N+1 are used for the server)
EXPOSE ${SERVER_PORT}

# Run the Enshrouded server
ENTRYPOINT ["./entrypoint.sh"]