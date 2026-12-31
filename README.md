> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/how-to-check-location-service-status/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# How To Check Location Service Status

This HarmonyOS Wearable sample shows how to check location service status on Wearable with ArkTS and ArkUI.

# Preview

<div>
    <img src="./screenshots/img1.png" width="24%" />
    <img src="./screenshots/img2.png" width="24%" />
    <img src="./screenshots/img3.png" width="24%" />
    <img src="./screenshots/img4.png" width="24%" />
</div>

# Use Cases

- Detect whether the watch location service switch is turned on.
- Block the app flow and warn the user when location service is disabled.
- Send the user to the watch location settings page to enable the service.
- Check the runtime location permission separately from the service status.

# Technology

## Stack

- ArkTS
- ArkUI

## Required Permissions

- `ohos.permission.LOCATION`: Used to check the location service status on your watch
- `ohos.permission.APPROXIMATELY_LOCATION`: Used to check the location service status on your watch

# Directory Structure

```text
entry/src/main/
├── ets/
│   ├── entryability/
│   │   └── EntryAbility.ets
│   ├── entrybackupability/
│   │   └── EntryBackupAbility.ets
│   ├── pages/
│   │   └── Index.ets
│   └── utils/
│       └── LocationService.ets
└── module.json5
```

# Constraints and Restrictions

## Supported Device

* Huawei Watch 5
* DevEco Studio wearable simulator

# License

**How To Check Location Service Status** is distributed under the terms of the MIT License.
See the [LICENSE](./LICENSE) for more information.
