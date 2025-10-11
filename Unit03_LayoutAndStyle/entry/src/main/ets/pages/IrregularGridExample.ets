interface DashboardGridItem {
  id: number
  title: string
  content: string
  backgroundColor: ResourceColor
  height?: number
}

@Entry
@Component
struct IrregularGridExample {
  @State gridItems: DashboardGridItem[] = [
    {
      id: 1,
      title: "仪表盘",
      content: "实时数据监控",
      backgroundColor: $r('app.color.color_primary'),
      height: 200
    },
    {
      id: 2,
      title: "销售趋势",
      content: "月度增长 25%",
      backgroundColor: $r('app.color.color_success'),
      height: 100
    },
    {
      id: 3,
      title: "用户统计",
      content: "活跃用户 1.2K",
      backgroundColor: $r('app.color.color_info'),
      height: 100
    },
    {
      id: 4,
      title: "任务列表",
      content: "待办事项 8 项",
      backgroundColor: $r('app.color.color_warning'),
      height: 200
    },
    {
      id: 5,
      title: "消息通知",
      content: "新消息 3 条",
      backgroundColor: $r('app.color.purple_500'),
      height: 100
    },
    {
      id: 6,
      title: "系统状态",
      content: "运行正常",
      backgroundColor: $r('app.color.blue_600'),
      height: 100
    },
    {
      id: 7,
      title: "快速操作",
      content: "常用功能入口",
      backgroundColor: $r('app.color.color_primary_dark'),
      height: 100
    },
    {
      id: 8,
      title: "最新动态",
      content: "实时更新中",
      backgroundColor: $r('app.color.indigo_600'),
      height: 100
    }
  ]

  build() {
    Navigation() {
      Scroll() {
        Column() {
          // 不规则网格布局示例
          GridItemExample({ gridItems: this.gridItems })

          Blank().height($r('app.float.space_48'))

          // 瀑布流布局示例
          WaterfallExample()
        }
        .padding($r('app.float.pad_24'))
        .width('100%')
      }
      .scrollable(ScrollDirection.Vertical)
      .scrollBar(BarState.Auto)
      .edgeEffect(EdgeEffect.Spring)
    }
    .title("不规则 Grid 布局")
    .titleMode(NavigationTitleMode.Mini)
    .hideBackButton(false)
    .navBarWidth('100%')
    .navBarPosition(NavBarPosition.Start)
  }
}

@Component
struct GridItemExample {
  @Prop gridItems: DashboardGridItem[]

  build() {
    Column() {
      Text("不规则网格布局")
        .fontSize($r('app.float.font_20'))
        .fontColor($r('app.color.color_grey_900'))
        .fontWeight(FontWeight.Medium)
        .margin({ bottom: $r('app.float.margin_16') })

      Grid() {
        ForEach(this.gridItems, (item: DashboardGridItem) => {
          GridItem() {
            this.GridItemContent(item)
          }
          .columnStart((item.id - 1) % 4)
          .rowStart(Math.floor((item.id - 1) / 4))
        })
      }
      .columnsTemplate('1fr 1fr 1fr 1fr')
      .rowsGap($r('app.float.space_8'))
      .columnsGap($r('app.float.space_8'))
      .height(400)
      .width('100%')
      .backgroundColor($r('app.color.color_grey_100'))
      .borderRadius($r('app.float.radius_12'))
      .padding($r('app.float.pad_8'))
    }
  }

  @Builder
  GridItemContent(item: DashboardGridItem) {
    Column() {
      Text(item.title)
        .fontSize($r('app.float.font_16'))
        .fontColor($r('app.color.color_white'))
        .fontWeight(FontWeight.Medium)
        .margin({ bottom: $r('app.float.margin_4') })

      Text(item.content)
        .fontSize($r('app.float.font_14'))
        .fontColor($r('app.color.color_white'))
        .opacity(0.9)
    }
    .width('100%')
    .height(item.height || 100)
    .backgroundColor(item.backgroundColor)
    .borderRadius($r('app.float.radius_8'))
    .padding($r('app.float.pad_16'))
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .shadow({
      radius: $r('app.float.elevation_4'),
      color: $r('app.color.color_grey_300'),
      offsetX: 0,
      offsetY: 2
    })
  }
}

@Component
struct WaterfallExample {
  @State cards: WaterfallCard[] = [
    {
      id: 1,
      title: "图片卡片",
      height: 180,
      color: $r('app.color.color_primary')
    },
    {
      id: 2,
      title: "文字卡片",
      height: 120,
      color: $r('app.color.color_success')
    },
    {
      id: 3,
      title: "混合卡片",
      height: 200,
      color: $r('app.color.color_info')
    },
    {
      id: 4,
      title: "简短卡片",
      height: 80,
      color: $r('app.color.color_warning')
    },
    {
      id: 5,
      title: "长内容卡片",
      height: 240,
      color: $r('app.color.purple_500')
    },
    {
      id: 6,
      title: "中等卡片",
      height: 160,
      color: $r('app.color.blue_600')
    },
    {
      id: 7,
      title: "图表卡片",
      height: 220,
      color: $r('app.color.color_primary_dark')
    },
    {
      id: 8,
      title: "数据卡片",
      height: 140,
      color: $r('app.color.color_error')
    },
    {
      id: 9,
      title: "统计卡片",
      height: 100,
      color: $r('app.color.indigo_600')
    },
    {
      id: 10,
      title: "报表卡片",
      height: 260,
      color: $r('app.color.color_info')
    }
  ]

  build() {
    Column() {
      Text("瀑布流布局模拟")
        .fontSize($r('app.float.font_20'))
        .fontColor($r('app.color.color_grey_900'))
        .fontWeight(FontWeight.Medium)
        .margin({ bottom: $r('app.float.margin_16') })

      Flex({ direction: FlexDirection.Row, wrap: FlexWrap.Wrap, justifyContent: FlexAlign.SpaceBetween }) {
        ForEach(this.cards, (card: WaterfallCard) => {
          this.WaterfallCardItem(card)
        })
      }
      .width('100%')
      .backgroundColor($r('app.color.color_grey_100'))
      .borderRadius($r('app.float.radius_12'))
      .padding($r('app.float.pad_8'))
    }
  }

  @Builder
  WaterfallCardItem(card: WaterfallCard) {
    Column() {
      Text(card.title)
        .fontSize($r('app.float.font_16'))
        .fontColor($r('app.color.color_white'))
        .fontWeight(FontWeight.Medium)
        .margin({ bottom: $r('app.float.margin_4') })

      Text(`高度: ${card.height}vp`)
        .fontSize($r('app.float.font_14'))
        .fontColor($r('app.color.color_white'))
        .opacity(0.8)
    }
    .width('48%')
    .height(card.height)
    .backgroundColor(card.color)
    .borderRadius($r('app.float.radius_8'))
    .padding($r('app.float.pad_16'))
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .margin({ bottom: $r('app.float.margin_8') })
    .shadow({
      radius: $r('app.float.elevation_4'),
      color: $r('app.color.color_grey_300'),
      offsetX: 0,
      offsetY: 2
    })
  }
}

interface WaterfallCard {
  id: number
  title: string
  height: number
  color: ResourceColor
}
