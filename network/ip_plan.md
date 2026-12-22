# Network Design and IP Plan

## VLSM Subnet Allocation (192.168.20.0/24)
| Group | Devices Needed | Subnet | Mask (/prefix) | First Host | Last Host | Broadcast | Gateway |
| :--- | :---: | :--- | :--- | :--- | :--- | :--- | :--- |
| Staff | 50 | 192.168.20.0/26 | 255.255.255.192 (/26) | 192.168.20.1 | 192.168.20.62 | 192.168.20.63 | 192.168.20.1 |
| Developers | 25 | 192.168.20.64/27 | 255.255.255.224 (/27) | 192.168.20.65 | 192.168.20.94 | 192.168.20.95 | 192.168.20.65 |
| Guests | 10 | 192.168.20.96/28 | 255.255.255.240 (/28) | 192.168.20.97 | 192.168.20.110 | 192.168.20.111 | 192.168.20.97 |

## Developers Star Topology Addressing (Packet Tracer)
| Device | IP Address | Subnet Mask | Default Gateway |
| :--- | :--- | :--- | :--- |
| Dev-Server | 192.168.20.66 | 255.255.255.224 | 192.168.20.65 |
| Dev-PC1 | 192.168.20.67 | 255.255.255.224 | 192.168.20.65 |
| Dev-PC2 | 192.168.20.68 | 255.255.255.224 | 192.168.20.65 |
| Dev-PC3 | 192.168.20.69 | 255.255.255.224 | 192.168.20.65 |

## Cabling Choices
* End devices (PCs, server) to switch: Straight-through copper
* Switch-to-switch or router-to-router (without auto-MDIX): Crossover copper
* Backbone / long-distance uplinks: Fibre optic

## Topology Notes
* **Chosen topology:** Star (Developers segment) / Extended star (full office)
* **Advantage:** Easy fault isolation and port-level troubleshooting
* **Disadvantage:** Central switch is a single point of failure
*