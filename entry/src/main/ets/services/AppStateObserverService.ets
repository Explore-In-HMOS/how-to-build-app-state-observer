import { appManager } from '@kit.AbilityKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { ObserverSnapshot, ProcessSnapshot } from '../model/StateModels';

export const OBSERVER_STATUS_KEY: string = 'observer_status';
export const OBSERVER_APP_KEY: string = 'observer_app_snapshot';
export const OBSERVER_PROCESS_KEY: string = 'observer_process_snapshot';

class AppStateObserverServiceImpl {
  private observerId: number = -1;

  private observer: appManager.ApplicationStateObserver = {
    onForegroundApplicationChanged: (appStateData) => {
      AppStorage.setOrCreate(OBSERVER_APP_KEY, {
        bundleName: appStateData.bundleName,
        uid: appStateData.uid,
        state: appStateData.state
      } as ObserverSnapshot);
    },
    onAbilityStateChanged: (_abilityStateData) => {
    },
    onProcessCreated: (processData) => {
      AppStorage.setOrCreate(OBSERVER_PROCESS_KEY, {
        pid: processData.pid,
        bundleName: processData.bundleName,
        state: processData.state
      } as ProcessSnapshot);
    },
    onProcessDied: (processData) => {
      AppStorage.setOrCreate(OBSERVER_PROCESS_KEY, {
        pid: processData.pid,
        bundleName: processData.bundleName,
        state: processData.state
      } as ProcessSnapshot);
    },
    onProcessStateChanged: (processData) => {
      AppStorage.setOrCreate(OBSERVER_PROCESS_KEY, {
        pid: processData.pid,
        bundleName: processData.bundleName,
        state: processData.state
      } as ProcessSnapshot);
    },
    onAppStarted: (appStateData) => {
      AppStorage.setOrCreate(OBSERVER_APP_KEY, {
        bundleName: appStateData.bundleName,
        uid: appStateData.uid,
        state: appStateData.state
      } as ObserverSnapshot);
    },
    onAppStopped: (appStateData) => {
      AppStorage.setOrCreate(OBSERVER_APP_KEY, {
        bundleName: appStateData.bundleName,
        uid: appStateData.uid,
        state: appStateData.state
      } as ObserverSnapshot);
    }
  };

  register(): void {
    if (this.observerId >= 0) {
      AppStorage.setOrCreate(OBSERVER_STATUS_KEY, 'Already registered');
      return;
    }
    try {
      this.observerId = appManager.on('applicationState', this.observer);
      AppStorage.setOrCreate(OBSERVER_STATUS_KEY, `Registered (id ${this.observerId})`);
    } catch (err) {
      const e = err as BusinessError;
      if (e.code === 201) {
        AppStorage.setOrCreate(OBSERVER_STATUS_KEY,
          'Registration failed: permission denied (RUNNING_STATE_OBSERVER is system-only)');
      } else {
        AppStorage.setOrCreate(OBSERVER_STATUS_KEY, `Registration failed: code ${e.code}`);
      }
    }
  }

  unregister(): void {
    if (this.observerId < 0) {
      AppStorage.setOrCreate(OBSERVER_STATUS_KEY, 'Not registered');
      return;
    }
    appManager.off('applicationState', this.observerId)
      .then(() => {
        AppStorage.setOrCreate(OBSERVER_STATUS_KEY, 'Unregistered');
      })
      .catch((err: BusinessError) => {
        AppStorage.setOrCreate(OBSERVER_STATUS_KEY, `Unregister failed: code ${err.code}`);
      });
    this.observerId = -1;
  }
}

const appStateObserverService: AppStateObserverServiceImpl = new AppStateObserverServiceImpl();
export default appStateObserverService;
