import { Home } from './Home';
import { LifecycleLesson } from './LifecycleLesson';
import { ObserverLesson } from './ObserverLesson';
import { VersionLesson } from './VersionLesson';
import { ProcessLesson } from './ProcessLesson';

@Builder
export function HomeRouteBuilder() {
  NavDestination() {
    Home();
  }
  .hideTitleBar(true)
}

@Builder
export function LifecycleRouteBuilder() {
  NavDestination() {
    LifecycleLesson();
  }
  .hideTitleBar(true)
}

@Builder
export function ObserverRouteBuilder() {
  NavDestination() {
    ObserverLesson();
  }
  .hideTitleBar(true)
}

@Builder
export function VersionRouteBuilder() {
  NavDestination() {
    VersionLesson();
  }
  .hideTitleBar(true)
}

@Builder
export function ProcessRouteBuilder() {
  NavDestination() {
    ProcessLesson();
  }
  .hideTitleBar(true)
}
