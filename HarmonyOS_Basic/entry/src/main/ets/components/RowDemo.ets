/**
 * RowDemo.ets
 * 简要描述：
 * 作者：橙子
 * 日期：2025/9/16
 */
@Preview
@Component
export struct RowDemo {
  build() {
    Row({ space: 8 }) {
      // 1.图片
      Image($r('app.media.img'))
        .width(24)
        .height(24)

      // 2.文本框，占据剩余空间
      Text('鸿蒙开发').fontSize(12).fontWeight(FontWeight.Medium)
        .layoutWeight(1)

      // 3.按钮
      Button('详情').type(ButtonType.Capsule).width(60).height(20)
    }
    .padding({ left: 20, right: 20 })
    .width('100%')
    .height(60)
    .borderRadius(12)
    .backgroundColor($r('app.color.back_color'))
  }
}