// 定义学生信息类型
interface ListStudentInfo {
  id: string;
  name: string;
  major: string;
  grade: string;
  gpa: number;
}

// 子组件：学生信息卡片
@Component
struct StudentCard {
  @Prop student: ListStudentInfo;
  @Prop isSelected: boolean;

  build() {
    Column({ space: 10 }) {
      Row() {
        Text(this.student.name)
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor(this.isSelected ? Color.White : '#333333')
          .flexGrow(1)

        Text(this.student.grade)
          .fontSize(12)
          .fontColor(this.isSelected ? Color.White : Color.Blue)
          .backgroundColor(this.isSelected ? 'rgba(255,255,255,0.3)' : '#E3F2FD')
          .padding({
            left: 8,
            right: 8,
            top: 4,
            bottom: 4
          })
          .borderRadius(10)
      }
      .width('100%')

      Text(`学号：${this.student.id}`)
        .fontSize(12)
        .fontColor(this.isSelected ? 'rgba(255,255,255,0.8)' : '#666666')

      Text(this.student.major)
        .fontSize(14)
        .fontColor(this.isSelected ? 'rgba(255,255,255,0.9)' : '#999999')

      Text(`GPA：${this.student.gpa.toFixed(2)}`)
        .fontSize(14)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.isSelected ? Color.White : (this.student.gpa >= 3.5 ? Color.Green : Color.Orange))
    }
    .width('100%')
    .padding(15)
    .backgroundColor(this.isSelected ? '#1976D2' : Color.White)
    .borderRadius(12)
    .border({
      width: this.isSelected ? 2 : 1,
      color: this.isSelected ? '#1976D2' : '#E0E0E0'
    })
    .shadow({
      radius: this.isSelected ? 8 : 4,
      color: this.isSelected ? 'rgba(25,118,210,0.3)' : '#E0E0E0',
      offsetX: 0,
      offsetY: 2
    })
  }
}

// 父组件：学生列表
@Entry
@Component
struct StudentListPage {
  @State students: ListStudentInfo[] = [
    {
      id: 'CS001',
      name: '张三',
      major: '计算机科学与技术',
      grade: '大二',
      gpa: 3.8
    },
    {
      id: 'CS002',
      name: '李四',
      major: '软件工程',
      grade: '大三',
      gpa: 3.6
    },
    {
      id: 'CS003',
      name: '王五',
      major: '大数据技术',
      grade: '大一',
      gpa: 3.9
    },
    {
      id: 'CS004',
      name: '赵六',
      major: '人工智能',
      grade: '大四',
      gpa: 3.4
    }
  ];
  @State selectedStudentId: string = '';

  build() {
    Navigation() {
      Column({ space: 20 }) {
        Text('班级学生管理')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)

        Text(`选中学生：${this.selectedStudentId || '无'}`)
          .fontSize(14)
          .fontColor(Color.Gray)

        Grid() {
          ForEach(this.students, (student: ListStudentInfo) => {
            GridItem() {
              StudentCard({
                student: student,
                isSelected: this.selectedStudentId === student.id
              })
            }
            .onClick(() => {
              this.selectedStudentId = this.selectedStudentId === student.id ? '' : student.id;
            })
          })
        }
        .columnsTemplate('1fr 1fr')
        .rowsGap(15)
        .columnsGap(15)
        .width('100%')

        if (this.selectedStudentId) {
          Row({ space: 15 }) {
            Button('查看详情')
              .flexGrow(1)
              .backgroundColor('#2196F3')
              .onClick(() => {
                console.log(`查看学生详情：${this.selectedStudentId}`);
              })

            Button('编辑信息')
              .flexGrow(1)
              .backgroundColor('#4CAF50')
              .onClick(() => {
                console.log(`编辑学生信息：${this.selectedStudentId}`);
              })
          }
          .width('100%')
        }
      }
      .padding(16)
    }
    .title('StudentListPage')
    .titleMode(NavigationTitleMode.Mini)
    .hideBackButton(false)
    .navBarWidth('100%')
    .navBarPosition(NavBarPosition.Start)
  }
}
