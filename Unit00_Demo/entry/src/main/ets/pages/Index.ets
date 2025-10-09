import { NavigationItem } from '../model/NavigationItem'
import { router } from '@kit.ArkUI'

@Entry
@Component
struct Index {
  @State navigationItems: NavigationItem[] = [
    {
      title: '页面跳转示例',
      description: '页面1和页面2之间的跳转',
      icon: $r('app.media.startIcon_purple'),
      route: 'pages/Page1'
    },
    {
      title: '商品列表',
      description: '商品列表与详情页面',
      icon: $r('app.media.startIcon_green'),
      route: 'pages/ProductList'
    },
    {
      title: '显式动画',
      description: '显式动画演示页面',
      icon: $r('app.media.startIcon_orange'),
      route: 'pages/ExplictAnimationPage'
    },
    {
      title: '关键帧动画',
      description: '关键帧动画演示页面',
      icon: $r('app.media.startIcon_blue'),
      route: 'pages/KeyframeAnimationPage'
    },
    {
      title: '待办卡片',
      description: '滑动提示卡片示例',
      icon: $r('app.media.startIcon'),
      route: 'pages/TodoCard'
    }
  ]

  build() {
    Navigation() {
      Scroll() {
        Column() {
          this.buildList()
        }
        .padding($r('app.float.pad_12'))
        .width('100%')
      }
      .scrollable(ScrollDirection.Vertical)
      .scrollBar(BarState.Auto)
      .backgroundColor($r('app.color.grey_200'))
    }
    .width('100%')
    .height('100%')
    .title('第四周动画学习')
    .titleMode(NavigationTitleMode.Mini)
    .hideBackButton(true)
    .mode(NavigationMode.Stack)
    .backgroundColor($r('app.color.grey_200'))
  }

  @Builder
  buildList() {
    Column({ space: '12vp' }) {
      ForEach(this.navigationItems, (item: NavigationItem) => {
        this.buildCard(item)
      })
    }
    .width('100%')
    .alignItems(HorizontalAlign.Center)
  }

  @Builder
  buildCard(item: NavigationItem) {
    Row() {
      Image(item.icon)
        .width('60vp')
        .height('60vp')
        .borderRadius($r('app.float.radius_12'))
        .margin({ right: $r('app.float.margin_12') })
      Column() {
        Text(item.title)
          .fontSize($r('app.float.font_16'))
          .fontWeight(FontWeight.Medium)
          .margin({ bottom: $r('app.float.margin_4') })
        Text(item.description)
          .fontSize($r('app.float.font_14'))
          .fontColor($r('app.color.grey_600'))
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)

      Image($r('app.media.ic_arrow_right'))
        .width($r('app.float.w_2'))
        .height($r('app.float.h_2'))
        .fillColor($r('app.color.grey_500'))
    }
    .width('100%')
    .padding($r('app.float.pad_16'))
    .backgroundColor($r('app.color.color_white'))
    .margin({ bottom: $r('app.float.space_4') })
    .borderRadius($r('app.float.radius_12'))
    .onClick(() => {
      router.pushUrl({ url: item.route });
    })
  }
}