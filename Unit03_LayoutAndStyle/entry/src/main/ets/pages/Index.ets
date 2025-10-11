import { NavigationItem } from '../model/NavigationItem'
import { router } from '@kit.ArkUI'

@Entry
@Component
struct Index {
  @State navigationItems: NavigationItem[]=[
    {
      title:'Column 布局（垂直布局）',
      description:'按从上到下的主轴垂直排布，是页面分区、表单、列表类内容最常用的容器。',
      icon: $r('app.media.column_layout_icon'),
      route:'pages/ColumnLayoutExample'
    },
    {
      title:'Row 布局（水平布局）',
      description:'按从左到右的主轴水平排布，适合工具栏、按钮组、标签行。',
      icon: $r('app.media.row_layout_icon'),
      route:'pages/RowLayoutExample'
    },
    {
      title:'Stack（层叠布局）',
      description:'将子组件层叠叠放（后渲染在上），常用于悬浮按钮、角标、卡片叠盖、背景前景合成。',
      icon: $r('app.media.stack_layout_icon'),
      route:'pages/StackLayoutExample'
    },
    {
      title:'Stack示例',
      description:'使用层叠布局快速搭建页面',
      icon: $r('app.media.stack_layout_icon'),
      route:'pages/StackSample'
    },
    {
      title:'Flex 弹性布局',
      description:'可换向可换行、更复杂的弹性布局（相当于高级版 Row/Column）。适合响应式按钮墙、标签云、瀑布式行内块。',
      icon: $r('app.media.flex_layout_icon'),
      route:'pages/FlexLayoutExample'
    },
    {
      title:'响应式 Flex 布局',
      description:'Flex 布局是实现响应式设计的重要工具。通过合理使用 Flex 属性，可以创建适应不同屏幕尺寸的布局：',
      icon: $r('app.media.responsive_flex_icon'),
      route:'pages/ResponsiveFlexExample'
    },
    {
      title:'Grid 网格布局',
      description:'二维栅格（行 × 列）排布，适合宫格菜单、图片墙、看板面板。',
      icon: $r('app.media.grid_layout_icon'),
      route:'pages/BasicGridExample'
    },
    {
      title:'不规则 Grid 布局',
      description:'不规则网格和WaterfallExample (瀑布流模拟)',
      icon: $r('app.media.irregular_grid_icon'),
      route:'pages/IrregularGridExample'
    },
    {
      title:'响应式 Grid 布局',
      description:'响应式 Grid 布局',
      icon: $r('app.media.responsive_grid_icon'),
      route:'pages/ResponsiveGridExample'
    },
    {
      title:'样式系统详解',
      description:'包括：字体样式、颜色系统、边距/边框/阴影、背景与渐变、主题与适配',
      icon: $r('app.media.style_system_icon'),
      route:'pages/StyleSystemExample'
    },
    {
      title:'学生信息展示',
      description:'一个功能丰富、界面美观的学生信息展示界面',
      icon: $r('app.media.student_info_icon'),
      route:'pages/StudentInfo'
    },
    {
      title:'课堂助手首页布局设计',
      description:'一个“课堂助手”首页',
      icon: $r('app.media.classroom_assistant_icon'),
      route:'pages/ClassroomAssistant'
    },
    {
      title:'天气应用',
      description:'一个多主题的天气应用',
      icon: $r('app.media.weather_app_icon'),
      route:'pages/WeatherApp'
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