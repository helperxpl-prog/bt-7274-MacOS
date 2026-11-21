# bt-7274-MacOS
### SRS // BT-7274 Vanguard-Class Titan AI Assistant (macOS Edition)
> **Protocol 3: Protect the Pilot.**
> Fully optimized native macOS port supporting Apple Silicon (M1/M2/M3/M4) and Intel Macs (`sys.platform == "darwin"`).

---

## ⚡ Quick Start on macOS

### 1. Easy Double-Click Launch (Finder)
Simply double-click **`BT-7274.command`** in Finder to start BT-7274.

### 2. Terminal Launch
```bash
./start_bt_mac.sh
```

---

## 🛠️ Automated Setup

Run the automated setup script to install dependencies and configure the environment:
```bash
./setup_mac.sh
```

Or manually with Homebrew:
```bash
brew install python@3.11 portaudio opencv tesseract cliclick
python3 -m venv venv
./venv/bin/pip install --upgrade pip
./venv/bin/pip install -r requirements.txt
```

---

## 🔐 Required macOS Permissions (System Settings)

macOS requires permissions under **System Settings → Privacy & Security**:
- **Accessibility**: Required for mouse pointer simulation and window switching. Add your Terminal/IDE to the allowed apps list.
- **Camera**: Required for webcam hand gesture tracking via AVFoundation.
- **Microphone**: Required for voice command listening via CoreAudio.
- **Screen Recording** *(Optional)*: Required for screen glance and visual error diagnosis.

For the detailed architecture and setup checklist, see [docs/MACOS_SETUP.md](docs/MACOS_SETUP.md).

---

## 🌟 macOS Platform Highlights

- **Native App Launcher & Window Focus**: Integrated with macOS `open -a` and AppleScript for instant, non-duplicative app activation.
- **Native Input Simulation**: macOS `CoreGraphics` backend via `ctypes` (`CGEventPost`) with `Command+Tab` window cycling, `Command+Shift+]`/`[` tab switching, and `cliclick` fallbacks.
- **Native Audio & TTS**: Zero-latency offline speech synthesis via macOS `say` command (`MacSayTTSEngine`) and CoreAudio master volume control via AppleScript.
- **Optic / Camera Tracking**: Clean AVFoundation camera capture (`cv2.CAP_AVFOUNDATION`) and smooth standby shutdown.
- **Screen Glance / Error Reader**: Built-in macOS `/usr/sbin/screencapture` utility integration for instant screen and active window error reading.
- **Session Logging**: Adheres to macOS standard paths at `~/Library/Application Support/BT-7274/logs/bt7274.log`.

---

## 📜 License
Distributed under the MIT License. See [LICENSE](LICENSE) for details.
