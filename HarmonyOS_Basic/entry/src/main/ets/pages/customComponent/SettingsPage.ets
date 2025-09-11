/**
 * SettingsPage.ets
 * 简要描述：
 * 作者：橙子
 * 日期：2025/9/10
 */
import { SettingsPanel } from '../../components/SettingsPanel'
import router from '@ohos.router'

@Entry
@Component
struct SettingsPage {
  @State isDarkMode: boolean = false
  @State fontSize: number = 16

  build() {
    Column() {
      // 标题栏
      Row() {
        Row({ space: 2 }) {
          Image($r('app.media.ic_arrow_left'))
            .width(28)
            .height(28)
            .fillColor('#333333')
          Text('返回')
        }
        .onClick(() => {
          router.back()
        })

        Text('设置页')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)

        Text('   ').width(60) // 占位平衡
      }
      .width('100%')
      .padding(16)
      .backgroundColor('#FFFFFF')
      .shadow({
        radius: 4,
        color: '#00000008',
        offsetX: 0,
        offsetY: 2
      })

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
    }
    .height('100%')
  }
}