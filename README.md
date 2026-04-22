# 📟 Spartan-3 FPGA — Scrolling Roll Number Display

> A fully synthesizable Verilog design that scrolls student roll numbers on a 4-digit 7-segment display using a Xilinx Spartan-3 FPGA. Features pause/play control, hardware debouncing, multi-register selection, and a rotary text engine.

[![Platform](https://img.shields.io/badge/FPGA-Spartan--3-orange)](https://www.xilinx.com/)
[![Tool](https://img.shields.io/badge/Tool-Xilinx%20ISE-red)](https://www.xilinx.com/products/design-tools/ise-design-suite.html)
[![Language](https://img.shields.io/badge/HDL-Verilog-blue)]()
[![Clock](https://img.shields.io/badge/Clock-50MHz-green)]()
[![GitHub](https://img.shields.io/badge/Repo-leo122134-lightgrey)](https://github.com/leo122134/Spartan3-fpga-rollno-display)

---

## 📌 Project Overview

This project implements a **scrolling 7-segment display controller** on a **Xilinx Spartan-3 FPGA**. Using two selection switches, the user can choose between three student roll numbers (SP24-ELC-124, SP24-ELC-005, SP24-ELC-091) or a "DLD FINAL" label. The selected text scrolls across the display automatically, and a physical button toggles pause/play. All logic is written in Verilog and synthesized using Xilinx ISE.

---

## ✨ Features

- 🔄 **Scrolling text** across 4-digit 7-segment display
- ⏯️ **Pause/Play toggle** via physical push button
- 🔘 **Hardware debouncing** to eliminate mechanical noise
- 🎛️ **Switch-based roll number selection** (4 options)
- ⚡ **Multi-clock architecture** (500Hz display, 100Hz debounce, ~2Hz scroll)
- 🔁 **Rotary engine** for smooth circular text rotation
- 📍 **UCF pin constraints** for Spartan-3 board

---

## 🗂️ Module Structure

```
bigD (top_module)
├── clock_divider       — Generates 500Hz, 100Hz, ~2Hz from 50MHz
├── debounce            — 3-flip-flop button debouncer
├── pause_play_fsm      — Edge-detecting toggle FSM
├── reg_mux             — 4-option roll number selector (128-bit ROM)
├── rotary_engine       — Circular left-shift scroll engine
└── display_interface   — 4-digit 7-seg multiplexer @ 500Hz
```

---

## 📐 Block Diagram

![Block Diagram](./block_diagram.svg)

---

## 📁 File Structure

```
📦 Spartan3-fpga-rollno-display/
 ┣ 📄 top_module.v          — Top-level bigD module
 ┣ 📄 clock_divider.v       — Multi-clock generator
 ┣ 📄 debounce.v            — Button debounce filter
 ┣ 📄 pause_play.v          — Pause/Play FSM
 ┣ 📄 reg_mux.v             — Roll number ROM + MUX
 ┣ 📄 scroll_controller.v   — Rotary engine (text scroller)
 ┣ 📄 display_interface.v   — 7-segment display multiplexer
 ┣ 📄 Spartan3.ucf          — Pin constraints file
 ┗ 📄 block_diagram.svg     — System architecture diagram
```

---

## 🔌 Pin Constraints (Spartan3.ucf)

| Signal | FPGA Pin | Description |
|--------|----------|-------------|
| `clk` | T9 | 50 MHz system clock |
| `btn_reset` | M13 | Master reset button |
| `btn_play` | M14 | Pause / Play button |
| `sw0` | F12 | Selection switch 0 |
| `sw1` | G12 | Selection switch 1 |
| `seg[0]` | E14 | Segment A |
| `seg[1]` | G13 | Segment B |
| `seg[2]` | N15 | Segment C |
| `seg[3]` | P15 | Segment D |
| `seg[4]` | R16 | Segment E |
| `seg[5]` | F13 | Segment F |
| `seg[6]` | N16 | Segment G |
| `seg[7]` | P16 | Decimal Point |
| `an[3]` | E13 | Left-most digit anode |
| `an[2]` | F14 | 2nd digit anode |
| `an[1]` | G14 | 3rd digit anode |
| `an[0]` | D14 | Right-most digit anode |

---

## 🎛️ Roll Number Selection

| sw1 | sw0 | Displayed Text |
|-----|-----|----------------|
| 0 | 0 | `SP24-ELC-124` |
| 0 | 1 | `SP24-ELC-005` |
| 1 | 0 | `SP24-ELC-091` |
| 1 | 1 | `DLD FINAL` |

---

## 🏗️ How It Works

### Clock Divider
The 50MHz system clock is divided into three derived clocks — **500Hz** for display refresh (flicker-free), **100Hz** for debounce sampling, and **~2Hz (clk_scroll)** for text scrolling speed.

### Debounce
A 3-stage flip-flop shift register samples the button at 100Hz. The output only updates when all three stages agree, eliminating mechanical bounce noise.

### Pause/Play FSM
An edge-detecting FSM monitors the debounced button. On every rising edge (button press), it toggles `scroll_en`. On reset, scrolling is always enabled.

### Register MUX
A combinational 128-bit multiplexer stores four 16-character strings as 7-segment encoded bytes (common-anode, 8 bits per character).

### Rotary Engine
A 128-bit shift register rotates 8 bits (one character) left on every `clk_scroll` rising edge when `scroll_en` is high. The top 32 bits (4 visible characters) are passed to the display.

### Display Interface
A 2-bit counter cycles through digits 0–3 at 500Hz, activating each anode and driving the corresponding segment byte — standard time-division multiplexing.

---

## 🚀 Getting Started

### Requirements
- Xilinx Spartan-3 FPGA board (e.g., Nexys2 / Basys)
- Xilinx ISE Design Suite (14.7 recommended)
- USB-JTAG programmer

### Steps

**1. Clone the repository**
```bash
git clone https://github.com/leo122134/Spartan3-fpga-rollno-display.git
cd Spartan3-fpga-rollno-display
```

**2. Open in Xilinx ISE**
- Launch ISE → New Project → add all `.v` files
- Set top module to `bigD`
- Add `Spartan3.ucf` as constraint file

**3. Synthesize & Implement**
- Run: Synthesize → Implement Design → Generate Programming File

**4. Program the FPGA**
- Open iMPACT → connect board via JTAG
- Program with generated `.bit` file

**5. Test on Board**
- Toggle `sw0` / `sw1` to select a roll number
- Watch it scroll on the 4-digit display
- Press `btn_play` to pause/resume
- Press `btn_reset` to restart from the beginning

---

## 📝 Notes

- All 7-segment encodings are **common-anode** (active LOW segments)
- `scroll_en` is set HIGH on reset — scrolling starts immediately
- The rotary engine performs a **circular left shift**, so text loops seamlessly
- `reg_mux` is purely combinational — no clock needed
- `DASH` (`8'b10111111`) and `blank` (`8'b11111111`) are used for formatting

---

## 🙏 Acknowledgements

- [Xilinx](https://www.xilinx.com/) for Spartan-3 FPGA and ISE toolchain
- DLD (Digital Logic Design) Lab — SP24 cohort
