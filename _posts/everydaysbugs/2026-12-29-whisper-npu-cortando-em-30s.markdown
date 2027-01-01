---
layout: post
title:  "Whisper na NPU cortando ditado em 30 segundos"
date:   2026-12-29 18:00:00 -0300
categories: everydaysbugs
lang: pt
---

> Resumo: usei IA pra me ajudar a diagnosticar um bug do Whisper na NPU da
> Intel, e era aquilo mesmo. Postei na
> [issue #37937](https://github.com/openvinotoolkit/openvino/issues/37937) com um
> patch pequeno, e a correção que a Intel mergeou usa a mesma solução. Massa.

Eu estava montando um mini Jarvis no meu Omarchy, com o Whisper rodando na NPU
pra não pesar na CPU. Com o modelo só de inglês, áudio de mais de 30 segundos
saía cortado: um de 67 segundos dava 178 palavras na CPU e na GPU, e 81 na NPU.
No multilíngue, se o idioma mudava de uma chamada pra outra, a segunda saía no
idioma da primeira.

Não conheço o código C++ do OpenVINO, então usei um agente de IA pra me ajudar a
investigar. O palpite era que o plugin da NPU ignorava o `reset_state()` e
continuava com o estado do áudio anterior. Compilei o plugin com uma mudança
pequena, rodei os testes e passou.

Como eu não sabia se aquele era o lugar certo pra corrigir, não abri PR. Deixei
os scripts e o diff na issue. Dois meses depois a Intel mergeou o
[PR #39421](https://github.com/openvinotoolkit/openvino/pull/39421) com a mesma
solução, até com os mesmos nomes de função, e mais um teste unitário. Saiu no
OpenVINO 2026.5.0. Rodei os scripts de novo na 2026.5.1 e os dois casos passam.
