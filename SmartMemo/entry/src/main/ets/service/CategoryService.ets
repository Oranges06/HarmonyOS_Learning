/**
 * 分类服务 - 管理备忘录分类的增删改查
 */

import { Category } from '../model/Category';
import { AppConstants } from '../constants/AppConstants';
import { preferences } from '@kit.ArkData';

export class CategoryService {
  private static instance: CategoryService;
  private preferences: preferences.Preferences | null = null;

  private constructor() {}

  static getInstance(): CategoryService {
    if (!CategoryService.instance) {
      CategoryService.instance = new CategoryService();
    }
    return CategoryService.instance;
  }

  /**
   * 初始化服务
   */
  async initialize(context: Context): Promise<void> {
    try {
      this.preferences = await preferences.getPreferences(context, AppConstants.DATABASE.NAME);
    } catch (error) {
      console.error('Initialize CategoryService failed:', error);
    }
  }

  /**
   * 获取默认分类列表
   */
  private getDefaultCategories(): Category[] {
    const categories: Category[] = [];
    const currentTime = Date.now();
    
    const workCategory = new Category();
    workCategory.id = 'category_work';
    workCategory.name = '工作';
    workCategory.color = '#007AFF';
    workCategory.icon = '💼';
    workCategory.createTime = currentTime;
    workCategory.updateTime = currentTime;
    categories.push(workCategory);
    
    const personalCategory = new Category();
    personalCategory.id = 'category_personal';
    personalCategory.name = '个人';
    personalCategory.color = '#34C759';
    personalCategory.icon = '👤';
    personalCategory.createTime = currentTime;
    personalCategory.updateTime = currentTime;
    categories.push(personalCategory);
    
    const studyCategory = new Category();
    studyCategory.id = 'category_study';
    studyCategory.name = '学习';
    studyCategory.color = '#FF9500';
    studyCategory.icon = '📚';
    studyCategory.createTime = currentTime;
    studyCategory.updateTime = currentTime;
    categories.push(studyCategory);
    
    const lifeCategory = new Category();
    lifeCategory.id = 'category_life';
    lifeCategory.name = '生活';
    lifeCategory.color = '#FF3B30';
    lifeCategory.icon = '🏠';
    lifeCategory.createTime = currentTime;
    lifeCategory.updateTime = currentTime;
    categories.push(lifeCategory);
    
    const travelCategory = new Category();
    travelCategory.id = 'category_travel';
    travelCategory.name = '旅行';
    travelCategory.color = '#5856D6';
    travelCategory.icon = '✈️';
    travelCategory.createTime = currentTime;
    travelCategory.updateTime = currentTime;
    categories.push(travelCategory);
    
    return categories;
  }

  /**
   * 加载所有分类
   */
  async loadCategories(): Promise<Category[]> {
    try {
      if (!this.preferences) {
        return this.getDefaultCategories();
      }

      const categoriesJson = await this.preferences.get(AppConstants.STORAGE_KEYS.CATEGORIES, '[]') as string;
      
      let categories: Category[] = [];
      if (categoriesJson && categoriesJson.trim()) {
        try {
          const parsed = JSON.parse(categoriesJson) as Object[];
          if (Array.isArray(parsed)) {
            categories = this.parseCategories(parsed);
          }
        } catch (parseError) {
          console.error('Parse categories failed:', parseError);
          categories = [];
        }
      }

      // 如果没有分类数据，返回默认分类
      if (categories.length === 0) {
        categories = this.getDefaultCategories();
        await this.saveCategories(categories);
      }

      return categories;
    } catch (error) {
      console.error('Load categories failed:', error);
      return this.getDefaultCategories();
    }
  }

  /**
   * 保存分类列表
   */
  async saveCategories(categories: Category[]): Promise<void> {
    try {
      if (!this.preferences) {
        throw new Error('Preferences not initialized');
      }

      const categoriesData: string[] = [];
      for (let i = 0; i < categories.length; i++) {
        const cat = categories[i];
        const categoryData = new Category();
        categoryData.id = cat.id;
        categoryData.name = cat.name;
        categoryData.color = cat.color;
        categoryData.icon = cat.icon;
        categoryData.createTime = cat.createTime;
        categoryData.updateTime = cat.updateTime;
        categoriesData.push(JSON.stringify(categoryData));
      }
      
      await this.preferences.put(AppConstants.STORAGE_KEYS.CATEGORIES, `[${categoriesData.join(',')}]`);
      await this.preferences.flush();
    } catch (error) {
      console.error('Save categories failed:', error);
      throw new Error('保存分类失败');
    }
  }

  /**
   * 添加新分类
   */
  async addCategory(name: string, color: string, icon: string): Promise<Category> {
    try {
      const categories = await this.loadCategories();
      
      const newCategory = new Category();
      newCategory.id = this.generateCategoryId();
      newCategory.name = name;
      newCategory.color = color;
      newCategory.icon = icon;
      newCategory.createTime = Date.now();
      newCategory.updateTime = Date.now();

      const newCategories: Category[] = [];
      for (let i = 0; i < categories.length; i++) {
        newCategories.push(categories[i]);
      }
      newCategories.push(newCategory);
      
      await this.saveCategories(newCategories);
      
      return newCategory;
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
      const categories = await this.loadCategories();
      let found = false;
      
      const updatedCategories: Category[] = [];
      for (let i = 0; i < categories.length; i++) {
        if (categories[i].id === categoryId) {
          const updatedCategory = new Category();
          updatedCategory.id = categories[i].id;
          updatedCategory.name = name;
          updatedCategory.color = color;
          updatedCategory.icon = icon;
          updatedCategory.createTime = categories[i].createTime;
          updatedCategory.updateTime = Date.now();
          updatedCategories.push(updatedCategory);
          found = true;
        } else {
          updatedCategories.push(categories[i]);
        }
      }
      
      if (!found) {
        throw new Error('Category not found');
      }
      
      await this.saveCategories(updatedCategories);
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
      const categories = await this.loadCategories();
      const filteredCategories: Category[] = [];
      
      for (let i = 0; i < categories.length; i++) {
        if (categories[i].id !== categoryId) {
          filteredCategories.push(categories[i]);
        }
      }
      
      await this.saveCategories(filteredCategories);
    } catch (error) {
      console.error('Delete category failed:', error);
      throw new Error('删除分类失败');
    }
  }

  /**
   * 根据ID获取分类
   */
  async getCategoryById(categoryId: string): Promise<Category | null> {
    try {
      const categories = await this.loadCategories();
      for (let i = 0; i < categories.length; i++) {
        if (categories[i].id === categoryId) {
          return categories[i];
        }
      }
      return null;
    } catch (error) {
      console.error('Get category by id failed:', error);
      return null;
    }
  }

  /**
   * 解析分类数据
   */
  private parseCategories(data: Object[]): Category[] {
    const categories: Category[] = [];
    for (let i = 0; i < data.length; i++) {
      const item = data[i] as Record<string, Object>;
      const category = new Category();
      category.id = item['id'] as string;
      category.name = item['name'] as string;
      category.color = item['color'] as string;
      category.icon = item['icon'] as string;
      category.createTime = item['createTime'] as number;
      category.updateTime = item['updateTime'] as number;
      categories.push(category);
    }
    return categories;
  }

  /**
   * 生成分类ID
   */
  private generateCategoryId(): string {
    return `category_${Date.now()}_${Math.random().toString(36).substr(2, 9)}`;
  }
}