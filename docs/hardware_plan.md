# Hardware and OS Plan

## Task 1: Current Lab PC Specs
- **CPU:** Intel(R) Xeon(R) E-2276M CPU @ 2.80GHz
- **RAM:** 16 GB
- **Storage:** SAMSUNG MZVL8512HBJQ-00007 SSD (477 GB)
- **Motherboard:** Dell Inc. — 03DYVY

## Task 2: Staff Workstation (Budget <= PKR 120,000)
| Component | Your choice | Reason | Approximate price (PKR) |
| :--- | :--- | :--- | :--- |
| CPU | Intel Core i5-12400F | Strong office and multitasking speed | 42,000 |
| Motherboard | Gigabyte H610M H DDR4 | Fits LGA1700 CPU within budget | 24,000 |
| RAM | 16GB DDR4 3200MHz | Smooth browser, docs, and spreadsheets | 14,000 |
| Storage | 512GB NVMe M.2 SSD | Fast boot and file access | 13,000 |
| Power Supply | 550W 80+ Bronze PSU | Clean, steady office power | 14,000 |
| **Total** | | | **107,000** |

## Task 2: Small Server (Budget <= PKR 300,000)
| Component | Your choice | Reason | Approximate price (PKR) |
| :--- | :--- | :--- | :--- |
| CPU | AMD Ryzen 7 5700X | Extra cores for containers and file shares | 58,000 |
| Motherboard | MSI B550M Pro-VDH WiFi | Stable VRMs and expansion slots | 44,000 |
| RAM | 32GB DDR4 (2x16GB) | Headroom for VMs, Docker, and logs | 28,000 |
| Storage | 1TB NVMe SSD + 2TB HDD | Fast OS/Docker plus shared file backup | 52,000 |
| Power Supply | 650W 80+ Gold PSU | Built for 24/7 office uptime | 27,000 |
| **Total** | | | **209,000** |

## Task 3: Developer OS Plan
We choose **Windows with a Linux virtual machine (VirtualBox or WSL2)** for the developers. This gives them full Windows compatibility for office apps and company tools while providing a real Ubuntu environment for Docker, Bash scripting, and server testing. Running Linux inside a VM also keeps experiments isolated from the main operating system. **Risk:** Virtual machine performance can slow down if the PC runs out of RAM or has too few CPU cores assigned.