/**
 * 分类管理页面
 */

import { Category } from '../model/Category';
import { CategoryViewModel } from '../viewmodel/CategoryViewModel';
import { AppConstants } from '../constants/AppConstants';
import CommonUtils from '../utils/CommonUtils';
import { ThemeManager } from '../utils/ThemeManager';

@Entry
@Component
export struct CategoryManagePage {
  @State private viewModel: CategoryViewModel = new CategoryViewModel();
  @State private themeManager: ThemeManager = ThemeManager.getInstance();

  aboutToAppear(): void {
    this.viewModel.loadCategories();
  }

  build() {
    Column() {
      // 顶部工具栏
      this.buildToolbar()
      
      // 分类列表
      this.buildCategoryList()
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F1F3F5')
  }

  /**
   * 构建顶部工具栏
   */
  @Builder
  buildToolbar() {
    Row() {
      Text('分类管理')
        .fontSize(this.themeManager.getScaledFontSize(AppConstants.FONT_SIZE.TITLE))
        .fontWeight(FontWeight.Bold)
        .fontColor(this.themeManager.getPrimaryTextColor())

      Blank()

      Button() {
        Text('+')
          .fontSize(20)
          .fontColor('#007AFF')
      }
      .backgroundColor(Color.Transparent)
      .onClick(() => {
        this.openAddDialog();
      })
    }
    .width('100%')
    .height(56)
    .padding({
      left: 16,
      right: 16
    })
    .backgroundColor(Color.White)
  }

  /**
   * 构建分类列表
   */
  @Builder
  buildCategoryList() {
    if (this.viewModel.isLoading) {
      // 加载中状态
      Column() {
        LoadingProgress()
          .width(32)
          .height(32)
          .color('#007AFF')

        Text('加载中...')
          .fontSize(14)
          .fontColor('#666666')
          .margin({ top: 16 })
      }
      .width('100%')
      .layoutWeight(1)
      .justifyContent(FlexAlign.Center)
    } else if (this.viewModel.categories.length === 0) {
      // 空状态
      Column() {
        Text('📂')
          .fontSize(64)
          .opacity(0.6)

        Text('暂无分类')
          .fontSize(16)
          .fontColor('#666666')
          .margin({ top: 16 })

        Text('点击右上角按钮添加第一个分类')
          .fontSize(14)
          .fontColor('#999999')
          .margin({ top: 8 })
      }
      .width('100%')
      .layoutWeight(1)
      .justifyContent(FlexAlign.Center)
    } else {
      // 分类列表
      List() {
        ForEach(this.viewModel.categories, (category: Category) => {
          ListItem() {
            this.buildCategoryCard(category)
          }
          .swipeAction({
            end: this.buildSwipeActions(category)
          })
        }, (category: Category) => category.id)
      }
      .layoutWeight(1)
      .width('100%')
      .padding({
        left: 16,
        right: 16,
        top: 8,
        bottom: 16
      })
    }
  }

  /**
   * 构建分类卡片
   */
  @Builder
  buildCategoryCard(category: Category) {
    Row() {
      // 分类图标
      Text(category.icon)
        .fontSize(24)
        .width(40)
        .height(40)
        .textAlign(TextAlign.Center)
        .backgroundColor(category.color + '20')
        .borderRadius(20)
        .margin({ right: 16 })

      // 分类信息
      Column() {
        Text(category.name)
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .fontColor('#333333')
          .alignSelf(ItemAlign.Start)

        Text(CommonUtils.formatTime(category.createTime))
          .fontSize(12)
          .fontColor('#999999')
          .margin({ top: 4 })
          .alignSelf(ItemAlign.Start)
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)

      // 颜色指示器
      Circle()
        .width(12)
        .height(12)
        .fill(category.color)
    }
    .width('100%')
    .padding({
      left: 16,
      right: 16,
      top: 12,
      bottom: 12
    })
    .backgroundColor(Color.White)
    .borderRadius(8)
    .margin({
      bottom: 8
    })
    .shadow({
      radius: 2,
      color: 'rgba(0, 0, 0, 0.1)',
      offsetY: 1
    })
    .onClick(() => {
      this.openEditDialog(category);
    })
  }

  /**
   * 构建滑动操作
   */
  @Builder
  buildSwipeActions(category: Category) {
    Row() {
      // 编辑按钮
      Column() {
        Text('编辑')
          .fontSize(14)
          .fontColor(Color.White)
      }
      .width(72)
      .height('100%')
      .justifyContent(FlexAlign.Center)
      .backgroundColor('#007AFF')
      .onClick(() => {
        this.openEditDialog(category);
      })

      // 删除按钮
      Column() {
        Text('删除')
          .fontSize(14)
          .fontColor(Color.White)
      }
      .width(72)
      .height('100%')
      .justifyContent(FlexAlign.Center)
      .backgroundColor('#FF3B30')
      .onClick(() => {
        this.showDeleteConfirmDialog(category);
      })
    }
  }



  /**
   * 打开添加分类弹窗
   */
  private openAddDialog(): void {
    const categoryNames = ['工作', '生活', '学习', '娱乐', '健康', '旅行', '购物', '其他'];
    
    this.getUIContext().showTextPickerDialog({
      range: categoryNames,
      selected: 0,
      canLoop: false,
      onAccept: (value: TextPickerResult) => {
        const selectedName = value.value as string;
        this.addCategory(selectedName);
      },
      onChange: (value: TextPickerResult) => {
        // 选择改变时的回调
      }
    });
  }

  /**
   * 打开编辑分类弹窗
   */
  private openEditDialog(category: Category): void {
    const categoryNames = ['工作', '生活', '学习', '娱乐', '健康', '旅行', '购物', '其他'];
    const currentIndex = categoryNames.indexOf(category.name);
    
    this.getUIContext().showTextPickerDialog({
      range: categoryNames,
      selected: currentIndex >= 0 ? currentIndex : 0,
      canLoop: false,
      onAccept: (value: TextPickerResult) => {
        const selectedName = value.value as string;
        this.editCategory(category.id, selectedName);
      },
      onChange: (value: TextPickerResult) => {
        // 选择改变时的回调
      }
    });
  }

  /**
   * 添加分类
   */
  private async addCategory(name: string): Promise<void> {
    try {
      const colors = ['#007AFF', '#34C759', '#FF9500', '#FF3B30', '#5856D6', '#AF52DE', '#FF2D92', '#A2845E'];
      const icons = ['📝', '💼', '👤', '📚', '🏠', '✈️', '🎯', '💡'];
      const randomColor = colors[Math.floor(Math.random() * colors.length)];
      const randomIcon = icons[Math.floor(Math.random() * icons.length)];
      
      await this.viewModel.addCategory(name, randomColor, randomIcon);
      
      this.getUIContext().getPromptAction().showToast({
        message: '分类添加成功'
      });
    } catch (error) {
      console.error('Add category failed:', error);
      this.getUIContext().getPromptAction().showToast({
        message: '添加失败，请重试'
      });
    }
  }

  /**
   * 编辑分类
   */
  private async editCategory(categoryId: string, newName: string): Promise<void> {
    try {
      const category = this.viewModel.categories.find(c => c.id === categoryId);
      if (category) {
        await this.viewModel.updateCategory(categoryId, newName, category.color, category.icon);
        
        this.getUIContext().getPromptAction().showToast({
          message: '分类修改成功'
        });
      }
    } catch (error) {
      console.error('Edit category failed:', error);
      this.getUIContext().getPromptAction().showToast({
        message: '修改失败，请重试'
      });
    }
  }

  /**
   * 显示删除确认对话框
   */
  private showDeleteConfirmDialog(category: Category): void {
    this.getUIContext().showAlertDialog({
      message: `确定要删除分类"${category.name}"吗？`,
      autoCancel: true,
      alignment: DialogAlignment.Center,
      offset: { dx: 0, dy: -20 },
      gridCount: 4,
      buttons: [
        {
          value: '取消',
          action: () => {
          }
        },
        {
          value: '删除',
          fontColor: '#FF3B30',
          action: async () => {
            try {
              await this.viewModel.deleteCategory(category.id);
            } catch (error) {
              console.error('Delete category failed:', error);
            }
          }
        }
      ]
    });
  }
}