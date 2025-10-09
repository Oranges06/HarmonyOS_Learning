/**
 * NavigationItem.ets
 * 简要描述：导航项模型
 * 日期：2025/9/28
 */
export interface NavigationItem {
  title: string // 页面标题
  description: string // 页面描述
  icon: Resource // 图标
  route: string // 路由
}