import LessonStyle from '../common/constants/LessonStyle';
import PageRoutes from '../common/constants/PageRoutes';
import AppNavigator from '../common/util/AppNavigator';

interface Lesson {
  title: string;
  api: string;
  route: string;
}

@Component
export struct Home {
  private lessons: Lesson[] = [
    { title: 'Own-app lifecycle', api: 'ApplicationStateChangeCallback', route: PageRoutes.LIFECYCLE },
    { title: 'System observer', api: 'ApplicationStateObserver', route: PageRoutes.OBSERVER },
    { title: 'App version', api: 'getBundleInfoForSelf', route: PageRoutes.VERSION },
    { title: 'Running processes', api: 'getRunningProcessInformation', route: PageRoutes.PROCESS }
  ];

  build() {
    Scroll() {
      Column() {
        Text('App State Observer')
          .fontSize(16)
          .fontColor(LessonStyle.TEXT)
          .fontWeight(FontWeight.Bold)
          .margin({ top: LessonStyle.TOP_GAP, bottom: 14 })

        ForEach(this.lessons, (lesson: Lesson) => {
          this.lessonRow(lesson)
        }, (lesson: Lesson) => lesson.route)

        Blank().height(24)
      }
      .width('100%')
      .alignItems(HorizontalAlign.Center)
    }
    .width('100%')
    .height('100%')
    .scrollBar(BarState.Off)
    .backgroundColor(LessonStyle.BG)
  }

  @Builder
  private lessonRow(lesson: Lesson): void {
    Column() {
      Text(lesson.title)
        .fontSize(13)
        .fontColor(LessonStyle.TEXT)
        .fontWeight(FontWeight.Medium)
      Text(lesson.api)
        .fontSize(10)
        .fontColor(LessonStyle.ACCENT)
        .margin({ top: 2 })
    }
    .width('86%')
    .alignItems(HorizontalAlign.Start)
    .padding({
      top: 12,
      bottom: 12,
      left: 16,
      right: 16
    })
    .borderRadius(16)
    .backgroundColor(LessonStyle.SURFACE)
    .margin({ bottom: 8 })
    .onClick(() => AppNavigator.push(lesson.route))
  }
}
