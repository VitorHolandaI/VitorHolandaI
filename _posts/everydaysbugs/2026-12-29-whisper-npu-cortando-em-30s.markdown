---
layout: post
title:  "Whisper na NPU cortando ditado em 30 segundos"
date:   2026-12-29 18:00:00 -0300
categories: everydaysbugs
lang: pt
---

> Resumo: eu estava tentando montar um mini Jarvis no meu Omarchy usando
> Whisper local na NPU da Intel, mas qualquer áudio com mais de 30 segundos
> saía cortado pela metade. Na CPU e na GPU funcionava normal. Isolei o
> problema no `reset_state()` do plugin NPU e postei os reprodutores com um
> patch pequeno na issue #37937. O time do OpenVINO levou daí pra frente com
> testes unitários e merge no 2026.5.

A ideia era deixar a transcrição de voz rodando na NPU pra não pesar na CPU
enquanto eu montava um mini Jarvis no meu Omarchy. O sintoma apareceu logo:
passar um áudio de 67 segundos pelo `WhisperPipeline` devolvia 178 palavras na
CPU e na GPU, e 81 na NPU. Com duas chamadas seguidas em idiomas diferentes, a
segunda voltava com o idioma da primeira.

Troquei só o `libopenvino_intel_npu_plugin.so` mantendo driver, firmware e
modelo fixos pra descartar bug de driver. O problema estava em
`WhisperInferRequest::infer()`, que sobrescrevia a classe base sem sincronizar o
contador `num_stored_tokens` com o estado externo (`m_stored_tokens_state`),
então o `reset_state()` entre janelas de 30 segundos passava batido.

Não abri PR porque não conheço a codebase de C++ do OpenVINO pra garantir que
era a camada certa. Joguei os reprodutores e um diff curto com dois helpers
`protected` na
[issue #37937](https://github.com/openvinotoolkit/openvino/issues/37937).
Meses depois o time da Intel abriu o
[PR #39421](https://github.com/openvinotoolkit/openvino/pull/39421)
(cherry-pick no [#39693](https://github.com/openvinotoolkit/openvino/pull/39693)
para `releases/2026/5`), escreveu a suíte de testes unitários e fechou a issue
com a mesma ideia dos dois helpers.
