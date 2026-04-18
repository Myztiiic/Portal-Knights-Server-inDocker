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
    libntlm0 \
    && rm -rf /var/lib/apt/lists/*

# Create a non-root user
RUN useradd -u 1000 -m pkserver && \
    mkdir -p /wine /server /server/savedata && \
    chown -R pkserver:pkserver /wine /server

# Set up Wine environment
ENV WINEPREFIX=/wine
ENV WINEARCH=win64
ENV HOME=/home/pkserver

USER pkserver

# Install VC++ 2015 runtimes as the non-root user
RUN xvfb-run winetricks -q vcrun2015

# Set up working directory
WORKDIR /server

# Expose the default Portal Knight port
EXPOSE 16365/udp

# Command to run the server
CMD ["wine64", "pk_dedicated_server.exe"]

