import { DataWatchExample } from "../components/DataWatchExample";

/**
 * DataWatchPage.ets
 * 简要描述：
 * 作者：橙子
 * 日期：2025/9/10
 */
@Builder
export function DataWatchPageBuilder() {
  DataWatchPage();
}

@Entry
@Component
export struct DataWatchPage {
  pathInfos: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {
      DataWatchExample()
    }.width('100%')
    .height('100%')
    .title('登录')
    .onReady((ctx: NavDestinationContext) => {
      this.pathInfos = ctx.pathStack;
    })
  }
}