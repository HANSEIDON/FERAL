#!/usr/bin/env bash
# FERAL 서버 설치 — 이미 nginx 가 80 · 443 을 쓰고 있는 서버용 (지금 Oracle md-gateway, mdbeaver.com 과 같이 쓴다)
#
#   sudo bash nginx.sh feral.mdbeaver.com ~/feral.tgz
#
# setup.sh 는 Caddy 를 깔아서 80 · 443 을 차지하므로 nginx 가 있는 서버에선 쓰면 안 된다.
# 여기선 nginx 에 이 주소(server_name)만 하나 더 붙이고, 인증서는 certbot 으로 받는다 — 다른 사이트 설정은 건드리지 않는다.
# 도메인의 A 레코드가 먼저 이 서버 IP 를 가리키고 있어야 인증서가 나온다.
set -euo pipefail
H="${1:?host}"; PKG="${2:?tgz}"
APP=/opt/feral

echo "== node"
if ! command -v node >/dev/null || [ "$(node -v | cut -d. -f1 | tr -d v)" -lt 20 ]; then
  export DEBIAN_FRONTEND=noninteractive
  curl -fsSL https://deb.nodesource.com/setup_22.x | bash -
  apt-get install -y nodejs
fi
node -v

echo "== app"
id -u feral >/dev/null 2>&1 || useradd --system --no-create-home --shell /usr/sbin/nologin feral
mkdir -p "$APP"; cd "$APP"; rm -rf dist
tar -xzf "$PKG"
npm ci --omit=dev
chown -R root:root "$APP"

cat > /etc/systemd/system/feral.service <<EOF
[Unit]
Description=FERAL game server
After=network.target

[Service]
User=feral
WorkingDirectory=$APP
Environment=NODE_ENV=production PORT=3000
ExecStart=/usr/bin/node server/index.js
Restart=always
RestartSec=2
NoNewPrivileges=true
ProtectSystem=strict
ProtectHome=true
PrivateTmp=true
MemoryMax=400M

[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload
systemctl enable feral
systemctl restart feral

echo "== nginx :80 for $H"
SITE=/etc/nginx/sites-available/feral
cat > "$SITE" <<EOF
server {
    listen 80;
    listen [::]:80;
    server_name $H;
    location /.well-known/acme-challenge/ { root /var/www/html; }
    location / { return 301 https://$H\$request_uri; }
}
EOF
ln -sf "$SITE" /etc/nginx/sites-enabled/feral
nginx -t && systemctl reload nginx

echo "== certificate"
if [ ! -f "/etc/letsencrypt/live/$H/fullchain.pem" ]; then
  certbot certonly --webroot -w /var/www/html -d "$H" --non-interactive --deploy-hook "systemctl reload nginx"
fi

echo "== nginx :443"
cat >> "$SITE" <<EOF

server {
    listen 443 ssl;
    listen [::]:443 ssl;
    server_name $H;
    ssl_certificate /etc/letsencrypt/live/$H/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/$H/privkey.pem;

    gzip on;
    gzip_types text/css application/javascript application/json model/gltf-binary application/octet-stream;

    location / {
        proxy_pass http://127.0.0.1:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_set_header Host \$host;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto https;
        proxy_read_timeout 3600s;
        proxy_send_timeout 3600s;
    }
}
EOF
nginx -t && systemctl reload nginx
systemctl --no-pager --lines=5 status feral
echo "done: https://$H"
