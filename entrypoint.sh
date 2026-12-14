#!/bin/sh
set -e
PORT="${PORT:-8080}"
WS_PATH="${WS_PATH:-/vless-ws}"
cat > /tmp/config.json <<EOF
{
  "log": { "level": "info" },
  "inbounds": [
    {
      "type": "vless",
      "tag": "vless-in",
      "listen": "0.0.0.0",
      "listen_port": ${PORT},
      "users": [ { "uuid": "${UUID}" } ],
      "transport": { "type": "ws", "path": "${WS_PATH}" }
    }
  ],
  "outbounds": [ { "type": "direct", "tag": "direct" } ]
}
EOF
exec sing-box run -c /tmp/config.json
