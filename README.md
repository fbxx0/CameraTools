# Camera Tools by FBX 0.9.2

Head tracking and first-person camera adjustments for GTA VI running through Vodka. Includes a compact blue BIOS-style menu, TrackIR input, OpenTrack UDP input and controller navigation.

## Compatibility

- Windows x64, GTA VI build **1.0.2.1**, **Vodka 0.7.7**.
- Tested with Vodka 0.7.7 and VISE; working TrackIR hardware input confirmed during development.
- VISE installed separately, with native hook, HUD and keyboard APIs (ABI 1.6 or newer; development installation uses ABI 1.7).
- TrackIR hardware and TrackIR software, or OpenTrack configured to send UDP tracking data.

Game hooks are specific to this build. Other game/runtime versions have not been validated. VISE, Vodka, game files and NaturalPoint DLLs are not included.

## Installation

Extract the entire archive, close the game, run **Install.cmd**, and select `vodka.exe`. Start TrackIR or OpenTrack before launching the game. Use Vodka's **F10** first-person camera, then **F11** to open Camera Tools.

See [INSTALLATION.txt](INSTALLATION.txt) for manual installation, upgrades, input setup and troubleshooting.

## Features

- Direct head yaw and pitch, with simultaneous controller look input.
- Optional in-vehicle roll and positional tracking: lean sideways, up/down and forward/back. Each of the six tracking axes can be disabled independently.
- In-vehicle camera height, left/right position, **forward/back position** and up/down pitch adjustments. On-foot first person keeps the original camera position and tilt while retaining head yaw/pitch tracking.
- Automatic centering when entering a vehicle.
- Short right-stick click to face forward and reset the physical head center, including when head tracking is disabled. In a vehicle, horizontal forward follows the vehicle heading; on foot it follows the character.
- Compact English menu with Camera, Tracking Axes and Support pages. Settings are saved in `CameraToolsByFBX.ini`.

Head rotation is bounded, rather than continuously driving a virtual stick. The plugin adds no smoothing or delayed return servo; device, game and display latency still apply.

## Controls

| Action | Keyboard | Xbox / PlayStation |
| --- | --- | --- |
| Open / close menu | F11 | Hold L3 + R3 for 0.5 seconds |
| Save and close | Esc / F11 | B / Circle |
| Select row | Up / Down | D-pad or left stick up/down |
| Change value | Left / Right | D-pad or left stick left/right |
| Select / toggle | Enter | A / Cross |
| Change page | Tab / Shift+Tab | RB / R1, LB / L1 |
| Faster adjustment | Hold Shift | Hold X / Square |
| Face forward / center head | Select Face Forward in menu | Tap R3, release within 350 ms |

The menu captures controller navigation while open. **R3 Recenter** on the Camera page is enabled by default. Switch it off to stop R3 from centering and restore the game's normal right-stick-click behavior, including look-behind. The menu's Face Forward action and automatic vehicle-entry centering remain independent. Holding L3+R3 opens the menu without triggering centering on release, even when R3 Recenter is off. A long R3 press alone does not center.

## Camera and tracking settings

In-vehicle camera position adjustments range from -0.75 to +0.75 metres, in 1 cm steps (5 cm with the fast modifier). Positive Forward / Back moves toward the front of the vehicle. Pitch ranges from -30 to +30 degrees in 0.5-degree steps (2.5 degrees fast). **Reset Camera Offsets** clears height, left/right, forward/back and pitch together. Leaving a vehicle suspends these adjustments without deleting them.

Static in-vehicle camera offsets are separate from physical head movement and remain when head tracking is switched off. Manual recenter preserves all four offsets and the player's base camera pitch: it turns horizontally forward and removes only the vertical rotation added by head tracking. Positional tracking defaults to **0.10 metres (10 cm)** travel and **0.4x** sensitivity. These defaults control physical lean, rather than a permanent forward camera offset. Yaw, pitch, X and Z tracking are enabled by default; roll and Y are optional. Positional and roll adjustments apply only in vehicles. Settings are global, rather than separate profiles for each vehicle. Existing custom settings are preserved on upgrade.

Advanced INI options include `Source=TrackIR` or `Source=OpenTrack`, `TrackIRDll=auto`, `UDPPort=4242`, `R3CenterEnabled=1`, angular gains, limits and axis inversion. Edit the INI with the game closed. Camera offsets can place the view inside vehicle geometry; there is no camera collision solver.

## Support and credits

If you enjoy this mod, you can support development: [buymeacoffee.com/fbxx](https://buymeacoffee.com/fbxx). The Support menu opens this page only when selected.

Created by **FBX**. See [CREDITS.md](CREDITS.md), [CHANGELOG.md](CHANGELOG.md) and [BUILDING.md](BUILDING.md) in the source distribution. Preview images are renders of the actual menu code, not in-game screenshots.
