import router from '@ohos.router';

// 定义接口
interface TabItem {
  icon: Resource,
  text: string,
  page: string
}

// 定义学生信息接口
interface StudentInfo {
  avatar: Resource,
  name: string,
  studentId: string,
  major: string,
  grade: string,
  email: string,
  phone: string
}

// 定义编辑信息接口
interface EditInfo {
  name: string,
  email: string,
  phone: string
}

@Entry
@Component
struct SchoolPage {
  @State currentIndex: number = 0;
  @State isDarkMode: boolean = false;
  
  private tabsData: Array<TabItem> = [
    { icon: $r('app.media.ic_personal'), text: '个人信息', page: 'PersonalInfoPage' },
    { icon: $r('app.media.ic_grade'), text: '成绩查询', page: 'GradeQueryPage' },
    { icon: $r('app.media.ic_schedule'), text: '课表查看', page: 'SchedulePage' },
    { icon: $r('app.media.ic_service'), text: '校园服务', page: 'CampusServicePage' }
  ];

  build() {
    Navigation() {
      Column() {
        // 主内容区域
        Tabs({ barPosition: BarPosition.End, index: this.currentIndex }) {
          ForEach(this.tabsData, (item: TabItem, index: number) => {
            TabContent() {
              if (index === 0) {
                PersonalInfoContent({ isDarkMode: this.isDarkMode })
              } else if (index === 1) {
                GradeQueryContent({ isDarkMode: this.isDarkMode })
              } else if (index === 2) {
                ScheduleContent({ isDarkMode: this.isDarkMode })
              } else {
                CampusServiceContent({ isDarkMode: this.isDarkMode })
              }
            }
            .tabBar(this.TabBuilder(index, item.icon, item.text))
          })
        }
        .onChange((index: number) => {
          this.currentIndex = index;
        })
        .width('100%')
        .height('100%')
        .backgroundColor(this.isDarkMode ? '#181818' : '#F5F5F5')
      }
      .width('100%')
    }
    .title('智慧校园')
    .titleMode(NavigationTitleMode.Mini)
    .hideBackButton(true)
    .navBarWidth('100%')
    .navBarPosition(NavBarPosition.Start)
    .backgroundColor(this.isDarkMode ? '#333333' : '#FFFFFF')
    .menus([
      {
        value: '',
        icon: this.isDarkMode ? $r('app.media.ic_light_mode') : $r('app.media.ic_dark_mode'),
        action: () => {
          this.isDarkMode = !this.isDarkMode;
        }
      }
    ])
  }

  @Builder
  TabBuilder(index: number, icon: Resource, text: string) {
    Column() {
      Image(icon)
        .width(24)
        .height(24)
        .fillColor(this.currentIndex === index ? '#007DFF' : '#999999')
      Text(text)
        .fontSize(12)
        .fontColor(this.currentIndex === index ? '#007DFF' : '#999999')
        .margin({ top: 4 })
    }
    .width('100%')
    .height(56)
    .justifyContent(FlexAlign.Center)
  }
}

@Component
struct PersonalInfoContent {
  @State phoneError: string = '';
  @State emailError: string = '';
  @State showAvatarPreview: boolean = false;
  @State studentInfo: StudentInfo = {
    avatar: $r('app.media.img1'),
    name: '张三',
    studentId: '2205221126',
    major: '软件工程',
    grade: '2022级',
    email: 'zhangsan@qq.com',
    phone: '15380938171'
  };
  @State isEditing: boolean = false;
  @State editInfo: EditInfo = {
    name: '',
    email: '',
    phone: ''
  };
  @Link isDarkMode: boolean;

  aboutToAppear() {
    this.editInfo.name = this.studentInfo.name;
    this.editInfo.email = this.studentInfo.email;
    this.editInfo.phone = this.studentInfo.phone;
  }

  // 验证手机号
  private validatePhoneNumber(phone: string): string {
    if (!phone) return '手机号不能为空';
    if (!/^1[3-9]\d{9}$/.test(phone)) return '请输入正确的手机号格式';
    return '';
  }

  // 验证邮箱格式
  private validateEmail(email: string): string {
    if (!email) return '邮箱不能为空';
    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) return '请输入正确的邮箱格式';
    return '';
  }

  build() {
    Stack({ alignContent: Alignment.Top }) {
      Column() {
        // 头像和基本信息
        Column({ space: 16 }) {
          Image(this.studentInfo.avatar)
            .width(100)
            .height(100)
            .borderRadius(50)
            .objectFit(ImageFit.Cover)
            .onClick(() => {
              this.showAvatarPreview = true;
            })
          
          Text(this.studentInfo.name)
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor(this.isDarkMode ? '#FFFFFF' : '#000000')
          
          Text(this.studentInfo.studentId)
            .fontSize(16)
            .fontColor(this.isDarkMode ? '#CCCCCC' : '#666666')
          
          Row() {
            Text(this.studentInfo.major)
              .fontSize(14)
              .fontColor(this.isDarkMode ? '#CCCCCC' : '#666666')
            Text(' | ')
              .fontSize(14)
              .fontColor(this.isDarkMode ? '#CCCCCC' : '#666666')
            Text(this.studentInfo.grade)
              .fontSize(14)
              .fontColor(this.isDarkMode ? '#CCCCCC' : '#666666')
          }
        }
        .width('100%')
        .alignItems(HorizontalAlign.Center)
        .padding({ top: 40, bottom: 20 })
        
        // 详细信息
        Column({ space: 20 }) {
          if (!this.isEditing) {
            this.InfoItem('电子邮箱', this.studentInfo.email)
            this.InfoItem('联系电话', this.studentInfo.phone)
            
            Button('编辑信息')
              .width('80%')
              .height(40)
              .margin({ top: 30 })
              .onClick(() => {
                this.isEditing = true;
              })
          } else {
            Column({ space: 12 }) {
              Text('姓名')
                .fontSize(14)
                .fontColor(this.isDarkMode ? '#CCCCCC' : '#666666')
              TextInput({ text: this.editInfo.name })
                .width('100%')
                .height(40)
                .backgroundColor(this.isDarkMode ? '#333333' : '#FFFFFF')
                .fontColor(this.isDarkMode ? '#FFFFFF' : '#000000')
                .onChange((value: string) => {
                  this.editInfo.name = value;
                })
                .onFocus(() => {
                  console.info('Name input focused');
                })
              
              Text('电子邮箱')
                .fontSize(14)
                .fontColor(this.isDarkMode ? '#CCCCCC' : '#666666')
                .margin({ top: 8 })
              TextInput({ text: this.editInfo.email })
                .width('100%')
                .height(40)
                .backgroundColor(this.isDarkMode ? '#333333' : '#FFFFFF')
                .fontColor(this.isDarkMode ? '#FFFFFF' : '#000000')
                .onChange((value: string) => {
                  this.editInfo.email = value;
                  this.emailError = this.validateEmail(value);
                })

              if (this.emailError) {
                Text(this.emailError)
                  .fontSize(12)
                  .fontColor(Color.Red)
                  .alignSelf(ItemAlign.Start)
              }
              
              Text('联系电话')
                .fontSize(14)
                .fontColor(this.isDarkMode ? '#CCCCCC' : '#666666')
                .margin({ top: 8 })
              TextInput({ text: this.editInfo.phone })
                .width('100%')
                .height(40)
                .backgroundColor(this.isDarkMode ? '#333333' : '#FFFFFF')
                .fontColor(this.isDarkMode ? '#FFFFFF' : '#000000')
                .onChange((value: string) => {
                  this.editInfo.phone = value;
                  this.phoneError = this.validatePhoneNumber(value);
                })

              if (this.phoneError) {
                Text(this.phoneError)
                  .fontSize(12)
                  .fontColor(Color.Red)
                  .alignSelf(ItemAlign.Start)
              }
              
              Row({ space: 20 }) {
                Button('取消')
                  .width('40%')
                  .height(40)
                  .backgroundColor(this.isDarkMode ? '#555555' : '#CCCCCC')
                  .fontColor(this.isDarkMode ? '#FFFFFF' : '#000000')
                  .onClick(() => {
                    this.isEditing = false;
                    // 重置编辑数据
                    this.editInfo.name = this.studentInfo.name;
                    this.editInfo.email = this.studentInfo.email;
                    this.editInfo.phone = this.studentInfo.phone;
                  })
                
                Button('保存')
                  .width('40%')
                  .height(40)
                  .backgroundColor(this.isDarkMode ? '#007DFF' : '#007DFF')
                  .fontColor('#FFFFFF')
                  .onClick(() => {
                    // 验证邮箱格式
                    this.emailError = this.validateEmail(this.editInfo.email);
                    if (this.emailError) {
                      return;
                    }
                    
                    // 验证手机号格式
                    const phoneRegex = /^1[3-9]\d{9}$/;
                    if (!phoneRegex.test(this.editInfo.phone)) {
                      AlertDialog.show({
                        title: '提示',
                        message: '请输入正确的手机号格式',
                        confirm: {
                          value: '确定',
                          action: () => {
                            console.info('Phone format error confirmed');
                          }
                        }
                      });
                      return;
                    }
                    
                    // 保存数据
                    this.studentInfo.name = this.editInfo.name;
                    this.studentInfo.email = this.editInfo.email;
                    this.studentInfo.phone = this.editInfo.phone;
                    this.isEditing = false;
                  })
              }
              .margin({ top: 20 })
            }
            .width('100%')
          }
        }
        .width('90%')
        .padding(16)
        .backgroundColor(this.isDarkMode ? '#333333' : '#FFFFFF')
        .borderRadius(12)
      }
      .width('100%')
      .height('100%')
      .backgroundColor(this.isDarkMode ? '#181818' : '#F5F5F5')
      
      // 头像预览弹窗
      if (this.showAvatarPreview) {
        Column() {
          Image(this.studentInfo.avatar)
            .width('80%')
            .objectFit(ImageFit.Contain)
            .onClick(() => {
              this.showAvatarPreview = false;
            })
        }
        .width('100%')
        .height('100%')
        .backgroundColor('#80000000')
        .justifyContent(FlexAlign.Center)
        .onClick(() => {
          this.showAvatarPreview = false;
        })
      }
    }
    .width('100%')
    .height('100%')
  }
  
  @Builder
  InfoItem(title: string, content: string) {
    Row() {
      Text(title)
        .fontSize(14)
        .fontColor(this.isDarkMode ? '#CCCCCC' : '#666666')
        .width('30%')
      Text(content)
        .fontSize(14)
        .fontColor(this.isDarkMode ? '#FFFFFF' : '#333333')
        .width('70%')
    }
    .width('100%')
    .justifyContent(FlexAlign.SpaceBetween)
  }
}

// 定义选项接口
interface SelectOption {
  value: string;
  text?: string; // 使text为可选属性
}

// 定义课程成绩接口
interface CourseGrade {
  courseName: string,
  credit: number,
  score: number
}

@Component
struct GradeQueryContent {
  @State currentSemester: string = '2023-2024-1';
  @State isRefreshing: boolean = false;
  @State averageScore: number = 0;
  @State maxScore: number = 0;
  @State minScore: number = 100;
  @Link isDarkMode: boolean;
  
  // 不同学期的课程数据
  private semesterCourses: Record<string, CourseGrade[]> = {
    '2023-2024-2': [
      { courseName: '人工智能', credit: 3, score: 88 },
      { courseName: '机器学习', credit: 3, score: 92 },
      { courseName: '大数据技术', credit: 3, score: 85 },
      { courseName: '云计算', credit: 3, score: 90 },
      { courseName: '移动开发', credit: 3, score: 87 },
      { courseName: '毕业设计', credit: 8, score: 95 }
    ],
    '2023-2024-1': [
      { courseName: '高等数学', credit: 4, score: 85 },
      { courseName: '大学英语', credit: 3, score: 92 },
      { courseName: '数据结构', credit: 4, score: 88 },
      { courseName: '操作系统', credit: 3, score: 90 },
      { courseName: '计算机网络', credit: 3, score: 82 },
      { courseName: '软件工程', credit: 3, score: 95 }
    ],
    '2022-2023-2': [
      { courseName: 'C语言程序设计', credit: 4, score: 89 },
      { courseName: 'Java程序设计', credit: 4, score: 91 },
      { courseName: '数据库原理', credit: 3, score: 86 },
      { courseName: 'Web开发技术', credit: 3, score: 88 },
      { courseName: '计算机组成原理', credit: 3, score: 84 },
      { courseName: '离散数学', credit: 4, score: 87 }
    ],
    '2022-2023-1': [
      { courseName: '计算机导论', credit: 2, score: 90 },
      { courseName: '高等数学', credit: 4, score: 82 },
      { courseName: '大学英语', credit: 3, score: 88 },
      { courseName: '线性代数', credit: 3, score: 85 },
      { courseName: '大学物理', credit: 3, score: 83 },
      { courseName: '程序设计基础', credit: 4, score: 89 }
    ]
  };
  
  @State courseGrades: CourseGrade[] = this.semesterCourses['2023-2024-1'];
  
  aboutToAppear() {
    this.updateStatistics();
  }
  
  @State semesters: Array<string> = [
    '2023-2024-2',
    '2023-2024-1',
    '2022-2023-2',
    '2022-2023-1'
  ];
  
  build() {
    Column() {
      // 学期选择器
      Row() {
        Text('学期：')
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor(this.isDarkMode ? '#FFFFFF' : '#000000')
        
        Select([
          { value: '2023-2024-1' },
          { value: '2023-2024-2' },
          { value: '2022-2023-1' },
          { value: '2022-2023-2' }
        ])
          .value(this.currentSemester)
          .onSelect((index: number, value: string) => {
            this.currentSemester = value;
            // 切换学期时加载对应课程数据
            this.isRefreshing = true;
            setTimeout(() => {
              this.courseGrades = this.semesterCourses[value] || [];
              this.updateStatistics(); // 更新统计值
              this.isRefreshing = false;
            }, 500);
          })
          .width(200)
      }
      .width('90%')
      .justifyContent(FlexAlign.SpaceBetween)
      .padding({ top: 16, bottom: 16 })

      // 成绩统计卡片
      Row() {
        this.AverageStatCard()
        this.MaxStatCard()
        this.MinStatCard()
      }
      .width('90%')
      .justifyContent(FlexAlign.SpaceBetween)
      .margin({ bottom: 16 })
      
      // 课程列表
      Refresh({ refreshing: $$this.isRefreshing }) {
        List() {
          ForEach(this.courseGrades, (course: CourseGrade) => {
            ListItem() {
              Row() {
                Column({ space: 4 }) {
                  Text(course.courseName)
                    .fontSize(16)
                    .fontWeight(FontWeight.Bold)
                    .fontColor(this.isDarkMode ? '#FFFFFF' : '#000000')
                  Text(`学分: ${course.credit}`)
                    .fontSize(14)
                    .fontColor(this.isDarkMode ? '#CCCCCC' : '#666666')
                }
                .alignItems(HorizontalAlign.Start)
                .layoutWeight(1)
                
                Text(course.score.toString())
                  .fontSize(20)
                  .fontWeight(FontWeight.Bold)
                  .fontColor(this.getScoreColor(course.score))
              }
              .width('100%')
              .justifyContent(FlexAlign.SpaceBetween)
              .padding(16)
            }
            .backgroundColor(this.isDarkMode ? '#333333' : '#FFFFFF')
            .borderRadius(8)
            .margin({ bottom: 8 })
          })
        }
        .width('90%')
        .layoutWeight(1)
      }
      .onRefreshing(() => {
        // 刷新时重新加载当前学期数据
        this.isRefreshing = true;
        setTimeout(() => {
          this.courseGrades = [...this.semesterCourses[this.currentSemester]];
          this.updateStatistics(); // 更新统计值
          this.isRefreshing = false;
        }, 500);
      })
    }
    .width('100%')
    .height('100%')
    .backgroundColor(this.isDarkMode ? '#181818' : '#F5F5F5')
  }
  
  @Builder
  AverageStatCard() {
    Column() {
      Text('平均分')
        .fontSize(14)
        .fontColor(this.isDarkMode ? '#CCCCCC' : '#666666')
      Text(this.averageScore.toFixed(1))
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor('#007DFF')
    }
    .width('30%')
    .padding(12)
    .backgroundColor(this.isDarkMode ? '#333333' : '#FFFFFF')
    .borderRadius(8)
    .alignItems(HorizontalAlign.Center)
  }
  
  @Builder
  MaxStatCard() {
    Column() {
      Text('最高分')
        .fontSize(14)
        .fontColor(this.isDarkMode ? '#CCCCCC' : '#666666')
      Text(this.maxScore.toString())
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor('#007DFF')
    }
    .width('30%')
    .padding(12)
    .backgroundColor(this.isDarkMode ? '#333333' : '#FFFFFF')
    .borderRadius(8)
    .alignItems(HorizontalAlign.Center)
  }
  
  @Builder
  MinStatCard() {
    Column() {
      Text('最低分')
        .fontSize(14)
        .fontColor(this.isDarkMode ? '#CCCCCC' : '#666666')
      Text(this.minScore.toString())
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor('#007DFF')
    }
    .width('30%')
    .padding(12)
    .backgroundColor(this.isDarkMode ? '#333333' : '#FFFFFF')
    .borderRadius(8)
    .alignItems(HorizontalAlign.Center)
  }
  

  
  // 更新统计值
  updateStatistics() {
    if (this.courseGrades.length === 0) {
      this.averageScore = 0;
      this.maxScore = 0;
      this.minScore = 100;
      return;
    }
    
    // 计算平均分
    let sum = 0;
    let totalCredits = 0;
    this.courseGrades.forEach(course => {
      sum += course.score * course.credit;
      totalCredits += course.credit;
    });
    this.averageScore = totalCredits > 0 ? sum / totalCredits : 0;
    
    // 计算最高分和最低分
    this.maxScore = this.courseGrades[0].score;
    this.minScore = this.courseGrades[0].score;
    this.courseGrades.forEach(course => {
      if (course.score > this.maxScore) {
        this.maxScore = course.score;
      }
      if (course.score < this.minScore) {
        this.minScore = course.score;
      }
    });
  }
  
  // 根据分数返回颜色
  getScoreColor(score: number): string {
    if (score >= 90) {
      return '#4CAF50'; // 绿色
    } else if (score >= 80) {
      return '#2196F3'; // 蓝色
    } else if (score >= 70) {
      return '#FF9800'; // 橙色
    } else if (score >= 60) {
      return '#FF5722'; // 深橙色
    } else {
      return '#F44336'; // 红色
    }
  }
}

// 定义课程接口
interface Course {
  name: string,
  teacher: string,
  location: string,
  time: string,
  day: number,
  slot: number,
  duration: number,
  color: string
}

@Component
struct ScheduleContent {
  @State currentWeek: number = 1;
  @State showCourseDetail: boolean = false;
  @State selectedCourse: Course | null = null;
  @Link isDarkMode: boolean;
  
  // 不同周次的课程数据
  private weeklyCourseSchedule: Record<number, Course[]> = {
    1: [
      { name: '高等数学', teacher: '张教授', location: '教学楼A-101', time: '8:00-9:40', day: 1, slot: 1, duration: 2, color: '#2196F3' },
      { name: '大学英语', teacher: '李教授', location: '教学楼B-203', time: '10:00-11:40', day: 1, slot: 3, duration: 2, color: '#4CAF50' },
      { name: '数据结构', teacher: '王教授', location: '教学楼C-305', time: '14:00-15:40', day: 2, slot: 6, duration: 2, color: '#FF9800' },
      { name: '计算机网络', teacher: '刘教授', location: '教学楼A-205', time: '16:00-17:40', day: 2, slot: 8, duration: 2, color: '#9C27B0' },
      { name: '操作系统', teacher: '陈教授', location: '教学楼B-108', time: '8:00-9:40', day: 3, slot: 1, duration: 2, color: '#F44336' },
      { name: '软件工程', teacher: '赵教授', location: '教学楼C-210', time: '14:00-16:40', day: 3, slot: 6, duration: 3, color: '#00BCD4' },
      { name: '人工智能', teacher: '孙教授', location: '教学楼A-308', time: '10:00-11:40', day: 4, slot: 3, duration: 2, color: '#795548' },
      { name: '编译原理', teacher: '钱教授', location: '教学楼B-302', time: '14:00-15:40', day: 5, slot: 6, duration: 2, color: '#607D8B' }
    ],
    2: [
      { name: '高等数学', teacher: '张教授', location: '教学楼A-101', time: '8:00-9:40', day: 1, slot: 1, duration: 2, color: '#2196F3' },
      { name: '大学英语', teacher: '李教授', location: '教学楼B-203', time: '10:00-11:40', day: 1, slot: 3, duration: 2, color: '#4CAF50' },
      { name: '数据结构', teacher: '王教授', location: '实验楼C-305', time: '14:00-15:40', day: 2, slot: 6, duration: 2, color: '#FF9800' },
      { name: '计算机网络', teacher: '刘教授', location: '教学楼A-205', time: '16:00-17:40', day: 2, slot: 8, duration: 2, color: '#9C27B0' },
      { name: '操作系统', teacher: '陈教授', location: '实验楼B-108', time: '8:00-9:40', day: 3, slot: 1, duration: 2, color: '#F44336' },
      { name: '软件工程', teacher: '赵教授', location: '教学楼C-210', time: '14:00-16:40', day: 3, slot: 6, duration: 3, color: '#00BCD4' },
      { name: '人工智能', teacher: '孙教授', location: '教学楼A-308', time: '10:00-11:40', day: 4, slot: 3, duration: 2, color: '#795548' }
    ],
    3: [
      { name: '高等数学', teacher: '张教授', location: '教学楼A-101', time: '8:00-9:40', day: 1, slot: 1, duration: 2, color: '#2196F3' },
      { name: '大学英语', teacher: '李教授', location: '教学楼B-203', time: '10:00-11:40', day: 1, slot: 3, duration: 2, color: '#4CAF50' },
      { name: '数据结构', teacher: '王教授', location: '教学楼C-305', time: '14:00-15:40', day: 2, slot: 6, duration: 2, color: '#FF9800' },
      { name: '计算机网络', teacher: '刘教授', location: '教学楼A-205', time: '16:00-17:40', day: 2, slot: 8, duration: 2, color: '#9C27B0' },
      { name: '操作系统', teacher: '陈教授', location: '教学楼B-108', time: '8:00-9:40', day: 3, slot: 1, duration: 2, color: '#F44336' },
      { name: '软件工程', teacher: '赵教授', location: '实验楼C-210', time: '14:00-16:40', day: 3, slot: 6, duration: 3, color: '#00BCD4' },
      { name: '编译原理', teacher: '钱教授', location: '教学楼B-302', time: '14:00-15:40', day: 5, slot: 6, duration: 2, color: '#607D8B' }
    ],
    4: [
      { name: '高等数学', teacher: '张教授', location: '教学楼A-101', time: '8:00-9:40', day: 1, slot: 1, duration: 2, color: '#2196F3' },
      { name: '大学英语', teacher: '李教授', location: '教学楼B-203', time: '10:00-11:40', day: 1, slot: 3, duration: 2, color: '#4CAF50' },
      { name: '数据结构', teacher: '王教授', location: '教学楼C-305', time: '14:00-15:40', day: 2, slot: 6, duration: 2, color: '#FF9800' },
      { name: '计算机网络', teacher: '刘教授', location: '实验楼A-205', time: '16:00-17:40', day: 2, slot: 8, duration: 2, color: '#9C27B0' },
      { name: '操作系统', teacher: '陈教授', location: '教学楼B-108', time: '8:00-9:40', day: 3, slot: 1, duration: 2, color: '#F44336' },
      { name: '人工智能', teacher: '孙教授', location: '教学楼A-308', time: '10:00-11:40', day: 4, slot: 3, duration: 2, color: '#795548' },
      { name: '编译原理', teacher: '钱教授', location: '教学楼B-302', time: '14:00-15:40', day: 5, slot: 6, duration: 2, color: '#607D8B' }
    ]
  };
  
  @State courseSchedule: Course[] = this.weeklyCourseSchedule[1];
  
  private weekdays: Array<string> = ['周一', '周二', '周三', '周四', '周五', '周六', '周日'];
  private timeSlots: Array<string> = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '10'];
  private timeRanges: Array<string> = ['8:00-8:45', '8:55-9:40', '10:00-10:45', '10:55-11:40', 
                                      '14:00-14:45', '14:55-15:40', '16:00-16:45', '16:55-17:40',
                                      '19:00-19:45', '19:55-20:40'];
  
  build() {
    Stack({ alignContent: Alignment.TopStart }) {
      Column() {
        // 周次选择器
        Row() {
          Button({ type: ButtonType.Normal }) {
            Image($r('app.media.ic_arrow_left'))
              .width(24)
              .height(24)
          }
          .width(40)
          .height(40)
          .backgroundColor('transparent')
          .onClick(() => {
            if (this.currentWeek > 1) {
              this.currentWeek--;
              this.courseSchedule = this.weeklyCourseSchedule[this.currentWeek] || [];
            }
          })
          
          Text(`第${this.currentWeek}周`)
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .margin({ left: 16, right: 16 })
          
          Button({ type: ButtonType.Normal }) {
            Image($r('app.media.ic_arrow_right'))
              .width(24)
              .height(24)
          }
          .width(40)
          .height(40)
          .backgroundColor('transparent')
          .onClick(() => {
            if (this.currentWeek < 20) {
              this.currentWeek++;
              this.courseSchedule = this.weeklyCourseSchedule[this.currentWeek] || [];
            }
          })
        }
        .width('100%')
        .justifyContent(FlexAlign.Center)
        .margin({ top: 16, bottom: 16 })
        
        // 课表网格
        Scroll() {
          Column() {
            // 表头
            Row() {
              // 时间槽列
              Column() {
                Text('时间')
                  .fontSize(14)
                  .fontWeight(FontWeight.Bold)
                  .width('100%')
                  .height(40)
                  .textAlign(TextAlign.Center)
                  .backgroundColor(this.isDarkMode ? '#333333' : '#F5F5F5')
                  .fontColor(this.isDarkMode ? '#FFFFFF' : '#000000')
                
                ForEach(this.timeSlots, (slot: string, index: number) => {
                  Column() {
                    Text(slot)
                      .fontSize(12)
                      .fontWeight(FontWeight.Medium)
                      .fontColor(this.isDarkMode ? '#FFFFFF' : '#000000')
                    Text(this.timeRanges[index])
                      .fontSize(10)
                      .fontColor(this.isDarkMode ? '#CCCCCC' : '#666666')
                  }
                  .width('100%')
                  .height(60)
                  .justifyContent(FlexAlign.Center)
                  .backgroundColor(this.isDarkMode ? 
                    (index % 2 === 0 ? '#2A2A2A' : '#333333') : 
                    (index % 2 === 0 ? '#FFFFFF' : '#F9F9F9'))
                })
              }
              .width(60)
              
              // 星期和课程
              Column() {
                // 星期表头
                Row() {
                  ForEach(this.weekdays, (day: string) => {
                    Text(day)
                      .fontSize(14)
                      .fontWeight(FontWeight.Bold)
                      .width('14.28%')
                      .height(40)
                      .textAlign(TextAlign.Center)
                      .backgroundColor(this.isDarkMode ? '#333333' : '#F5F5F5')
                      .fontColor(this.isDarkMode ? '#FFFFFF' : '#000000')
                  })
                }
                .width('100%')
                
                // 课程网格
                Stack({ alignContent: Alignment.TopStart }) {
                  // 背景网格
                  Column() {
                    ForEach(this.timeSlots, (_: string, index: number) => {
                      Row() {
                        ForEach(this.weekdays, (_: string, dayIndex: number) => {
                          Column()
                            .width('14.28%')
                            .height(60)
                            .backgroundColor(this.isDarkMode ? 
                              (index % 2 === 0 ? '#2A2A2A' : '#333333') : 
                              (index % 2 === 0 ? '#FFFFFF' : '#F9F9F9'))
                            .border({ width: { right: 0.5, bottom: 0.5 }, color: this.isDarkMode ? '#444444' : '#EEEEEE', style: BorderStyle.Solid })
                        })
                      }
                      .width('100%')
                    })
                  }
                  .width('100%')
                  
                  // 课程卡片
                  ForEach(this.courseSchedule, (course: Course) => {
                    Column() {
                      Text(course.name)
                        .fontSize(12)
                        .fontWeight(FontWeight.Medium)
                        .fontColor('#FFFFFF')
                        .maxLines(2)
                        .textOverflow({ overflow: TextOverflow.Ellipsis })
                      
                      Text(course.location)
                        .fontSize(10)
                        .fontColor('#FFFFFF')
                        .maxLines(1)
                        .textOverflow({ overflow: TextOverflow.Ellipsis })
                    }
                    .width('14.28%')
                    .height(60 * course.duration)
                    .backgroundColor(course.color)
                    .borderRadius(4)
                    .padding(4)
                    .justifyContent(FlexAlign.Center)
                    .position({
                      x: `${14.28 * (course.day - 1)}%`,
                      y: 60 * (course.slot - 1)
                    })
                    .onClick(() => {
                      this.selectedCourse = course;
                      this.showCourseDetail = true;
                    })
                  })
                }
                .width('100%')
              }
              .width('calc(100% - 60px)')
            }
            .width('100%')
          }
          .width('100%')
        }
        .width('100%')
        .height('calc(100% - 72px)')
      }
      .width('100%')
      .height('100%')
      
      // 课程详情弹窗
      if (this.showCourseDetail && this.selectedCourse) {
        Column() {
          Row() {
            Text('课程详情')
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
              .fontColor(this.isDarkMode ? '#FFFFFF' : '#000000')
            
            Button() {
              Image($r('app.media.ic_close'))
                .width(16)
                .height(16)
                .fillColor(this.isDarkMode ? '#FFFFFF' : '#000000')
            }
            .width(32)
            .height(32)
            .type(ButtonType.Circle)
            .backgroundColor('transparent')
            .onClick(() => {
              this.showCourseDetail = false;
            })
          }
          .width('100%')
          .justifyContent(FlexAlign.SpaceBetween)
          .padding({ top: 16, bottom: 16 })
          
          Column({ space: 16 }) {
            this.DetailItem('课程名称', this.selectedCourse.name)
            this.DetailItem('任课教师', this.selectedCourse.teacher)
            this.DetailItem('上课地点', this.selectedCourse.location)
            this.DetailItem('上课时间', `${this.weekdays[this.selectedCourse.day - 1]} ${this.selectedCourse.time}`)
          }
          .alignItems(HorizontalAlign.Start)
          .width('100%')
          .padding({ top: 16, bottom: 16 })
        }
        .width('80%')
        .padding(16)
        .backgroundColor(this.isDarkMode ? '#333333' : '#FFFFFF')
        .borderRadius(8)
        .position({ x: '10%', y: '30%' })
        .shadow({ radius: 6, color: 'rgba(0, 0, 0, 0.1)', offsetX: 0, offsetY: 2 })
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor(this.isDarkMode ? '#181818' : '#F5F5F5')
     .onTouch((event: TouchEvent) => {
       if (event.type === TouchType.Down) {
         // 处理触摸事件
       }
     })
  }
  
  @Builder
  DetailItem(label: string, value: string) {
    Row() {
      Text(label)
        .fontSize(14)
        .fontColor('#666666')
        .width('30%')
      
      Text(value)
        .fontSize(14)
        .fontWeight(FontWeight.Medium)
        .width('70%')
    }
    .width('100%')
  }
}

// 定义服务接口
interface CampusService {
  name: string,
  icon: Resource,
  color: string
}

@Component
struct CampusServiceContent {
  @State services: CampusService[] = [
    { name: '食堂', icon: $r('app.media.ic_service'), color: '#FF9800' },
    { name: '图书馆', icon: $r('app.media.ic_service'), color: '#2196F3' },
    { name: '体育馆', icon: $r('app.media.ic_service'), color: '#4CAF50' },
    { name: '宿舍', icon: $r('app.media.ic_service'), color: '#9C27B0' },
    { name: '教务处', icon: $r('app.media.ic_service'), color: '#F44336' },
    { name: '医务室', icon: $r('app.media.ic_service'), color: '#00BCD4' },
    { name: '社团活动', icon: $r('app.media.ic_service'), color: '#FF5722' },
    { name: '校车', icon: $r('app.media.ic_service'), color: '#795548' }
  ];
  
  @State recentServices: Array<string> = ['图书馆', '食堂', '宿舍'];
  @State searchText: string = '';
  @Link isDarkMode: boolean;
  
  build() {
    Column() {
      // 搜索框
      TextInput({ placeholder: '搜索服务' })
        .width('90%')
        .height(40)
        .margin({ top: 16, bottom: 16 })
        .backgroundColor(this.isDarkMode ? '#333333' : '#FFFFFF')
        .fontColor(this.isDarkMode ? '#FFFFFF' : '#000000')
        .borderRadius(20)
        .onChange((value: string) => {
          this.searchText = value;
        })
      
      // 最近使用
      Column() {
        Text('最近使用')
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor(this.isDarkMode ? '#FFFFFF' : '#000000')
          .alignSelf(ItemAlign.Start)
          .margin({ bottom: 12 })
        
        Row({ space: 16 }) {
          ForEach(this.recentServices, (service: string) => {
            Column() {
              Text(service)
                .fontSize(14)
                .fontColor(this.isDarkMode ? '#FFFFFF' : '#333333')
            }
            .width(80)
            .height(40)
            .backgroundColor(this.isDarkMode ? '#333333' : '#FFFFFF')
            .borderRadius(8)
            .justifyContent(FlexAlign.Center)
            .onClick(() => {
              this.showServiceToast(service);
            })
          })
        }
        .width('100%')
      }
      .width('90%')
      .alignItems(HorizontalAlign.Start)
      .margin({ bottom: 24 })
      
      // 所有服务
      Column() {
        Text('校园服务')
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor(this.isDarkMode ? '#FFFFFF' : '#000000')
          .alignSelf(ItemAlign.Start)
          .margin({ bottom: 12 })
        
        Grid() {
          ForEach(this.getFilteredServices(), (service: CampusService) => {
            GridItem() {
              Column() {
                Stack() {
                  Circle()
                    .width(50)
                    .height(50)
                    .fill(service.color)
                  
                  Image(service.icon)
                    .width(24)
                    .height(24)
                    .fillColor('#FFFFFF')
                }
                
                Text(service.name)
                  .fontSize(14)
                  .margin({ top: 8 })
              }
              .width('100%')
              .height('100%')
              .justifyContent(FlexAlign.Center)
              .onClick(() => {
                // 添加到最近使用
                if (!this.recentServices.includes(service.name)) {
                  this.recentServices.pop();
                  this.recentServices.unshift(service.name);
                }
                this.showServiceToast(service.name);
              })
            }
          })
        }
        .columnsTemplate('1fr 1fr 1fr 1fr')
        .rowsTemplate('1fr 1fr')
        .columnsGap(16)
        .rowsGap(16)
        .width('100%')
        .height(240)
      }
      .width('90%')
      .alignItems(HorizontalAlign.Start)
      
      // 快捷功能
      Column() {
        Text('快捷功能')
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor(this.isDarkMode ? '#FFFFFF' : '#000000')
          .alignSelf(ItemAlign.Start)
          .margin({ top: 24, bottom: 12 })
        
        List() {
          ListItem() {
            this.QuickFunctionItem('一卡通充值', '余额: ¥258.50')
          }
          
          ListItem() {
            this.QuickFunctionItem('水电费查询', '本月已用: ¥45.20')
          }
          
          ListItem() {
            this.QuickFunctionItem('校园网续费', '到期时间: 2023-12-31')
          }
        }
        .width('100%')
        .divider({ strokeWidth: 1, color: this.isDarkMode ? '#444444' : '#EEEEEE' })
      }
      .width('90%')
      .alignItems(HorizontalAlign.Start)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(this.isDarkMode ? '#181818' : '#F5F5F5')
  }
  
  @Builder
  QuickFunctionItem(title: string, subtitle: string) {
    Row() {
      Column({ space: 4 }) {
        Text(title)
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .fontColor(this.isDarkMode ? '#FFFFFF' : '#000000')
        Text(subtitle)
          .fontSize(12)
          .fontColor(this.isDarkMode ? '#CCCCCC' : '#666666')
      }
      .alignItems(HorizontalAlign.Start)
      
      Image($r('app.media.ic_arrow_right'))
        .width(16)
        .height(16)
        .fillColor(this.isDarkMode ? '#FFFFFF' : '#000000')
    }
    .width('100%')
    .justifyContent(FlexAlign.SpaceBetween)
    .padding({ top: 12, bottom: 12 })
    .onClick(() => {
      this.showServiceToast(title);
    })
  }
  
  // 过滤服务
  getFilteredServices() {
    if (this.searchText === '') {
      return this.services;
    }
    return this.services.filter(service => service.name.includes(this.searchText));
  }
  
  // 显示服务提示
  showServiceToast(serviceName: string) {
    AlertDialog.show({
      title: '提示',
      message: `您点击了${serviceName}服务`,
      confirm: {
        value: '确定',
        action: () => {
          console.info(`${serviceName} service clicked`);
        }
      }
    });
  }
}