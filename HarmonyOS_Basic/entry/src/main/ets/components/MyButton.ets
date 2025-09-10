@Component
@Preview
export struct MyButton {
  @Prop text: string = '按钮'
  @Prop color: string = '#ff6fa49c'

  build() {
    Row({ space: 10 }) {
      // Button('主要按钮')
      //   .type(ButtonType.Normal)
      //   .backgroundColor('#ff0da2a7')
      //
      // Button('次要按钮')
      //   .type(ButtonType.Normal)
      //   .backgroundColor('#ff6fa49c')
      //
      // Button('危险按钮')
      //   .type(ButtonType.Normal)
      //   .backgroundColor('#ff1136')
      Button(this.text)
        .type(ButtonType.Normal)
        .backgroundColor(this.color)
    }
  }
}