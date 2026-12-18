# Camera Tools by FBX 0.9.3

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
- Automatic return to the in-vehicle camera preset 1.5 seconds after releasing right-stick look, while retaining the current head-tracking pose.
- Short right-stick click to face forward and reset the physical head center, including when head tracking is disabled. In a vehicle, horizontal forward follows the vehicle heading; on foot it follows the character.
- Optional **Lock to Horizon** with adjustable strength and separate vehicle pitch/roll stabilization.
- Optional **G-Force Motion** with sensitivity, smoothing, travel and tilt controls, plus individual longitudinal/lateral/vertical switches.
- Optional **Drift Camera** looks toward the vehicle's actual travel direction during a slide, with strength, angle limit, smoothing and minimum-speed controls.
- English BIOS-style menu with Camera, Tracking Axes, Extras and Support pages. The Extras panel is taller to fit its controls. Settings are saved in `CameraToolsByFBX.ini`.

Head rotation is bounded, rather than continuously driving a virtual stick. The plugin adds no smoothing or delayed return servo; device, game and display latency still apply.

## Controls

| Action | Keyboard | Xbox / PlayStation |
| --- | --- | --- |
| Open / close menu | F11 | RB/R1 + D-pad Right simultaneously |
| Save and close | Esc / F11 | B / Circle |
| Select row | Up / Down | D-pad or left stick up/down |
| Change value | Left / Right | D-pad or left stick left/right |
| Select / toggle | Enter | A / Cross |
| Change page | Tab / Shift+Tab | RB / R1, LB / L1 |
| Faster adjustment | Hold Shift | Hold X / Square |
| Face forward / center head | Select Face Forward in menu | Tap R3, release within 350 ms |

The menu captures controller navigation while open and suppresses game actions, including context-specific bindings, horns, lights, radio, weapons and camera controls. After closing, suppression continues until held controller buttons, triggers and sticks are released, with a short 150 ms release guard. **R3 Recenter** on the Camera page is enabled by default. Switch it off to stop R3 from centering and restore the game's normal right-stick-click behavior, including look-behind. The menu's Face Forward action and automatic centering remain independent. Press RB/R1 + D-pad Right together to toggle the menu immediately. Both stick buttons (L3+R3) remain available for the game's focus ability and never trigger menu opening or R3 centering. A long R3 press alone does not center.

## Camera and tracking settings

In-vehicle camera position adjustments range from -0.75 to +0.75 metres, in 1 cm steps (5 cm with the fast modifier). Positive Forward / Back moves toward the front of the vehicle. Pitch ranges from -30 to +30 degrees in 0.5-degree steps (2.5 degrees fast). **Reset Camera Offsets** clears height, left/right, forward/back and pitch together. Leaving a vehicle suspends these adjustments without deleting them.

Static in-vehicle camera offsets are separate from physical head movement and remain when head tracking is switched off. In a vehicle, recenter returns to vehicle forward/road pitch plus the four menu offsets; temporary controller tilt does not redefine the preset. R3 and Face Forward also reset the physical head center. Automatic return after controller look keeps the current head-tracking pose and only removes the controller's look offset. On foot, manual recenter preserves the player's base pitch and removes head-tracking pitch. Positional tracking defaults to **0.10 metres (10 cm)** travel and **0.4x** sensitivity. These defaults control physical lean, rather than a permanent forward camera offset. Yaw, pitch, X and Z tracking are enabled by default; roll and Y are optional. Positional and roll adjustments apply only in vehicles. Settings are global, rather than separate profiles for each vehicle. Existing custom settings are preserved on upgrade.

Advanced INI options include `Source=TrackIR` or `Source=OpenTrack`, `TrackIRDll=auto`, `UDPPort=4242`, `R3CenterEnabled=1`, angular gains, limits and axis inversion. Edit the INI with the game closed. Camera offsets can place the view inside vehicle geometry; there is no camera collision solver.

## Extras: horizon lock, G-force motion and drift camera

All three effects are **off by default**, apply only to in-vehicle first person, and operate independently of the Head Tracking toggle. Open **Extras** with Tab or LB/RB. Enable the desired effect, then adjust it with Left/Right. Save by closing the menu or selecting Save Settings.

**Lock to Horizon** reduces the vehicle's pitch and roll contribution while preserving head look and your static camera offsets. Strength ranges from 0 to 100%; 100% fully removes vehicle tilt, while 0% leaves it unchanged. Pitch and roll stabilization can be enabled separately. The stored initial strength is 75%. This rotates the view, rather than changing the vehicle or its physics.

**G-Force Motion** estimates dynamic acceleration from changes in the vehicle's world velocity. Acceleration/braking move the view backward/forward, cornering moves it sideways, and vertical acceleration produces bumps. It models camera inertia, rather than reporting a calibrated accelerometer's total gravity-inclusive load.

| Setting | Range | Initial value |
| --- | --- | --- |
| G-force sensitivity | 0–3x | 1x |
| G-force smoothing | 0–0.50 seconds | 0.12 seconds |
| G-force travel limit | 1–20 cm | 8 cm |
| G-force tilt strength | 0–10 degrees per G | 2 degrees per G |

At sensitivity 1x, 1 G produces approximately 3.5 cm displacement before the travel limit. Translation is capped by the total travel limit; pitch/roll effects are each capped at 10 degrees. Setting tilt strength to zero gives positional motion only. Longitudinal, lateral and vertical motion can be switched independently.

**Drift Camera** adds a bounded yaw offset toward actual horizontal velocity, rather than following wheel angle or countersteering. At 100% strength, the view follows the slide direction up to the configured angle limit. Head and controller look remain additive, and it can run together with Lock to Horizon and G-Force Motion.

| Drift setting | Range | Initial value |
| --- | --- | --- |
| Strength | 0–100% | 100% |
| Maximum angle | 5–90 degrees | 60 degrees |
| Smoothing | 0–0.50 seconds | 0.15 seconds |
| Minimum speed | 5–80 km/h | 15 km/h |

Tiny tyre slip is ignored. The effect fades in above the minimum speed, returns smoothly toward neutral as the car straightens, and fades out through a spin/reverse instead of turning the view backward. Positional camera offsets remain unchanged.

Smoothing applies only to the optional G-force/drift effects. TrackIR/OpenTrack angular input remains direct. Filters reset on vehicle changes, missing data or long frame gaps; G-force/drift movement pauses while the mod menu is open. Reset Extra Settings restores these defaults and turns all three effects off. The effect math, native argument layout, settings persistence and UI are covered by offline tests; the new effects still need an in-game driving check.

## Support and credits

If you enjoy this mod, you can support development: [buymeacoffee.com/fbxx](https://buymeacoffee.com/fbxx). The Support menu opens this page only when selected.

Created by **FBX**. See [CREDITS.md](CREDITS.md), [CHANGELOG.md](CHANGELOG.md) and [BUILDING.md](BUILDING.md) in the source distribution. Preview images are renders of the actual menu code, not in-game screenshots.
