/**
 * FlexDemo.ets
 * 简要描述：
 * 作者：橙子
 * 日期：2025/9/16
 */
@Preview
@Component
export struct FlexDemo {
  @State skills: string[] = ['项目管理', 'Vue', 'Java', 'Python', 'JavaScript', '鸿蒙开发', 'UI设计']

  build() {
    Flex({
      direction: FlexDirection.Row, //水平排列
      wrap: FlexWrap.Wrap, // 允许换行
      justifyContent: FlexAlign.Start  //左对齐
    }) {
      ForEach(this.skills, (skill:
        string, index: number) => {
        Text(skill)
          .fontSize($r('app.float.font_size_small'))
          .fontColor($r('app.color.font_color'))
          .backgroundColor($r('app.color.back_grey'))
          .padding({
            left: 12,
            right: 12,
            top: 4,
            bottom: 4
          })
          .borderRadius(12)
          .margin({ right: 8, bottom: 8 }) // 标签之间的间距
      })

    }
  }
}