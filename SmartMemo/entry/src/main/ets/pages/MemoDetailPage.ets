/**
 * 备忘录详情页面
 */

import { router } from '@kit.ArkUI';
import window from '@ohos.window';
import { MemoItem } from '../model/MemoItem';
import { StorageService } from '../service/StorageService';
import { ThemeManager } from '../utils/ThemeManager';
import { AppConstants } from '../constants/AppConstants';
import { Category } from '../model/Category';
import { CategoryService } from '../service/CategoryService';

@Entry
@Component
export struct MemoDetailPage {
  @State private memo: MemoItem = new MemoItem();
  @State private isEditMode: boolean = false;
  @State private themeManager: ThemeManager = ThemeManager.getInstance();
  @State private storageService: StorageService = StorageService.getInstance();
  @State private categoryService: CategoryService = CategoryService.getInstance();
  @State private title: string = '';
  @State private content: string = '';

  @State private isSaving: boolean = false;
  @State private categories: Category[] = [];
  @State private selectedCategory: Category | null = null;

  private routerParams: Record<string, Object> = {};

  aboutToAppear(): void {
    this.routerParams = router.getParams() as Record<string, Object>;
    this.initializePage();
    this.loadCategories();
    this.setFullScreen();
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
    Column() {
      // 顶部工具栏
      this.buildToolbar()

      // 主要内容区域
      Scroll() {
        Column() {
          // 标题输入
          this.buildTitleInput()

          // 内容输入
          this.buildContentInput()

          // 分类选择
          this.buildCategorySection()

          // 提醒设置
          this.buildReminderSection()
        }
        .padding(AppConstants.SPACING.MEDIUM)
      }
      .layoutWeight(1)

      // 底部操作栏
      this.buildBottomActions()


    }
    .width('100%')
    .height('100%')
    .backgroundColor(this.themeManager.getBackgroundColor())
    .padding({
      top: $r('app.float.safe_area_top'),
      bottom: $r('app.float.safe_area_bottom')
    })
  }

  /**
   * 构建顶部工具栏
   */
  @Builder
  buildToolbar() {
    Row() {
      // 返回按钮
      Button() {
        Image($r('app.media.arrow_left'))
          .width(24)
          .height(24)
          .fillColor(this.themeManager.getPrimaryTextColor())
      }
      .backgroundColor(Color.Transparent)
      .onClick(() => {
        this.onBackPressed();
      })

      Text(this.isEditMode ? '编辑备忘录' : '新建备忘录')
        .fontSize(this.themeManager.getScaledFontSize(AppConstants.FONT_SIZE.TITLE))
        .fontWeight(FontWeight.Medium)
        .fontColor(this.themeManager.getPrimaryTextColor())
        .margin({ left: AppConstants.SPACING.MEDIUM })

      Blank()

      // 保存按钮
      Button() {
        if (this.isSaving) {
          LoadingProgress()
            .width(20)
            .height(20)
            .color(this.themeManager.getPrimaryColor())
        } else {
          Image($r('app.media.save'))
            .width(24)
            .height(24)
            .fillColor(this.themeManager.getPrimaryColor())
        }
      }
      .backgroundColor(Color.Transparent)
      .enabled(!this.isSaving)
      .onClick(() => {
        this.saveMemo();
      })
    }
    .width('100%')
    .height(AppConstants.UI.HEADER_HEIGHT)
    .padding({
      left: AppConstants.SPACING.MEDIUM,
      right: AppConstants.SPACING.MEDIUM
    })
  }

  /**
   * 构建标题输入
   */
  @Builder
  buildTitleInput() {
    Column() {
      Text('标题')
        .fontSize(this.themeManager.getScaledFontSize(AppConstants.FONT_SIZE.MEDIUM))
        .fontColor(this.themeManager.getSecondaryTextColor())
        .alignSelf(ItemAlign.Start)

      TextInput({
        placeholder: '请输入备忘录标题...',
        text: this.title
      })
        .fontSize(this.themeManager.getScaledFontSize(AppConstants.FONT_SIZE.LARGE))
        .fontColor(this.themeManager.getPrimaryTextColor())
        .backgroundColor(this.themeManager.getSurfaceColor())
        .borderRadius(AppConstants.UI.BORDER_RADIUS_MEDIUM)
        .padding(AppConstants.SPACING.MEDIUM)
        .margin({ top: AppConstants.SPACING.SMALL })
        .onChange((value: string) => {
          this.title = value;
        })
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
    .margin({ bottom: AppConstants.SPACING.LARGE })
  }

  /**
   * 构建内容输入
   */
  @Builder
  buildContentInput() {
    Column() {
      Text('内容')
        .fontSize(this.themeManager.getScaledFontSize(AppConstants.FONT_SIZE.MEDIUM))
        .fontColor(this.themeManager.getSecondaryTextColor())
        .alignSelf(ItemAlign.Start)

      TextArea({
        placeholder: '请输入备忘录内容...',
        text: this.content
      })
        .fontSize(this.themeManager.getScaledFontSize(AppConstants.FONT_SIZE.MEDIUM))
        .fontColor(this.themeManager.getPrimaryTextColor())
        .backgroundColor(this.themeManager.getSurfaceColor())
        .borderRadius(AppConstants.UI.BORDER_RADIUS_MEDIUM)
        .padding(AppConstants.SPACING.MEDIUM)
        .margin({ top: AppConstants.SPACING.SMALL })
        .height(200)
        .onChange((value: string) => {
          this.content = value;
        })
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
    .margin({ bottom: AppConstants.SPACING.LARGE })
  }


  /**
   * 构建分类选择
   */
  @Builder
  buildCategorySection() {
    Row() {
      Text('分类')
        .fontSize(this.themeManager.getScaledFontSize(AppConstants.FONT_SIZE.MEDIUM))
        .fontColor(this.themeManager.getSecondaryTextColor())

      Blank()

      Button() {
        Row() {
          if (this.selectedCategory) {
            // 显示分类图标和颜色
            Text(this.selectedCategory.icon)
              .fontSize(16)
              .margin({ right: AppConstants.SPACING.SMALL })

            Text(this.selectedCategory.name)
              .fontSize(this.themeManager.getScaledFontSize(AppConstants.FONT_SIZE.MEDIUM))
              .fontColor(this.selectedCategory.color)
          } else {
            Text('📂')
              .fontSize(16)
              .margin({ right: AppConstants.SPACING.SMALL })

            Text('选择分类')
              .fontSize(this.themeManager.getScaledFontSize(AppConstants.FONT_SIZE.MEDIUM))
              .fontColor(this.themeManager.getSecondaryTextColor())
              .margin({ left: AppConstants.SPACING.SMALL })
          }

          Image($r('app.media.arrow_right'))
            .width(16)
            .height(16)
            .fillColor(this.themeManager.getSecondaryTextColor())
            .margin({ left: AppConstants.SPACING.SMALL })
        }
      }
      .backgroundColor(this.themeManager.getSurfaceColor())
      .borderRadius(AppConstants.UI.BORDER_RADIUS_MEDIUM)
      .padding({
        left: AppConstants.SPACING.MEDIUM,
        right: AppConstants.SPACING.MEDIUM,
        top: AppConstants.SPACING.SMALL,
        bottom: AppConstants.SPACING.SMALL
      })
      .onClick(() => {
        this.showCategorySelectionDialog();
      })
    }
    .width('100%')
    .margin({ bottom: AppConstants.SPACING.LARGE })
  }

  /**
   * 构建提醒设置
   */
  @Builder
  buildReminderSection() {
    Row() {
      Text('提醒时间')
        .fontSize(this.themeManager.getScaledFontSize(AppConstants.FONT_SIZE.MEDIUM))
        .fontColor(this.themeManager.getSecondaryTextColor())

      Blank()

      Button() {
        Row() {
          Image($r('app.media.alarm'))
            .width(16)
            .height(16)
            .fillColor(this.memo.reminderTime ? this.themeManager.getPrimaryColor() : this.themeManager.getSecondaryTextColor())

          Text(this.memo.reminderTime ? this.formatReminderTime(this.memo.reminderTime) : '设置提醒')
            .fontSize(this.themeManager.getScaledFontSize(AppConstants.FONT_SIZE.MEDIUM))
            .fontColor(this.memo.reminderTime ? this.themeManager.getPrimaryColor() : this.themeManager.getSecondaryTextColor())
            .margin({ left: AppConstants.SPACING.SMALL })

          Image($r('app.media.arrow_right'))
            .width(16)
            .height(16)
            .fillColor(this.themeManager.getSecondaryTextColor())
            .margin({ left: AppConstants.SPACING.SMALL })
        }
      }
      .backgroundColor(this.themeManager.getSurfaceColor())
      .borderRadius(AppConstants.UI.BORDER_RADIUS_MEDIUM)
      .padding({
        left: AppConstants.SPACING.MEDIUM,
        right: AppConstants.SPACING.MEDIUM,
        top: AppConstants.SPACING.SMALL,
        bottom: AppConstants.SPACING.SMALL
      })
      .onClick(() => {
        this.showReminderSelectionDialog();
      })
    }
    .width('100%')
    .margin({ bottom: AppConstants.SPACING.LARGE })
  }


  /**
   * 构建底部操作栏
   */
  @Builder
  buildBottomActions() {
    Row() {
      // 取消按钮
      Button('取消')
        .fontSize(this.themeManager.getScaledFontSize(AppConstants.FONT_SIZE.MEDIUM))
        .fontColor(this.themeManager.getSecondaryTextColor())
        .backgroundColor(this.themeManager.getSurfaceColor())
        // .backgroundColor(Color.Transparent)
        .borderWidth(1)
        .borderColor(this.themeManager.getDividerColor())
        .borderRadius(AppConstants.UI.BORDER_RADIUS_MEDIUM)
        .layoutWeight(1)
        .height(AppConstants.UI.BUTTON_HEIGHT)
        .onClick(() => {
          this.onBackPressed();
        })

      Blank()
        .width(AppConstants.SPACING.MEDIUM)

      // 保存按钮
      Button('保存')
        .fontSize(this.themeManager.getScaledFontSize(AppConstants.FONT_SIZE.MEDIUM))
        .fontColor(Color.White)
        .backgroundColor(this.themeManager.getPrimaryColor())
        .borderRadius(AppConstants.UI.BORDER_RADIUS_MEDIUM)
        .layoutWeight(1)
        .height(AppConstants.UI.BUTTON_HEIGHT)
        .enabled(!this.isSaving)
        .onClick(() => {
          this.saveMemo();
        })
    }
    .width('100%')
    .padding(AppConstants.SPACING.MEDIUM)
    // .backgroundColor(this.themeManager.getSurfaceColor())
  }

  /**
   * 初始化页面
   */
  private async initializePage(): Promise<void> {
    const mode = this.routerParams['mode'] as string;
    this.isEditMode = mode === 'edit';

    if (this.isEditMode) {
      const memoId = this.routerParams['memoId'] as string;
      await this.loadMemo(memoId);
    }

    this.title = this.memo.title;
    this.content = this.memo.content;
    
    // 设置选中的分类
    if (this.memo.categoryId) {
      this.selectedCategory = this.categories.find(cat => cat.id === this.memo.categoryId) || null;
    }
  }

  /**
   * 加载分类列表
   */
  private async loadCategories(): Promise<void> {
    try {
      this.categories = await this.categoryService.loadCategories();
    } catch (error) {
      console.error('Load categories failed:', error);
    }
  }

  /**
   * 加载备忘录
   */
  private async loadMemo(memoId: string): Promise<void> {
    try {
      const memos = await this.storageService.loadMemos();
      const foundMemo = memos.find(m => m.id === memoId);
      if (foundMemo) {
        this.memo = foundMemo;
      }
    } catch (error) {
      console.error('Load memo failed:', error);
    }
  }

  /**
   * 保存备忘录
   */
  private async saveMemo(): Promise<void> {
    if (!this.title.trim()) {
      this.getUIContext().showAlertDialog({
        message: '请输入备忘录标题',
        autoCancel: true,
        alignment: DialogAlignment.Center,
        offset: { dx: 0, dy: -20 },
        gridCount: 4,
        buttons: [
          {
            value: '确定',
            action: () => {}
          }
        ]
      });
      return;
    }

    this.isSaving = true;

    try {
      this.memo.title = this.title.trim();
      this.memo.content = this.content.trim();
      this.memo.categoryId = this.selectedCategory?.id || '';
      this.memo.updateTimeStamp();

      await this.storageService.saveMemo(this.memo);

      // 返回上一页
      router.back();
    } catch (error) {
      console.error('Save memo failed:', error);
      this.getUIContext().showAlertDialog({
        message: '保存失败，请重试',
        autoCancel: true,
        alignment: DialogAlignment.Center,
        offset: { dx: 0, dy: -20 },
        gridCount: 4,
        buttons: [
          {
            value: '确定',
            action: () => {}
          }
        ]
      });
    } finally {
      this.isSaving = false;
    }
  }

  /**
   * 返回上一页
   */
  private onBackPressed(): void {
    if (this.hasUnsavedChanges()) {
      this.getUIContext().showAlertDialog({
        message: '有未保存的更改，确定要退出吗？',
        autoCancel: true,
        alignment: DialogAlignment.Center,
        offset: { dx: 0, dy: -20 },
        gridCount: 4,
        buttons: [
          {
            value: '取消',
            action: () => {}
          },
          {
            value: '退出',
            fontColor: '#FF3B30',
            action: () => {
              router.back();
            }
          }
        ]
      });
    } else {
      router.back();
    }
  }

  /**
   * 检查是否有未保存的更改
   */
  private hasUnsavedChanges(): boolean {
    const currentCategoryId = this.selectedCategory?.id || '';
    return this.title !== this.memo.title ||
           this.content !== this.memo.content ||
           currentCategoryId !== this.memo.categoryId;
  }


  /**
   * 格式化提醒时间
   */
  private formatReminderTime(timestamp: number): string {
    const date = new Date(timestamp);
    const now = new Date();
    const today = new Date(now.getFullYear(), now.getMonth(), now.getDate());
    const reminderDate = new Date(date.getFullYear(), date.getMonth(), date.getDate());

    const timeStr = `${date.getHours().toString().padStart(2, '0')}:${date.getMinutes().toString().padStart(2, '0')}`;

    if (reminderDate.getTime() === today.getTime()) {
      return `今天 ${timeStr}`;
    } else if (reminderDate.getTime() === today.getTime() + 24 * 60 * 60 * 1000) {
      return `明天 ${timeStr}`;
    } else {
      return `${date.getMonth() + 1}/${date.getDate()} ${timeStr}`;
    }
  }

  /**
   * 显示提醒时间选择对话框
   */
  private showReminderSelectionDialog(): void {
    const reminderOptions = ['今天 09:00', '明天 09:00', '后天 09:00', '清除提醒'];
    
    this.getUIContext().showTextPickerDialog({
      range: reminderOptions,
      selected: 0,
      canLoop: false,
      onAccept: (value: TextPickerResult) => {
        const selectedIndex = value.index as number;
        if (selectedIndex === 3) {
          // 清除提醒
          this.memo.reminderTime = 0;
        } else {
          // 设置提醒时间
          this.setReminderTime(selectedIndex);
        }
      },
      onChange: (value: TextPickerResult) => {
        // 选择改变时的回调
      }
    });
  }

  /**
   * 设置提醒时间
   */
  private setReminderTime(daysFromNow: number): void {
    const now = new Date();
    const reminderTime = new Date(now.getFullYear(), now.getMonth(), now.getDate() + daysFromNow, 9, 0); // 默认上午9点
    
    this.memo.reminderTime = reminderTime.getTime();
  }

  /**
   * 显示分类选择对话框
   */
  private showCategorySelectionDialog(): void {
    // 构建分类选项数组
    const categoryOptions: string[] = ['无分类'];
    const categoryMap: (Category | null)[] = [null]; // 对应的分类对象
    
    this.categories.forEach(category => {
      categoryOptions.push(`${category.icon} ${category.name}`);
      categoryMap.push(category);
    });
    
    // 找到当前选中分类的索引
    let selectedIndex = 0;
    if (this.selectedCategory) {
      const index = categoryMap.findIndex(cat => cat?.id === this.selectedCategory?.id);
      if (index >= 0) {
        selectedIndex = index;
      }
    }
    
    this.getUIContext().showTextPickerDialog({
      range: categoryOptions,
      selected: selectedIndex,
      canLoop: false,
      onAccept: (value: TextPickerResult) => {
        const selectedIndex = value.index as number;
        this.selectedCategory = categoryMap[selectedIndex];
      },
      onChange: (value: TextPickerResult) => {
        // 选择改变时的回调
      }
    });
  }
}