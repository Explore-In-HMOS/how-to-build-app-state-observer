import { LessonScaffold } from '../components/LessonScaffold';
import { InfoCard, InfoRow } from '../components/InfoCard';
import LessonStyle from '../common/constants/LessonStyle';
import lifecycleService, { FG_COUNT_KEY, BG_COUNT_KEY, LAST_EVENT_KEY } from '../services/LifecycleService';

@Component
export struct LifecycleLesson {
  @StorageProp(FG_COUNT_KEY) fgCount: number = 0;
  @StorageProp(BG_COUNT_KEY) bgCount: number = 0;
  @StorageProp(LAST_EVENT_KEY) lastEvent: string = 'No event yet';

  build() {
    LessonScaffold({
      title: 'Own-app lifecycle',
      api: 'ApplicationStateChangeCallback',
      intro: 'React to this app going foreground / background.',
      hint: 'Press the watch home button, then reopen the app to see foreground / background increment.',
      demo: () => {
        this.counters()
      }
    })
  }

  @Builder
  counters(): void {
    InfoCard({
      title: 'Live transitions',
      rows: [
        { label: 'Foreground', value: `${this.fgCount}` } as InfoRow,
        { label: 'Background', value: `${this.bgCount}` } as InfoRow,
        { label: 'Last event', value: this.lastEvent } as InfoRow
      ]
    })

    Button('Reset counters')
      .fontSize(12)
      .fontColor(LessonStyle.TEXT)
      .backgroundColor(LessonStyle.SURFACE)
      .borderRadius(18)
      .width('60%')
      .height(36)
      .margin({ top: 4 })
      .onClick(() => lifecycleService.reset())
  }
}
