# How To Build App State Observer

Smart wearable (HarmonyOS watch) codelab on observing application and process state with Stage model APIs. A Home lesson index opens four lessons: Lifecycle (an app-wide `ApplicationStateChangeCallback` registered in `EntryAbility` with `applicationContext.on('applicationStateChange')`, live foreground/background counters and a reset), Observer (Register/Unregister an `appManager.on('applicationState')` observer, which a third-party app is refused, to show the system-permission boundary), Version (`bundleManager.getBundleInfoForSelf` for `versionName`/`versionCode`) and Processes (`appManager.getRunningProcessInformation()`). Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, `Navigation` with `NavDestination` builders |
| SDK | HarmonyOS 6.0.1(21), target and compatible (`build-profile.json5`) |
| Kits | Ability Kit (`appManager`, `bundleManager`, `ApplicationStateChangeCallback`), Basic Services Kit, Performance Analysis Kit |
| Permissions | `ohos.permission.RUNNING_STATE_OBSERVER` (system-only; declared so the Observer lesson can show the refusal) |
| Tested on | Huawei Watch 5, wearable simulator |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | `Navigation` host; stores the `NavPathStack` through `AppNavigator` |
| `entry/src/main/ets/pages/RouteBuilders.ets` | `NavDestination` builders for the route names in `common/constants/PageRoutes.ets` |
| `entry/src/main/ets/pages/Home.ets` | Lesson index |
| `entry/src/main/ets/pages/LifecycleLesson.ets`, `ObserverLesson.ets`, `VersionLesson.ets`, `ProcessLesson.ets` | The four lessons |
| `entry/src/main/ets/services/LifecycleService.ets` | Registers/unregisters the application state callback, keeps counters |
| `entry/src/main/ets/services/AppStateObserverService.ets` | `appManager.on/off('applicationState')`; maps error 201 to "permission denied"; status in `AppStorage` |
| `entry/src/main/ets/services/AppInfoService.ets` | Bundle info and running process queries |
| `entry/src/main/ets/common/util/AppContextHolder.ets` | Holds the `ApplicationContext` set in `EntryAbility` |
| `entry/src/main/ets/components/` | `LessonScaffold`, `InfoCard` |

## Before it runs

- `RUNNING_STATE_OBSERVER` is a system permission. With a normal signing profile the Observer lesson is expected to fail with code 201; if installation itself is refused because of the permission, remove it from `module.json5` (the lesson still reports the failure).
- A new lesson needs a constant in `PageRoutes.ets`, a builder in `RouteBuilders.ets` and an entry in the `Home.ets` list.

## Build and run

1. Open the repository root in DevEco Studio 6.0.1 or later; the first sync runs `ohpm install`.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a watch or the wearable emulator; send the app to the background and back to move the Lifecycle counters. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Every `on(...)` registration has a matching `off(...)`; keep the ids in the services.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
