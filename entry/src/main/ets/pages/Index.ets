import PageRoutes from '../common/constants/PageRoutes';
import AppNavigator from '../common/util/AppNavigator';
import {
  HomeRouteBuilder,
  LifecycleRouteBuilder,
  ObserverRouteBuilder,
  ProcessRouteBuilder,
  VersionRouteBuilder
} from './RouteBuilders';

@Entry
@Component
struct Index {
  private pathStack: NavPathStack = new NavPathStack();

  aboutToAppear() {
    AppNavigator.setPathStack(this.pathStack);
  }

  build() {
    Navigation(this.pathStack) {
    }
    .mode(NavigationMode.Stack)
    .hideNavBar(true)
    .navDestination(this.pageMap)
    .onAppear(() => this.seedInitialRoute())
    .width('100%')
    .height('100%')
  }

  @Builder
  private pageMap(name: string) {
    if (name === PageRoutes.HOME) {
      HomeRouteBuilder();
    } else if (name === PageRoutes.LIFECYCLE) {
      LifecycleRouteBuilder();
    } else if (name === PageRoutes.OBSERVER) {
      ObserverRouteBuilder();
    } else if (name === PageRoutes.VERSION) {
      VersionRouteBuilder();
    } else if (name === PageRoutes.PROCESS) {
      ProcessRouteBuilder();
    }
  }

  private seedInitialRoute(): void {
    if (this.pathStack.size() === 0) {
      this.pathStack.pushPath({ name: PageRoutes.HOME });
    }
  }
}
