## Vitor Holanda

I build the infrastructure and the network underneath, and the AI systems that run on top of them.

At home, I run things that have no business being run at home, and I write down what breaks: mostly Linux, self-hosted everything, networks, LLM plumbing, microcontrollers, and keyboards I keep rebuilding instead of finishing.

### [everydaysbugs](https://bitssand.com/everydaysbugs/)

The bugs that ate an afternoon. I publish the wrong path too, because the wrong path is the part worth reading. Last one: a Wi-Fi driver bug that turned out to be a tablet in the living room holding my IP.

### Featured Projects

- **[perfo](https://github.com/VitorHolandaI/perfo)**: Linux system performance monitor and TUI built in Rust with **Ratatui**, direct procfs/hwmon telemetry, and native `ptrace` syscall tracing.
- **[ServitorAssisstant](https://github.com/VitorHolandaI/ServitorAssisstant)**: self-hosted voice assistant with local LLM tool-calling via **FastMCP**, token metering, and Raspberry Pi edge hardware.
- **[poscomp_ai](https://github.com/VitorHolandaI/poscomp_ai)**: study platform and pipeline classifying 1,600+ POSCOMP exam questions across 23 years using local LLMs (Ollama) with custom mock exam generation.
- **[relogio-arduino](https://github.com/VitorHolandaI/relogio-arduino)**: custom Arduino C++ digital watch featuring GPS, RTC, stopwatch, RF module for building gate remote control, and laser.

### Even helped with this

- **[openvinotoolkit/openvino#37937](https://github.com/openvinotoolkit/openvino/issues/37937)**: while building a mini Jarvis on my Omarchy setup, the English-only Whisper model on the Intel NPU kept cutting off anything over 30 seconds. I isolated the missing `reset_state()` sync in `WhisperInferRequest` and posted reproducers with a small patch. The OpenVINO team took it from there, added unit tests, and merged the fix in [#39421](https://github.com/openvinotoolkit/openvino/pull/39421).

### [bitssand.com](https://bitssand.com/)

- **[All Projects](https://bitssand.com/projects/)**: homelab, hardware, and tools built outside work.

<p align="center">
  <img src="https://github-stats-extended.vercel.app/api?username=VitorHolandaI&show_icons=true&theme=midnight-purple" alt="Vitor's GitHub Stats" />
  <img src="https://github-stats-extended.vercel.app/api/top-langs/?username=VitorHolandaI&layout=compact&theme=midnight-purple&exclude_repo=leWatch&hide=html,css&langs_count=8" alt="Top Languages" />
</p>

<p align="center">
  <a href="https://bitssand.com/">
    <img src="header.svg" width="600" height="300" alt="Cyber Wall" />
  </a>
</p>

<img src="https://komarev.com/ghpvc/?username=VitorHolandaI" width="1" height="1" alt="" style="display:none;" />
