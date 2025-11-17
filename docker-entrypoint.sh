#!/bin/sh
set -e

: "${REACT_APP_API_BASE_URL:=http://localhost:8080}"

cat > /usr/share/nginx/html/env-config.js <<EOF
window.__ENV__ = {
  "REACT_APP_API_BASE_URL": "${REACT_APP_API_BASE_URL}"
};
EOF

exec "$@"
