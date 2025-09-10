import { UserInfo } from "../model/UserInfo"
import pasteboard from '@ohos.pasteboard';
import promptAction from '@ohos.promptAction';

@Component
export struct UserProfile {
  @State userInfo: UserInfo = {
    id: 1,
    name: 'cry',
    age: 21,
    avatar: $r('app.media.default'),
    active: true,
  }

  private copyToClipboard(text: string): void {
    try {
      // 获取系统剪贴板实例
      let systemPasteboard = pasteboard.getSystemPasteboard();

      // 创建纯文本类型的 PasteData
      let pasteData = pasteboard.createData(pasteboard.MIMETYPE_TEXT_PLAIN, text);

      // 写入剪贴板
      systemPasteboard.setData(pasteData)
        .then(() => {
          console.info('✅ 文本已成功写入剪贴板');
          promptAction.showToast({ message: '已复制' });
        })
        .catch((err: Error) => {
          console.error('❌ 写入剪贴板失败:', err.message);
        });
    } catch (error) {
      console.error('❌ 调用剪贴板失败:', error);
    }
  }

  build() {
    Row() {
      Image(this.userInfo.avatar)
        .width(72)
        .height(72)
        .borderRadius(36)
        .margin({ bottom: 10 })
      Column() {
        Text(`姓名：${this.userInfo.name}`)
          .fontSize(18)
          .fontWeight(500)
          .margin({ bottom: 4 })
        Text(`年龄：${this.userInfo.age}`)
          .fontSize(16)
          .margin({ bottom: 4 })
        if (this.userInfo.email) {
          Text(`邮箱：${this.userInfo.email}`)
            .fontSize(16)
            .margin({ bottom: 8 })
        }
        if (this.userInfo.intro) {
          Text(`简介：${this.userInfo.intro}`)
            .fontSize(14)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .maxLines(1)
            .width('100%')
            .lineHeight(18)
            .onClick(() => {
              this.copyToClipboard(this.userInfo.intro || '');
            })
            .hoverEffect(HoverEffect.Scale)
        }
      }.width(120).alignItems(HorizontalAlign.Start)

      Button(this.userInfo.active ? '禁用用户' : '启用用户')
        .onClick(() => {
          this.userInfo.active = !this.userInfo.active
        })
        .backgroundColor(this.userInfo.active ? '#ff4d4f' : '#1677ff')
        .fontColor(Color.White)
        .width(120)
        .height(40)
        .borderRadius(20)
    }
    .width('100%')
    .padding(15)
    .margin({ bottom: 10 })
    .backgroundColor(Color.White)
    .borderRadius(16)
    .shadow({
      radius: 8,
      color: '#1a000000',
      offsetX: 0,
      offsetY: 4
    })
  }
}