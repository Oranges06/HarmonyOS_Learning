// 课程数据模型
class Course {
  name: string       // 课程名称
  teacher: string    // 教师
  time: string       // 时间
  location: string   // 地点
  day: number        // 星期几（1-7）
  type: string       // 课程类型
  isFavorite: boolean // 是否收藏
  duration: number   // 课程时长（分钟）

  constructor(name: string, teacher: string, time: string, location: string, day: number, type: string = '', isFavorite: boolean = false, duration: number = 0) {
    this.name = name
    this.teacher = teacher
    this.time = time
    this.location = location
    this.day = day
    this.type = type
    this.isFavorite = isFavorite
    this.duration = duration
  }
}

// 课程卡片组件
@Component
struct CourseCard {
  private course: Course = new Course('', '', '', '', 1)  // 添加默认初始化值

  build() {
    Column() {
      Text(this.course.name)
        .fontSize($r('app.float.font_16'))
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.color_black'))
        .margin({ bottom: $r('app.float.margin_8') })
      
      Row() {
        Text('教师：')
          .fontSize($r('app.float.font_14'))
          .fontColor($r('app.color.grey_700'))
        Text(this.course.teacher)
          .fontSize($r('app.float.font_14'))
          .fontColor($r('app.color.grey_700'))
      }
      .margin({ bottom: $r('app.float.margin_4') })
      
      Row() {
        Text('时间：')
          .fontSize($r('app.float.font_14'))
          .fontColor($r('app.color.grey_700'))
        Text(this.course.time)
          .fontSize($r('app.float.font_14'))
          .fontColor($r('app.color.grey_700'))
      }
      .margin({ bottom: $r('app.float.margin_4') })
      
      Row() {
        Text('地点：')
          .fontSize($r('app.float.font_14'))
          .fontColor($r('app.color.grey_700'))
        Text(this.course.location)
          .fontSize($r('app.float.font_14'))
          .fontColor($r('app.color.grey_700'))
      }
      .margin({ bottom: $r('app.float.margin_4') })
      
      Row() {
        Text('类型：')
          .fontSize($r('app.float.font_14'))
          .fontColor($r('app.color.grey_700'))
        Text(this.course.type)
          .fontSize($r('app.float.font_14'))
          .fontColor($r('app.color.grey_700'))
      }
    }
    .padding($r('app.float.pad_16'))
    .backgroundColor($r('app.color.color_white'))
    .borderRadius($r('app.float.radius_8'))
    .width('100%')
  }
}

@Entry
@Component
struct DemoPage {
  @State selectedDay: number = 1  // 当前选中的星期
  @State courses: Course[] = [     // 示例课程数据
    new Course('HarmonyOS开发基础', '张教授', '08:00-09:40', '计算机楼301', 1, '理论课', true, 100),
    new Course('移动应用开发实践', '李老师', '10:00-11:40', '实验楼501', 2, '实践课', false, 100),
    new Course('数据结构与算法', '王教授', '13:30-15:10', '计算机楼205', 3, '理论课', true, 100),
    new Course('计算机网络', '赵老师', '15:30-17:10', '计算机楼108', 4, '理论课', false, 100),
    new Course('软件工程', '钱教授', '08:00-09:40', '工程楼301', 5, '理论课', true, 100),
    new Course('人工智能导论', '孙教授', '10:00-11:40', '科技楼501', 1, '理论课', false, 100),
    new Course('操作系统原理', '周老师', '13:30-15:10', '计算机楼205', 1, '理论课', true, 100)
  ]
  
  // 获取当前选中日期的课程
  getSelectedDayCourses(): Course[] {
    return this.courses.filter(course => course.day === this.selectedDay)
  }
  
  // 计算选中日期的课程数量
  getSelectedDayCourseCount(): number {
    return this.getSelectedDayCourses().length
  }
  
  // 计算选中日期的收藏课程数量
  getSelectedDayFavoriteCourseCount(): number {
    return this.getSelectedDayCourses().filter(course => course.isFavorite).length
  }
  
  // 计算选中日期的总时长
  getSelectedDayTotalDuration(): number {
    return this.getSelectedDayCourses().reduce((total, course) => total + course.duration, 0)
  }

  build() {
    Column() {
      // 顶部导航栏
      Row() {
        Row() {
          Text('📚')
            .fontSize($r('app.float.font_20'))
            .margin({ right: $r('app.float.margin_8') })
          Text('我的课程表')
            .fontSize($r('app.float.font_18'))
            .fontWeight(FontWeight.Bold)
            .fontColor($r('app.color.color_white'))
        }
        
        Text('周' + ['一', '二', '三', '四', '五', '六', '日'][this.selectedDay - 1])
          .fontSize($r('app.float.font_16'))
          .fontColor($r('app.color.color_white'))
      }
      .width('100%')
      .height($r('app.float.bar_56'))
      .padding({ left: $r('app.float.pad_16'), right: $r('app.float.pad_16') })
      .backgroundColor($r('app.color.color_primary'))
      .justifyContent(FlexAlign.SpaceBetween)

      // 星期选择器
      Row() {
        ForEach(['一', '二', '三', '四', '五', '六', '日'], (day: string, index: number) => {
          Column() {
            Text('周' + day)
              .fontSize($r('app.float.font_14'))
              .fontColor(this.selectedDay === index + 1 ? $r('app.color.color_primary') : $r('app.color.color_black'))
              .fontWeight(this.selectedDay === index + 1 ? FontWeight.Bold : FontWeight.Normal)
          }
          .width($r('app.float.w_4'))
          .height($r('app.float.h_4'))
          .justifyContent(FlexAlign.Center)
          .alignItems(HorizontalAlign.Center)
          .backgroundColor(this.selectedDay === index + 1 ? $r('app.color.color_primary_light') : $r('app.color.color_white'))
          .borderRadius($r('app.float.radius_round'))
          .onClick(() => {
            this.selectedDay = index + 1
          })
        })
      }
      .width('100%')
      .padding({ top: $r('app.float.pad_12'), bottom: $r('app.float.pad_12') })
      .justifyContent(FlexAlign.SpaceAround)
      .backgroundColor($r('app.color.color_white'))
      
      // 统计信息
      Row() {
        Column() {
          Text(this.getSelectedDayCourseCount().toString())
            .fontSize($r('app.float.font_20'))
            .fontColor($r('app.color.color_primary'))
            .fontWeight(FontWeight.Bold)
          Text('今日课程')
            .fontSize($r('app.float.font_12'))
            .fontColor($r('app.color.grey_700'))
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Center)
        
        Column() {
          Text(this.getSelectedDayFavoriteCourseCount().toString())
            .fontSize($r('app.float.font_20'))
            .fontColor($r('app.color.color_error'))
            .fontWeight(FontWeight.Bold)
          Text('收藏课程')
            .fontSize($r('app.float.font_12'))
            .fontColor($r('app.color.grey_700'))
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Center)
        
        Column() {
          Text(this.getSelectedDayTotalDuration().toString() + '分钟')
            .fontSize($r('app.float.font_20'))
            .fontColor($r('app.color.color_success'))
            .fontWeight(FontWeight.Bold)
          Text('总时长')
            .fontSize($r('app.float.font_12'))
            .fontColor($r('app.color.grey_700'))
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Center)
      }
      .width('100%')
      .padding({ top: $r('app.float.pad_12'), bottom: $r('app.float.pad_12') })
      .backgroundColor($r('app.color.color_white'))
      .margin({ top: $r('app.float.margin_2') })

      // 课程列表
      List() {
        if (this.getSelectedDayCourses().length > 0) {
          ForEach(this.getSelectedDayCourses(), (course: Course) => {
            ListItem() {
              CourseCard({ course: course })
            }
            .margin({ bottom: $r('app.float.margin_8') })
          })
        } else {
          ListItem() {
            Column() {
              Image($r('app.media.no_class'))
                .width($r('app.float.w_10'))
                .height($r('app.float.h_10'))
                .objectFit(ImageFit.Contain)
                .margin({ bottom: $r('app.float.margin_16') })
              
              Text('周'+['一', '二', '三', '四', '五', '六', '日'][this.selectedDay - 1]+'没有课程安排')
                .fontSize($r('app.float.font_16'))
                .fontColor($r('app.color.grey_700'))
                .margin({ bottom: $r('app.float.margin_8') })
              
              Text('享受轻松的一天吧!')
                .fontSize($r('app.float.font_14'))
                .fontColor($r('app.color.grey_500'))
            }
            .width('100%')
            .justifyContent(FlexAlign.Center)
            .alignItems(HorizontalAlign.Center)
            .margin({ top: $r('app.float.margin_32') })
          }
        }
      }
      .width('100%')
      .layoutWeight(1)
      .padding({ left: $r('app.float.pad_16'), right: $r('app.float.pad_16'), top: $r('app.float.pad_16') })
      .backgroundColor($r('app.color.color_grey_100'))
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.color_grey_100'))
  }
}