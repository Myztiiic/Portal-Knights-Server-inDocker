# Portal Knights Dedicated Server Docker Setup

This project provides a Dockerized environment to run a Portal Knights Dedicated Server on Linux using Wine.

## Prerequisites

1.  **Portal Knights Game Files**: You must own Portal Knights on Steam to access the dedicated server files.
2.  **Docker & Docker Compose**: Ensure you have Docker and Docker Compose installed on your host machine.

## Setup Instructions

1.  **Extract Server Files**:
    - In your Steam Library, right-click **Portal Knights** > **Properties** > **Local Files** > **Browse Local Files**.
    - Locate the file `dedicated_server.zip`.
    - Extract its contents into the `server_files` directory of this project.
    - Ensure `pk_dedicated_server.exe` is located at `server_files/pk_dedicated_server.exe`.

2.  **Configure the Server**:
    - Edit `server_files/server_config.json` to your liking (server name, passwords, etc.).
    - Note: The default port is `16365` (UDP).

3.  **Build and Run**:
    - Open a terminal in this directory.
    - Run the following command to start the server:
      ```bash
      docker compose up -d
      ```

4.  **Persistent Data**:
    - Your world and character progress will be stored in the `savedata` directory on your host machine.

## Port Forwarding

To allow players outside your local network to join, you must forward port **16365 (UDP)** on your router to the IP address of your host machine.

## Troubleshooting

- **Wine Errors**: The server runs using `xvfb-run` to handle cases where the server might expect a graphical environment.
- **Logs**: You can view the server logs by running:
  ```bash
  docker compose logs -f
  ```
