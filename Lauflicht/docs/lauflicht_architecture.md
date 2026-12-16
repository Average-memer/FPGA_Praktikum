# Lauflicht — FPGA Architecture & Real-World I/O

Target device: **Cyclone IV E (`EP4CE115F29C7`)** on **DE2-115** (defined in [`Lauflicht.qsf`](../Lauflicht.qsf)).

## Diagram Files

- **Simple Black & White (Print / Report)**: [`lauflicht_architecture_bw.svg`](./lauflicht_architecture_bw.svg)
- **Color Vector Schematic**: [`lauflicht_architecture.svg`](./lauflicht_architecture.svg)
- **Interactive Explorer (Offline HTML with Color / B&W Toggle)**: [`lauflicht_architecture.html`](./lauflicht_architecture.html)

![Lauflicht Architecture (Black & White)](./lauflicht_architecture_bw.svg)

## Mermaid Overview

```mermaid
flowchart LR
  subgraph IN["Real-World Inputs (DE2-115)"]
    CLK["clk (PIN_Y2, 50 MHz)"]
    RST_BTN["rst_button_in (PIN_N21, active-low)"]
    RUN_BTN["start_stop_button_in (PIN_R24, active-low)"]
    SPD_BTN["slower_button_in (PIN_M23, active-low)"]
    LOAD_BTN["load_pattern_button_in (PIN_M21, active-low)"]
    PAT_SW["pattern_buttons_in[17:0] (PIN_AB28..PIN_Y23)"]
  end

  subgraph FPGA["Top Entity: Lauflicht (N := 27)"]
    RST_SYNC["Reset Sync & Inverter<br/>process(clk)"]
    CLK_DIV["clock_divider<br/>(N = 27)"]
    PAT_GEN["pattern_generator : pattern_gen<br/>(N_LED = 25)"]
    DD["double_dabble<br/>(14-bit Bin to 4x4 BCD)"]
    SEG3["thousands_led_driver<br/>segment_display_driver"]
    SEG2["hundreds_led_driver<br/>segment_display_driver"]
    SEG1["tens_led_driver<br/>segment_display_driver"]
    SEG0["ones_led_driver<br/>segment_display_driver"]

    RST_BTN --> RST_SYNC
    CLK --> RST_SYNC
    CLK --> CLK_DIV
    CLK --> PAT_GEN
    CLK --> DD
    CLK --> SEG3 & SEG2 & SEG1 & SEG0

    RST_SYNC -->|rst| CLK_DIV & PAT_GEN & DD & SEG3 & SEG2 & SEG1 & SEG0

    RUN_BTN --> CLK_DIV
    SPD_BTN --> CLK_DIV
    CLK_DIV -->|divided_clk| PAT_GEN

    LOAD_BTN --> PAT_GEN
    PAT_SW -->|18 bit| PAT_GEN
    PAT_GEN -->|"counter_wire[13:0]"| DD

    DD -->|"thousands_vector[3:0]"| SEG3
    DD -->|"hundreds_vector[3:0]"| SEG2
    DD -->|"tens_vector[3:0]"| SEG1
    DD -->|"ones_vector[3:0]"| SEG0
  end

  subgraph OUT["Real-World Outputs (DE2-115)"]
    LEDS["LEDS_out[25:0]<br/>(PIN_H15..PIN_E21)"]
    SEGS["seven_segments_out[27:0]<br/>(PIN_G18..PIN_Y19, active-low)"]
  end

  PAT_GEN -->|"26 bit"| LEDS
  SEG3 -->|"[27:21]"| SEGS
  SEG2 -->|"[20:14]"| SEGS
  SEG1 -->|"[13:7]"| SEGS
  SEG0 -->|"[6:0]"| SEGS
```
