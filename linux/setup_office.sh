#!/usr/bin/env bash
set -euo pipefail

WEB_SRC="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../web" && pwd)}"
WEB_DST="/srv/technova/web"

# Task 1: Groups and office user accounts
for grp in staff devs guests; do
  sudo groupadd -f "$grp"
done

create_user() {
  local user="$1"
  local grp="$2"
  if ! id "$user" >/dev/null 2>&1; then
    sudo useradd -m -s /bin/bash -g "$grp" "$user"
  else
    sudo usermod -g "$grp" "$user"
  fi
}

create_user "alice_staff" "staff"
create_user "bob_dev" "devs"
create_user "guest_user" "guests"

# Task 2: Shared directories and setgid group permissions
sudo mkdir -p /srv/technova/shared/staff /srv/technova/shared/devs /srv/technova/shared/guests "$WEB_DST"

sudo chown -R root:staff /srv/technova/shared/staff
sudo chmod 2770 /srv/technova/shared/staff

sudo chown -R root:devs /srv/technova/shared/devs
sudo chmod 2770 /srv/technova/shared/devs

sudo chown -R root:guests /srv/technova/shared/guests
sudo chmod 2750 /srv/technova/shared/guests

# Task 3: Deploy web/ assets to Nginx document root
sudo cp -r "$WEB_SRC/." "$WEB_DST/"
sudo chown -R www-data:www-data "$WEB_DST"
sudo chmod -R 755 "$WEB_DST"

sudo tee /etc/nginx/sites-available/technova >/dev/null <<'EOF'
server {
    listen 80 default_server;
    server_name _;

    root /srv/technova/web;
    index index.html;

    location / {
        try_files $uri $uri/ =404;
    }
}
EOF

sudo ln -sf /etc/nginx/sites-available/technova /etc/nginx/sites-enabled/technova
sudo rm -f /etc/nginx/sites-enabled/default
sudo nginx -t
sudo systemctl enable --now nginx
sudo systemctl reload nginx

# Task 4: Firewall configuration (UFW)
if command -v ufw >/dev/null 2>&1; then
  sudo ufw allow OpenSSH
  sudo ufw allow 'Nginx Full'
  sudo ufw --force enable
fi

echo "Module 4 setup (tasks 1-4) complete."