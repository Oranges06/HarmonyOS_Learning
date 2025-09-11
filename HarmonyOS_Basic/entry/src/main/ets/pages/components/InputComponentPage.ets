/**
 * InputComponentPage.ets
 * 简要描述：输入框组件页
 * 作者：橙子
 * 日期：2025/9/11
 */
import router from '@ohos.router'

@Entry
@Component
struct InputComponentPage {
  @State fontSize: number = 16
  @State textColor: string = '#000000'
  @State fontWeight: FontWeight = FontWeight.Normal
  @State textAlign: TextAlign = TextAlign.Start
  // 状态变量
  @State text: string = '';
  @State passwordVisible: boolean = false;
  @State emailError: string = ''; // 邮箱专用错误提示
  @State usernameError: string = ''; // 用户名专用错误提示
  @State lengthError: string = ''; // 长度验证错误提示
  @State caretInfo: CaretOffset = { index: 0, x: 0, y: 0 };
  @State phoneNumber: string = ''
  @State searchKeyword: string = ''
  // 控制器
  controller: TextInputController = new TextInputController();
  // 邮箱正则验证
  emailRegex = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/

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

        Text('⌨️ TextInput 输入框组件')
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
          // === 1. 基础输入框（带占位符、过滤、光标控制）===
          TextInput({
            text: this.text,
            placeholder: '请输入文本...',
            controller: this.controller
          })
            .placeholderColor(Color.Gray)
            .placeholderFont({ size: 14 })
            .fontSize(16)
            .fontColor(Color.Black)
            .caretColor(Color.Blue)
            .width('90%')
            .height(50)
            .margin(10)
            .inputFilter('[a-zA-Z0-9]', (filtered) => {
              console.info('非法字符被过滤:', JSON.stringify(filtered));
            })
            .onChange((value: string) => {
              this.text = value;
            });

          // 显示输入内容
          Text(`当前输入：${this.text}`)
            .fontSize(14)
            .fontColor(Color.Gray);

          // 光标操作按钮
          Row() {
            Button('光标移至第2位')
              .onClick(() => {
                this.controller.caretPosition(2);
              });
            Button('获取光标位置')
              .onClick(() => {
                this.caretInfo = this.controller.getCaretOffset();
                console.info(`光标位置: ${JSON.stringify(this.caretInfo)}`);
              });
          }.width('90%').justifyContent(FlexAlign.SpaceAround)


          // === 2. 密码输入框（可切换显示）===
          TextInput({ placeholder: '请输入密码' })
            .type(InputType.Password)
            .showPasswordIcon(true)
            .showPassword(this.passwordVisible)
            .onSecurityStateChange((isShow: boolean) => {
              this.passwordVisible = isShow;
            })
            .maxLength(16)
            .width('90%')
            .height(50)
            .margin(10);


          // === 3. 邮箱输入（自动提示键盘）===
          TextInput({ placeholder: '请输入邮箱' })
            .showError(this.emailError)
            .onSubmit(() => {
              if (!this.emailRegex.test(this.text)) {
                this.emailError = '邮箱格式不正确';
              } else {
                this.emailError = '';
              }
            })


          // === 4. 下划线风格 + 错误提示 + 计数器 ===
          TextInput({ placeholder: '用户名' })
            .showError(this.usernameError)
            .onSubmit(() => {
              if (this.text.length < 3) {
                this.usernameError = '用户名不能少于3个字符';
              } else {
                this.usernameError = '';
              }
            })


          // === 5. 内联样式 + 自动换行（多行）===
          TextInput({ text: '这是一个长文本，会自动换行...' })
            .style(TextInputStyle.Inline)
            .wordBreak(WordBreak.BREAK_WORD)
            .width('90%')
            .height(80)
            .margin(10)
            .border({ width: 1, color: '#CCCCCC' });


          // === 6. 数字格式化输入（如手机号加空格）===
          TextInput({ placeholder: '+86 138 1234 5678' })
            .type(InputType.PhoneNumber)
            .onChange((value) => {
              // 可在此添加格式化逻辑（如每4位加空格）
            })
            .width('90%')
            .height(50)
            .margin(10);


          // === 7. 自定义清除按钮 ===
          TextInput({ placeholder: '支持自定义清除图标' })
            .cancelButton({
              style: CancelButtonStyle.CONSTANT,
              icon: {
                src: $r('app.media.icon_false'),
                size: 40,
                color: Color.Gray
              }
            })
            .width('90%')
            .height(50)
            .margin(10);
          // === 多行文本输入组件 ===
          TextArea({ placeholder: '多行输入区域' })
            .width('90%')
            .height(120)
            .maxLength(500)
            .showCounter(true)
            .onTextSelectionChange((start: number, end: number) => {
              console.info(`选中范围：${start}-${end}`)
            })

          // === 动态切换输入模式 ===
          TextInput({ placeholder: '点击切换密码可见性' })
            .type(this.passwordVisible ? InputType.Normal : InputType.Password)
            .showPasswordIcon(true)
            .onClick(() => {
              this.passwordVisible = !this.passwordVisible
            })
            .width('90%')

          // === 手机号格式化输入 ===
          TextInput({ text: this.phoneNumber })
            .type(InputType.Number)
            .maxLength(13)
            .onChange((value) => {
              // 自动添加空格格式化（344模式）
              this.phoneNumber = value.replace(/(\d{3})(\d{4})(\d{4})/, '$1 $2 $3')
            })
            .width('90%')

          // === 实时输入验证 ===
          TextInput({ placeholder: '实时长度验证（最大10字符）' })
            .showError(this.lengthError)
            .onChange((value) => {
              this.lengthError = value.length > 10 ? '超过最大长度限制' : '';
            })
        }
        .padding(20)
        .width('100%')
      }
      .layoutWeight(1)
    }
    .height('100%')
    .backgroundColor('#F2F2F7')
  }
}