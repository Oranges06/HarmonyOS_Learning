import router from '@ohos.router'

interface ComponentItem {
  title: string
  description: string
  icon: string
  route: string
}

@Component
export struct LayoutStylePage {
  private componentList: ComponentItem[] = [
    {
      title: '一维布局样式',
      description: '用于显示Row、Column、Flex',
      icon: '📝',
      route: 'pages/components/LayoutComponentPage'
    },
    {
      title: '二维布局样式',
      description: '用于显示Grid、Stack',
      icon: '🖼️',
      route: 'pages/components/LayoutGSComponentPage'
    }
  ]

  build() {
    Column() {
      Text('布局样式学习')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .width('100%')
        .textAlign(TextAlign.Center)
        .padding({ top: 20, bottom: 20 })
      List({ space: 15 }) {
        ForEach(this.componentList, (item: ComponentItem, index: number) => {
          ListItem() {
            Row({ space: 15 }) {
              Text(item.icon)
                .fontSize(24)
                .width(40)
                .textAlign(TextAlign.Center)

              Column({ space: 5 }) {
                Text(item.title)
                  .fontSize(16)
                  .fontWeight(FontWeight.Medium)
                  .alignSelf(ItemAlign.Start)

                Text(item.description)
                  .fontSize(14)
                  .fontColor('#666666')
                  .alignSelf(ItemAlign.Start)
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              Text('>')
                .fontSize(18)
                .fontColor('#999999')
            }
            .width('100%')
            .padding(20)
            .backgroundColor('#FFFFFF')
            .borderRadius(12)
            .shadow({
              radius: 4,
              color: '#00000010',
              offsetX: 0,
              offsetY: 2
            })
          }
          .onClick(() => {
            router.pushUrl({
              url: item.route
            }).catch((err: Error) => {
              console.error('路由跳转失败:', err.message)
            })
          })
        })
      }
      .layoutWeight(1)
      .padding({ left: 20, right: 20, bottom: 20 })
    }
    .height('100%')
    .backgroundColor('#F2F2F7')
  }
}