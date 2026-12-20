# How To Check Location Service Status

HarmonyOS smart watch codelab that gates a feature on location availability. On every `onPageShow` the single page checks the system location switch with `geoLocationManager.isLocationEnabled()`; when it is off it shows a warning with "Open Settings", which starts the watch Settings app on its location page. When the switch is on it checks the runtime permissions separately (`checkAccessToken` for `LOCATION` and `APPROXIMATELY_LOCATION`), offers "Grant Permission" (`requestPermissionsFromUser`) if they are missing, and shows "Location Service Ready" once both are available. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, single page |
| SDK | HarmonyOS 6.1.1(24), target and compatible (`build-profile.json5`) |
| Kits | Location Kit (`geoLocationManager`), Ability Kit (`abilityAccessCtrl`, `bundleManager`, `startAbility`), Basic Services Kit |
| Permissions | `ohos.permission.LOCATION`, `ohos.permission.APPROXIMATELY_LOCATION` (both `inuse`, reason `$string:location_permission`) |
| Third-party packages | None |
| Tested on | Huawei Watch 5, DevEco Studio wearable simulator |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | State machine: checking, service disabled, permission required, ready; `WarningView` builder |
| `entry/src/main/ets/utils/LocationService.ets` | Default-exported singleton: service status, permission check and request, open location settings |

## How the checks work

- The service switch and the permission are independent: `isLocationEnabled()` needs no permission, and the permission check runs only after the switch is on.
- Settings are opened with an explicit Want: bundle `com.huawei.hmos.settings`, ability `com.huawei.hmos.settings.MainAbility`, `uri: 'location_settings'`. This targets Huawei system Settings and may differ on other devices or the simulator.
- Coming back from Settings fires `onPageShow`, which re-runs the check; keep the refresh there rather than in `aboutToAppear`.
- Both permissions must be granted for "ready"; denying the precise one leaves the page on the permission warning.

## Build and run

1. Open the repository root in DevEco Studio 6.1.1 or later (SDK 6.1.1(24)).
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature, or a manual profile with the watch UDID.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a watch or the wearable emulator; toggle location in the watch settings to see each state. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Keep `requestPermissions` in `module.json5` and `LOCATION_PERMISSIONS` in `LocationService.ets` in sync.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
