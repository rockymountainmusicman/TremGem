# Trem~Gem
Stereo tremolo, VST3 + Standalone (Windows). Two overlapping LFOs, each with its own speed (free Hz or DAW tempo),
shape (sine / triangle / square / saw / drawable), depth, phase and pan. Dry/wet, auto gain, cross-mod, smoothing, output.

**Hidden Wheel** (Off to 50 %) moves the finished sound by amounts too small to notice as an effect: its distance, treble, level and a
trace of room wander slowly and never repeat, as in SpaceWheel. Most of it is the same in both ears, so it survives in mono.
LFOs that are not synced drift a little in speed too. It is off unless you turn it up, and settings saved before it existed open with it off.

Licence note: JUCE is AGPLv3/commercial - see juce.com/juce-8-licence.

## Presets and window
A preset menu (top right of the window) loads factory settings; presets never change the output level. The window is resizable. Mono, stereo and mono-in/stereo-out are supported.

## Installing (Windows, Mac and Linux)

Every push builds all three on GitHub. Open the run under **Actions** and download from its artifacts:

- **TremGem-Windows** (from *Build*): run `TremGem-Setup.exe`. The VST3 goes to `C:\Program Files\Common Files\VST3\Umberfield Audio`, the app to
  `C:\Program Files\Umberfield Audio`, with a Desktop shortcut if you want one.
  A copy from before the Umberfield Audio folder is removed. The bare VST3 is in the download too.
- **TremGem-Mac** (from *Build Mac*): open `TremGem-Mac.pkg`, for Intel and Apple Silicon, macOS 11 or later. It installs the VST3, the Audio
  Unit (Logic, GarageBand), and the app in *Applications / Umberfield Audio* with a Desktop shortcut if you want one. It is not signed with an Apple developer account, so the first time macOS
  blocks it: open *System Settings > Privacy & Security* and click *Open Anyway*.
- **TremGem-Linux** (from *Build*): unpack `TremGem-Linux.tar.gz` and run `./install.sh`. The VST3 goes to `~/.vst3/Umberfield Audio`, the app to
  the applications menu, with a Desktop shortcut if you want one.
  `./install.sh --uninstall` removes it. Built on Ubuntu 24.04 (needs glibc 2.39 or later).
