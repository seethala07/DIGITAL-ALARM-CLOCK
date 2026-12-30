# Digital Alarm Clock using Verilog and OpenROAD

## Overview
A 24-hour digital alarm clock designed using Verilog HDL, featuring real-time counting, adjustable alarm settings, alarm comparison and a four-digit seven-segment display interface.

## Features
- 24-hour timekeeping with automatic rollover.
- Adjustable alarm hours and minutes.
- Automatic alarm activation based on time matching.
- Four-digit seven-segment display.
- Parameterized 50 MHz clock input.

## Tools Used
- Verilog HDL
- Icarus Verilog & GTKWave
- Yosys
- OpenROAD
- SKY130HD Technology Library

## Design Modules
Clock Divider, Time Counter, Alarm Setting, Alarm Comparator, Display Formatter, Seven-Segment Decoder, Display Driver and Top-Level Integration.

## Verification
- Multiple testbenches for functional verification.
- Top-level simulation: **6 passed, 0 failed**.
- Simulation logs and waveforms included.

## Physical Design Results
Cell Count | 482 |
Cell Area | 3931.27 µm² |
Critical Path Delay | 3.754 ns |
Worst Slack | 14.246 ns |
DRC Violations | 0 |
Estimated Power | 0.25 mW |

## Physical Design

![Final Design](images/final_all.webp.png)

