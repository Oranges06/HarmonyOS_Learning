/**
 * AppRoot.ets
 * 简要描述：
 * 作者：橙子
 * 日期：2025/9/10
 */
import { UserInfo } from '../../model/UserInfo'
import router from '@ohos.router'

// 根组件提供数据
@Entry
@Component
struct AppRoot {
  @Provide('userInfo') userInfo: UserInfo = {
    id: 1,
    age: 18,
    avatar: $r('app.media.default'),
    name: 'Admin',
    role: 'admin',
    active: true
  }
  @Provide('theme') currentTheme: string = 'light'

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

        Text('跨层级数据传递')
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

      HeaderComponent()
      ContentComponent()
      FooterComponent()
    }
  }
}

@Component
struct HeaderComponent {
  build() {
    Column() {
      Text('HeaderComponent')
    }
  }
}

// 中间层组件（不需要接收数据）
@Component
struct ContentComponent {
  build() {
    Column() {
      UserProfileComponent() // 这个组件需要用户信息
      ThemeControlComponent() // 这个组件需要主题信息
    }
  }
}

@Component
struct FooterComponent {
  build() {
    Column() {
      Text('FooterComponent')
    }
  }
}

// 深层子组件消费数据
@Component
struct UserProfileComponent {
  @Consume('userInfo') userInfo: UserInfo

  build() {
    Row() {
      Image(this.userInfo.avatar)
        .width(40)
        .height(40)

      Column() {
        Text(this.userInfo.name)
          .fontSize(16)
          .fontWeight(FontWeight.Bold)

        Text(this.userInfo.role)
          .fontSize(14)
          .fontColor('#666666')
      }
    }
  }
}

@Component
struct ThemeControlComponent {
  @Consume('theme') currentTheme: string

  build() {
    Button(this.currentTheme === 'light' ? '切换到深色' : '切换到浅色')
      .onClick(() => {
      })
  }
}