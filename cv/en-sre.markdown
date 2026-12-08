---
layout: page
title: Curriculum — Infrastructure & SRE
permalink: /cv/sre/
lang: en
noindex: true
---

<span class="cv-curto"></span>

<div class="cv-no-print" markdown="1">
Infrastructure / SRE variant (1 page · `noindex`). [Variants](/cv-variantes/) · [Full CV](/cv/) · 🇧🇷 [Português](/cv-pt/sre/)
</div>

## Vitor Holanda

Campina Grande, PB · vitor.holanda@ccc.ufcg.edu.br · bartmoss77@tutanota.com  
[GitHub](https://github.com/VitorHolandaI) · [LinkedIn](https://www.linkedin.com/in/vitor-holanda-465b20259/) · [Infra](https://bitssand.blog/infra/) · [Postmortems](https://bitssand.blog/everydaysbugs/)

### Summary

BSc in Computer Science (UFCG). I worked as the sole sysadmin and on-call operator for a ~20-room research building, owning VLAN segmentation, Proxmox/KVM virtualization, encrypted ZFS and Restic backups, observability, and incident response.

### Experience

**System Administrator / Reliability Engineer (sole on-call)** · SPLab, UFCG · *Nov 2023 – Apr 2025*

- Segmented a flat network into ~20 VLANs (802.1Q, trunking, LAG), reset undocumented legacy switches, managed internal DNS/UniFi/OpenWrt, and upgraded cabling from 100 Mb/s to stable 1 Gb/s.
- Built 2 physical servers (Proxmox/KVM) and a Rocky Linux 9 backup server with ZFS RAID 10 (SMART-screened disks) and encrypted Restic backups validated through recurring restore drills.
- Migrated monitoring from a broken Zabbix setup to Checkmk and ntopng, configured on-call alerts, and built a UPS telemetry dashboard (NUT/upslog, Python/Flask) that kept internet up for ~1h during blackouts.
- Deployed self-hosted Bitwarden (RBAC), Suricata, and OpenVAS; kept a cold-standby pfSense box via Wake-on-LAN (used during a live UPS short-circuit), root-caused a cold-boot NIC rename bug, and managed ~10 hosts with Ansible and Otter Wiki runbooks.

**Volunteer IT Support & Infrastructure** · Guardians Group, UFCG · *2023 – Present*

- Maintained CS department labs, contributed to the hardened "Imagem Prova" exam boot image, built the `whiteList` firewall (Bash, `iptables`, `dig`), and turned an abandoned SonicWall firewall into a student sandbox.

**Tech Lead & AI / LLM Engineer** · LSD / LSD-DELL, UFCG · *Apr 2025 – Sep 2026*

- Architected self-hosted local LLM multi-agent systems (Ollama and llama.cpp) and shipped production Python agents at Dell with CI/CD, Arize Phoenix tracing, and hybrid RAG.

**Microelectronics Resident** · CI Inovador (MCTI/Softex), UFCG · *Oct 2026 – Present*: full-time Digital Systems residency (SystemVerilog RTL, Cadence Virtuoso/Genus, Neander Verilog processor).

### Infrastructure & Automation Projects

- **[Perfo](https://github.com/VitorHolandaI/perfo-src)**: Rust, QML. Linux performance monitor with a 7-pane TUI (CPU, IO, NET, MEM, disks, GPU, history), JSON CLI, and published Quickshell plugin, with tests and CI.
- **[UPS Energy Monitor](https://bitssand.blog/projects/power-ups-front/)**: Python, Flask, Chart.js, NUT, Docker. Dashboard parsing continuous `upslog` telemetry to track UPS voltage, load, and runtime.
- **[WhiteList](https://bitssand.blog/projects/whitelist/)** and **[Proxmox + Terraform](https://bitssand.blog/jekyll/update/2026/06/01/proxmox-terraform.html)**: default-deny exam firewall with dynamic domain whitelisting and Terraform/cloud-init provisioning on Proxmox.

### Skills

- **Infra, Virtualization & IaC:** Linux (Debian, Ubuntu, Rocky), FreeBSD, Proxmox/KVM, Docker/Compose, Podman, Ansible, Terraform, GitHub Actions
- **Networking & Security:** VLANs (802.1Q), LAG, pfSense, DNS, UniFi, OpenWrt, `iptables`, Suricata, OpenVAS, Bitwarden, runbooks and DR drills
- **Storage & Observability:** ZFS (RAID 10), Restic, Checkmk, ntopng, Zabbix, NUT, Python, Bash, Rust, C, C++

### Education & Languages

- **BSc in Computer Science** · Universidade Federal de Campina Grande (UFCG) · 2022 – 2026 (completed)
- **Languages:** Portuguese (native) · English (advanced)

<div class="cv-no-print" markdown="1">
### Download

<button type="button" class="cv-print-btn" data-cv-pdf="">Save as PDF (1 page)</button>

</div>

<script src="{{ '/assets/cv-pdf.js' | relative_url }}" defer></script>
