import { ApplicationStateChangeCallback } from '@kit.AbilityKit';
import { BusinessError } from '@kit.BasicServicesKit';
import AppContextHolder from '../common/util/AppContextHolder';

export const FG_COUNT_KEY: string = 'lifecycle_fg_count';
export const BG_COUNT_KEY: string = 'lifecycle_bg_count';
export const LAST_EVENT_KEY: string = 'lifecycle_last_event';

function nowStamp(): string {
  const d = new Date();
  const pad = (n: number): string => n < 10 ? `0${n}` : `${n}`;
  return `${pad(d.getHours())}:${pad(d.getMinutes())}:${pad(d.getSeconds())}`;
}

class LifecycleServiceImpl {
  private registered: boolean = false;

  private callback: ApplicationStateChangeCallback = {
    onApplicationForeground: () => {
      const next = (AppStorage.get<number>(FG_COUNT_KEY) ?? 0) + 1;
      AppStorage.setOrCreate(FG_COUNT_KEY, next);
      AppStorage.setOrCreate(LAST_EVENT_KEY, `Foreground @ ${nowStamp()}`);
    },
    onApplicationBackground: () => {
      const next = (AppStorage.get<number>(BG_COUNT_KEY) ?? 0) + 1;
      AppStorage.setOrCreate(BG_COUNT_KEY, next);
      AppStorage.setOrCreate(LAST_EVENT_KEY, `Background @ ${nowStamp()}`);
    }
  };

  register(): void {
    if (this.registered) {
      return;
    }
    const ctx = AppContextHolder.get();
    if (ctx === undefined) {
      AppStorage.setOrCreate(LAST_EVENT_KEY, 'No application context');
      return;
    }
    try {
      ctx.on('applicationStateChange', this.callback);
      this.registered = true;
    } catch (err) {
      const e = err as BusinessError;
      AppStorage.setOrCreate(LAST_EVENT_KEY, `Register failed: ${e.code}`);
    }
  }

  unregister(): void {
    if (!this.registered) {
      return;
    }
    const ctx = AppContextHolder.get();
    if (ctx === undefined) {
      this.registered = false;
      return;
    }
    try {
      ctx.off('applicationStateChange', this.callback);
    } catch (err) {
      const e = err as BusinessError;
      AppStorage.setOrCreate(LAST_EVENT_KEY, `Unregister failed: ${e.code}`);
    }
    this.registered = false;
  }

  reset(): void {
    AppStorage.setOrCreate(FG_COUNT_KEY, 0);
    AppStorage.setOrCreate(BG_COUNT_KEY, 0);
    AppStorage.setOrCreate(LAST_EVENT_KEY, 'No event yet');
  }
}

const lifecycleService: LifecycleServiceImpl = new LifecycleServiceImpl();
export default lifecycleService;
