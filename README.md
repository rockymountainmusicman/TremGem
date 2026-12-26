# Trem~Gem
Stereo tremolo, VST3 + Standalone (Windows). Two overlapping LFOs, each with its own speed (free Hz or DAW tempo),
shape (sine / triangle / square / saw / drawable), depth, phase and pan. Dry/wet, auto gain, cross-mod, smoothing, output.

**Full Pedal** plays the tremolo as a whole hand-built pedal: a MOSFET booster with a fixed 5k resistor, the tremolo as a passive light
sensor circuit that dims quickly and recovers slowly (Smooth sets how slowly), a volume knob (Output) and a Fetzer Valve JFET stage. It is
clean at normal volume and warmer as Output goes up. Settings saved before it existed open with it off.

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
