import { LessonScaffold } from '../components/LessonScaffold';
import { InfoCard, InfoRow } from '../components/InfoCard';
import LessonStyle from '../common/constants/LessonStyle';
import appStateObserverService, { OBSERVER_STATUS_KEY } from '../services/AppStateObserverService';

@Component
export struct ObserverLesson {
  @StorageProp(OBSERVER_STATUS_KEY) status: string = 'Not registered';

  build() {
    LessonScaffold({
      title: 'System app-state observer',
      api: 'ApplicationStateObserver · AppStateData · ProcessData',
      intro: 'Register the system-wide observer for all apps.',
      hint: 'RUNNING_STATE_OBSERVER is a system permission a third-party app cannot get, so registration is expected to fail — that is the lesson.',
      demo: () => {
        this.demoBody()
      }
    })
  }

  @Builder
  demoBody(): void {
    InfoCard({
      title: 'Status',
      rows: [
        { label: 'Result', value: this.status } as InfoRow
      ]
    })

    InfoCard({
      title: 'Delivered on success',
      rows: [
        { label: 'AppStateData', value: 'bundleName · uid · state' } as InfoRow,
        { label: 'ProcessData', value: 'pid · bundleName · state' } as InfoRow
      ]
    })

    Row() {
      Button('Register')
        .fontSize(12)
        .fontColor(LessonStyle.BG)
        .backgroundColor(LessonStyle.ACCENT)
        .borderRadius(18)
        .layoutWeight(1)
        .height(36)
        .onClick(() => appStateObserverService.register())
      Button('Unregister')
        .fontSize(12)
        .fontColor(LessonStyle.TEXT)
        .backgroundColor(LessonStyle.SURFACE)
        .borderRadius(18)
        .layoutWeight(1)
        .height(36)
        .margin({ left: 8 })
        .onClick(() => appStateObserverService.unregister())
    }
    .width('80%')
    .margin({ top: 4 })
  }
}
