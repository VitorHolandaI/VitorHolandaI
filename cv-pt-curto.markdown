---
layout: page
title: Currículo
permalink: /cv-pt/curto/
---

<span class="cv-curto"></span>

<div class="cv-no-print" markdown="1">
Versão curta (1 página). [Versão completa](/cv-pt/) · 🇺🇸 [English version](/cv/short/)
</div>

## Vitor Holanda

Campina Grande, PB · vitor.holanda@ccc.ufcg.edu.br · bartmoss77@tutanota.com  
[GitHub](https://github.com/VitorHolandaI) · [LinkedIn](https://www.linkedin.com/in/vitor-holanda-465b20259/) · [Blog](https://bitssand.blog/) · [Projetos](https://bitssand.blog/projects/) · Completo: [bitssand.blog/cv-pt](https://bitssand.blog/cv-pt/)

### Resumo

Bacharel em Ciência da Computação (UFCG) e residente em microeletrônica no CI Inovador (Sistemas Digitais). Trabalhei como único administrador de sistemas e operador on-call de um prédio de pesquisa de ~20 salas, como engenheiro de IA/LLMs para suporte na Dell, como líder técnico de IA no setor público e hoje projeto circuitos digitais e RTL.

### Experiência

**Residente em Microeletrônica, Sistemas Digitais** · [CI Inovador](https://ciinovador.softex.br/o-programa/) (MCTI/Softex), UFCG · *Out 2026 – Atual*

- Residência em tempo integral (720 h em 24 semanas): projetei um inversor CMOS no Cadence Virtuoso (esquemático, layout, DRC e LVS) e escrevi RTL em SystemVerilog com síntese no Cadence Genus e testbenches que se conferem sozinhos.
- Concluí o processador Neander em Verilog com a instrução `SUB` adicionada e multiplicação de matrizes 3x3 lida da BRAM, validado em simulação pré e pós-síntese com atrasos reais.

**Líder Técnico, Engenharia de IA** · LSD, UFCG (setor público) · *Mai 2026 – Set 2026*

- Defini a arquitetura em Python (multi-agentes com LangGraph e modelos locais no Ollama e llama.cpp), revisei o código do time e entreguei protótipos funcionais a cada sprint.

**Engenheiro de IA / LLM e Pesquisador Aplicado** · LSD-DELL, UFCG · *Abr 2025 – Abr 2026*

- Construí agentes de LLM para o suporte ao cliente da Dell em Python (LangChain, LangGraph, tool calling, MCP), com CI/CD, saídas estruturadas em Pydantic e testes de prompt-injection.
- Implementei RAG corporativo com busca híbrida (BM25 + vetorial + RRF) e BGE-reranker, com ganho de ~5–10% de precisão medido no Arize Phoenix; tripliquei (~3x) o dataset interno de avaliação e avaliei modelos em MMMLU e MGSM.

**Administrador de Sistemas / SRE (único on-call)** · SPLab, UFCG · *Nov 2023 – Abr 2025*

- Cuidei sozinho da infraestrutura de um prédio de ~20 salas: segmentei uma rede plana em ~20 VLANs (802.1Q) e troquei o cabeamento de 100 Mb/s por 1 Gb/s estável.
- Montei 2 servidores físicos (Proxmox/KVM) e configurei backups criptografados com Restic sobre ZFS RAID 10 com testes periódicos de restore, além de Bitwarden (RBAC), Suricata e OpenVAS.
- Migrei o monitoramento para Checkmk e ntopng, criei um dashboard de telemetria de nobreaks (NUT/upslog, Python/Flask) que sustentou ~1h de internet em apagões, mantive um pfSense físico em cold standby via Wake-on-LAN e escrevi runbooks pós-incidente.

**Voluntário** · UFCG · *2023 – Atual*: suporte de TI no DCC (Guardians Group), firewall `whiteList` e imagem de boot "Imagem Prova" para avaliações, e monitoria em grafos, programação concorrente e algoritmos.

### Habilidades

- **Projeto digital:** SystemVerilog/Verilog, Cadence Virtuoso, Cadence Genus, Icarus Verilog, Verilator, Yosys, GTKWave
- **IA & LLM:** LangChain, LangGraph, MCP, RAG (BM25/RRF), BGE-reranker, Ollama, llama.cpp, QLoRA, Pydantic, Arize Phoenix, FastAPI
- **Infra & SRE:** Linux, Proxmox/KVM, Docker, Ansible, Terraform, ZFS, Restic, pfSense, VLANs (802.1Q), Checkmk, GitHub Actions
- **Linguagens:** Python, Bash, C, C++, SystemVerilog, Rust, TypeScript, Java

### Formação & Idiomas

- **Bacharelado em Ciência da Computação** · Universidade Federal de Campina Grande (UFCG) · 2022 – 2026 (concluído)
- **Idiomas:** Português (nativo) · Inglês (avançado)

<div class="cv-no-print" markdown="1">
### Download

<button type="button" class="cv-print-btn" data-cv-pdf="">Salvar como PDF (1 página)</button>

Dica: no diálogo de impressão do navegador, escolha "Salvar como PDF" e desabilite cabeçalhos/rodapés.

</div>

<script src="{{ '/assets/cv-pdf.js' | relative_url }}" defer></script>
