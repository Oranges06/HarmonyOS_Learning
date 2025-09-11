import { UserList } from '../../components/UserList'
import router from '@ohos.router'

@Entry
@Component
struct UserListPage {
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

        Text('用户列表页')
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

      TextInput({ placeholder: '输入关键字搜索' })
        .width('90%')
        .height(40)
        .margin({ bottom: 10 })
      
      Scroll() {
        UserList()
      }
      .layoutWeight(1)
    }
    .height('100%')
    .backgroundColor('#F2F2F7')
  }
}