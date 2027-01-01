# Contributing

Bug reports are most useful with the make and model of each headphone, since Bluetooth devices differ.

## Good places to start

No code needed:

- [Tell us how your headphones or speakers work](https://github.com/23f3003492/splitcast/issues/new?template=device.yml).
  Wired, USB, HDMI and Windows 10 reports help most, because we have tested the fewest of those.
- [Improve a translation, or add your language](docs/translating.md).

## Build

You need [Blood](https://github.com/anomalyco/blood) **0.0.28** exactly (it is pre-alpha and changes
often), LLVM/Clang 16 or later, and Visual Studio Build Tools with the C++ workload.

```powershell
.\build.ps1 -Test
```

## Before a pull request

- `.\build.ps1 -Test` passes. It fails if the app outgrows its size limit, so weigh what you add.
- After adding or removing a Windows call, run `python tools\symbols.py` to update the manifests.
- If you touched `src/audio`, run the real-device check. It mutes each device, plays noise to it
  and prints the delay it records:

  ```powershell
  blood build measure.main -o build/measure.exe; .\build\measure.exe 12
  ```

## Design rules

- **Hierarchy:** what is happening, then who hears it, then one button that says what it will do.
- **Words:** plain ones. "This PC", not "default render endpoint".
- **Grid:** positions and sizes are multiples of 8, or of 4 inside a control.
- **Type:** four sizes: 28, 16, 14 and 12.
- **Colour:** the accent means sound is live. Everything else is neutral.

## Release

Update `version` in `package.blood` and `VERSION` in `src/ui/view.blood`, add a section to `CHANGELOG.md`, then push a tag such as `v0.1.0`.

Once it is published, `.\tools\winget.ps1 0.1.0` writes and checks the files for a pull request to
[winget-pkgs](https://github.com/microsoft/winget-pkgs).

For the Microsoft Store, `.\tools\store.ps1` packs the built app. It needs the name and publisher shown in Partner
Center under Product identity.
