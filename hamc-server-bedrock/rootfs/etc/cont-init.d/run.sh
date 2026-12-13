#!/usr/bin/env bashio

bashio::log.info "Starting..."

# Clear only an address previously set through the add-on.
last_ip=/data/last-server-public-ip
if [[ -n "${SERVER_PUBLIC_IP:-}" ]]; then
    printf '%s\n' "$SERVER_PUBLIC_IP" > "$last_ip"
elif [[ -f "$last_ip" ]]; then
    if [[ -f server.properties ]] && grep -Fxq "server-public-ip=$(cat "$last_ip")" server.properties; then
        sed -i '/^server-public-ip=/d' server.properties
    fi
    rm -f "$last_ip"
fi

/opt/bedrock-entry.sh
