/**
 * NavigationItem.ets
 * 简要描述：
 * 作者：橙子
 * 日期：2025/9/25
 */
export interface NavigationItem {
  title: string // 页面标题
  description: string // 页面描述
  icon: Resource // 图标
  route: string // 路由
}