import { LessonScaffold } from '../components/LessonScaffold';
import { InfoCard, InfoRow } from '../components/InfoCard';
import LessonStyle from '../common/constants/LessonStyle';
import { ProcessRow } from '../model/StateModels';
import appInfoService from '../services/AppInfoService';

@Component
export struct ProcessLesson {
  @State rows: ProcessRow[] = [];
  @State loaded: boolean = false;

  aboutToAppear(): void {
    this.load();
  }

  load(): void {
    appInfoService.getProcesses().then((list: ProcessRow[]) => {
      this.rows = list;
      this.loaded = true;
    });
  }

  build() {
    LessonScaffold({
      title: 'Running processes',
      api: 'getRunningProcessInformation · ProcessInformation',
      intro: 'List this app\'s own running processes.',
      hint: 'A sandboxed app only sees its own process here, not other apps\' processes.',
      demo: () => {
        this.demoBody()
      }
    })
  }

  @Builder
  demoBody(): void {
    if (this.loaded && this.rows.length === 0) {
      Text('No processes returned.')
        .fontSize(11)
        .fontColor(LessonStyle.SUBTLE)
        .margin({ top: 8, bottom: 8 })
    } else {
      ForEach(this.rows, (row: ProcessRow) => {
        InfoCard({
          title: row.processName,
          rows: [
            { label: 'pid', value: `${row.pid}` } as InfoRow,
            { label: 'uid', value: `${row.uid}` } as InfoRow,
            { label: 'bundles', value: row.bundleNames } as InfoRow
          ]
        })
      }, (row: ProcessRow) => `${row.pid}`)
    }
  }
}
