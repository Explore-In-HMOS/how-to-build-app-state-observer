import { LessonScaffold } from '../components/LessonScaffold';
import { InfoCard, InfoRow } from '../components/InfoCard';
import { VersionInfo } from '../model/StateModels';
import appInfoService from '../services/AppInfoService';

@Component
export struct VersionLesson {
  @State versionName: string = '…';
  @State versionCode: number = 0;

  aboutToAppear(): void {
    this.load();
  }

  load(): void {
    appInfoService.getVersionInfo().then((info: VersionInfo) => {
      this.versionName = info.versionName;
      this.versionCode = info.versionCode;
    });
  }

  build() {
    LessonScaffold({
      title: 'App version',
      api: 'bundleManager · BundleInfo',
      intro: 'Read this app\'s versionName and versionCode.',
      hint: 'versionName is the label shown to users; versionCode increases each release and drives update checks.',
      demo: () => {
        this.demoBody()
      }
    })
  }

  @Builder
  demoBody(): void {
    InfoCard({
      title: 'Version',
      rows: [
        { label: 'versionName', value: this.versionName } as InfoRow,
        { label: 'versionCode', value: `${this.versionCode}` } as InfoRow
      ]
    })
  }
}
