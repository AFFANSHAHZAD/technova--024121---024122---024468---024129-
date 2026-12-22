# Module 4 — Linux Office Setup (5 Tasks)

1. **Users & Groups:** Creates `staff`, `devs`, and `guests` groups plus `alice_staff`, `bob_dev`, and `guest_user`.
2. **Shared Storage:** Creates `/srv/technova/shared/{staff,devs,guests}` with group ownership and setgid permissions.
3. **Web Hosting:** Copies `web/` to `/srv/technova/web` and serves it on port `80` via Nginx.
4. **Firewall:** Configures `ufw` to allow `OpenSSH` and `Nginx Full` and enables the firewall.
5. **Verification:** Runs `verify_office.sh` to validate all four areas and writes `linux/module4_verify.log`.

## Run
```bash
chmod +x linux/setup_office.sh linux/verify_office.sh
./linux/setup_office.sh
./linux/verify_office.sh