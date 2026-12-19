ARG BASE_IMAGE=ubuntu:24.04

FROM $BASE_IMAGE

ARG SERVER_VERSION=LATEST

# Install dependencies for the Minecraft server
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl jq openjdk-25-jre-headless \
    && rm -rf /var/lib/apt/lists/*

# Create a directory for the server
RUN mkdir -p /opt/minecraft

# Create a user for the Minecraft server and set ownership of the server directory
RUN useradd -m minecraft && chown -R minecraft:minecraft /opt/minecraft

# Download and verify the Minecraft server jar
RUN set -eux; \
    manifest="$(curl -fsSL https://launchermeta.mojang.com/mc/game/version_manifest_v2.json)"; \
    if [ "$SERVER_VERSION" = "LATEST" ]; then \
      version="$(printf '%s' "$manifest" | jq -r '.latest.release')"; \
    else \
      version="$SERVER_VERSION"; \
    fi; \
    metadata_url="$(printf '%s' "$manifest" | jq -r --arg version "$version" '[.versions[] | select(.id == $version) | .url][0] // empty')"; \
    test -n "$metadata_url"; \
    metadata="$(curl -fsSL "$metadata_url")"; \
    server_url="$(printf '%s' "$metadata" | jq -r '.downloads.server.url')"; \
    server_sha1="$(printf '%s' "$metadata" | jq -r '.downloads.server.sha1')"; \
    curl -fsSL "$server_url" -o /opt/minecraft/server.jar; \
    printf '%s  %s\n' "$server_sha1" /opt/minecraft/server.jar | sha1sum -c -; \
    chown -R minecraft:minecraft /opt/minecraft

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod 755 /usr/local/bin/entrypoint.sh

USER minecraft
WORKDIR /opt/minecraft/data

ENTRYPOINT ["entrypoint.sh"]