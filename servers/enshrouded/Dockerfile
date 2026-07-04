ARG BASE_IMAGE=wine:latest

FROM $BASE_IMAGE

# Create a directory for the server
RUN mkdir -p /opt/enshrouded

# Set the working directory
WORKDIR /opt/enshrouded

# Copy the entrypoint script
COPY entrypoint.sh entrypoint.sh

# Make the entrypoint script executable
RUN chmod +x entrypoint.sh

# Create a user to run the server and provide it access to the server directory
RUN useradd -m enshrouded && chown -R enshrouded:enshrouded /opt/enshrouded

# Switch to the user that will run the server
USER enshrouded

# Clear the SteamCMD app cache to prevent issues with updates
RUN steamcmd +quit && rm -rf ~/.local/share/Steam/appcache/appinfo.vdf

# Install Enshrouded
RUN steamcmd +@sSteamCmdForcePlatformType windows +force_install_dir /opt/enshrouded +login anonymous +app_update 2278520 +quit

# Run the Enshrouded server
ENTRYPOINT ["./entrypoint.sh"]