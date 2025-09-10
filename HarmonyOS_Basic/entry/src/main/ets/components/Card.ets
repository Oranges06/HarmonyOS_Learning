@Component
@Preview
export struct Card {
  @Prop name: string = ''
  @Prop img: string = ''
  @Prop age: string = ''
  @Prop gender: string = ''
  @Prop occupation: string = ''

  build() {
    Column({ space: 15 }) {
      Text('我的个人信息')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 20 })

      Image(this.img)
        .width(120)
        .height(120)
        .borderRadius(60)
        .objectFit(ImageFit.Cover)
        .borderWidth(3)
        .borderColor('#007AFF')
        .margin({ bottom: 15 })

      Row({ space: 8 }) {
        Text('姓名：')
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .width(60)
        Text(this.name)
          .fontSize(16)
      }
      .margin({ bottom: 8 })

      Row({ space: 8 }) {
        Text('年龄：')
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .width(60)
        Text(this.age)
          .fontSize(16)
      }
      .margin({ bottom: 8 })

      Row({ space: 8 }) {
        Text('性别：')
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .width(60)
        Text(this.gender)
          .fontSize(16)
      }
      .margin({ bottom: 8 })

      Row({ space: 8 }) {
        Text('职业：')
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .width(60)
        Text(this.occupation)
          .fontSize(16)
      }
    }
    .width('100%')
    .padding(20)
    .backgroundColor('#F8F9FA')
    .borderRadius(12)
    .shadow({ radius: 10, color: '#0000001F' })
  }
}