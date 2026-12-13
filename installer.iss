[Setup]
AppName=Trem~Gem
AppVersion=1.0
AppPublisher=SparkAudio
DefaultDirName={autopf}\TremGem
PrivilegesRequired=admin
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=installer_out
OutputBaseFilename=TremGem-Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
DisableProgramGroupPage=yes

[Types]
Name: "full"; Description: "VST3 plugin + Standalone"
Name: "custom"; Description: "Custom"; Flags: iscustom

[Components]
Name: "vst3"; Description: "VST3 plugin (C:\Program Files\Common Files\VST3)"; Types: full custom
Name: "standalone"; Description: "Standalone app (C:\Program Files\TremGem)"; Types: full custom

[Files]
Source: "out\TremGem.vst3\*"; DestDir: "{commoncf64}\VST3\TremGem.vst3"; Components: vst3; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "out\TremGem.exe"; DestDir: "{app}"; Components: standalone; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\Trem~Gem"; Filename: "{app}\TremGem.exe"; Components: standalone
