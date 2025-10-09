/**
 * StackDemo.ets
 * 简要描述：
 * 作者：橙子
 * 日期：2025/9/16
 */
@Component
@Preview
export struct StackDemo {
  @Prop avatarUrl: string = 'https://chenpicture.oss-cn-shanghai.aliyuncs.com/img/20.png'
  @Prop username: string = '张三'
  @State hasNewMsg: boolean = true // 是否有消息

  build() {
    Stack({ alignContent: Alignment.TopEnd }) {
      // 底层：头像
      Image(this.avatarUrl || $r('app.media.startIcon'))
        .width(60)
        .height(60)
        .borderRadius(38)
        .border({ width: 2, color: Color.Red })
      // 消息徽章，红色固定定位到左上角
      if (this.hasNewMsg) {
        Circle({ width: 18, height: 18 }).fill(Color.Red).position({ x: 50, y: 0 })
        Text('8').fontSize(10).fontColor(Color.White).position({ x: 56, y: 4 }) // 文字居中
      }

      // 姓名
      Text(this.username)
        .fontSize(14)
        .fontColor(Color.Black)
        .position({ x: 8, y: 65 })
        .width(60)
        .textAlign(TextAlign.Center)
    }
    .width(70).height(85)
  }
}