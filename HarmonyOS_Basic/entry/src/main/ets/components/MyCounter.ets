@Component
@Preview
export struct MyCounter {
  @State count: number = 0
  @State isLoading: boolean = false

  build() {
    Column({ space: 16 }) {
      Text(`计数: ${this.count}`)
        .fontSize(18)

      Button('增加')
        .onClick(() => {
          this.count++ // 自动触发UI更新
        })
    }
  }
}
