# Sensor board

A round two-sided board, 45 mm across, with three Infineon TLE493D-W2B6 magnetic sensors on a 40 mm circle. It connects over I²C.

- [Schematic](sm2_sensor.sch) and [layout](sm2_sensor.brd), in EAGLE 9 format.
- [Placement map](placement.png). The board has no part labels printed on it, so use this when soldering.

## Before you order this version

**It does not drop straight into the course model.** These are the files of the first board, the one the original mouse was built with:

- **Centre hole:** it is 8.4 mm, and the centre post in Lesson 10 is 11 mm. The original board's hole was enlarged by hand to 12 mm.
- **Notch:** Lesson 10 adds a key pin that fits a notch in the board edge. This board has no notch.

## The v7 layout (untested)

[v7](v7/) is a later layout with a 12 mm centre hole, the edge notch and printed part labels, so on paper it fits the course model. **It has not been built or tested.** If you order it, treat it as a prototype.

- [Schematic](v7/sm2_sensor_v7.sch), [layout](v7/sm2_sensor_v7.brd) and [preview](v7/preview.png).
- It uses a different set of sensors: **A1, A2 and A3** at U1, U2 and U3. The parts table below is for the first board, so don't use its sensor part numbers for v7.

## Parts for the first board

| Ref | Qty | Part |
|---|---|---|
| U1 | 1 | TLE493D-W2B6 **A0**, TSOP6 (TLE493DW2B6A0HTSA1) |
| U2 | 1 | TLE493D-W2B6 **A1**, TSOP6 (TLE493DW2B6A1HTSA1) |
| U3 | 1 | TLE493D-W2B6 **A2**, TSOP6 (TLE493DW2B6A2HTSA1) |
| C1 to C3 | 3 | 100 nF, 0402, X7R or X5R, 6.3 V or higher |
| R1, R2 | 2 | 4.7 kΩ, 0402, 1 %. Leave these off if your microcontroller board already has I²C pull-ups |
| JP1 | 1 | Four wires, or a cut JST-SH (STEMMA QT / Qwiic) cable: GND, 3V3, SDA, SCL |

The three sensors must be different variants, because each has its own I²C address. Before powering the board, check there is no short between 3V3 and GND.
