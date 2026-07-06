import LessonStyle from '../common/constants/LessonStyle';

interface InfoRow {
  label: string;
  value: string;
}

@Component
export struct InfoCard {
  @Prop title: string = '';
  @Prop rows: InfoRow[] = [];

  build() {
    Column() {
      if (this.title.length > 0) {
        Text(this.title)
          .fontSize(12)
          .fontColor(LessonStyle.TEXT)
          .fontWeight(FontWeight.Medium)
          .margin({ bottom: 6 })
      }
      ForEach(this.rows, (row: InfoRow) => {
        Row() {
          Text(row.label)
            .fontSize(10)
            .fontColor(LessonStyle.SUBTLE)
          Text(row.value)
            .fontSize(10)
            .fontColor(LessonStyle.BODY)
            .layoutWeight(1)
            .textAlign(TextAlign.End)
        }
        .width('100%')
        .alignItems(VerticalAlign.Top)
        .margin({ bottom: 4 })
      }, (row: InfoRow) => `${row.label}=${row.value}`)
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
  }
}

export { InfoRow };
