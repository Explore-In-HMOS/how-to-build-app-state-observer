import { common } from '@kit.AbilityKit';

export default class AppContextHolder {
  private static appContext: common.ApplicationContext | undefined = undefined;

  static set(context: common.ApplicationContext): void {
    AppContextHolder.appContext = context;
  }

  static get(): common.ApplicationContext | undefined {
    return AppContextHolder.appContext;
  }
}
