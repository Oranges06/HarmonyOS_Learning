@Entry
@Component
struct DemoPage {
  build() {
    Navigation() {
      Scroll() {
        Column({ space: 16 }) {
          // 基础文本显示
          Text('Demo')
            .fontSize(16)
            .fontColor(Color.Black)
            .fontWeight(FontWeight.Normal)
            .fontFamily('Arial')
        }
        .width('100%')
        .padding(16)
      }
    }
    .title('Demo Page')
    .titleMode(NavigationTitleMode.Mini)
    .hideBackButton(false)
    .navBarWidth('100%')
    .navBarPosition(NavBarPosition.Start)
  }
}