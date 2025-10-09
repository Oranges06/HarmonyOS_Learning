/**
 * 主页面 - TabBar导航结构
 */

import { router } from '@kit.ArkUI';
import window from '@ohos.window';
import { MemoListPage } from './MemoListPage';
import { SettingsPage } from './SettingsPage';
import { CategoryManagePage } from './CategoryManagePage';
import { AppConstants } from '../constants/AppConstants';

interface TabBarItem {
  text: string;
  icon: Resource;
  selectedIcon: Resource;
}

@Entry
@Component
struct MainPage {
  @State currentTabIndex: number = 0;
  @State showFloatingButton: boolean = true;
  @State refreshTrigger: number = 0;
  // TabBar配置
  private tabBarData: TabBarItem[] = [
    {
      text: '备忘录',
      icon: $r('app.media.memo'),
      selectedIcon: $r('app.media.memo')
    },
    {
      text: '分类',
      icon: $r('app.media.category'),
      selectedIcon: $r('app.media.category')
    },
    {
      text: '设置',
      icon: $r('app.media.settings'),
      selectedIcon: $r('app.media.settings')
    }
  ];

  aboutToAppear(): void {
    // 页面初始化
    this.setFullScreen();
  }

  onPageShow(): void {
    // 页面显示时触发刷新
    this.refreshTrigger = Date.now();
  }

  /**
   * 设置全屏显示
   */
  private setFullScreen(): void {
    try {
      // 使用更简单的方式设置全屏
      window.getLastWindow(getContext(this)).then((win: window.Window) => {
        win.setFullScreen(true).catch((error: Error) => {
          console.error('Set full screen failed:', error);
        });
      }).catch((error: Error) => {
        console.error('Get window failed:', error);
      });
    } catch (error) {
      console.error('Set full screen error:', error);
    }
  }

  build() {
    Stack() {
      // 主要内容区域
      Tabs({
        barPosition: BarPosition.End,
        index: this.currentTabIndex
      }) {
        // 备忘录页面
        TabContent() {
          MemoListPage({ refreshTrigger: this.refreshTrigger })
        }
        .tabBar(this.buildTabBarItem(0))

        // 分类页面
        TabContent() {
          CategoryManagePage()
        }
        .tabBar(this.buildTabBarItem(1))

        // 设置页面
        TabContent() {
          SettingsPage()
        }
        .tabBar(this.buildTabBarItem(2))
      }
      .onChange((index: number) => {
        this.currentTabIndex = index;
        // 在分类和设置页面隐藏悬浮按钮
        this.showFloatingButton = index === 0;
      })
      .animationDuration(AppConstants.ANIMATION.DURATION_NORMAL)
      .backgroundColor('transparent')

      // 悬浮添加按钮
      if (this.showFloatingButton) {
        Button() {
          Text('+')
            .fontSize(28)
            .fontColor(Color.White)
            .fontWeight(FontWeight.Bold)
        }
        .width(56)
        .height(56)
        .borderRadius(28)
        .backgroundColor($r('app.color.primary_color'))
        .shadow({
          radius: 16,
          color: 'rgba(0, 125, 255, 0.4)',
          offsetY: 4
        })
        .onClick(() => {
          this.onAddButtonClick();
        })
        .position({
          x: '100%',
          y: '100%'
        })
        .markAnchor({
          x: 72, // 按钮宽度56 + 右边距16
          y: 128 // 按钮高度56 + 底部边距16 + TabBar高度56
        })
        .animation({
          duration: AppConstants.ANIMATION.DURATION_NORMAL,
          curve: Curve.EaseInOut
        })
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.background_light'))
    .padding({
      top: $r('app.float.safe_area_top'),
      bottom: $r('app.float.safe_area_bottom')
    })
  }

  /**
   * 构建TabBar项
   */
  @Builder
  buildTabBarItem(index: number) {
    Column() {
      // 图标区域，添加背景圆圈
      Stack() {
        if (this.currentTabIndex === index) {
          Circle()
            .width(32)
            .height(32)
            .fill($r('app.color.primary_color'))
            .opacity(0.15)
        }

        Image(this.currentTabIndex === index ?
          this.tabBarData[index].selectedIcon :
          this.tabBarData[index].icon)
          .width(22)
          .height(22)
          .fillColor(this.currentTabIndex === index ?
            $r('app.color.primary_color') :
            $r('app.color.text_secondary_light'))
      }
      .width(32)
      .height(32)

      // 文本标签
      Text(this.tabBarData[index].text)
        .fontSize(11)
        .fontWeight(this.currentTabIndex === index ? FontWeight.Medium : FontWeight.Normal)
        .fontColor(this.currentTabIndex === index ?
          $r('app.color.primary_color') :
          $r('app.color.text_secondary_light'))
        .margin({ top: 4 })
        .maxLines(1)
    }
    .width('100%')
    .height('100%')
    .padding({ top: 6, bottom: 6 })
    .justifyContent(FlexAlign.Center)
    .animation({
      duration: 200,
      curve: Curve.EaseInOut
    })
  }



  /**
   * 添加按钮点击事件
   */
  private onAddButtonClick(): void {
    // 导航到添加备忘录页面
    router.pushUrl({
      url: 'pages/MemoDetailPage',
      params: {
        mode: 'add'
      }
    }).catch((error: Error) => {
      console.error('Navigate to memo detail failed:', error);
    });
  }


}