# Changelog

## 0.9.2

- Limited static offsets, positional lean and roll to vehicles; on-foot yaw/pitch tracking stays active with the original camera geometry.
- Added persistent R3 Recenter toggle, enabled by default. Disabling it restores normal right-stick-click actions; the L3+R3 menu shortcut remains available.
- Changed default physical lean travel to 10 cm and sensitivity to 0.4x. Upgrades preserve existing custom settings.

## 0.9.1

- Manual R3/menu recenter preserves the player's base pitch and all menu camera offsets. It removes only the vertical rotation contributed by head tracking, instead of forcing the camera to the vehicle/character's default pitch.
- Added regression checks for retained camera settings, vertical framing and duplicate camera-rig input.

## 0.9.0

- Added static Camera Forward / Back adjustment, INI persistence and reset support.
- Added portable installation with a Vodka executable picker, existing-setting preservation and backups.
- Added automatic TrackIR client discovery, English release documentation and separate runtime/source packages.

## 0.8 - development build

- Compact English BIOS-style menu at half the original width and height.
- Controller menu navigation and L3+R3 menu shortcut.
- R3 centering aligned to vehicle/character forward, preserving camera offsets.

## Earlier development builds

- Direct angular tracking with simultaneous controller input.
- Automatic centering on vehicle entry; head tracking outside vehicles.
- Height, lateral position and pitch offsets; optional six-axis tracking and positional lean.
- TrackIR and OpenTrack UDP input; in-menu support link.
