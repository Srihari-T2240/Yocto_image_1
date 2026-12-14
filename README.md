# Lichee-RV-Yocto

Yocto Project build environment for the **Lichee RV Nano (RISC-V)** development board.

---

## Prerequisites

* Linux host system (Ubuntu recommended)
* Git and Repo tool
* Minimum 50 GB free disk space
* 16 GB RAM recommended

---

## Clone Repository

```bash
git clone https://github.com/KamalPN/Licheervnano-yocto.git
cd Licheervnano-yocto
```

---

## Initialize and Sync Layers

```bash
source repo_setup.sh
```

---

## Setup Build Environment

```bash
source setup.sh
```

---

## Build Image

```bash
source build.sh
```
---

---

## Flash SD Card

Navigate to the image output directory:

```bash
cd build/tmp-glibc/deploy/images/licheerv-nano/
```

Identify SD card device:

```bash
lsblk
```

Flash image:

```bash
sudo dd if=core-image-minimal.img of=/dev/xxx bs=4M status=progress conv=fsync
sync
```

> Replace `/dev/xxx` with your SD card device.

---

## Boot Target Board

1. Insert SD card
2. Connect UART console (115200 baud)
3. Power ON the board

---

## Output Directory

```
build/tmp-glibc/deploy/images/licheerv-nano/
```


