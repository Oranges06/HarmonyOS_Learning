/**
 * ExplictAnimationPage.ets
 * 简要描述：
 * 作者：橙子
 * 日期：2025/9/23
 */

@Entry
@Component
struct DemoPage{
  @State isMoved:boolean = false
  @State rotateAngle:number = 0
  @State scaleValue: number = 1 // 缩放状态：1为正常，1.3为心跳膨胀

  build() {
    Navigation(){
      Column({space:16}){
        Text('显示动画演示')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)

        Button('改变位置').onClick(()=>{
          this.isMoved = !this.isMoved
        })

        Circle({width: 60 ,height:60})
          .fill('#ff4fa9e3')
          .translate({x:this.isMoved ? 100 : 0,y:0 }) // 位移变化
          .animation({
            duration:1000,
            curve:Curve.Smooth // 缓动函数
          })
        Rect({width: 60 ,height:60})
          .fill(this.isMoved ? Color.Red : Color.Blue)
          .translate({ x: this.isMoved ? 100 : 0, y: 0 })
          .animation({
            duration: 1000,
            curve: Curve.Smooth
          })
        Button('角度变化').onClick(()=>{
          this.rotateAngle = 180
        })
          .margin(50)
          .rotate({angle:this.rotateAngle})
          .animation({
            duration:1200,
            curve:Curve.Friction, // 阻尼动画
            delay: 500,
            iterations: -1, // 设置-1表示动画无限循环
            playMode: PlayMode.Alternate, // 播放模式，循环播放
            expectedFrameRateRange:{
              min:20,
              max:120,
              expected:90
            }
          })

        Text('心跳动画').fontSize(20).fontWeight(FontWeight.Bold).padding(10)
        Text('❤️')
          .fontSize(60)
          .scale({ x: this.scaleValue, y: this.scaleValue })
          .animation({
            duration: 1000,
            curve: Curve.Friction,
            delay: 500,
            iterations: -1,                   // 无限循环
            playMode: PlayMode.Alternate,
            expectedFrameRateRange: {
              min: 20,
              max: 120,
              expected: 90
            }
          })
          .onAppear(()=>{
            // 出现后触发动画：切换状态
            setInterval(()=>{
              this.scaleValue =this.scaleValue === 1 ? 1.3 : 1
            },1200)
          })
      }
      .padding(16)
    }
    .title('显式动画')
    .titleMode(NavigationTitleMode.Mini)
    .hideBackButton(false)
    .navBarWidth('100%')
    .navBarPosition(NavBarPosition.Start)
  }
}