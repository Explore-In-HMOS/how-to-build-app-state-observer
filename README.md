> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/how-to-build-app-state-observer/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# How To Build App State Observer

How To Build App State Observer is a HarmonyOS wearable app that demonstrates the modern stage-model APIs for observing application and process state, including `ApplicationStateChangeCallback` via `applicationContext.on('applicationStateChange', cb)`, the system `appManager.on('applicationState', observer)` observer, `bundleManager.getBundleInfoForSelf`, and `appManager.getRunningProcessInformation()`.

The app is a developer/debug widget built as a lesson-index Home plus four focused lessons. It registers an app-wide foreground/background lifecycle callback in `EntryAbility` with live counters, attempts to register a system app-state observer (which a third-party app cannot be granted, illustrating the permission boundary), reads its own version name and code, and lists the running process information visible to a sandboxed app.

# Preview

<div>
  <img src="screenshots/observer1.png" alt="App State Observer preview 1" width="24%" />
  <img src="screenshots/observer2.png" alt="App State Observer preview 2" width="24%" />
  <img src="screenshots/observer3.png" alt="App State Observer preview 3" width="24%" />
  <img src="screenshots/observer4.png" alt="App State Observer preview 4" width="24%" />
</div>

# Use Cases

- **Own-app lifecycle**: Register an app-wide `ApplicationStateChangeCallback` to track live foreground and background transition counters.
- **System app-state observer**: Attempt to register an `ApplicationStateObserver` through `appManager` to see `AppStateData` and `ProcessData`, demonstrating the system-permission boundary for third-party apps.
- **App version**: Read the app's own `versionName` and `versionCode` from `bundleManager.getBundleInfoForSelf`.
- **Running processes**: Query `appManager.getRunningProcessInformation()` to inspect the `ProcessInformation` a sandboxed app can observe about itself.

# Technology

## Stack

- **Languages**: ArkTS / ArkUI
- **Frameworks**: HarmonyOS SDK 6.0.1(21)
- **Tools**: DevEco Studio 6.x+
- **Libraries**:
  - `@kit.AbilityKit`
  - `@kit.ArkUI`

## Required Permissions

| Permission | Reason |
|---|---|
| `ohos.permission.RUNNING_STATE_OBSERVER` | System-level permission used by the app-state observer lesson; a third-party app cannot obtain it, so registration is expected to fail, which is the point the lesson teaches. |

# Directory Structure

```
entry/src/main/ets/
|---common
|   |---constants
|   |   |---LessonStyle.ets
|   |   |---PageRoutes.ets
|   |---util
|   |   |---AppContextHolder.ets
|   |   |---AppNavigator.ets
|---components
|   |---InfoCard.ets
|   |---LessonScaffold.ets
|---entryability
|   |---EntryAbility.ets
|---model
|   |---StateModels.ets
|---pages
|   |---Index.ets
|   |---Home.ets
|   |---LifecycleLesson.ets
|   |---ObserverLesson.ets
|   |---VersionLesson.ets
|   |---ProcessLesson.ets
|   |---RouteBuilders.ets
|---services
|   |---AppInfoService.ets
|   |---AppStateObserverService.ets
|   |---LifecycleService.ets
```

# Constraints and Restrictions

## Supported Devices

- Huawei Watch 5
- DevEco Studio wearable simulator

# License

**How To Build App State Observer** is distributed under the terms of the MIT License.
See the [LICENSE](/LICENSE) for more information.
