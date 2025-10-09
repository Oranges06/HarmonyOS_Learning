import { NavigationItem } from '../model/NavigationItem'
import { router } from '@kit.ArkUI'

@Entry
@Component
struct Index {
  @State navigationItems: NavigationItem[]=[
    {
      title:'第二单元编程题 智慧校园个人中心',
      description:'智慧校园个人中心',
      icon: $r('app.media.school_icon'),
      route:'pages/SchoolPage'
    },
    {
      title:'Text 组件',
      description:'文本显示与样式',
      icon: $r('app.media.text_icon'),
      route:'pages/TextPage'
    },
    {
      title:'Button 组件',
      description:'交互与事件',
      icon: $r('app.media.button_icon'),
      route:'pages/ButtonPage'
    },
    {
      title:'Image 组件',
      description:'图片显示与处理',
      icon: $r('app.media.image_icon'),
      route:'pages/ImagePage'
    },
    {
      title:'TextInput 组件',
      description:'文本输入与验证',
      icon: $r('app.media.textinput_icon'),
      route:'pages/TextInputPage'
    },
    {
      title:'List 组件',
      description:'高效数据展示',
      icon: $r('app.media.list_icon'),
      route:'pages/BasicListPage'
    },
    {
      title:'List 组件（可操作）',
      description:'可操作列表',
      icon: $r('app.media.list_interactive_icon'),
      route:'pages/InteractiveListPage'
    },
    {
      title:'Scroll 组件',
      description:'滚动容器',
      icon: $r('app.media.scroll_icon'),
      route:'pages/ScrollPage'
    },
    {
      title:'@State 装饰器（基础状态管理）',
      description:'组件内部状态',
      icon: $r('app.media.state_icon'),
      route:'pages/BasicListPage'
    },
    {
      title:'@State 装饰器（复杂状态管理）',
      description:'组件内部状态',
      icon: $r('app.media.state_complex_icon'),
      route:'pages/ComplexStatePage'
    },
    {
      title:'@Prop 装饰器',
      description:'单向数据传递',
      icon: $r('app.media.prop_icon'),
      route:'pages/StudentListPage'
    },
    {
      title:'@Link 装饰器',
      description:'双向数据绑定',
      icon: $r('app.media.link_icon'),
      route:'pages/UserSettingsPage'
    },
    {
      title:'点击事件处理',
      description:'包括单击、双击、长按等不同类型的点击操作',
      icon: $r('app.media.click_event_icon'),
      route:'pages/ClickEventPage'
    },
    {
      title:'触摸事件处理',
      description:'包括触摸开始、移动、结束等状态',
      icon: $r('app.media.touch_event_icon'),
      route:'pages/TouchEventPage'
    },
    {
      title:'手势事件处理',
      description:'包括拖拽、缩放、旋转',
      icon: $r('app.media.gesture_event_icon'),
      route:'pages/GestureEventPage'
    },
    {
      title:'焦点事件处理',
      description:'焦点事件主要用于键盘导航和无障碍访问，在表单应用中特别重要',
      icon: $r('app.media.focus_event_icon'),
      route:'pages/FocusEventPage'
    },
    {
      title:'滚动事件处理',
      description:'滚动事件用于处理内容滚动时的交互反馈，常用于实现下拉刷新、上拉加载等功能',
      icon: $r('app.media.scroll_event_icon'),
      route:'pages/ScrollEventPage'
    },
    {
      title:'基础双向绑定机制',
      description:'双向绑定通过$$语法实现，确保 UI 组件的变化能够自动同步到状态变量，同时状态变量的改变也会立即反映到 UI 上',
      icon: $r('app.media.two_way_binding_icon'),
      route:'pages/BasicTwoWayBindingPage'
    },
    {
      title:'表单联动与验证',
      description:'双向绑定在表单处理中特别有用，可以实现实时验证和字段联动',
      icon: $r('app.media.form_validation_icon'),
      route:'pages/FormValidationPage'
    },
    {
      title:'数据驱动UI更新',
      description:'数据驱动UI更新',
      icon: $r('app.media.data_driven_ui_icon'),
      route:'pages/DataDrivenUIPage'
    },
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