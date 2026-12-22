@'
# technova-(024121)-(024122)-(024468)-(024129)

Lab 14 Open-Ended Lab: Digital Office in a Box (TechNova Secure Solutions).

- **Repository:** https://github.com/AFFANSHAHZAD/technova--024121---024122---024468---024129-
- **Team Members:**
  - AFFAN SHAHZAD — Reg no: 024121
  - Zubair Ansar — Reg no: 024122
  - M Talha Raja — Reg no: 024129
  - Syed Bilal — Reg no: 024468

## How to Open / Run Each Part
- **Docs & Network (`docs/`, `network/`):** Read `docs/hardware_plan.md` and `network/ip_plan.md`; open `network/office.pkt` in Cisco Packet Tracer.
- **Website (`web/`):** Open `web/index.html` in a browser, or run via Docker Nginx on `http://localhost:8080`.
- **Linux Scripts (`linux/`):** Run `server_report.sh` and `setup.sh` in Ubuntu/Docker; review `commands.txt` and `report_output.txt`.
- **Log Analysis (`python/`):** Open `python/log_analysis.ipynb` in VS Code/Jupyter and run all cells against `auth_log.csv` to refresh `suspicious_ips.txt` and `block_ips.bat`.
- **Security (`security/`):** Review `security/evidence.md` for Windows account, firewall, share, and scan outputs.
- **Report (`report/`):** Compile `report/report.tex` in Overleaf and open `report/report.pdf`.
'@ | Set-Content -Path .\README.md -Encoding UTF8