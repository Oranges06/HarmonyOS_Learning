/**
 * ListComponentPage.ets
 * 简要描述：列表组件页
 * 作者：橙子
 * 日期：2025/9/11
 */

import router from '@ohos.router'

@Entry
@Component
struct ListComponentPage {
  @State fontSize: number = 16
  @State textColor: string = '#000000'
  @State fontWeight: FontWeight = FontWeight.Normal
  @State textAlign: TextAlign = TextAlign.Start
  // 列表数据源
  @State simpleListData: Array<string> = ['选项一', '选项二', '选项三']
  @State groupListData: Array<Array<string>> = [
    ['分组A项1', '分组A项2'],
    ['分组B项1', '分组B项2']
  ]
  @State isItemActive: boolean = false
  private listScroller: Scroller = new Scroller();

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

        Text('📋 List 列表组件')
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
          // 1. 基础纵向列表
          List({ space: 10 }) {
            ForEach(this.simpleListData, (item: string) => {
              ListItem() {
                Text(item)
                  .fontSize(16)
                  .padding(16)
              }
              .onClick(() => {
                console.log(`点击了${item}`)
              })
            })
          }
          .height(180)
          .width('90%')
          .divider({ strokeWidth: 1, color: '#EEE' })

          // 2. 分组列表
          List({ space: 12 }) {
            ForEach(this.groupListData, (group: string[], index: number) => {
              ListItemGroup({ header: this.buildGroupHeader(`分组${index + 1}`) }) {
                ForEach(group, (item: string) => {
                  ListItem() {
                    Text(item)
                      .padding(12)
                  }
                })
              }
            })
          }
          .height(240)
          .width('90%')

          // 3. 横向滚动列表
          List({ scroller: this.listScroller }) {
            ForEach(Array.from(Array(10).keys()), (index: number) => {
              ListItem() {
                Text(`项${index + 1}`)
                  .padding(20)
                  .backgroundColor('#F0F0F0')
                  .borderRadius(8)
              }
            })
          }
          .height(80)
          .width('100%')
          .listDirection(Axis.Horizontal)
          .edgeEffect(EdgeEffect.Spring)

          // 4. 多态样式交互列表
          List() {
            ForEach(this.simpleListData, (item: string) => {
              ListItem() {
                Text(item)
                  .padding(16)
              }
              .stateStyles({
                pressed: {
                  .backgroundColor('#F0F0F0')
                },
                normal: {
                  .backgroundColor(Color.White)
                }
              })
            })
          }
          .height(180)
          .width('90%')

          // 5. 复杂布局列表
          List() {
            ForEach(this.simpleListData, (item: string) => {
              ListItem() {
                Row() {
                  Image($r('app.media.img'))
                    .width(24)
                    .height(24)
                    .margin({ right: 16 })

                  Text(item)
                    .fontSize(16)
                }
                .padding(16)
              }
            })
          }
          .padding(20)
          .width('100%')
        }
        .layoutWeight(1)
      }
      .height('100%')
      .backgroundColor('#F2F2F7')
    }
  }

  @Builder
  buildGroupHeader(title: string) {
    Text(title)
      .fontSize(14)
      .fontColor('#666')
      .padding(12)
      .backgroundColor('#F8F8F8')
      .width('100%')
  }
}