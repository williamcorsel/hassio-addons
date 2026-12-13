# HAMC Server (Bedrock)

This add-on allows for hosting a Minecraft Bedrock server using Home Assistant. Based on the Minecraft server docker by [itzg](https://github.com/itzg/docker-minecraft-bedrock-server).

## Configuration

Use the add-on options to configure the server. The add-on passes these settings to the [Bedrock server image](https://github.com/itzg/docker-minecraft-bedrock-server#environment-variables).

On a new server, set `ALLOW_LIST_USERS` to the Xbox gamertags of the players who can join, separated by commas. Keep `ONLINE_MODE` enabled. Bedrock 1.26.70 enables the allowlist by default. If the list is empty, the server can report that it is healthy and still reject all players.

The add-on uses the host network. Players on your local network can connect to `<home_assistant_ip>:19132`, or find the server in the LAN games list. To use a different port, set `SERVER_PORT`.

### Players outside your network

1. Set `SERVER_PUBLIC_IP` in the add-on options to your public IP address. Enter only the address, without a port. Leave `SERVER_UDP_PORTS` unset to share one UDP port across all players.
2. Forward both TCP and UDP port 19132 to your Home Assistant host. If you changed `SERVER_PORT`, use that port for both protocols.
3. Restart the add-on. Give players your public IP address and the server port.

If you remove `SERVER_UDP_PORTS` from the add-on options, the previous value stays in `server.properties`. To restore the server default, stop the add-on, remove the `server-udp-ports=` line from that file, and start the add-on.

Server data is stored in the `/addon_configs/<slug>_hamc-bedrock` folder for easy backups & adjustments.

## References

- Thanks to [alexbelgium](https://github.com/alexbelgium/hassio-addons) for the add-on template.
- Thanks to [itzg](https://github.com/itzg/docker-minecraft-bedrock-server) for the docker image.
