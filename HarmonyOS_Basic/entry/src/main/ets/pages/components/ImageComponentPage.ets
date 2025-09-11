/**
 * ImageComponentPage.ets
 * 简要描述：图片组件页
 * 作者：橙子
 * 日期：2025/9/11
 */

import router from '@ohos.router'
import { drawing, common2D } from '@kit.ArkGraphics2D';

@Entry
@Component
struct CustomComponentPage {
  @State fontSize: number = 16
  @State textColor: string = '#000000'
  @State fontWeight: FontWeight = FontWeight.Normal
  @State textAlign: TextAlign = TextAlign.Start
  @State useAltImage: boolean = false
  @State repeatMode: ImageRepeat = ImageRepeat.XY
  private color: common2D.Color = {
    alpha: 255,
    red: 255,
    green: 0,
    blue: 0
  };
  @State DrawingColorFilterFirst: ColorFilter | undefined = undefined
  @State rotateDegree: number = 0
  @State currentBlendMode: BlendMode = BlendMode.SRC_OVER
  @State imageOpacity: number = 1.0
  @State grayscaleValue: number = 0.0
  @State useBase64Image: boolean = false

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

        Text('🖼️ Image 图片组件')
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
          // 示例1：边框与形状修饰
          Text('形状修饰').fontSize(14).fontColor('#666')
          Image($r('app.media.img'))
            .width(150)
            .height(150)
            .border({ width: 2, color: Color.Blue })
            .borderRadius(20)
            .clip(true)

          // 示例2：颜色滤镜应用
          Text('颜色滤镜').fontSize(14).fontColor('#666')
          Image($r('app.media.img'))
            .width(150)
            .height(100)
            .colorFilter(this.DrawingColorFilterFirst)
            .onClick(() => {
              this.DrawingColorFilterFirst =
                drawing.ColorFilter.createBlendModeColorFilter(this.color, drawing.BlendMode.SRC_IN);
            })

          // 示例3：加载失败处理
          Text('异常处理').fontSize(14).fontColor('#666')
          Image('https://invalid.url/demo.jpg')
            .alt($r('app.media.loading'))
            .width(120)
            .height(120)
            .onError(() => {
              this.useAltImage = true
            })

          // 示例4：动态图片切换
          Text('动态切换').fontSize(14).fontColor('#666')
          Image(this.useAltImage ? $r('app.media.img') : $r('app.media.default'))
            .width(100)
            .height(100)
            .transition({ type: TransitionType.Insert, opacity: 0.5 })

          // 示例5：背景平铺效果
          Text('平铺背景').fontSize(14).fontColor('#666')
          Image($r('app.media.img'))
            .width(300)
            .height(80)
            .objectRepeat(this.repeatMode)
            .backgroundImageSize({ width: 20, height: 20 })
          // 新增示例6：混合模式
          Text('混合模式').fontSize(14).fontColor('#666')
          Stack() {
            Image($r('app.media.img'))
              .width(200)
              .height(200)
            Image($r('app.media.default'))
              .width(200)
              .height(200)
              .blendMode(this.currentBlendMode)
          }
          .onClick(() => {
            this.currentBlendMode = (this.currentBlendMode + 1) % 15
          })

          // 新增示例7：动态变换
          Text('动态变换').fontSize(14).fontColor('#666')
          Image($r('app.media.img'))
            .width(100)
            .height(100)
            .rotate({ angle: this.rotateDegree })
            .onClick(() => {
              animateTo({ duration: 500 }, () => {
                this.rotateDegree += 90
              })
            })

          // 新增示例8：透明度控制
          Text('透明度调节').fontSize(14).fontColor('#666')
          Slider({ value: this.imageOpacity, min: 0, max: 1 })
            .onChange(value => {
              this.imageOpacity = value
            })
          Image($r('app.media.img'))
            .width(150)
            .height(150)
            .opacity(this.imageOpacity)

          // 新增示例9：Base64图片
          Text('Base64数据').fontSize(14).fontColor('#666')
          Image(this.useBase64Image ?
            'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAUAAAAFCAYAAACNbyblAAAAHElEQVQI12P4//8/w38GIAXDIBKE0DHxgljNBAAO9TXL0Y4OHwAAAABJRU5ErkJggg=='
            : $r('app.media.img'))
            .width(60)
            .height(60)
            .onClick(() => {
              this.useBase64Image = !this.useBase64Image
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