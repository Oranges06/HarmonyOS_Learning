# SmartMemo 深度技术分析

## 🏗️ 宏观实现思路

### 1. 项目整体架构设计理念

SmartMemo采用"分层架构 + 模块化设计"的整体思路，将备忘录应用的核心功能拆解为四个层次：

**应用架构蓝图：**

```mermaid
graph TB
    A[用户界面层 UI Layer] --> B[业务逻辑层 Business Layer]
    B --> C[数据服务层 Service Layer]
    C --> D[持久化层 Persistence Layer]
    
    A1[页面组件 Pages] --> A2[可复用组件 Components]
    B1[视图模型 ViewModels] --> B2[业务规则 Business Rules]
    C1[存储服务 StorageService] --> C2[主题服务 ThemeManager]
    D1[本地存储 Preferences] --> D2[系统服务 System APIs]
    
    A --> A1
    A --> A2
    B --> B1
    B --> B2
    C --> C1
    C --> C2
    D --> D1
    D --> D2
```

### 2. 备忘录功能实现的核心思路

**数据流设计：**

```
用户操作 → 界面响应 → 业务处理 → 数据持久化 → 状态更新 → 界面刷新
```

**核心功能模块划分：**

- **备忘录管理**：增删改查、搜索、分类、排序
- **提醒系统**：定时提醒、智能提醒
- **主题系统**：深浅色主题、字体缩放
- **数据同步**：本地存储、备份恢复

### 3. 项目实际架构特点

**基于实际代码的架构分析：**

- **MVVM模式**：MemoListViewModel负责业务逻辑，页面组件负责UI展示
- **单例模式**：StorageService和ThemeManager使用单例确保全局唯一
- **观察者模式**：使用@Observed和@Track实现响应式数据绑定

**实际模块划分：**
```
src/main/ets/
├── entryability/          # 应用入口（EntryAbility）
├── pages/                 # 页面组件（MemoListPage等）
├── viewmodel/             # 业务逻辑（MemoListViewModel）
├── model/                 # 数据模型（MemoItem）
├── service/               # 数据服务（StorageService）
├── utils/                 # 工具类（ThemeManager）
└── constants/             # 常量定义（AppConstants）
```

## 🏗️ 全局架构实现

### 1. Stage模型架构设计

```mermaid
graph TD
    A[应用入口 EntryAbility] --> B[窗口管理 WindowStage]
    B --> C[页面加载 loadContent]
    C --> D[SplashPage 启动页]
    D --> E[MainPage 主容器]
    E --> F[MemoListPage 列表页]
    E --> G[CategoryPage 分类页]
    E --> H[SettingsPage 设置页]
    F --> I[MemoDetailPage 详情页]
    
    J[数据层 Model] --> K[业务层 ViewModel]
    K --> L[视图层 View]
    M[服务层 Service] --> N[持久化 Storage]
    O[工具层 Utils] --> P[主题管理 ThemeManager]
```

### 2. 核心架构实现原理

**MVVM数据绑定机制：**
```typescript
// Model层 - 响应式数据模型
@Observed
class MemoItem {
    @Track id: string
    @Track title: string
    @Track updateTime: number  // 时间戳管理
}

// ViewModel层 - 业务逻辑处理
class MemoListViewModel {
    @State memoList: MemoItem[] = []
    
    // 时间处理逻辑
    updateMemoTime(memoId: string): void {
        const memo = this.findMemo(memoId)
        memo.updateTime = Date.now()  // 使用系统时间戳
        this.saveToStorage()
    }
}

// View层 - UI响应更新
@Component
struct MemoListPage {
    @State viewModel: MemoListViewModel
    
    build() {
        List() {
            ForEach(this.viewModel.memoList, (memo) => {
                ListItem() {
                    MemoCard({ memo: memo })
                }
            })
        }
    }
}
```

## ⏰ 微观视角：时间处理实现

### 1. 时间戳管理系统

**时间数据模型设计：**
```typescript
export class MemoItem {
    @Track id: string = this.generateId()
    @Track createTime: number = Date.now()  // 创建时间
    @Track updateTime: number = Date.now()  // 最后更新时间
    @Track reminderTime?: number           // 提醒时间（可选）
    
    // 时间ID生成策略：时间戳+随机数确保唯一性
    private generateId(): string {
        return `memo_${Date.now()}_${Math.random().toString(36).substr(2, 9)}`
    }
    
    // 时间格式化显示
    getDisplayTime(): string {
        return this.formatTimestamp(this.updateTime)
    }
    
    // 智能时间显示（刚刚、几分钟前、今天、昨天等）
    private formatTimestamp(timestamp: number): string {
        const now = Date.now()
        const diff = now - timestamp
        
        if (diff < 60000) return '刚刚'
        if (diff < 3600000) return `${Math.floor(diff / 60000)}分钟前`
        if (diff < 86400000) return `${Math.floor(diff / 3600000)}小时前`
        
        return new Date(timestamp).toLocaleDateString()
    }
}
```

### 2. 提醒时间处理

**提醒系统架构：**
```typescript
export class ReminderService {
    private static instance: ReminderService
    
    // 单例模式确保全局唯一提醒管理
    static getInstance(): ReminderService {
        if (!ReminderService.instance) {
            ReminderService.instance = new ReminderService()
        }
        return ReminderService.instance
    }
    
    // 设置备忘录提醒
    async setReminder(memo: MemoItem, reminderTime: number): Promise<void> {
        if (reminderTime <= Date.now()) {
            throw new Error('提醒时间必须晚于当前时间')
        }
        
        memo.reminderTime = reminderTime
        await this.scheduleNotification(memo)
    }
    
    // 调度系统通知
    private async scheduleNotification(memo: MemoItem): Promise<void> {
        // 使用HarmonyOS提醒服务
        try {
            const reminderRequest: reminder.ReminderRequest = {
                reminderType: reminder.ReminderType.ALARM,
                triggerTime: memo.reminderTime!
            }
            
            await reminder.publishReminder(reminderRequest)
        } catch (error) {
            console.error('设置提醒失败:', error)
        }
    }
}
```

## 🧭 微观视角：导航系统实现

### 1. 路由导航架构

**页面路由配置：**
```json
{
  "src": [
    "pages/SplashPage",      // 启动页 - 应用初始化
    "pages/MainPage",         // 主页面 - Tab容器
    "pages/MemoListPage",     // 备忘录列表
    "pages/MemoDetailPage",   // 备忘录详情（支持编辑）
    "pages/SettingsPage"      // 设置页面
  ]
}
```

**导航栈管理实现：**
```typescript
export class NavigationService {
    // 页面跳转封装
    static async navigateTo(url: string, params?: object): Promise<void> {
        try {
            if (params) {
                // 带参数跳转
                await router.pushUrl({
                    url: url,
                    params: params
                })
            } else {
                // 简单跳转
                await router.pushUrl({ url: url })
            }
        } catch (error) {
            console.error('导航失败:', error)
            // 降级处理：尝试replaceUrl
            await router.replaceUrl({ url: url })
        }
    }
    
    // 返回上一页
    static async goBack(): Promise<void> {
        if (router.canGoBack()) {
            await router.back()
        } else {
            // 无法返回时跳转到主页
            await router.clear()
            await router.replaceUrl({ url: 'pages/MainPage' })
        }
    }
    
    // Tab页面切换
    static switchTab(tabIndex: number): void {
        // 通过事件总线通知MainPage切换Tab
        EventBus.emit('tabChange', { index: tabIndex })
    }
}
```

### 2. 参数传递机制

**详情页参数接收：**
```typescript
@Component
struct MemoDetailPage {
    // 通过路由参数接收备忘录ID
    @State memoId: string = ''
    
    aboutToAppear(): void {
        // 解析路由参数
        const params = router.getParams() as { memoId: string }
        if (params?.memoId) {
            this.memoId = params.memoId
            this.loadMemoData()
        }
    }
    
    private async loadMemoData(): Promise<void> {
        const storageService = StorageService.getInstance()
        this.memo = await storageService.getMemoById(this.memoId)
    }
}
```

## 🎨 微观视角：主题系统实现

### 1. 响应式主题切换

**主题状态管理：**
```typescript
export class ThemeManager {
    @Track currentTheme: ThemeMode = ThemeMode.AUTO
    @Track isDarkMode: boolean = false
    
    // 监听系统主题变化
    onConfigurationUpdate(config: Configuration): void {
        if (this.currentTheme === ThemeMode.AUTO) {
            this.isDarkMode = config.colorMode === ConfigurationConstant.ColorMode.COLOR_MODE_DARK
            this.notifyThemeChange()
        }
    }
    
    // 通知所有组件主题变化
    private notifyThemeChange(): void {
        EventBus.emit('themeChanged', { 
            isDarkMode: this.isDarkMode,
            theme: this.currentTheme 
        })
    }
}
```

**组件主题响应：**
```typescript
@Component
struct ThemedComponent {
    @State isDarkMode: boolean = ThemeManager.getInstance().isDarkMode
    
    aboutToAppear(): void {
        // 监听主题变化事件
        EventBus.on('themeChanged', (data) => {
            this.isDarkMode = data.isDarkMode
        })
    }
    
    build() {
        Column() {
            // 根据主题动态设置样式
            Text('内容')
                .fontColor(this.isDarkMode ? '#FFFFFF' : '#000000')
                .backgroundColor(this.isDarkMode ? '#1E1E1E' : '#FFFFFF')
        }
    }
}
```

## 🔍 性能优化细节

### 1. 列表渲染优化

**虚拟滚动实现：**
```typescript
@Component
struct MemoListPage {
    @State viewModel: MemoListViewModel
    
    build() {
        List() {
            // 使用LazyForEach实现虚拟滚动
            LazyForEach(this.viewModel.memoList, (memo: MemoItem) => {
                ListItem() {
                    MemoCard({ memo: memo })
                }
            }, (memo: MemoItem) => memo.id)  // 唯一key优化重复渲染
        }
        .cachedCount(5)  // 缓存5个列表项提升性能
        .listDirection(Axis.Vertical)
    }
}
```

### 2. 图片懒加载优化

**多媒体资源管理：**

```typescript
@Component
struct MemoImage {
    @State isLoaded: boolean = false
    @State imageSrc: ResourceStr
    
    build() {
        Image(this.imageSrc)
            .onComplete(() => {
                this.isLoaded = true
            })
            .onError(() => {
                // 加载失败显示占位图
                this.imageSrc = $r('app.media.image_placeholder')
            })
    }
}
```
