# ESP32-S3-DevKitC-1 wall enclosure

A snap-fit wall case for the 44-pin Espressif ESP32-S3-DevKitC-1 with both rows of pin headers installed. One deck screw holds the case with the two USB-C ports facing down. The lid has a covered status LED window and no button holes.

![Assembled case on the left and the board above the base on the right, showing the two rows of pins and the supports between them](images/S3-Preview.png)

**Quick start** — Open the [3MF print layout](ESP32-S3-DevKitC-1-Print.3mf) for the standard base and dual-port lid. Select your printer, build plate and filament in Bambu Studio. The file contains geometry only. For a printable reference, see the [one-page assembly guide](S3-Guide.pdf).

> [!IMPORTANT]
> **Check the PCB width before printing.** This case fits the **25.4 mm** board. The **28 mm** boards sold under the same name won’t fit. The straight male headers point toward the base and stay inside the case. There are no openings for jumper wires.

## Which board fits?

I used a genuine Espressif ESP32-S3-DevKitC-1 (Amazon [B09MHP42LY](https://link.amazon/B0cOcxkzE)). A clone with the same dimensions, header layout and USB-C port positions should also fit. I have [25.4 mm clones like these](https://imgur.com/a/3d0rKdO) from AliExpress but that listing is gone. A cursory check of Amazon and AliExpress on January 1, 2027 only turned up clones that are about 28 mm wide.

In listing photos, look at the pin numbers alongside the metal shield. A number next to every pin usually indicates a wider board. On the 25.4 mm boards I’ve seen, the numbers sit between the pins. If you’re unsure, check the actual width or try the [USB-C fit check](Optional/S3-USB-C-Fit-Check.3mf).

## Choose one base and one lid

The [standard base](S3-Base.stl) has a 10 mm shelf for an optional cable tie. The [compact base](Optional/S3-Compact.stl) saves 10 mm by omitting the shelf. Both have a single opening across the USB-C ports. All three lids fit either base.

**Look straight into the USB-C ports with the screw tab on your right.** The lid names identify the port that stays open.

![Three lids viewed from the USB end, showing both ports open, only the right port open and only the left port open](images/Ports.png)

| Position in render | Open USB-C ports | Lid STL |
| --- | --- | --- |
| Left | Both | [Both ports](S3-Lid.stl) |
| Center | Right, nearest the screw | [Near screw open](Optional/S3-Lid-Near-Open.stl) |
| Right | Left, farthest from the screw | [Far from screw open](Optional/S3-Lid-Far-Open.stl) |

## Print the parts

Start with these PLA settings on a Bambu P2S. The STLs use millimeters and come oriented for printing.

| Setting | Starting value |
| --- | --- |
| Orientation | Base flat on its back, lid face down with catches up |
| Scale | 100% |
| Nozzle | 0.4 mm |
| First and subsequent layers | 0.20 mm |
| Walls | 3 loops, Arachne wall generator |
| Infill | 15–20% |
| Supports | Off |

In the slicer preview, check that the first layer covers the LED window completely. Look for four catches on the lid and four board clips in the base. Let the parts cool flat before removing them. Clear any loose strands from the groove under the cable shelf.

### Optional USB-C fit check

![Short base and lid snapped around the USB end of the board, leaving the rest of the board and headers exposed](images/Fit-check.png)

The [two-piece fit check](Optional/S3-USB-C-Fit-Check.3mf) covers the first 23 mm of the board. You can also print the [short base](Optional/S3-Fit-Check.stl) and [short lid](Optional/S3-Fit-Check-Lid.stl) separately.

1. Disconnect power. Support the free end of the board and press the USB end into the two clips. Check that the board sits flat on the crossbar and the pin tips clear the floor.
2. Snap on the short lid with its arrow pointing toward the ports. Try your cable in each socket. The plug should seat fully without lifting the lid or shifting the board.
3. Unplug the cable. Use a plastic pick at the open end to release the lid, then gently ease the board clips outward.

The short print checks the USB end only. For a different board, check the rear clips, antenna clearance and LED position in the full case.

## Fit the board and lid

![Inside of the base and lid, showing the three crossbars, header channels, snap catches, USB arrow and circular LED recess](images/Inside.png)

1. Disconnect power. Hold the board level with the antenna toward the closed end. Align the USB-C sockets with the opening and keep the PCB edge just behind the low center stop.
2. Lower the two rows of pins into the side channels. Press gently along both edges until all four clips engage. The board should sit flat on the three crossbars with the rear hooks between solder joints. Stop if the board bows or a hook presses on solder.
3. Point the USB arrow inside the lid toward the sockets. Press over each catch until the rim sits flush. Check that your plug seats fully.
4. To reach BOOT or RESET, unplug the cable and lift the lid at the shallow notch opposite the screw tab. The four board clips hold the PCB in place with the lid off.

### Check the status LED

Power the board with the lid fitted and check the LED at its normal brightness. A **0.20 mm membrane** covers the **4.6 mm window**. Leave it intact if the LED is visible.

> [!TIP]
> If the filament color blocks the LED, you can cut out the membrane with a sharp hobby knife. Unplug the cable, remove the lid and place it exterior-side down on a cutting mat. From inside the lid, make light passes around the smallest circular recess and lift out the thin disk. This leaves a permanent opening that can admit dust.

## Secure the cable and mount the case

The standard shelf lets you steady either plug with a cable tie up to **2.5 mm wide and 1.2 mm thick**. Skip the tie steps for the compact base.

![Front view of the tie around the USB-C plug on the left and rear view of the same tie in the recessed groove on the right](images/Cable-tie.png)

1. **Before mounting**, feed the tie through the center slot from the front. Leave the locking head on the front of the shelf.
2. Run the tail along the back groove toward the port you plan to use. Bring it back to the front through the outer notch on that side. The groove lets the case sit flat against the wall.
3. Mount the case in a dry, sheltered spot with the **USB-C ports down**. Use one deck screw that fits the 5 mm clearance hole and 10 mm, 90° countersink. Tighten only enough to keep the case from rotating.
4. Fully insert the plug. Wrap the tie over the rigid plug housing, feed it through the locking head and snug it gently. If the tie pulls the plug sideways or down, leave it off. Trim the tail once the plug sits straight.

Support any hanging cable separately. The case is unsealed, even with a single-port lid. Keep it away from splashes, condensation and excessive heat.

## Fit and dimensions

**Fit verified on a printed enclosure** with the 44-pin, dual USB-C board and both rows of headers installed. Case dimensions are length × width × depth.

| Measurement | Dimensions |
| --- | --- |
| Standard case with screw tab and shelf | 86.44 × 49.50 × 20.60 mm |
| Compact case with screw tab | 76.44 × 49.50 × 20.60 mm |
| Body with lid, excluding tab and shelf | 76.44 × 34.40 × 20.60 mm |
| PCB only | 62.75 × 25.40 × 1.70 mm |
| Length including antenna | 69.15 mm |
| Length including antenna and USB-C overhang | 70.41 mm |
| PCB underside to tallest component | 5.00 mm |
| PCB top to longest pin tip | 9.95 mm |
| Pin projection below PCB | 8.25 mm |
| Space below pin tips | 1.15 mm |

<details>
<summary>Board layout, plug clearance and reinforcement</summary>

Use these dimensions to compare another board with the model. The USB-C and LED positions are estimates.

| Feature | Design dimensions |
| --- | --- |
| Headers | 2 × 22 pins on 2.54 mm centers, 22.86 mm between rows |
| First pin center | 8.00 mm from the USB end of the PCB |
| Crossbar centers | 10.20, 32.00 and 57.75 mm from the USB end |
| USB-C sockets | Centers at 6.0 and 19.4 mm across the board, each socket 9.4 mm wide and 3.3 mm high |
| RGB LED center | 29.0 mm from the USB end and 7.5 mm from the edge opposite the mounting screw |
| Antenna clearance | 0.89 mm with the board centered, 0.67 mm against the rear stops |
| Lid rib clearance | 0.60 mm above the tallest component |

In CAD, a straight plug with a 13.4 × 8.0 mm housing cleared each socket separately with the dual-port lid. The single-port lids were checked with a 12.0 × 8.0 mm housing. If you plan to use both ports at once, check that the two plugs fit side by side.

The floor is 1.80 mm thick under the pin rows and 1.40 mm at the clip roots. A 2.40 mm center panel, a continuous rib and a bar above the USB-C sockets reinforce the lid. With the modeled plug centerline 1.65 mm above the PCB, an 8 mm thick housing has 0.45 mm of clearance above it and 0.95 mm below.

</details>

## Customize the model

Open the [OpenSCAD source](Source/S3.scad). Set the options below, render with **F6** and export the selected part as an STL.

| Parameter | Effect |
| --- | --- |
| `part` | Choose `"base"` or `"lid"` for the full case, or `"gauge"` and `"gauge_lid"` for the fit check. Use `"assembly"` or `"exploded"` for inspection. |
| `access` | Set to `"both"`, `"near"` or `"far"` for the ports to leave open. |
| `cable_shelf` | Set to `false` for the compact base. |
| `under_pcb_gap` | Set the distance from the PCB underside to the case floor. Allow at least 0.6 mm beyond the longest pin. |
| `led_position` | Set the LED center in millimeters from the USB end and the PCB edge opposite the screw. |
| `draw` | Set to `0` to reduce the force pulling the lid against the base if the catches are too tight. |

## Use of AI

ChatGPT generated the enclosure design and documentation. I printed the parts and verified the fit with my board.
