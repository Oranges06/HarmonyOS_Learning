/**
 * CustomComponentPage.ets
 * 简要描述：自定义组件页
 * 作者：橙子
 * 日期：2025/9/11
 */
import router from '@ohos.router'

interface ComponentItem {
  title: string
  route: string
}

@Entry
@Component
struct CustomComponentPage {
  @Provide('pathInfos') pathInfos: NavPathStack = new NavPathStack();
  private componentList: ComponentItem[] = [
    {
      title: 'LoginPage 登录页',
      route: 'pages/customComponent/LoginPage'
    },
    {
      title: 'CountPage 计数页',
      route: 'pages/customComponent/CountPage'
    },
    {
      title: 'UserListPage 用户列表页',
      route: 'pages/customComponent/UserListPage'
    },
    {
      title: 'ProductListPage 产品列表页',
      route: 'pages/customComponent/ProductListPage'
    },
    {
      title: 'SettingsPage 设置页(双向绑定)',
      route: 'pages/customComponent/SettingsPage'
    },
    {
      title: 'AppRoot 跨层级数据传递',
      route: 'pages/customComponent/AppRoot'
    },
    {
      title: 'DataWatchPage 监听数据变化',
      route: 'pages/customComponent/DataWatchPage'
    },
  ];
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

        Text('🧩 自定义组件')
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
          // 通过List定义导航的一级界面
          List({ space: 12, initialIndex: 0 }) {
            ForEach(this.componentList, (item: ComponentItem, index: number) => {
              ListItem() {
                Row() {
                  Row() {
                    Text(`${item.title.slice(0, 1)}`)
                      .fontColor(Color.White)
                      .fontSize(14)
                      .fontWeight(FontWeight.Bold)
                  }
                  .width(30)
                  .height(30)
                  .backgroundColor('#a8a8a8')
                  .margin({ right: 20 })
                  .borderRadius(20)
                  .justifyContent(FlexAlign.Center)

                  Column() {
                    Text(item.title)
                      .fontSize(16)
                      .margin({ bottom: 5 })
                  }
                  .alignItems(HorizontalAlign.Start)

                  Blank()

                  Row()
                    .width(12)
                    .height(12)
                    .margin({ right: 15 })
                    .border({
                      width: { top: 2, right: 2 },
                      color: 0xcccccc
                    })
                    .rotate({ angle: 45 })
                }
                .borderRadius(15)
                .shadow({ radius: 100, color: '#ededed' })
                .width('90%')
                .alignItems(VerticalAlign.Center)
                .padding({ left: 15, top: 15, bottom: 15 })
                .backgroundColor(Color.White)
              }
              .width('100%')
              .onClick(() => {
                router.pushUrl({
                  url: item.route
                }).catch((err: Error) => {
                  console.error('路由跳转失败:', err.message)
                })
              })
            }, (item: string): string => item)
          }
          .listDirection(Axis.Vertical)
          .edgeEffect(EdgeEffect.Spring)
          .sticky(StickyStyle.Header)
          .chainAnimation(false)
          .width('100%')
        }
        .width('100%')
      }
      .layoutWeight(1)
    }
    .height('100%')
    .backgroundColor('#F2F2F7')
  }
}