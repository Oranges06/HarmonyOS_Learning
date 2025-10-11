import { display } from '@kit.ArkUI'

// 学生数据模型
interface Student {
  id: string
  name: string
  studentNumber: string
  major: string
  class: string
  avatar?: string
  scores: Score[]
  courses: Course[]
}

interface Score {
  subject: string
  score: number
  credit: number
  semester: string
}

interface Course {
  name: string
  teacher: string
  time: string
  location: string
  credit: number
  type: 'required' | 'elective'
}

interface ThemeColors {
  primary: string
  primaryVariant: string
  secondary: string
  success: string
  warning: string
  error: string
  textPrimary: string
  textSecondary: string
  textTertiary: string
  background: string
  surface: string
  elevation: string
}

interface ShadowOptions {
  radius: number
  color: string
  offsetX: number
  offsetY: number
}

interface BorderOptions {
  width: number
  color: string
}

interface TextOverflowOptions {
  overflow: TextOverflow
}

@Entry
@Component
struct StudentInfo {
  @State currentStudent: Student = {
    id: '001',
    name: '张三',
    studentNumber: '2024001',
    major: '计算机科学与技术',
    class: '计科2401班',
    scores: [
      {
        subject: '高等数学',
        score: 95,
        credit: 4,
        semester: '2025秋'
      },
      {
        subject: '程序设计基础',
        score: 92,
        credit: 3,
        semester: '2025秋'
      },
      {
        subject: '英语',
        score: 87,
        credit: 2,
        semester: '2025秋'
      },
      {
        subject: '思想政治',
        score: 90,
        credit: 3,
        semester: '2025秋'
      }
    ],
    courses: [
      {
        name: '数据结构',
        teacher: '李教授',
        time: '周一 8:00-9:40',
        location: '教学楼A101',
        credit: 4,
        type: 'required'
      },
      {
        name: '计算机网络',
        teacher: '王老师',
        time: '周二 10:00-11:40',
        location: '教学楼B201',
        credit: 3,
        type: 'required'
      },
      {
        name: '软件工程',
        teacher: '陈教授',
        time: '周三 14:00-15:40',
        location: '教学楼C301',
        credit: 3,
        type: 'required'
      },
      {
        name: '人工智能',
        teacher: '刘老师',
        time: '周四 16:00-17:40',
        location: '实验楼D401',
        credit: 2,
        type: 'elective'
      }
    ]
  }
  @State isDarkMode: boolean = false
  @State isTablet: boolean = false
  @State selectedTab: number = 0

  // 主题颜色系统
  getThemeColors(): ThemeColors {
    return this.isDarkMode ? {
      primary: '#0A84FF',
      primaryVariant: '#0969DA',
      secondary: '#5E5CE6',
      success: '#30D158',
      warning: '#FF9F0A',
      error: '#FF453A',
      textPrimary: '#FFFFFF',
      textSecondary: '#EBEBF5',
      textTertiary: '#AEAEB2',
      background: '#000000',
      surface: '#1C1C1E',
      elevation: '#2C2C2E'
    } : {
      primary: '#007AFF',
      primaryVariant: '#0056CC',
      secondary: '#5856D6',
      success: '#34C759',
      warning: '#FF9500',
      error: '#FF3B30',
      textPrimary: '#000000',
      textSecondary: '#666666',
      textTertiary: '#999999',
      background: '#FFFFFF',
      surface: '#F2F2F7',
      elevation: '#EFEFEF'
    }
  }

  aboutToAppear() {
    // 检测设备类型
    const screenWidth = px2vp(display.getDefaultDisplaySync().width)
    this.isTablet = screenWidth > 600
  }

  build() {
    Column() {
      // 顶部导航栏
      this.TopNavigationBar()
      // 主要内容区域
      if (this.isTablet) {
        // 平板端双栏布局
        this.TabletLayout()
      } else {
        // 手机端标签页布局
        this.PhoneLayout()
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor(this.getThemeColors().background)
  }

  @Builder
  TopNavigationBar() {
    Row() {
      Text('学生信息')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.getThemeColors().textPrimary)
        .layoutWeight(1)

      Row({ space: 16 }) {
        // 主题切换按钮
        Button() {
          Text(this.isDarkMode ? '🌙' : '☀️')
            .fontSize(20)
        }
        .width(40)
        .height(40)
        .backgroundColor(this.getThemeColors().surface)
        .borderRadius(20)
        .onClick(() => {
          this.isDarkMode = !this.isDarkMode
        })

        // 用户头像
        Stack() {
          Circle({ width: 40, height: 40 })
            .fill(this.getThemeColors().primary)
          Text(this.currentStudent.name.substring(0, 1))
            .fontSize(16)
            .fontColor(Color.White)
            .fontWeight(FontWeight.Bold)
        }
      }
    }
    .width('100%')
    .padding({
      left: 20,
      right: 20,
      top: 16,
      bottom: 16
    })
    .backgroundColor(this.getThemeColors().surface)
    .shadow({
      radius: 4,
      color: this.isDarkMode ? '#FFFFFF10' : '#00000010',
      offsetX: 0,
      offsetY: 2
    } as ShadowOptions)
  }

  @Builder
  PhoneLayout() {
    Column() {
      // 标签栏
      Row() {
        this.TabButton('基础信息', 0)
        this.TabButton('成绩分析', 1)
        this.TabButton('课程表', 2)
      }
      .width('100%')
      .padding({
        left: 20,
        right: 20,
        top: 16,
        bottom: 16
      })
      .backgroundColor(this.getThemeColors().surface)

      // 内容区域
      Scroll() {
        Column({ space: 20 }) {
          if (this.selectedTab === 0) {
            this.StudentInfoCard()
          } else if (this.selectedTab === 1) {
            this.ScoreAnalysisSection()
          } else {
            this.CourseScheduleSection()
          }
        }
        .padding(20)
      }
      .layoutWeight(1)
    }
  }

  @Builder
  TabletLayout() {
    Row() {
      // 左侧边栏
      Column({ space: 20 }) {
        this.StudentInfoCard()
        this.ScoreAnalysisSection()
      }
      .width('45%')
      .padding(20)

      // 右侧内容区
      Column() {
        this.CourseScheduleSection()
      }
      .width('55%')
      .padding(20)
    }
    .layoutWeight(1)
  }

  @Builder
  TabButton(title: string, index: number) {
    Button(title)
      .fontSize(14)
      .fontColor(this.selectedTab === index ? Color.White : this.getThemeColors().textSecondary)
      .backgroundColor(this.selectedTab === index ? this.getThemeColors().primary : Color.Transparent)
      .borderRadius(20)
      .padding({
        left: 16,
        right: 16,
        top: 8,
        bottom: 8
      })
      .onClick(() => {
        this.selectedTab = index
      })
      .layoutWeight(1)
  }

  @Builder
  StudentInfoCard() {
    Column({ space: 16 }) {
      Text('基础信息')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.getThemeColors().textPrimary)
        .alignSelf(ItemAlign.Start)

      Row({ space: 16 }) {
        // 头像
        Stack() {
          Circle({ width: 80, height: 80 })
            .fill(this.getThemeColors().primary)
            .shadow({
              radius: 8,
              color: this.getThemeColors().primary + '30',
              offsetX: 0,
              offsetY: 4
            } as ShadowOptions)
          Text(this.currentStudent.name.substring(0, 1))
            .fontSize(20)
            .fontColor(Color.White)
            .fontWeight(FontWeight.Bold)
        }

        // 基本信息
        Column({ space: 8 }) {
          Row({ space: 12 }) {
            Text(this.currentStudent.name)
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor(this.getThemeColors().textPrimary)

            Text(this.currentStudent.major)
              .fontSize(12)
              .fontColor(this.getThemeColors().textSecondary)
              .padding({
                left: 8,
                right: 8,
                top: 4,
                bottom: 4
              })
              .backgroundColor(this.getThemeColors().primary + '20')
              .borderRadius(12)
          }

          Text(`学号：${this.currentStudent.studentNumber}`)
            .fontSize(14)
            .fontColor(this.getThemeColors().textSecondary)

          Text(`班级：${this.currentStudent.class}`)
            .fontSize(14)
            .fontColor(this.getThemeColors().textSecondary)
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)
      }
      .alignItems(VerticalAlign.Top)

      // 快速统计
      Row({ space: 16 }) {
        this.StatisticItem('总学分', this.calculateTotalCredits().toString())
        this.StatisticItem('平均分', this.calculateAverageScore().toFixed(1))
        this.StatisticItem('课程数', this.currentStudent.courses.length.toString())
      }
      .justifyContent(FlexAlign.SpaceEvenly)
      .width('100%')
    }
    .padding({
      left: 20,
      right: 20,
      top: 20,
      bottom: 20
    })
    .backgroundColor(this.getThemeColors().surface)
    .borderRadius(16)
    .shadow({
      radius: 8,
      color: this.isDarkMode ? '#FFFFFF10' : '#00000010',
      offsetX: 0,
      offsetY: 4
    } as ShadowOptions)
  }

  @Builder
  StatisticItem(label: string, value: string) {
    Column({ space: 4 }) {
      Text(value)
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.getThemeColors().primary)

      Text(label)
        .fontSize(12)
        .fontColor(this.getThemeColors().textSecondary)
    }
    .alignItems(HorizontalAlign.Center)
  }

  @Builder
  ScoreAnalysisSection() {
    Column({ space: 16 }) {
      Row() {
        Text('成绩分析')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor(this.getThemeColors().textPrimary)

        Blank()

        Text(`平均分: ${this.calculateAverageScore().toFixed(1)}`)
          .fontSize(14)
          .fontColor(this.getThemeColors().success)
          .fontWeight(FontWeight.Medium)
      }

      // 成绩列表
      Column({ space: 12 }) {
        ForEach(this.currentStudent.scores, (score: Score) => {
          this.ScoreCard(score)
        })
      }
    }
    .padding({
      left: 20,
      right: 20,
      top: 20,
      bottom: 20
    })
    .backgroundColor(this.getThemeColors().surface)
    .borderRadius(16)
    .shadow({
      radius: 8,
      color: this.isDarkMode ? '#FFFFFF10' : '#00000010',
      offsetX: 0,
      offsetY: 4
    } as ShadowOptions)
  }

  @Builder
  ScoreCard(score: Score) {
    Row() {
      Column({ space: 4 }) {
        Text(score.subject)
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .fontColor(this.getThemeColors().textPrimary)

        Text(`${score.credit}学分 • ${score.semester}`)
          .fontSize(12)
          .fontColor(this.getThemeColors().textTertiary)
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)

      // 成绩显示
      Row({ space: 8 }) {
        Text(score.score.toString())
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor(this.getScoreColor(score.score))

        // 等级标识
        Text(this.getScoreGrade(score.score))
          .fontSize(12)
          .fontColor(Color.White)
          .padding({
            left: 6,
            right: 6,
            top: 2,
            bottom: 2
          })
          .backgroundColor(this.getScoreColor(score.score))
          .borderRadius(8)
      }
    }
    .padding({
      left: 16,
      right: 16,
      top: 12,
      bottom: 12
    })
    .backgroundColor(this.getThemeColors().elevation)
    .borderRadius(12)
    .border({
      width: 1,
      color: this.getScoreColor(score.score) + '20'
    } as BorderOptions)
  }

  @Builder
  CourseScheduleSection() {
    Column({ space: 16 }) {
      Text('本学期课程')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.getThemeColors().textPrimary)
        .alignSelf(ItemAlign.Start)

      // 课程网格
      Grid() {
        ForEach(this.currentStudent.courses, (course: Course) => {
          GridItem() {
            this.CourseCard(course)
          }
        })
      }
      .columnsTemplate(this.isTablet ? '1fr 1fr' : '1fr')
      .rowsGap(12)
      .columnsGap(12)
      .width('100%')
    }
    .padding({
      left: 20,
      right: 20,
      top: 20,
      bottom: 20
    })
    .backgroundColor(this.getThemeColors().surface)
    .borderRadius(16)
    .shadow({
      radius: 8,
      color: this.isDarkMode ? '#FFFFFF10' : '#00000010',
      offsetX: 0,
      offsetY: 4
    } as ShadowOptions)
  }

  @Builder
  CourseCard(course: Course) {
    Column({ space: 12 }) {
      Row() {
        Text(course.name)
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor(this.getThemeColors().textPrimary)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis } as TextOverflowOptions)
          .layoutWeight(1)

        Text(course.type === 'required' ? '必修' : '选修')
          .fontSize(10)
          .fontColor(Color.White)
          .padding({
            left: 6,
            right: 6,
            top: 2,
            bottom: 2
          })
          .backgroundColor(course.type === 'required' ? this.getThemeColors().primary : this.getThemeColors().secondary)
          .borderRadius(8)
      }

      Column({ space: 6 }) {
        Row({ space: 8 }) {
          Text('👨‍🏫')
            .fontSize(12)
          Text(course.teacher)
            .fontSize(12)
            .fontColor(this.getThemeColors().textSecondary)
            .layoutWeight(1)
        }

        Row({ space: 8 }) {
          Text('🕐')
            .fontSize(12)
          Text(course.time)
            .fontSize(12)
            .fontColor(this.getThemeColors().textSecondary)
            .layoutWeight(1)
        }

        Row({ space: 8 }) {
          Text('📍')
            .fontSize(12)
          Text(course.location)
            .fontSize(12)
            .fontColor(this.getThemeColors().textSecondary)
            .layoutWeight(1)
        }

        Row({ space: 8 }) {
          Text('💎')
            .fontSize(12)
          Text(`${course.credit}学分`)
            .fontSize(12)
            .fontColor(this.getThemeColors().primary)
            .fontWeight(FontWeight.Medium)
            .layoutWeight(1)
        }
      }
      .alignItems(HorizontalAlign.Start)
    }
    .padding({
      left: 16,
      right: 16,
      top: 16,
      bottom: 16
    })
    .backgroundColor(this.getThemeColors().elevation)
    .borderRadius(12)
    .border({
      width: 1,
      color: this.getThemeColors().textTertiary + '20'
    } as BorderOptions)
  }

  // 工具方法
  calculateTotalCredits(): number {
    return this.currentStudent.scores.reduce((total, score) => total + score.credit, 0)
  }

  calculateAverageScore(): number {
    const totalScore = this.currentStudent.scores.reduce((total, score) => total + score.score * score.credit, 0)
    const totalCredits = this.calculateTotalCredits()
    return totalCredits > 0 ? totalScore / totalCredits : 0
  }

  getScoreColor(score: number): string {
    if (score >= 90) {
      return this.getThemeColors().success
    }
    if (score >= 80) {
      return this.getThemeColors().warning
    }
    if (score >= 60) {
      return this.getThemeColors().primary
    }
    return this.getThemeColors().error
  }

  getScoreGrade(score: number): string {
    if (score >= 90) {
      return 'A'
    }
    if (score >= 80) {
      return 'B'
    }
    if (score >= 70) {
      return 'C'
    }
    if (score >= 60) {
      return 'D'
    }
    return 'F'
  }
}