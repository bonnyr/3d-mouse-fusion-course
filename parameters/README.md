# Parameter sheet

Every user parameter in Lessons 1 to 12, in the order Fusion needs them. Sizes are in millimetres unless the table says otherwise.

To load them all at once, follow "Shortcut: import the parameter sheet" in [Lesson 1](../lessons/01.md) with [course-parameters.csv](course-parameters.csv). Import into a new design, once: importing a name that already exists adds a second copy.

These are the starting values. **Lesson 9 changes two of them:** baseHeight goes from 25 to 25.64, and rimGap from 2.6 to 1.96. If you start at Lesson 10 or later, make those two changes first.

## [Lesson 1](../lessons/01.md)

| Name | Expression | Value | Job |
|---|---|---|---|
| baseHeight | 25 | 25 mm | Base underside to base top |
| funnelFloorZ | 17 | 17 mm | Top of the sensor floor |
| generalClearance | 0.2 | 0.2 mm | Default fit clearance |
| sensorChipHeight | 1 | 1 mm | Sensor height above its board |
| sensorTopZ | funnelFloorZ - generalClearance + sensorChipHeight | 17.8 mm | Top of the sensors |
| airGap | 5 | 5 mm | Magnet face to sensor top |
| rimGap | 2.6 | 2.6 mm | Knob rim to base top, sets how far the knob can tilt |
| plateH | 5 | 5 mm | Spring plate thickness |
| seamZ | 1.5 | 1.5 mm | Where the lid rim starts on the knob body |
| lidBandR | 24.8 | 24.8 mm | Knob body radius under the lid rim |
| skirtRBot | 30 | 30 mm | Knob outer radius (60 across) |
| rimBand | 2.5 | 2.5 mm | Straight band at the bottom of the skirt |
| skirtHeight | (plateH - seamZ) + (skirtRBot - lidBandR) + rimBand | 11.2 mm | Plate top to rim, with a 45 degree flare |
| hubSeatZ | baseHeight + rimGap + skirtHeight - plateH | 33.8 mm | Top of the centre post, where the knob hub sits |
| poleLen | hubSeatZ + plateH - sensorTopZ - airGap | 16 mm | Magnet pole length below the plate |

## [Lesson 2](../lessons/02.md)

| Name | Expression | Value | Job |
|---|---|---|---|
| hubOD | 15 | 15 mm | Diameter of the fixed centre hub |
| boltD | 3.3 | 3.3 mm | Clearance hole for the screw |
| upStopGap | 2 | 2 mm | Washer rim above the plate top: the pull travel |
| upStopT | 1.2 | 1.2 mm | Washer rim thickness |
| upStopR | 21 | 21 mm | Washer rim radius |

## [Lesson 3](../lessons/03.md)

| Name | Expression | Value | Job |
|---|---|---|---|
| cboreD | 6.4 | 6.4 mm | Hex pocket in the hub, across flats |
| cboreDepth | 2.2 | 2.2 mm | Hex pocket depth |
| washerPinD | 3.5 | 3.5 mm | Pin diameter |
| washerPinEngage | 3.5 | 3.5 mm | How far the pin reaches below the plate top |
| sensorPCD | 40 | 40 mm | Circle the sensors, magnets and pins sit on |
| poleCount | 3 | 3 | Number of poles, pins and magnet stacks |
| magnetD | 6 | 6 mm | Magnet disc diameter |
| magnetT | 2 | 2 mm | Magnet disc thickness |
| magnetsPerPole | 2 | 2 | Discs stacked in each pole |

## [Lesson 4](../lessons/04.md)

| Name | Expression | Value | Job |
|---|---|---|---|
| trayX0 | 24.5 | 24.5 mm | Inner end of the tray, from the centre of the base |
| trayZ0 | 4.5 | 4.5 mm | Tray bottom above the base underside |
| trayL | 7.1 | 7.1 mm | Tray length |
| trayHalfW | 4.4 | 4.4 mm | Half the tray width |
| flangeIn | 1 | 1 mm | Flange overhang at the inner end |
| flangeOut | 0.4 | 0.4 mm | Flange overhang at the outer end, kept small to clear the hatch rim |
| switchBackX | 3.7 | 3.7 mm | Back face of the switch, from the inner end |
| switchW | 6 | 6 mm | Switch body width |
| guideClr | 0.1 | 0.1 mm | Clearance each side of the switch |
| ribT | 1.6 | 1.6 mm | Rib thickness |
| ribHalfW | 1.6 | 1.6 mm | Half the rib width |
| wireHoleW | 4 | 4 mm | Wire hole width, for two sleeved wires |
| hookT | 0.8 | 0.8 mm | Hook beam thickness |
| hookX0 | 0.5 | 0.5 mm | Hook beam start |
| hookX1 | switchBackX - 0.2 mm | 3.5 mm | Hook beam end |
| snapSlot | 0.6 | 0.6 mm | Slot that frees the hook beam |

## [Lesson 5](../lessons/05.md)

| Name | Expression | Value | Job |
|---|---|---|---|
| slotRoot | 0.3 | 0.3 mm | Slot floor thickness |
| flangeH | 2 | 2 mm | Flange height |
| deckH | 5 | 5 mm | Deck height: the switch sits centred on the button |
| guideH | 5.5 | 5.5 mm | Guide height above the deck |
| ribH | 6 | 6 mm | Rib height above the deck |

## [Lesson 6](../lessons/06.md)

| Name | Expression | Value | Job |
|---|---|---|---|
| boxFloorT | 1.5 | 1.5 mm | Thickness of the box floor the hook catches on |
| snapGap | 0.25 | 0.25 mm | Gap above the floor: a little play so the tray always seats |
| snapBump | 0.6 | 0.6 mm | How far the bump reaches past the tray side |
| hookCatchZ | trayZ0 + flangeH + boxFloorT + snapGap | 8.25 mm | Height of the bump's flat face above the base underside |

## [Lesson 7](../lessons/07.md)

| Name | Expression | Value | Job |
|---|---|---|---|
| baseWallThickness | 1.5 | 1.5 mm | Wall and plate thickness used across the base |
| hatchR | 33 | 33 mm | Radius of the opening in the base |
| hatchClr | 0.2 | 0.2 mm | Sideways clearance, hatch to opening |
| hatchRingW | 1.5 | 1.5 mm | Ring wall thickness |
| hatchRingTopZ | 4 | 4 mm | Ring top above the plate underside |
| hatchLugDepth | 1 | 1 mm | How far a lug reaches past the opening |
| hatchLugH | 1.6 | 1.6 mm | Lug height |
| hatchLugClr | 0.4 | 0.4 mm | Vertical clearance above and below a lug: two layers at 0.2 |
| hatchLugArc | 14 | 14 deg | Lug width as an angle |
| hatchLugAngle | 30 | 30 deg | Where the first lug sits when locked |
| hatchGripL | 28 | 28 mm | Coin slot length |
| hatchGripW | 2.4 | 2.4 mm | Coin slot width |
| hatchGripD | 1 | 1 mm | Coin slot depth |

## [Lesson 8](../lessons/08.md)

| Name | Expression | Value | Job |
|---|---|---|---|
| baseOuterSideLength | 76.6 | 76.6 mm | Footprint: side of the rounded square on the desk |
| baseFilletRadius | 10 | 10 mm | Footprint corner radius |
| baseTopSideLength | 56.5 | 56.5 mm | Side of the top outline |
| baseTopFilletRadius | 5 | 5 mm | Top corner radius |

## [Lesson 9](../lessons/09.md)

| Name | Expression | Value | Job |
|---|---|---|---|
| tiltLandW | 1.45 | 1.45 mm | Width of the flat landing edge inside the top |
| baseOpeningDia | baseTopSideLength - 2 * tiltLandW | 53.6 mm | The opening, one landing edge smaller on each side |
| funnelHalfAngle | 33 | 33 deg | Funnel wall angle from vertical |
| funnelFloorThickness | 3 | 3 mm | Sensor floor thickness |

## [Lesson 10](../lessons/10.md)

| Name | Expression | Value | Job |
|---|---|---|---|
| pcbDia | 45 | 45 mm | Sensor board diameter |
| pcbThickness | 1.6 | 1.6 mm | Board thickness |
| pcbSeatZ | funnelFloorZ - pcbThickness - generalClearance | 15.2 mm | Pocket bottom, where the board rests |
| pcbKeyAngle | 30 | 30 deg | Where the notch is on the board |
| pcbKeyD | 2.6 | 2.6 mm | Key pin diameter |
| pcbKeyDepth | 1 | 1 mm | Notch depth into the board edge |
| pcbKeyClr | 0.2 | 0.2 mm | Clearance in the notch |
| postD | 11 | 11 mm | Centre post diameter |
| hubDrop | 3 | 3 mm | How far the hub hangs below the spring plate |
| postTopZ | hubSeatZ - hubDrop | 30.8 mm | Post shoulder, where the hub sits |
| postKeyW | 6.5 | 6.5 mm | Bar key width |
| postKeyH | 4 | 4 mm | Bar key height |
| keyBoreD | 4.1 | 4.1 mm | Bore through the key for the insert and the iron |
| insertTopD | 3.09 | 3.09 mm | Insert hole, top |
| insertBotD | 2.29 | 2.29 mm | Insert hole, bottom |
| insertLen | 4 | 4 mm | Insert length |
| insertRecess | 0.3 | 0.3 mm | Insert sits this far below the shoulder |
| postPilotD | 2.7 | 2.7 mm | Pilot hole below the insert for the screw tip |
| postPilotDepth | 8 | 8 mm | Total hole depth below the shoulder |

## [Lesson 11](../lessons/11.md)

| Name | Expression | Value | Job |
|---|---|---|---|
| mcuPocketW | 24 | 24 mm | Pocket inside width: the 17.8 mm board plus room |
| mcuPocketY0 | 8 | 8 mm | Pocket inner end, towards the centre |
| mcuPocketY1 | 32 | 32 mm | Pocket back end, where the USB socket faces the wall |
| mcuCeilZ | funnelFloorZ - funnelFloorThickness - 0.5 mm | 13.5 mm | Pocket ceiling, just under the sensor floor |
| usbW | 11 | 11 mm | Port width |
| usbH | 4.4 | 4.4 mm | Port height |
| usbZ0 | 6.15 | 6.15 mm | Port bottom, from where the board's socket sits |
| usbRecessW | 12.75 | 12.75 mm | Outside recess width, for the plug's moulding |
| usbRecessH | 7.5 | 7.5 mm | Outside recess height |
| hatchCollarW | 2.5 | 2.5 mm | Collar block width outside the opening |
| hatchCollarH | 6 | 6 mm | Collar block top above the underside |
| hatchTwist | 25 | 25 deg | Twist from entry to locked |
| hatchBlockMargin | 7 | 7 deg | Extra block length past each end of the channel |

## [Lesson 12](../lessons/12.md)

| Name | Expression | Value | Job |
|---|---|---|---|
| btnBoxX0 | 24 | 24 mm | Box inner wall, from the centre |
| btnBoxHalfY | 6.75 | 6.75 mm | Half the box's inside width |
| btnBoxZ0 | 8 | 8 mm | Box floor top |
| btnBoxZ1 | 18 | 18 mm | Box ceiling |
| btnBoxChamfer | 3.25 | 3.25 mm | 45 degree fillers along the ceiling edges |
| btnZ | 12.5 | 12.5 mm | Button centre height |
| btnPillW | 10.6 | 10.6 mm | Button width |
| btnPillH | 7.5 | 7.5 mm | Button height |
| btnPillR | 1 | 1 mm | Button corner radius |
| btnPillClr | 0.2 | 0.2 mm | Clearance round the button in its hole |
| btnFloorOpenX1 | 31.8 | 31.8 mm | Outer end of the floor opening the tray plugs |
| btnFloorOpenHalfY | 4.6 | 4.6 mm | Half the floor opening's width |
