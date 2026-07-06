ARG BASE_IMAGE=ubuntu:24.04

FROM $BASE_IMAGE

# Create a directory for the server
RUN mkdir -p /opt/terraria

# Download and install the Terraria server files
RUN wget -q https://terraria.org/api/download/pc-dedicated-server/terraria-server-${SERVER_VERSION}.zip -O terraria-server.zip \
    && mkdir -p ./terrariatmp \
    && unzip -q terraria-server.zip -d ./terrariatmp \
    && mv ./terrariatmp/${SERVER_VERSION}/Linux /opt/terraria/ \
    && rm -rf ./terrariatmp \
    && rm terraria-server.zip

# Create a user to run the server and provide it access to the server directory
RUN useradd -m terraria && chown -R terraria:terraria /opt/terraria

# Switch to the user that will run the server
USER terraria

# Set the working directory
WORKDIR /opt/terraria

# Make sure the server executable is executable
RUN chmod +x TerrariaServer \
    && chmod +x entrypoint.sh

# Run the Terraria server
ENTRYPOINT ["./entrypoint.sh"]