export default class AppNavigator {
  private static readonly PATH_STACK_KEY: string = 'appNavPathStack';

  static setPathStack(pathStack: NavPathStack): void {
    AppStorage.setOrCreate<NavPathStack>(AppNavigator.PATH_STACK_KEY, pathStack);
  }

  static push(routeName: string): void {
    const pathStack = AppStorage.get<NavPathStack>(AppNavigator.PATH_STACK_KEY);
    if (!pathStack) {
      return;
    }
    pathStack.pushPath({ name: routeName });
  }
}
