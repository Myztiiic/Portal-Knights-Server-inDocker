FROM ubuntu:22.04

# Avoid prompts from apt
ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies and Wine
RUN dpkg --add-architecture i386 && \
    apt-get update && apt-get install -y \
    wine64 \
    wine32 \
    winbind \
    xvfb \
    winetricks \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Set up Wine prefix and install VC++ 2015 runtimes
ENV WINEPREFIX=/wine
ENV WINEARCH=win64
RUN mkdir -p /wine && \
    xvfb-run winetricks -q vcrun2015

# Set up working directory
WORKDIR /server

# Create a volume for save data
VOLUME /server/savedata

# Expose the default Portal Knight port
EXPOSE 16365/udp

# Command to run the server
CMD ["xvfb-run", "-a", "wine64", "pk_dedicated_server.exe"]

