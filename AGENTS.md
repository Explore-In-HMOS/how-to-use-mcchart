# How To Use McCharts

HarmonyOS smart watch codelab for the third-party `@mcui/mccharts` chart library. A single page draws a smoothed white `McLineChart` with a gradient area fill over five points on a dark background; title, legend, tooltip, axis lines, ticks and split lines are hidden for the small screen. Data is set in `aboutToAppear` through `Options.setVal`. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, single page |
| SDK | HarmonyOS 6.1.1(24), target and compatible (`build-profile.json5`) |
| Kits | ArkUI only |
| OHPM packages | `@mcui/mccharts` `^2.8.9`, declared in the root `oh-package.json5` (not in `entry/`) |
| Permissions | None |
| Bundle name | `com.hmosdemos.wearable.how_to_use_mcchart` |
| Tested on | Huawei Watch 5 |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | `@State` `Options` with the chart style, `setData()` with the series and x-axis labels |
| `oh-package.json5` | The `@mcui/mccharts` dependency |

## Working with the chart

- Change data through `this.graphOptions.setVal({...})`; replacing the `Options` object is not needed.
- Other chart types come from the same package (import them next to `McLineChart`); keep the hidden axis and legend settings for the round screen.

## Build and run

1. Open the repository root in DevEco Studio 6.1.1 or later; the first sync runs `ohpm install`, which downloads `@mcui/mccharts` from the OHPM registry.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature, or a manual profile with the watch UDID.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a watch with API 24 or the emulator. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`) or `oh_modules/`.
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
