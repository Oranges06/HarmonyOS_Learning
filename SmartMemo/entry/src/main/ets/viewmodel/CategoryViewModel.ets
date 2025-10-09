/**
 * 分类管理视图模型
 */

import { Category } from '../model/Category';
import { CategoryService } from '../service/CategoryService';

@Observed
export class CategoryViewModel {
  categories: Category[] = [];
  isLoading: boolean = false;
  showAddDialog: boolean = false;
  showEditDialog: boolean = false;
  editingCategory: Category | null = null;
  
  private categoryService: CategoryService = CategoryService.getInstance();

  /**
   * 加载分类列表
   */
  async loadCategories(): Promise<void> {
    this.isLoading = true;
    try {
      this.categories = await this.categoryService.loadCategories();
    } catch (error) {
      console.error('Load categories failed:', error);
    } finally {
      this.isLoading = false;
    }
  }

  /**
   * 添加分类
   */
  async addCategory(name: string, color: string, icon: string): Promise<void> {
    try {
      const newCategory = await this.categoryService.addCategory(name, color, icon);
      const newCategories: Category[] = [];
      for (let i = 0; i < this.categories.length; i++) {
        newCategories.push(this.categories[i]);
      }
      newCategories.push(newCategory);
      this.categories = newCategories;
      this.showAddDialog = false;
    } catch (error) {
      console.error('Add category failed:', error);
      throw new Error('添加分类失败');
    }
  }

  /**
   * 更新分类
   */
  async updateCategory(categoryId: string, name: string, color: string, icon: string): Promise<void> {
    try {
      await this.categoryService.updateCategory(categoryId, name, color, icon);
      
      const updatedCategories: Category[] = [];
      for (let i = 0; i < this.categories.length; i++) {
        if (this.categories[i].id === categoryId) {
          const updatedCategory = new Category();
          updatedCategory.id = this.categories[i].id;
          updatedCategory.name = name;
          updatedCategory.color = color;
          updatedCategory.icon = icon;
          updatedCategory.createTime = this.categories[i].createTime;
          updatedCategory.updateTime = Date.now();
          updatedCategories.push(updatedCategory);
        } else {
          updatedCategories.push(this.categories[i]);
        }
      }
      this.categories = updatedCategories;
      this.showEditDialog = false;
      this.editingCategory = null;
    } catch (error) {
      console.error('Update category failed:', error);
      throw new Error('更新分类失败');
    }
  }

  /**
   * 删除分类
   */
  async deleteCategory(categoryId: string): Promise<void> {
    try {
      await this.categoryService.deleteCategory(categoryId);
      const filteredCategories: Category[] = [];
      for (let i = 0; i < this.categories.length; i++) {
        if (this.categories[i].id !== categoryId) {
          filteredCategories.push(this.categories[i]);
        }
      }
      this.categories = filteredCategories;
    } catch (error) {
      console.error('Delete category failed:', error);
      throw new Error('删除分类失败');
    }
  }

  /**
   * 显示添加对话框
   */
  showAddCategoryDialog(): void {
    this.showAddDialog = true;
  }

  /**
   * 显示编辑对话框
   */
  showEditCategoryDialog(category: Category): void {
    this.editingCategory = category;
    this.showEditDialog = true;
  }

  /**
   * 隐藏对话框
   */
  hideDialogs(): void {
    this.showAddDialog = false;
    this.showEditDialog = false;
    this.editingCategory = null;
  }
}