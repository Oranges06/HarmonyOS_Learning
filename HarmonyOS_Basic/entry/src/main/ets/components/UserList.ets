// UserList.ets
import { UserInfo } from "../model/UserInfo"
import { UserProfile } from "./UserProfile"

@Component
export struct UserList {
  @State private userInfos: UserInfo[] = [
    {
      id: 1,
      name: '张三',
      age: 25,
      avatar: $r('app.media.default'),
      active: false,
      email: '1234@qq.com',
      intro: '简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介'
    },
    {
      id: 2,
      name: '李四',
      age: 30,
      avatar: $r('app.media.img'),
      active: false,
      email: 'qwer@qq.com',
      intro: '简介简介简介简介简介简介简11111111'
    },
    {
      id: 3,
      name: '王五',
      age: 35,
      avatar: $r('app.media.default'),
      active: false,
    },
    {
      id: 4,
      name: '李明',
      age: 30,
      avatar: $r('app.media.ming'),
      active: false,
      email: 'qwer@qq.com'
    },
    {
      id: 5,
      name: '小明',
      age: 35,
      avatar: $r('app.media.default'),
      active: true
    },
    {
      id: 6,
      name: '李明',
      age: 30,
      avatar: $r('app.media.ming'),
      active: false,
      email: 'qwer@qq.com'
    },
    {
      id: 7,
      name: '张三',
      age: 25,
      avatar: $r('app.media.default'),
      active: false,
      email: '1234@qq.com',
      intro: '简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介简介'
    },
  ];

  build() {
    List() {
      ForEach(this.userInfos, (item: UserInfo) => {
        ListItem() {
          UserProfile({ userInfo: item })
        }
      }, (item: UserInfo) => item.id.toString())
    }
    .padding(12)
  }
}