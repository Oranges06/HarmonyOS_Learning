/**
 * 分类数据模型
 */

@Observed
export class Category {
  id: string = '';
  name: string = '';
  color: string = '#007AFF';
  icon: string = '📝';
  createTime: number = 0;
  updateTime: number = 0;

  constructor(name: string = '', color: string = '#007AFF', icon: string = '📝') {
    this.id = Date.now().toString() + Math.random().toString(36).substr(2, 9);
    this.name = name;
    this.color = color;
    this.icon = icon;
    this.createTime = Date.now();
    this.updateTime = Date.now();
  }
}