import router from '@ohos.router'

@Entry
@Component
struct LoginPage {
  @State username: string = ''
  @State password: string = ''

  // 类似Vue的methods
  handleLogin() {
    console.log('登录逻辑', this.username, this.password)
  }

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

        Text('登录页')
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
          Text('用户登录')
            .fontSize(24)
            .fontWeight(FontWeight.Bold)

          TextInput({ placeholder: '请输入用户名' })
            .onChange((value) => {
              this.username = value
            })

          TextInput({ placeholder: '请输入密码' })
            .type(InputType.Password)
            .onChange((value) => {
              this.password = value
            })

          Button('登录')
            .width('100%')
            .onClick(() => this.handleLogin())
        }
        .width('100%')
        .height('100%')
        .padding(20)
        .justifyContent(FlexAlign.Center)
      }
      .layoutWeight(1)
    }
    .height('100%')
    .backgroundColor('#F2F2F7')
  }
}