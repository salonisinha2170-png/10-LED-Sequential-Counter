# 10-LED Sequential Decade Counter

Designed a 10-LED Sequential Decade Counter PCB using an **NE555 Timer**, **74LS90 Decade Counter**, and **74LS42 BCD-to-Decimal Decoder**. This repository includes the EasyEDA schematic, PCB layout, Gerber files, and Verilog-based functional simulation.

## How It Works
1. **Clock Generation (NE555):** Configured in astable mode to generate continuous clock pulses.
2. **Counting (74LS90):** Counts the incoming clock pulses from 0 to 9 in Binary-Coded Decimal (BCD).
3. **Decoding & Display (74LS42):** Converts the 4-bit BCD output into 10 individual active-low outputs to drive the 10 LEDs sequentially.

## Key Components (BOM)
- **NE555** Timer IC
- **74LS90** Decade Counter IC
- **74LS42** BCD-to-Decimal Decoder IC
- 10 × LEDs
- Current-limiting resistors, timing resistors & capacitors
- Power supply header / connector

## Screenshots & Waveforms

![Project Screenshot 1](Screenshot%202026-10-25%20at%2020.49.25.png)

![Project Screenshot 2](Screenshot%202026-12-23%20at%2021.02.17.png)

## License
This hardware design is licensed under the **CERN Open Hardware Licence Version 2 - Permissive (CERN-OHL-P-2.0)**. See the [LICENSE](LICENSE) file for details.
