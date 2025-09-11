
@Component
export struct LayoutStylePage {
  build() {
    Column() {
      Text('布局样式学习')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .width('100%')
        .textAlign(TextAlign.Center)
        .padding({ top: 20, bottom: 20 })
    }
    .height('100%')
    .backgroundColor('#F2F2F7')
  }
}