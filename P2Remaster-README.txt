Prototype 2 Remaster 1.0.1
================================

See the release page for tested hardware and known limitations.

A mod for the Steam PC version of Prototype 2. It improves image quality, distant
detail, mouse input and high-frame-rate behaviour while keeping the original look.
You need your own copy of the game. Not affiliated with Activision or Radical
Entertainment. The upscaled textures are derived from the game's art.


What is included
----------------

- The game's roughly 66-update limit removed after boot, keeping its native physics
  sub-step count.
- A resolution menu using the monitor's available modes (up to 26); 1920x1080 is
  the default before you choose a size.
- Full screen and borderless, with DISPLAY MODE in both video menus and Alt+Enter.
- Mouse movement kept between simulation updates, so turning feels the same at any
  frame rate. The game's own DirectInput mouse, sensitivity menu and cameras remain.
- Linear mouse response bypasses the native speed-dependent curve, retaining the
  sensitivity slider and invert options. Slow movement is more responsive.
- High-update-rate sprint drift and button-mashing/weapon tear-off rewards corrected.
- Particle emission and sound-mix smoothing corrected for high update rates.
- Fractional audio time retained for collision-sound timers and obstruction updates,
  including during strong slow motion.
- 4,753 environment, sky, character, vehicle and prop texture replacements.
  Some textures remain original; this is not a replacement of every game asset.
- SMAA and temporal anti-aliasing with motion vectors, replacing FXAA.
- Improved sun shadows and ambient occlusion, full-resolution wet-road reflections.
- More distant detail, props, people and traffic, with reduced spawning in view.
- Corrected prop-limit resets; extended decals, improved skies, material detail
  and nighttime lamps; motion blur off by default.
- PrototypeFix's shadow-map, video-memory and DirectInput fixes built into winmm.dll.
- DXVK 3.1.1 for Direct3D 9 through Vulkan, included and optional.

Desktop gameplay tests have passed on Windows 11 with NVIDIA graphics, including
the Red Zone and helicopter flight; the final audio-time fix passed Pablo's audio
test. In 1.0.1 Pablo confirmed the slow-mouse sprint resistance fixed on desktop.
Exact duration/FPS were unspecified; other cameras/hardware/long sessions remain
unverified for this change. This does not establish a complete playthrough. Coverage is recorded per
build in its release notes or private playtest checklist. AMD/Intel
hardware and Windows 10 have not been verified. Performance depends on hardware,
resolution and scene; no fixed frame rate is promised.


Install
-------

Requirements: the Steam PC game with the September 2025 update, Windows 10 or 11,
about 4.5 GB for installed files, plus space for the downloaded ZIP and extraction.
DXVK also needs compatible Vulkan hardware and drivers (see DXVK below).

1. Close the game. In Steam, right-click Prototype 2 > Manage > Browse local files.
   This opens the folder containing prototype2.exe. Keep your saves.
2. If you used PrototypeFix or an ASI loader, remove prototype_fix.asi,
   prototype_fix.ini and the loader's binkw32.dll. In Steam, use Properties >
   Installed Files > Verify integrity of game files to restore the original Bink
   DLL. Remove any older p2remaster.asi too. No ASI loader is needed for this mod.
3. Extract the complete ZIP into that folder, so winmm.dll sits beside
   prototype2.exe and textures are in p2remaster\textures. Allow replacement of
   older remaster files. If another mod supplies winmm.dll or d3d9.dll, resolve
   that conflict before replacing it.
4. Start the game, pick your resolution in Options > Video and keep the game's
   anti-aliasing option ON; otherwise the remaster's anti-aliasing will not run.

No saves, executable, engine DLL or original Bink DLL are supplied in this ZIP.
The plugin rejects unsupported engine builds and reports that in p2remaster.log.


Settings
--------

Every setting is explained in p2remaster.ini. Restart after changing that file.
There are no remaster F-key shortcuts.

- [Remaster] Enabled = 0 disables the plugin's settings, input changes, timing
  changes and texture replacements. Restore 1 and restart to enable them again.
  DXVK remains active independently, so this is a plugin comparison.
- ShadowMapSize = 4096 is the shared default. 8192 uses about 1 GB for the shadow
  atlas and is intended as an optional choice for cards with 10 GB or more VRAM.
- Cost comments identify expensive settings. Lowering detail can help performance;
  lowering object-pool capacities can cause missing parts, crashes or freezes.
- DISPLAY MODE and Alt+Enter switch full screen/borderless. The video menu saves
  your choice to the ini.
- Adjust mouse speed in Options > Controls > Mouse Sensitivity; no ini edit is
  needed. Mouse DPI affects physical turn distance. Version 1.0.1 makes slow
  movement more responsive at the same setting; lower sensitivity if needed.
- [Timing] FixMouseAcceleration = 0 restores the original speed-dependent mouse
  curve after a restart. The native polling fix remains active.
- XInput pads retain the native input path. DirectInput-only pads need
  KeyboardMouseOnly = 0. Controller compatibility still needs testing.
- Profile = 0 is normal play. Leave it off unless investigating performance.
- Diagnostics = 0 keeps p2remaster.log short: start-up lines and real problems
  only. Set it to 1 when reporting stutters or performance; the log then records
  frame times, memory and physics every five seconds.

The game normally pauses when unfocused. Its NoSleepOnLostFocus launch option
(Steam > Properties > General > Launch Options) keeps it running in the background.


DXVK
----

d3d9.dll is unmodified DXVK 3.1.1; dxvk.conf requests 16x anisotropic
filtering. DXVK 3.x expects Vulkan 1.4 and additional required features, so keep
graphics drivers up to date. See the official requirements:
https://github.com/doitsujin/dxvk/wiki/Driver-support

If the game fails to start or has graphics errors, close it and remove d3d9.dll
and dxvk.conf to try native Direct3D 9. The plugin also works without DXVK; report
which renderer you used. Another mod's d3d9.dll, such as ReShade, conflicts with
this copy.


Problems and reports
--------------------

Include the package version, Windows/CPU/GPU, resolution, other mods, DXVK status,
mission/location, clock time and what happened. A screenshot or video helps with
visual problems. Private builds include a separate P2Remaster-PLAYTEST.txt checklist.

Copy p2remaster.log before restarting: it is replaced at every launch. Preserve
p2remaster-profile.tsv too if you enabled profiling. Do not treat a loading screen
or the game pausing in the background as a gameplay hitch without noting context.

The game is 32-bit. Short tests do not prove long-session memory or pool stability;
adding other mods that increase memory or object counts may exhaust its limits.
If a resolution saved with PrototypeFix appears wrong, select it in the menu again.


Uninstall
---------

Close the game. Remove the files supplied by this package:
winmm.dll, p2remaster.ini, p2remaster\textures, d3d9.dll, dxvk.conf,
P2Remaster-README.txt, P2Remaster-LICENSE.txt and P2Remaster-PLAYTEST.txt (if present).
Remove the empty p2remaster folder afterwards. Generated logs/profile files may also
be removed: p2remaster.log, prototype2_d3d9.log, p2remaster-profile.tsv.

Steam's file verification does not remove winmm.dll. Deleting it disables the
plugin; remove DXVK separately if you want native Direct3D 9 too.


Credits and licences
--------------------

Our code and settings: MIT, in P2Remaster-LICENSE.txt. Third-party notices are there:
- DXVK by Philip Rebohle and contributors (zlib/libpng).
- SMAA by Jorge Jimenez, Jose I. Echevarria, Belen Masia, Fernando Navarro and
  Diego Gutierrez (MIT).
- Sharpening follows AMD FidelityFX CAS (MIT).
- Textures upscaled with Kim2091's 4x-PBRify_UpscalerV4 model (CC0-1.0).
- emoose's PrototypeFix informed the resolution and shadow-map fixes.
- Pablo directed and playtested the project, developed with OpenAI Codex and
  Anthropic Claude coding agents, including generated code and documentation.

The game, its art and derived textures belong to Activision and are excluded from
our MIT licence. Third-party components retain their own licences.
