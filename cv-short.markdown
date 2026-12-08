---
layout: page
title: Curriculum
permalink: /cv/short/
lang: en
---

<span class="cv-curto"></span>

<div class="cv-no-print" markdown="1">
Short version (1 page). [Full version](/cv/) · 🇧🇷 [Versão em Português](/cv-pt/curto/)
</div>

## Vitor Holanda

Campina Grande, PB · vitor.holanda@ccc.ufcg.edu.br · bartmoss77@tutanota.com  
[GitHub](https://github.com/VitorHolandaI) · [LinkedIn](https://www.linkedin.com/in/vitor-holanda-465b20259/) · [Blog](https://bitssand.blog/) · [Projects](https://bitssand.blog/projects/) · Full CV: [bitssand.blog/cv](https://bitssand.blog/cv/)

### Summary

BSc in Computer Science (UFCG) and Microelectronics Resident at CI Inovador (Digital Systems track). I worked as the sole sysadmin and on-call operator for a ~20-room research building, built LLM agents for Dell customer support, led an AI engineering team on a public-sector project, and now design digital circuits and RTL.

### Experience

**Microelectronics Resident, Digital Systems** · [CI Inovador](https://ciinovador.softex.br/o-programa/) (MCTI/Softex), UFCG · *Oct 2026 – Present*

- Full-time residency (720 h over 24 weeks): designed a CMOS inverter in Cadence Virtuoso (schematic, layout, DRC, and LVS) and wrote SystemVerilog RTL synthesized in Cadence Genus with self-checking testbenches.
- Completed the Neander processor in Verilog with an added `SUB` instruction and 3x3 matrix multiplication read from BRAM, verified in pre- and post-synthesis delay simulations.

**Tech Lead, AI Engineering** · LSD, UFCG (public sector) · *May 2026 – Sep 2026*

- Set the Python architecture (LangGraph multi-agent workflows, local models on Ollama and llama.cpp), reviewed code across the team, and shipped working prototypes every sprint.

**AI / LLM Engineer & Applied Researcher** · LSD-DELL, UFCG · *Apr 2025 – Apr 2026*

- Built LLM agents for Dell customer support in Python (LangChain, LangGraph, tool calling, MCP), with CI/CD, Pydantic structured outputs, and prompt-injection tests.
- Shipped corporate RAG with hybrid search (BM25 + dense vectors + RRF) and BGE-reranker, gaining ~5–10% precision in Arize Phoenix; tripled (~3x) the internal eval dataset and benchmarked models on MMMLU and MGSM.

**System Administrator / SRE (sole on-call)** · SPLab, UFCG · *Nov 2023 – Apr 2025*

- Ran the entire infrastructure of a ~20-room building on my own: segmented a flat network into ~20 VLANs (802.1Q) and replaced 100 Mb/s cabling with stable 1 Gb/s links.
- Built 2 physical servers (Proxmox/KVM) and set up encrypted Restic backups on ZFS RAID 10 with recurring restore drills, plus self-hosted Bitwarden (RBAC), Suricata, and OpenVAS.
- Migrated monitoring to Checkmk and ntopng, built a UPS telemetry dashboard (NUT/upslog, Python/Flask) that held ~1h of internet during blackouts, kept a cold-standby pfSense box via Wake-on-LAN, and wrote postmortem runbooks.

**Volunteer** · UFCG · *2023 – Present*: CS department IT support (Guardians Group), `whiteList` firewall and hardened "Imagem Prova" exam boot image, and tutoring in graph theory, concurrent programming, and algorithms.

### Skills

- **Digital design:** SystemVerilog/Verilog, Cadence Virtuoso, Cadence Genus, Icarus Verilog, Verilator, Yosys, GTKWave
- **AI & LLM:** LangChain, LangGraph, MCP, RAG (BM25/RRF), BGE-reranker, Ollama, llama.cpp, QLoRA, Pydantic, Arize Phoenix, FastAPI
- **Infra & SRE:** Linux, Proxmox/KVM, Docker, Ansible, Terraform, ZFS, Restic, pfSense, VLANs (802.1Q), Checkmk, GitHub Actions
- **Languages:** Python, Bash, C, C++, SystemVerilog, Rust, TypeScript, Java

### Education & Languages

- **BSc in Computer Science** · Universidade Federal de Campina Grande (UFCG) · 2022 – 2026 (completed)
- **Languages:** Portuguese (native) · English (advanced)

<div class="cv-no-print" markdown="1">
### Download

<button type="button" class="cv-print-btn" data-cv-pdf="">Save as PDF (1 page)</button>

Tip: in the browser print dialog, choose "Save as PDF" and disable headers/footers.

</div>

<script src="{{ '/assets/cv-pdf.js' | relative_url }}" defer></script>
