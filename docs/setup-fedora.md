# Fedora Setup ohne VS Code

## Installation

```bash
tools/install-fedora-esp-idf.sh
```

Das Script installiert Fedora-Pakete, klont ESP-IDF nach `~/esp/esp-idf` und installiert die ESP32-S3-Toolchain. VS Code wird nicht benötigt.

## Terminal vorbereiten

```bash
. tools/idf-env.sh
```

## Typische Befehle

```bash
idf.py set-target esp32s3
idf.py menuconfig
idf.py build
idf.py flash monitor
```

Wenn Flashen wegen Rechten auf `/dev/ttyACM*` oder `/dev/ttyUSB*` scheitert:

```bash
sudo usermod -aG dialout "$USER"
```

Danach einmal ab- und wieder anmelden.
