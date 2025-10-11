import { display } from '@kit.ArkUI'

// 功能卡片数据模型
interface FunctionCard {
  id: string
  title: string
  description: string
  icon: Resource
  color: string
}

// 公告数据模型
interface Announcement {
  id: string
  title: string
  summary: string
  date: string
}

// 主题颜色系统
interface ThemeColors {
  primary: string
  primaryVariant: string
  secondary: string
  success: string
  warning: string
  error: string
  textPrimary: string
  textSecondary: string
  textTertiary: string
  background: string
  surface: string
  elevation: string
}

@Entry
@Component
struct ClassroomAssistant {
  @State isWideScreen: boolean = false
  @State isDarkMode: boolean = false

  // 功能卡片数据
  @State functionCards: FunctionCard[] = [
    {
      id: '1',
      title: '课程表',
      description: '查看今日课程安排',
      icon: $r('app.media.schedule_icon'),
      color: '#007AFF'
    },
    {
      id: '2',
      title: '签到',
      description: '快速课堂签到',
      icon: $r('app.media.checkin_icon'),
      color: '#34C759'
    },
    {
      id: '3',
      title: '作业',
      description: '查看待提交作业',
      icon: $r('app.media.homework_icon'),
      color: '#FF9500'
    },
    {
      id: '4',
      title: '成绩',
      description: '查询考试成绩',
      icon: $r('app.media.grade_icon'),
      color: '#FF3B30'
    },
    {
      id: '5',
      title: '考试',
      description: '查看考试安排',
      icon: $r('app.media.exam_icon'),
      color: '#5856D6'
    },
    {
      id: '6',
      title: '通知',
      description: '查看系统通知',
      icon: $r('app.media.notification_icon'),
      color: '#FF2D92'
    },
    {
      id: '7',
      title: '讨论',
      description: '课程讨论区',
      icon: $r('app.media.discussion_icon'),
      color: '#30B0C7'
    },
    {
      id: '8',
      title: '资料',
      description: '下载课程资料',
      icon: $r('app.media.materials_icon'),
      color: '#AC39FF'
    }
  ]

  // 公告数据
  @State announcements: Announcement[] = [
    {
      id: '1',
      title: '期中考试安排通知',
      summary: '各位同学请注意，期中考试将于下周开始，请提前做好复习准备。考试时间安排如下：数学-周一上午，英语-周二下午...',
      date: '2025-10-08'
    }
  ]

  // 主题颜色系统
  getThemeColors(): ThemeColors {
    return this.isDarkMode ? {
      primary: '#0A84FF',
      primaryVariant: '#0969DA',
      secondary: '#5E5CE6',
      success: '#30D158',
      warning: '#FF9F0A',
      error: '#FF453A',
      textPrimary: '#FFFFFF',
      textSecondary: '#EBEBF5',
      textTertiary: '#AEAEB2',
      background: '#000000',
      surface: '#1C1C1E',
      elevation: '#2C2C2E'
    } : {
      primary: '#007AFF',
      primaryVariant: '#0056CC',
      secondary: '#5856D6',
      success: '#34C759',
      warning: '#FF9500',
      error: '#FF3B30',
      textPrimary: '#000000',
      textSecondary: '#666666',
      textTertiary: '#999999',
      background: '#F8F9FA',
      surface: '#FFFFFF',
      elevation: '#F2F2F7'
    }
  }

  aboutToAppear() {
    // 检测屏幕宽度
    const screenWidth = px2vp(display.getDefaultDisplaySync().width)
    this.isWideScreen = screenWidth > 600
  }

  build() {
    Scroll() {
      Column() {
        // 顶部导航区域
        this.TopNavigationArea()
        
        // 主要内容区域
        Column({ space: 20 }) {
          // 功能卡片区
          this.FunctionCardsArea()
          
          // 公告区
          this.AnnouncementArea()
        }
        .padding({
          left: 20,
          right: 20,
          top: 20,
          bottom: 40
        })
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor(this.getThemeColors().background)
    .scrollBar(BarState.Off)
  }

  @Builder
  TopNavigationArea() {
    Row() {
      // 左侧标题
      Text('课堂助手')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor(Color.White)
        .layoutWeight(1)

      // 右侧通知图标
      Stack() {
        Circle({ width: 40, height: 40 })
          .fill(Color.White)
          .opacity(0.2)
        
        Image($r('app.media.notification_bell'))
          .width(20)
          .height(20)
          .fillColor(Color.White)
        
        // 通知小红点
        Circle({ width: 8, height: 8 })
          .fill('#FF3B30')
          .offset({ x: 12, y: -12 })
      }
      .onClick(() => {
        console.log('通知点击')
      })
    }
    .width('100%')
    .height(80)
    .padding({
      left: 20,
      right: 20,
      top: 20,
      bottom: 20
    })
    .linearGradient({
      direction: GradientDirection.Right,
      colors: [
        [this.getThemeColors().primary, 0.0],
        ['#00CED1', 1.0]  // 青色
      ]
    })
  }

  @Builder
  FunctionCardsArea() {
    Column({ space: 16 }) {
      Text('功能中心')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.getThemeColors().textPrimary)
        .alignSelf(ItemAlign.Start)

      // 使用Flex实现响应式卡片布局
      Flex({ 
        wrap: FlexWrap.Wrap,
        justifyContent: this.isWideScreen ? FlexAlign.SpaceBetween : FlexAlign.Center
      }) {
        ForEach(this.functionCards, (card: FunctionCard) => {
          this.FunctionCard(card)
        })
      }
      .width('100%')
    }
  }

  @Builder
  FunctionCard(card: FunctionCard) {
    Column({ space: 12 }) {
      // 图标区域（圆形背景）
      Stack() {
        Circle({ width: 50, height: 50 })
          .fill(card.color)
          .opacity(0.1)
        
        Circle({ width: 40, height: 40 })
          .fill(card.color)
          .opacity(0.8)
        
        Image(card.icon)
          .width(20)
          .height(20)
      }

      // 标题
      Text(card.title)
        .fontSize(16)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.getThemeColors().textPrimary)

      // 描述
      Text(card.description)
        .fontSize(12)
        .fontColor(this.getThemeColors().textSecondary)
        .textAlign(TextAlign.Center)
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
    }
    .width(this.isWideScreen ? '45%' : '100%')  // 宽屏两列(45%)，窄屏单列(100%)
    .height(120)
    .padding({
      left: 16,
      right: 16,
      top: 16,
      bottom: 16
    })
    .backgroundColor(this.getThemeColors().surface)
    .borderRadius(16)
    .shadow({
      radius: 8,
      color: this.isDarkMode ? '#FFFFFF10' : '#00000010',
      offsetX: 0,
      offsetY: 4
    })
    .margin({ bottom: 12 })
    .onClick(() => {
      console.log(`点击了${card.title}`)
    })
    .animation({
      duration: 200,
      curve: Curve.EaseInOut
    })
    .onTouch((event: TouchEvent) => {
      if (event.type === TouchType.Down) {
        // 添加按压效果
        animateTo({
          duration: 150,
          curve: Curve.Sharp
        }, () => {
          // 可以添加缩放效果
        })
      }
    })
  }

  @Builder
  AnnouncementArea() {
    Column({ space: 16 }) {
      Text('最新公告')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.getThemeColors().textPrimary)
        .alignSelf(ItemAlign.Start)

      // 使用Stack实现公告卡片和浮动按钮
      Stack({ alignContent: Alignment.BottomEnd }) {
        // 背景矩形卡片
        Column({ space: 12 }) {
          ForEach(this.announcements, (announcement: Announcement) => {
            this.AnnouncementCard(announcement)
          })
        }
        .width('100%')
        .padding({
          left: 20,
          right: 20,
          top: 20,
          bottom: 20
        })
        .backgroundColor(this.getThemeColors().surface)
        .borderRadius(16)
        .shadow({
          radius: 8,
          color: this.isDarkMode ? '#FFFFFF10' : '#00000010',
          offsetX: 0,
          offsetY: 4
        })

        // 右下角浮动"更多"按钮
        Button('更多')
          .fontSize(12)
          .fontColor(Color.White)
          .backgroundColor(this.getThemeColors().primary)
          .borderRadius(20)
          .padding({
            left: 16,
            right: 16,
            top: 8,
            bottom: 8
          })
          .shadow({
            radius: 4,
            color: this.getThemeColors().primary + '40',
            offsetX: 0,
            offsetY: 2
          })
          .margin({
            right: 16,
            bottom: 16
          })
          .onClick(() => {
            console.log('查看更多公告')
          })
      }
      .width('100%')
    }
  }

  @Builder
  AnnouncementCard(announcement: Announcement) {
    Column({ space: 8 }) {
      // 标题（加粗）
      Row() {
        Text(announcement.title)
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor(this.getThemeColors().textPrimary)
          .layoutWeight(1)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })

        Text(announcement.date)
          .fontSize(12)
          .fontColor(this.getThemeColors().textTertiary)
      }
      .width('100%')

      // 摘要（最多两行，溢出省略）
      Text(announcement.summary)
        .fontSize(14)
        .fontColor(this.getThemeColors().textSecondary)
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .lineHeight(20)
    }
    .alignItems(HorizontalAlign.Start)
    .width('100%')
    .padding({
      left: 16,
      right: 16,
      top: 12,
      bottom: 12
    })
    .backgroundColor(this.getThemeColors().elevation)
    .borderRadius(12)
    .border({
      width: 1,
      color: this.getThemeColors().textTertiary + '20'
    })
    .onClick(() => {
      console.log(`查看公告: ${announcement.title}`)
    })
  }



  // 响应式布局调整方法
  onPageShow() {
    // 监听屏幕变化
    const screenWidth = px2vp(display.getDefaultDisplaySync().width)
    this.isWideScreen = screenWidth > 600
  }
}