import { MyCounter } from '../components/MyCounter'

@Builder
export function CountPageBuilder() {
  CountPage();
}

@Entry
@Component
export struct CountPage {
  pathInfos: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {
      Column() {
        MyCounter()
      }
    }.width('100%')
    .height('100%')
    .title('计数器')
    .onReady((ctx: NavDestinationContext) => {
      this.pathInfos = ctx.pathStack;
    })
  }
}