---
layout: page
title: Curriculum — AI & LLM Engineering
permalink: /cv/ai/
lang: en
noindex: true
---

<span class="cv-curto"></span>

<div class="cv-no-print" markdown="1">
AI / LLM Engineering variant (1 page · `noindex`). [Variants](/cv-variantes/) · [Full CV](/cv/) · 🇧🇷 [Português](/cv-pt/ia/)
</div>

## Vitor Holanda

Campina Grande, PB · vitor.holanda@ccc.ufcg.edu.br · bartmoss77@tutanota.com  
[GitHub](https://github.com/VitorHolandaI) · [LinkedIn](https://www.linkedin.com/in/vitor-holanda-465b20259/) · [Blog](https://bitssand.blog/) · [Projects](https://bitssand.blog/projects/)

### Summary

BSc in Computer Science (UFCG). I worked as Tech Lead of an AI engineering team on a public-sector project and as an AI / LLM Engineer for Dell customer support. My work covers Python, multi-agent systems (LangGraph), hybrid RAG with reranking, Arize Phoenix evaluation, local inference (Ollama and llama.cpp), and QLoRA fine-tuning.

### Experience

**Tech Lead, AI Engineering** · LSD, UFCG (public sector) · *May 2026 – Sep 2026*

- Set the project stack in Python, self-hosted local LLMs (Ollama and llama.cpp), and multi-agent orchestration with LangGraph.
- Reviewed pull requests across the team, maintained test coverage, and led sprints with working prototypes delivered every cycle.

**AI / LLM Engineer & Applied Researcher** · LSD-DELL, UFCG · *Apr 2025 – Apr 2026*

- Built LLM agents in Python (LangChain and LangGraph) for Dell customer support with tool calling, MCP servers, OpenAI-compatible APIs, peer PR reviews, and internal CI/CD.
- Implemented Pydantic structured outputs and guardrails, ran prompt-injection tests with security fixes, and built an internal web UI to test LLM APIs inside restricted VDI environments.
- Shipped a corporate FAQ system on RAG (vector database, internal embeddings, hybrid search with BM25 + dense + RRF, and BGE-reranker), gaining ~5–10% precision measured in Arize Phoenix.
- Built evals and tracing in Arize Phoenix, benchmarked models on MMMLU and MGSM, and tripled (~3x) the internal evaluation dataset.

**Microelectronics Resident** · CI Inovador (MCTI/Softex), UFCG · *Oct 2026 – Present*: full-time Digital Systems residency (SystemVerilog RTL, Cadence Virtuoso/Genus, Neander Verilog processor).

**System Administrator / SRE (sole on-call)** · SPLab, UFCG · *Nov 2023 – Apr 2025*: Linux infrastructure, Proxmox/KVM, ~20 VLANs, encrypted Restic + ZFS RAID 10 backups, and Checkmk/NUT monitoring for a ~20-room building.

### AI Projects

- **[Manacá-1B for FastAPI](https://github.com/VitorHolandaI/manaca_tests)**: Python, PyTorch, QLoRA, FastAPI. Extended tokenizer, continued pre-training, and QLoRA SFT on Manacá-1B (LNCC) to generate Portuguese FastAPI/SQLAlchemy APIs; 182/182 CRUD tests passing on 12 unseen entities (97.8% class-name accuracy), benchmarked against Qwen2.5-0.5B.
- **[Split Models](https://github.com/VitorHolandaI/split_models)**: Python, `llama.cpp` RPC. Distributed LLM inference across LAN machines with benchmarks, deployment scripts, and tests.
- **[TCC (Test Maker Platform)](https://github.com/VitorHolandaI/tcc)**: Python, FastAPI, MediaPipe, PyAnnote, React, PostgreSQL, Docker. Multimodal proctoring platform with 7 microservices, WebSockets (screen, webcam, audio), gaze tracking, and speaker diarization.
- **[Meshtastic LLM Gateway](https://github.com/VitorHolandaI/meshtastic_llm)**: Python, OpenVINO, LoRa. Offline gateway answering Meshtastic radio messages with a local LLM, CI, and 98% test coverage.

### Skills

- **AI & LLM:** LangChain, LangGraph (multi-agent), MCP, RAG, hybrid search (BM25 + dense + RRF), BGE-reranker, Ollama, llama.cpp, QLoRA / fine-tuning, Pydantic, Arize Phoenix, MMMLU/MGSM
- **Backend & Engineering:** Python (production), FastAPI, Flask, GitHub Actions (CI/CD), Docker, automated testing, Linux
- **Other Languages:** Bash, C, C++, Rust, TypeScript, Java, SystemVerilog

### Education & Languages

- **BSc in Computer Science** · Universidade Federal de Campina Grande (UFCG) · 2022 – 2026 (completed)
- **Languages:** Portuguese (native) · English (advanced)

<div class="cv-no-print" markdown="1">
### Download

<button type="button" class="cv-print-btn" data-cv-pdf="">Save as PDF (1 page)</button>

</div>

<script src="{{ '/assets/cv-pdf.js' | relative_url }}" defer></script>
