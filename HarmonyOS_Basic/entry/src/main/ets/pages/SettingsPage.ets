/**
 * SettingsPage.ets
 * 简要描述：
 * 作者：橙子
 * 日期：2025/9/10
 */
import { SettingsPanel } from '../components/SettingsPanel'

@Builder
export function SettingsPageBuilder() {
  SettingsPage();
}

@Entry
@Component
struct SettingsPage {
  pathInfos: NavPathStack = new NavPathStack();
  @State isDarkMode: boolean = false
  @State fontSize: number = 16

  build() {
    NavDestination() {
      Column() {
        Text('当前设置')
          .fontSize(this.fontSize)
          .fontColor(this.isDarkMode ? Color.White : Color.Black)

        SettingsPanel({
          isDarkMode: $isDarkMode, // 使用$传递Link
          fontSize: $fontSize
        })
      }
      .backgroundColor(this.isDarkMode ? Color.Black : Color.White)
    }.width('100%')
    .height('100%')
    .title('设置')
    .onReady((ctx: NavDestinationContext) => {
      this.pathInfos = ctx.pathStack;
    })
  }
}