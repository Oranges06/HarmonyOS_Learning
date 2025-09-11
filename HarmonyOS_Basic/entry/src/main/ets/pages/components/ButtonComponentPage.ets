/**
 * ButtonComponentPage.ets
 * 简要描述：按钮组件页
 * 作者：橙子
 * 日期：2025/9/11
 */

import router from '@ohos.router'

@Entry
@Component
struct ButtonComponentPage {
  @State fontSize: number = 16
  @State textColor: string = '#000000'
  @State fontWeight: FontWeight = FontWeight.Normal
  @State textAlign: TextAlign = TextAlign.Start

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

        Text('🔘 Button 按钮组件')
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

      Scroll() {
        Column({ space: 20 }) {
          // 1. 基础胶囊按钮
          Button('确认操作', { type: ButtonType.Capsule })
            .width('90%')
            .height(40)
            .backgroundColor('#007DFF')
            .onClick(() => {
              // 触发操作逻辑
            })

          // 2. 带图标按钮
          Button({ type: ButtonType.Normal }) {
            Row() {
              Image($r('app.media.icon_sousuo'))
                .width(20)
                .height(20)
                .margin({ right: 8 })
              Text('分享')
            }
          }
          .borderRadius(20)
          .backgroundColor('#FFFFFF')
          .padding(10)

          // 3. 禁用状态按钮
          Button('不可点击', { stateEffect: true })
            .enabled(false)
            .opacity(0.5)
            .width('60%')

          // 4. 不同状态样式
          Button('按下变色')
            .stateStyles({
              pressed: {
                backgroundColor: '#45A049'
              }
            })
            .backgroundColor('#4CAF50')
            .height(45)
            .onClick(() => {
              // 点击事件处理
            })

          // 7. 文本按钮样式
          Button('文字链按钮', { type: ButtonType.Normal })
            .fontColor('#2196F3')
            .backgroundColor(Color.Transparent)
            .fontColor('#2196F3')
            .fontSize(16)
            .margin({ top: 10 })

          // 8. 组合按钮组
          Flex({ justifyContent: FlexAlign.SpaceAround }) {
            Button('取消')
              .layoutWeight(1)
              .margin(5)
              .backgroundColor('#E0E0E0')
              .fontColor('#666')

            Button('确定')
              .layoutWeight(1)
              .margin(5)
              .backgroundColor('#007DFF')
          }
          .width('90%')
        }
      }
      .layoutWeight(1)
    }
    .height('100%')
    .backgroundColor('#F2F2F7')
  }
}