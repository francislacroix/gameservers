ARG BASE_IMAGE=steamcmd:latest

FROM $BASE_IMAGE

# Install pre-requisites for Wine
RUN apt install software-properties-common lsb-release wget

# Instal WineHQ repository and key
RUN mkdir -pm755 /etc/apt/keyrings \
    && wget -O /etc/apt/keyrings/winehq-archive.key https://dl.winehq.org/wine-builds/winehq.key \
    && wget -NP /etc/apt/sources.list.d/ https://dl.winehq.org/wine-builds/$(lsb_release -is | tr '[:upper:]' '[:lower:]')/dists/$(lsb_release -cs)/winehq-$(lsb_release -cs).sources

RUN apt update \
    && apt install --install-recommends winehq-staging cabextract winbind screen xvfb