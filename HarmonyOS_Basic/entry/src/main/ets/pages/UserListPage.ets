import { UserList } from '../components/UserList'

@Builder
export function UserListPageBuilder() {
  UserListPage();
}

@Entry
@Component
struct UserListPage {
  pathInfos: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {
      Column() {
        TextInput({ placeholder: '输入关键字搜索' })
          .width('90%')
          .height(40)
          .margin({ bottom: 10 })
        UserList()
      }
    }.width('100%')
    .height('100%')
    .title('用户列表')
    .onReady((ctx: NavDestinationContext) => {
      this.pathInfos = ctx.pathStack;
    })
  }
}