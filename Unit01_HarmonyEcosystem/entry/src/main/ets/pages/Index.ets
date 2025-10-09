import { NavigationItem } from '../model/NavigationItem'
import { router } from '@kit.ArkUI'

@Entry
@Component
struct Index {
  @State navigationItems: NavigationItem[]=[
    {
      title:'我的课程表',
      description:'课后编程练习',
      icon: $r('app.media.startIcon_orange'),
      route:'pages/DemoPage'
    }
  ]

  build() {
    Navigation(){
      Scroll(){
        Column(){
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
    .title($r('app.string.welcome_text'))
    .titleMode(NavigationTitleMode.Mini)
    .hideBackButton(true)
    .mode(NavigationMode.Stack)
    .backgroundColor($r('app.color.grey_200'))
  }

  @Builder
  buildList(){
    Column({ space: '12vp'}){
      ForEach(this.navigationItems,(item: NavigationItem)=>{
        this.buildCard(item)
      })
    }
    .width('100%')
    .alignItems(HorizontalAlign.Center)
  }

  @Builder
  buildCard(item: NavigationItem){
    Row(){
      Image(item.icon)
        .width('60vp')
        .height('60vp')
        .borderRadius($r('app.float.radius_12'))
        .margin({right:$r('app.float.margin_12')})
      Column(){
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
    .margin({bottom:$r('app.float.space_4')})
    .borderRadius($r('app.float.radius_12'))
    .onClick(()=>{
      router.pushUrl({url:item.route});
    })
  }
}