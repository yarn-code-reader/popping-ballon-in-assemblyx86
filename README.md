
# 🎈 Popping Ballons — A Tangled-Themed Game in x86 Assembly

> A complete game built entirely from scratch in x86 Assembly for the **COAL (Computer Organization & Assembly Language)** course  no game engines, no libraries, just raw VGA graphics, manual memory management, and a lot of patience.

![Language](https://img.shields.io/badge/language-x86%20Assembly-blue)
![Graphics](https://img.shields.io/badge/graphics-VGA%20Mode%2013h-purple)
![Status](https://img.shields.io/badge/status-complete-brightgreen)

---

## 🌟 Overview

This project is a **Tangled-themed** game written completely from scratch in **x86 Assembly**, built as part of my Computer Organization & Assembly Language (COAL) coursework. Every asset, palette, screen, and system —from rendering to timing to scoring  was designed and implemented manually, with no external game frameworks.

## ✨ Features

-  **Custom VGA Graphics (Mode 13h)** — Hand-built graphics mode rendering pipeline
-  **Original Hand-Designed Assets** — All artwork created in GIMP, pixel by pixel
-  **26 Unique Balloon Assets** — Each with its own individually crafted color palette
-  **Manual Palette Shifting** — Palettes manually remapped to render correctly in DOSBox
-  **Custom Timer System** — Built from scratch for gameplay pacing
-  **Score Incrementor** — Real-time score tracking logic
-  **In-Game Music** — Custom audio integration
-  **Multiple Game Screens**, each with its own dedicated color palette:
    - Start Screen
    - Gameplay Screen
    - Pause Screen
    - Game Over Screen

##  Built With

- **x86 Assembly** (NASM/MASM — *update to whichever you used*)
- **VGA Mode 13h** for graphics
- **GIMP** for asset design and palette editing
- **DOSBox** for testing and emulation

## 🎮 How to Run

```bash
# Assemble the project (update with your actual toolchain/commands)
nasm -f bin game.asm -o game.com

# Run in DOSBox
dosbox game.com
```

## 🖼️ Screenshots

<img width="640" height="386" alt="game_start_screen_coal_project_3rdsem" src="https://github.com/user-attachments/assets/aecf5a8a-22f3-4852-b938-8d97bb61cbe5" />

<img width="631" height="375" alt="game_play_screen_2_coal_project_3rdsem" src="https://github.com/user-attachments/assets/1828a33a-5b6f-462c-aab4-d21bc6ce65ec" />
<img width="625" height="371" alt="game_play_screen_1_coal_project_3rdsem" src="https://github.com/user-attachments/assets/682b6894-e8c7-4f2a-b2c9-b897f17afb98" />
<img width="636" height="386" alt="game_pause_screen_coal_project_3rdsem" src="https://github.com/user-attachments/assets/5eb9e0c4-73e9-4692-9639-1f68ff23f7c4" />
<img width="638" height="371" alt="game_over_screen_coal_project_3rdsem" src="https://github.com/user-attachments/assets/d1c0679d-1dbe-411e-810d-b8cfd46e411d" />

## 📚 What I Learned

- Low-level graphics programming and direct VGA memory manipulation
- Manual palette management and color remapping for emulator compatibility
- Structuring a multi-screen application entirely in Assembly (no OS-level abstractions)
- Asset pipeline design — from GIMP artwork to raw palette-indexed sprite data
- Timing and game-loop logic without any high-level scheduling support

