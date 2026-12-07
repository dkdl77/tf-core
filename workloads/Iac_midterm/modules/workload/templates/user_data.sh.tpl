#!/bin/bash
# app_version=${app_version}
set -euxo pipefail

dnf install -y docker git
systemctl enable --now docker

mkdir -p /usr/local/lib/docker/cli-plugins
curl -sSL https://github.com/docker/compose/releases/download/v2.40.3/docker-compose-linux-x86_64 -o /usr/local/lib/docker/cli-plugins/docker-compose
curl -sSL https://github.com/docker/buildx/releases/download/v0.39.1/buildx-v0.39.1.linux-amd64 -o /usr/local/lib/docker/cli-plugins/docker-buildx
chmod +x /usr/local/lib/docker/cli-plugins/*

git clone -b ${git_branch} https://github.com/LEEHS01/Ticket.git /opt/ticket
cd /opt/ticket

# 비밀번호는 코드에 두지 않고 부팅 시 무작위로 생성한다
cp .env.example .env
for k in MYSQL_ROOT_PASSWORD DB_OWNER_PASSWORD DB_APP_PASSWORD REDIS_PASSWORD; do
  sed -i "s/^$${k}=.*/$${k}=$(openssl rand -hex 16)/" .env
done
chmod 600 .env

sed -i 's/"127.0.0.1:8088:8080"/"${service_port}:8080"/' compose.yaml

cat > /etc/systemd/system/ticket.service <<'UNIT'
[Unit]
Description=Ticket app (docker compose)
Requires=docker.service
After=docker.service network-online.target

[Service]
Type=oneshot
RemainAfterExit=yes
WorkingDirectory=/opt/ticket
ExecStart=/usr/bin/docker compose up -d --build
ExecStop=/usr/bin/docker compose down
TimeoutStartSec=1800

[Install]
WantedBy=multi-user.target
UNIT

systemctl daemon-reload
systemctl enable --now ticket.service
