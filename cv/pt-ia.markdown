---
layout: page
title: Currículo — Engenharia de IA & LLM
permalink: /cv-pt/ia/
noindex: true
---

<span class="cv-curto"></span>

<div class="cv-no-print" markdown="1">
Variante Engenharia de IA / LLM (1 página · `noindex`). [Variantes](/cv-variantes/) · [Completo](/cv-pt/) · 🇺🇸 [English](/cv/ai/)
</div>

## Vitor Holanda

Campina Grande, PB · vitor.holanda@ccc.ufcg.edu.br · bartmoss77@tutanota.com  
[GitHub](https://github.com/VitorHolandaI) · [LinkedIn](https://www.linkedin.com/in/vitor-holanda-465b20259/) · [Blog](https://bitssand.blog/) · [Projetos](https://bitssand.blog/projects/)

### Resumo

Bacharel em Ciência da Computação (UFCG), trabalhei como Líder Técnico de IA em projeto do setor público e como Engenheiro de LLM para o suporte ao cliente da Dell. Trabalho com Python, sistemas multi-agentes (LangGraph), RAG híbrido com reranking, avaliação no Arize Phoenix, inferência local (Ollama e llama.cpp) e fine-tuning com QLoRA.

### Experiência

**Líder Técnico, Engenharia de IA** · LSD, UFCG (setor público) · *Mai 2026 – Set 2026*

- Defini a stack do projeto em Python, com modelos locais auto-hospedados (Ollama e llama.cpp) e sistemas multi-agentes orquestrados com LangGraph.
- Reviseis os pull requests do time, cuidei da cobertura de testes e conduzi as sprints com entregas de protótipos funcionais a cada ciclo.

**Engenheiro de IA / LLM e Pesquisador Aplicado** · LSD-DELL, UFCG · *Abr 2025 – Abr 2026*

- Desenvolvi agentes de LLM em Python (LangChain e LangGraph) para o suporte da Dell com tool calling, servidores MCP, APIs compatíveis com OpenAI, revisão via PRs e CI/CD interno.
- Implementei saídas estruturadas e guardrails com Pydantic, executei testes de prompt-injection com correções de segurança e criei uma interface web interna para testar APIs em ambientes VDI restritos.
- Construí um sistema de FAQ corporativo com RAG (banco vetorial, embeddings internos, busca híbrida BM25 + vetorial + RRF e BGE-reranker), alcançando ganho de precisão de ~5–10% medido no Arize Phoenix.
- Criei avaliações e tracing no Arize Phoenix, avaliei modelos em MMMLU e MGSM e tripliquei (~3x) o dataset interno de testes.

**Residente em Microeletrônica** · CI Inovador (MCTI/Softex), UFCG · *Out 2026 – Atual*: residência em tempo integral na Trilha de Sistemas Digitais (SystemVerilog RTL, Cadence Virtuoso/Genus, processador Neander em Verilog).

**Administrador de Sistemas / SRE (único on-call)** · SPLab, UFCG · *Nov 2023 – Abr 2025*: infraestrutura Linux, Proxmox/KVM, ~20 VLANs, backups criptografados (Restic + ZFS RAID 10) e monitoramento em prédio de ~20 salas.

### Projetos de IA

- **[Manacá-1B para FastAPI](https://github.com/VitorHolandaI/manaca_tests)**: Python, PyTorch, QLoRA, FastAPI. Extensão de tokenizer, pré-treino continuado e SFT com QLoRA sobre o Manacá-1B (LNCC) para gerar APIs FastAPI/SQLAlchemy em português; 182/182 testes de CRUD passando em 12 entidades não vistas no treino (97,8% de acerto no nome da classe), comparado ao Qwen2.5-0.5B.
- **[Split Models](https://github.com/VitorHolandaI/split_models)**: Python, `llama.cpp` RPC. Inferência distribuída de LLMs entre máquinas em LAN, com benchmarks, scripts de deploy e testes.
- **[TCC (Test Maker Platform)](https://github.com/VitorHolandaI/tcc)**: Python, FastAPI, MediaPipe, PyAnnote, React, PostgreSQL, Docker. Plataforma de proctoring multimodal com 7 microserviços, WebSockets (tela, webcam, áudio), análise de olhar e diarização de locutores.
- **[Meshtastic LLM Gateway](https://github.com/VitorHolandaI/meshtastic_llm)**: Python, OpenVINO, LoRa. Gateway offline que responde mensagens de rádio Meshtastic via LLM local, com CI e 98% de cobertura de testes.

### Habilidades

- **IA & LLM:** LangChain, LangGraph (multi-agentes), MCP, RAG, busca híbrida (BM25 + vetorial + RRF), BGE-reranker, Ollama, llama.cpp, QLoRA / fine-tuning, Pydantic, Arize Phoenix, MMMLU/MGSM
- **Backend & Engenharia:** Python (produção), FastAPI, Flask, GitHub Actions (CI/CD), Docker, testes automatizados, Linux
- **Outras Linguagens:** Bash, C, C++, Rust, TypeScript, Java, SystemVerilog

### Formação & Idiomas

- **Bacharelado em Ciência da Computação** · Universidade Federal de Campina Grande (UFCG) · 2022 – 2026 (concluído)
- **Idiomas:** Português (nativo) · Inglês (avançado)

<div class="cv-no-print" markdown="1">
### Download

<button type="button" class="cv-print-btn" data-cv-pdf="">Salvar como PDF (1 página)</button>

</div>

<script src="{{ '/assets/cv-pdf.js' | relative_url }}" defer></script>
