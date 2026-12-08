---
layout: page
title: Currículo — Infraestrutura & SRE
permalink: /cv-pt/sre/
noindex: true
---

<span class="cv-curto"></span>

<div class="cv-no-print" markdown="1">
Variante Infraestrutura / SRE (1 página · `noindex`). [Variantes](/cv-variantes/) · [Completo](/cv-pt/) · 🇺🇸 [English](/cv/sre/)
</div>

## Vitor Holanda

Campina Grande, PB · vitor.holanda@ccc.ufcg.edu.br · bartmoss77@tutanota.com  
[GitHub](https://github.com/VitorHolandaI) · [LinkedIn](https://www.linkedin.com/in/vitor-holanda-465b20259/) · [Infra](https://bitssand.blog/infra/) · [Post-mortems](https://bitssand.blog/everydaysbugs/)

### Resumo

Bacharel em Ciência da Computação (UFCG). Fui o único administrador de sistemas e operador on-call de um prédio de pesquisa de ~20 salas, onde projetei redes VLAN, virtualização em Proxmox/KVM, backups criptografados com ZFS e Restic, monitoramento e resposta a incidentes.

### Experiência

**Administrador de Sistemas / Engenheiro de Confiabilidade (único on-call)** · SPLab, UFCG · *Nov 2023 – Abr 2025*

- Segmentei uma rede plana em ~20 VLANs (802.1Q, trunking e LAG), reconfigurei switches legados sem credenciais, administrei DNS interno/UniFi/OpenWrt e troquei cabeamento de 100 Mb/s por 1 Gb/s estável.
- Especifiquei e montei 2 servidores físicos (Proxmox/KVM) e um servidor Rocky Linux 9 com ZFS RAID 10 (discos triados via SMART) e backups Restic criptografados, validados com testes periódicos de restore.
- Migrei o monitoramento de um Zabbix quebrado para Checkmk e ntopng, configurei alertas on-call e criei um dashboard de telemetria de nobreaks (NUT/upslog, Python/Flask) que sustentou ~1h de internet em apagões.
- Implantei Bitwarden auto-hospedado (RBAC), Suricata e OpenVAS; mantive um pfSense físico em cold standby via Wake-on-LAN (usado em curto de nobreak), diagnostiquei uma falha silenciosa de interface no boot a frio e automatizei ~10 hosts com Ansible e runbooks no Otter Wiki.

**Suporte de TI e Infraestrutura (Voluntário)** · Guardians Group, UFCG · *2023 – Atual*

- Mantive laboratórios do DCC/UFCG, participei da imagem de boot blindada "Imagem Prova", criei o firewall `whiteList` (Bash, `iptables`, `dig`) e recuperei um firewall SonicWall como sandbox didático.

**Líder Técnico e Engenheiro de IA** · LSD / LSD-DELL, UFCG · *Abr 2025 – Set 2026*

- Liderei a arquitetura de sistemas multi-agentes locais (Ollama e llama.cpp) e entreguei agentes Python em produção na Dell com CI/CD, tracing no Arize Phoenix e RAG híbrido.

**Residente em Microeletrônica** · CI Inovador (MCTI/Softex), UFCG · *Out 2026 – Atual*: residência em tempo integral na Trilha de Sistemas Digitais (SystemVerilog RTL, Cadence Virtuoso/Genus, processador Neander em Verilog).

### Projetos de Infraestrutura e Automação

- **[Perfo](https://github.com/VitorHolandaI/perfo-src)**: Rust, QML. Monitor de performance Linux com TUI de 7 painéis (CPU, IO, NET, MEM, discos, GPU e histórico), CLI JSON e plugin Quickshell publicado, com testes e CI.
- **[Monitor de Energia UPS](https://bitssand.blog/projects/power-ups-front-pt/)**: Python, Flask, Chart.js, NUT, Docker. Dashboard que processa logs contínuos do `upslog` para acompanhar tensão, carga e autonomia de nobreaks.
- **[WhiteList](https://bitssand.blog/projects/whitelist-pt/)** e **[Proxmox + Terraform](https://bitssand.blog/jekyll/update/2026/06/01/proxmox-terraform.html)**: firewall default-deny com whitelisting dinâmico de domínios em provas e provisionamento IaC com Terraform e cloud-init no Proxmox.

### Habilidades

- **Infra, Virtualização & IaC:** Linux (Debian, Ubuntu, Rocky), FreeBSD, Proxmox/KVM, Docker/Compose, Podman, Ansible, Terraform, GitHub Actions
- **Redes & Segurança:** VLANs (802.1Q), LAG, pfSense, DNS, UniFi, OpenWrt, `iptables`, Suricata, OpenVAS, Bitwarden, runbooks e DR
- **Armazenamento & Observabilidade:** ZFS (RAID 10), Restic, Checkmk, ntopng, Zabbix, NUT, Python, Bash, Rust, C, C++

### Formação & Idiomas

- **Bacharelado em Ciência da Computação** · Universidade Federal de Campina Grande (UFCG) · 2022 – 2026 (concluído)
- **Idiomas:** Português (nativo) · Inglês (avançado)

<div class="cv-no-print" markdown="1">
### Download

<button type="button" class="cv-print-btn" data-cv-pdf="">Salvar como PDF (1 página)</button>

</div>

<script src="{{ '/assets/cv-pdf.js' | relative_url }}" defer></script>
