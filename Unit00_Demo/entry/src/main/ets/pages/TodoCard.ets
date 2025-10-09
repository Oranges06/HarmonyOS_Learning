/**
 * TodoCard.ets
 * 简要描述：美化版待办卡片，支持展开/收起动画
 * 作者：橙子
 * 日期：2025/9/23
 */

@Entry
@Component
struct TodoCard {
  @State isCardExpanded: boolean = false // 控制卡片展开/收起

  build() {
    Navigation(){
      Text('滑动提示卡片')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)

      Column() {
      Row() {
        Text('今日待办')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .maxLines(1)
          .fontColor('#333333')

        Text('3')
          .fontSize(12)
          .fontColor('#FFFFFF')
          .backgroundColor('#FF6F61')
          .padding({ left: 6, right: 6, top: 2, bottom: 2 })
          .borderRadius(10)
          .margin({ left: 8 })
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })
      .borderRadius(12)
      .backgroundColor('#fff1f1f1')

      // 展开的任务列表
      if (this.isCardExpanded) {
        Column({ space: 10 }) {
          ForEach([ '任务一', '任务二', '任务三' ], (item: string, index: number) => {
            Row() {
              // 小圆点或复选框图标（可替换为图标组件）
              Circle()
                .fill('#FF6F61')
                .width(8)
                .height(8)
                .margin({ right: 12 })

              Text(`${index + 1}. ${item}`)
                .fontSize(15)
                .fontColor('#333333')
                .fontWeight(FontWeight.Medium)
                .layoutWeight(1)

              // 添加一个简单的“>”箭头图标表示可交互
              Text('›').fontColor('#BBBBBB')
                .width(16)
                .height(16)
                .fontColor('#BBBBBB')
                .margin({ right: 4 })
            }
            .padding({ left: 16, right: 16 })
            .height(44)
            .alignItems(VerticalAlign.Center)
            .onClick(() => {
              // 可扩展：点击任务跳转或标记完成
              console.info(`点击了任务：${item}`)
            })
          })
        }
        .padding({ bottom: 12 })
      }
    }
    // 外层容器整体样式
    .width('90%')
    .backgroundColor('#fff1f1f1')
    .borderRadius(12)
    .shadow({
      radius: 4,
      color: '#33000000',
      offsetX: 0,
      offsetY: 4
    })
    .height(this.isCardExpanded ? 220 : 60)
    .onClick(() => {
      animateTo({ duration: 400, curve: Curve.EaseInOut }, () => {
        this.isCardExpanded = !this.isCardExpanded
      })
    })
    .position({
      x: '5%',
      y: this.isCardExpanded ? '40%' : '90%'
    })
    .translate({ y: this.isCardExpanded ? -100 : 0 })
    .zIndex(10)
    }
    .title('滑动提示卡片')
    .titleMode(NavigationTitleMode.Mini)
    .hideBackButton(false)
    .navBarWidth('100%')
    .navBarPosition(NavBarPosition.Start)
  }
}