import { display } from '@kit.ArkUI'

// 天气数据模型
interface WeatherData {
  city: string
  temperature: number
  condition: WeatherCondition
  humidity: number
  windSpeed: number
  pressure: number
  uvIndex: number
  visibility: number
  feelsLike: number
  forecast: DailyForecast[]
  hourlyForecast: HourlyForecast[]
}

interface DailyForecast {
  date: string
  condition: WeatherCondition
  highTemp: number
  lowTemp: number
  precipitation: number
}

interface HourlyForecast {
  time: string
  temperature: number
  condition: WeatherCondition
  precipitation: number
}

enum WeatherCondition {
  SUNNY = 'sunny',
  CLOUDY = 'cloudy',
  RAINY = 'rainy',
  SNOWY = 'snowy',
  WINDY = 'windy'
}

interface ThemeColors {
  primary: string
  primaryVariant: string
  secondary: string
  accent: string
  background: string
  surface: string
  elevation: string
  textPrimary: string
  textSecondary: string
  textTertiary: string
  success: string
  warning: string
  error: string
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

interface ThemeConfig {
  light: ThemeColors
  dark: ThemeColors
}

interface AllThemes {
  blue: ThemeConfig
  purple: ThemeConfig
  green: ThemeConfig
  orange: ThemeConfig
}

@Entry
@Component
struct WeatherApp {
  @State currentWeather: WeatherData = {
    city: '北京',
    temperature: 22,
    condition: WeatherCondition.SUNNY,
    humidity: 65,
    windSpeed: 12,
    pressure: 1013,
    uvIndex: 6,
    visibility: 10,
    feelsLike: 25,
    forecast: [
      {
        date: '今天',
        condition: WeatherCondition.SUNNY,
        highTemp: 25,
        lowTemp: 15,
        precipitation: 0
      },
      {
        date: '明天',
        condition: WeatherCondition.CLOUDY,
        highTemp: 23,
        lowTemp: 12,
        precipitation: 10
      },
      {
        date: '后天',
        condition: WeatherCondition.RAINY,
        highTemp: 18,
        lowTemp: 8,
        precipitation: 80
      },
      {
        date: '周四',
        condition: WeatherCondition.CLOUDY,
        highTemp: 20,
        lowTemp: 10,
        precipitation: 20
      },
      {
        date: '周五',
        condition: WeatherCondition.SUNNY,
        highTemp: 24,
        lowTemp: 14,
        precipitation: 0
      }
    ],
    hourlyForecast: [
      { time: '现在', temperature: 22, condition: WeatherCondition.SUNNY, precipitation: 0 },
      { time: '13:00', temperature: 24, condition: WeatherCondition.SUNNY, precipitation: 0 },
      { time: '14:00', temperature: 25, condition: WeatherCondition.CLOUDY, precipitation: 10 },
      { time: '15:00', temperature: 24, condition: WeatherCondition.CLOUDY, precipitation: 15 },
      { time: '16:00', temperature: 23, condition: WeatherCondition.RAINY, precipitation: 60 },
      { time: '17:00', temperature: 21, condition: WeatherCondition.RAINY, precipitation: 80 }
    ]
  }
  
  @State isDarkMode: boolean = false
  @State isTablet: boolean = false
  @State selectedTab: number = 0
  @State currentTheme: string = 'blue' // blue, purple, green, orange

  // 主题颜色系统
  getThemeColors(): ThemeColors {
    return this.getThemeByName(this.currentTheme)
  }

  private getThemeByName(themeName: string): ThemeColors {
    if (themeName === 'blue') {
      return this.isDarkMode ? this.getBlueDarkTheme() : this.getBlueTheme()
    } else if (themeName === 'purple') {
      return this.isDarkMode ? this.getPurpleDarkTheme() : this.getPurpleTheme()
    } else if (themeName === 'green') {
      return this.isDarkMode ? this.getGreenDarkTheme() : this.getGreenTheme()
    } else if (themeName === 'orange') {
      return this.isDarkMode ? this.getOrangeDarkTheme() : this.getOrangeTheme()
    } else {
      return this.isDarkMode ? this.getBlueDarkTheme() : this.getBlueTheme()
    }
  }

  private getBlueTheme(): ThemeColors {
    return {
      primary: '#007AFF',
      primaryVariant: '#0056CC',
      secondary: '#5856D6',
      accent: '#FF9500',
      background: '#F2F2F7',
      surface: '#FFFFFF',
      elevation: '#EFEFEF',
      textPrimary: '#000000',
      textSecondary: '#666666',
      textTertiary: '#999999',
      success: '#34C759',
      warning: '#FF9500',
      error: '#FF3B30'
    }
  }

  private getBlueDarkTheme(): ThemeColors {
    return {
      primary: '#0A84FF',
      primaryVariant: '#0969DA',
      secondary: '#5E5CE6',
      accent: '#FF9F0A',
      background: '#000000',
      surface: '#1C1C1E',
      elevation: '#2C2C2E',
      textPrimary: '#FFFFFF',
      textSecondary: '#EBEBF5',
      textTertiary: '#AEAEB2',
      success: '#30D158',
      warning: '#FF9F0A',
      error: '#FF453A'
    }
  }

  private getPurpleTheme(): ThemeColors {
    return {
      primary: '#8B5CF6',
      primaryVariant: '#7C3AED',
      secondary: '#A855F7',
      accent: '#F59E0B',
      background: '#FAF5FF',
      surface: '#FFFFFF',
      elevation: '#F3E8FF',
      textPrimary: '#1F2937',
      textSecondary: '#6B7280',
      textTertiary: '#9CA3AF',
      success: '#10B981',
      warning: '#F59E0B',
      error: '#EF4444'
    }
  }

  private getPurpleDarkTheme(): ThemeColors {
    return {
      primary: '#A78BFA',
      primaryVariant: '#8B5CF6',
      secondary: '#C084FC',
      accent: '#FBBF24',
      background: '#0F0F23',
      surface: '#1E1B4B',
      elevation: '#312E81',
      textPrimary: '#F9FAFB',
      textSecondary: '#E5E7EB',
      textTertiary: '#D1D5DB',
      success: '#34D399',
      warning: '#FBBF24',
      error: '#F87171'
    }
  }

  private getGreenTheme(): ThemeColors {
    return {
      primary: '#10B981',
      primaryVariant: '#059669',
      secondary: '#34D399',
      accent: '#F59E0B',
      background: '#F0FDF4',
      surface: '#FFFFFF',
      elevation: '#ECFDF5',
      textPrimary: '#1F2937',
      textSecondary: '#6B7280',
      textTertiary: '#9CA3AF',
      success: '#10B981',
      warning: '#F59E0B',
      error: '#EF4444'
    }
  }

  private getGreenDarkTheme(): ThemeColors {
    return {
      primary: '#34D399',
      primaryVariant: '#10B981',
      secondary: '#6EE7B7',
      accent: '#FBBF24',
      background: '#0C1F17',
      surface: '#1F2937',
      elevation: '#374151',
      textPrimary: '#F9FAFB',
      textSecondary: '#E5E7EB',
      textTertiary: '#D1D5DB',
      success: '#34D399',
      warning: '#FBBF24',
      error: '#F87171'
    }
  }

  private getOrangeTheme(): ThemeColors {
    return {
      primary: '#F97316',
      primaryVariant: '#EA580C',
      secondary: '#FB923C',
      accent: '#8B5CF6',
      background: '#FFF7ED',
      surface: '#FFFFFF',
      elevation: '#FFEDD5',
      textPrimary: '#1F2937',
      textSecondary: '#6B7280',
      textTertiary: '#9CA3AF',
      success: '#10B981',
      warning: '#F59E0B',
      error: '#EF4444'
    }
  }

  private getOrangeDarkTheme(): ThemeColors {
    return {
      primary: '#FB923C',
      primaryVariant: '#F97316',
      secondary: '#FDBA74',
      accent: '#A78BFA',
      background: '#1C1917',
      surface: '#292524',
      elevation: '#44403C',
      textPrimary: '#F9FAFB',
      textSecondary: '#E5E7EB',
      textTertiary: '#D1D5DB',
      success: '#34D399',
      warning: '#FBBF24',
      error: '#F87171'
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
        // 平板端布局
        this.TabletLayout()
      } else {
        // 手机端布局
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
      Text('天气')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.getThemeColors().textPrimary)
        .layoutWeight(1)

      Row({ space: 12 }) {
        // 主题选择器
        Row({ space: 8 }) {
          this.ThemeButton('blue', '#007AFF')
          this.ThemeButton('purple', '#8B5CF6')
          this.ThemeButton('green', '#10B981')
          this.ThemeButton('orange', '#F97316')
        }

        // 明暗模式切换
        Button() {
          Row({ space: 4 }) {
            Text(this.isDarkMode ? '🌙' : '☀️')
              .fontSize(16)
            Text(this.isDarkMode ? '夜间' : '日间')
              .fontSize(12)
              .fontColor(this.getThemeColors().textSecondary)
          }
        }
        .width(this.isDarkMode ? 60 : 60)
        .height(36)
        .backgroundColor(this.getThemeColors().elevation)
        .borderRadius(18)
        .border({
          width: 1,
          color: this.getThemeColors().primary + '40'
        })
        .shadow({
          radius: 4,
          color: this.isDarkMode ? '#FFFFFF15' : '#00000015',
          offsetX: 0,
          offsetY: 2
        })
        .onClick(() => {
          this.isDarkMode = !this.isDarkMode
        })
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
    })
  }

  @Builder
  ThemeButton(theme: string, color: string) {
    Button()
      .width(24)
      .height(24)
      .backgroundColor(color)
      .borderRadius(12)
      .border({
        width: this.currentTheme === theme ? 2 : 0,
        color: this.getThemeColors().textPrimary
      })
      .onClick(() => {
        this.currentTheme = theme
      })
  }

  @Builder
  PhoneLayout() {
    Column() {
      // 标签栏
      Row() {
        this.TabButton('当前', 0)
        this.TabButton('小时', 1)
        this.TabButton('未来', 2)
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
            this.CurrentWeatherSection()
            this.WeatherDetailsSection()
          } else if (this.selectedTab === 1) {
            this.HourlyForecastSection()
          } else {
            this.DailyForecastSection()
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
      // 左侧
      Column({ space: 20 }) {
        this.CurrentWeatherSection()
        this.WeatherDetailsSection()
      }
      .width('40%')
      .padding(20)

      // 右侧
      Column({ space: 20 }) {
        this.HourlyForecastSection()
        this.DailyForecastSection()
      }
      .width('60%')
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
  CurrentWeatherSection() {
    Column({ space: 20 }) {
      // 城市和温度
      Column({ space: 8 }) {
        Text(this.currentWeather.city)
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor(this.getThemeColors().textPrimary)

        Row({ space: 16 }) {
          // 天气图标
          Image($r(`app.media.weather_${this.currentWeather.condition}`))
            .width(80)
            .height(80)
            .fillColor(this.getThemeColors().primary)

          Column({ space: 4 }) {
            Text(`${this.currentWeather.temperature}°`)
              .fontSize(48)
              .fontWeight(FontWeight.Bold)
              .fontColor(this.getThemeColors().textPrimary)

            Text(`体感 ${this.currentWeather.feelsLike}°`)
              .fontSize(14)
              .fontColor(this.getThemeColors().textSecondary)
          }
          .alignItems(HorizontalAlign.Start)
        }
        .justifyContent(FlexAlign.Center)

        Text(this.getWeatherDescription(this.currentWeather.condition))
          .fontSize(16)
          .fontColor(this.getThemeColors().textSecondary)
      }
      .alignItems(HorizontalAlign.Center)
    }
    .width('100%')
    .padding({
      left: 24,
      right: 24,
      top: 32,
      bottom: 32
    })
    .backgroundColor(this.getThemeColors().surface)
    .borderRadius(20)
    .shadow({
      radius: 12,
      color: this.isDarkMode ? '#FFFFFF10' : '#00000010',
      offsetX: 0,
      offsetY: 6
    })
  }

  @Builder
  WeatherDetailsSection() {
    Column({ space: 16 }) {
      Text('详细信息')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.getThemeColors().textPrimary)
        .alignSelf(ItemAlign.Start)

      Grid() {
        GridItem() {
          this.WeatherDetailItem('湿度', `${this.currentWeather.humidity}%`, 'humidity_icon')
        }
        GridItem() {
          this.WeatherDetailItem('风速', `${this.currentWeather.windSpeed}km/h`, 'wind_icon')
        }
        GridItem() {
          this.WeatherDetailItem('气压', `${this.currentWeather.pressure}hPa`, 'pressure_icon')
        }
        GridItem() {
          this.WeatherDetailItem('紫外线', this.getUVIndexText(this.currentWeather.uvIndex), 'uv_icon')
        }
        GridItem() {
          this.WeatherDetailItem('能见度', `${this.currentWeather.visibility}km`, 'visibility_icon')
        }
        GridItem() {
          this.WeatherDetailItem('空气质量', '良好', 'air_quality_icon')
        }
      }
      .columnsTemplate(this.isTablet ? '1fr 1fr 1fr' : '1fr 1fr')
      .rowsGap(16)
      .columnsGap(16)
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
    })
  }

  @Builder
  WeatherDetailItem(label: string, value: string, iconName: string) {
    Column({ space: 10 }) {
      // 图标区域
      Stack() {
        Circle({ width: 40, height: 40 })
          .fill(this.getThemeColors().primary + '20')
        
        Image($r(`app.media.${iconName}`))
          .width(24)
          .height(24)
          .fillColor(this.getThemeColors().primary)
      }

      // 数值
      Text(value)
        .fontSize(16)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.getThemeColors().textPrimary)

      // 标签
      Text(label)
        .fontSize(12)
        .fontColor(this.getThemeColors().textSecondary)
    }
    .alignItems(HorizontalAlign.Center)
    .justifyContent(FlexAlign.Center)
    .width('100%')
    .height(120)
    .padding({
      left: 12,
      right: 12,
      top: 16,
      bottom: 16
    })
    .backgroundColor(this.getThemeColors().elevation)
    .borderRadius(16)
    .shadow({
      radius: 4,
      color: this.isDarkMode ? '#FFFFFF08' : '#00000008',
      offsetX: 0,
      offsetY: 2
    })
  }

  @Builder
  HourlyForecastSection() {
    Column({ space: 16 }) {
      Text('24小时预报')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.getThemeColors().textPrimary)
        .alignSelf(ItemAlign.Start)

      Scroll() {
        Row({ space: 16 }) {
          ForEach(this.currentWeather.hourlyForecast, (forecast: HourlyForecast) => {
            this.HourlyForecastCard(forecast)
          })
        }
        .padding({
          left: 4,
          right: 4
        })
      }
      .scrollable(ScrollDirection.Horizontal)
      .scrollBar(BarState.Off)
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
    })
  }

  @Builder
  HourlyForecastCard(forecast: HourlyForecast) {
    Column({ space: 8 }) {
      // 时间
      Text(forecast.time)
        .fontSize(12)
        .fontColor(this.getThemeColors().textSecondary)
        .height(16)

      // 天气图标
      Image($r(`app.media.weather_${forecast.condition}`))
        .width(32)
        .height(32)
        .fillColor(this.getThemeColors().primary)

      // 温度
      Text(`${forecast.temperature}°`)
        .fontSize(14)
        .fontWeight(FontWeight.Medium)
        .fontColor(this.getThemeColors().textPrimary)
        .height(20)

      // 降水概率（固定高度区域）
      Stack() {
        if (forecast.precipitation > 0) {
          Text(`${forecast.precipitation}%`)
            .fontSize(10)
            .fontColor(this.getThemeColors().accent)
        }
      }
      .width('100%')
      .height(14)
      .alignContent(Alignment.Center)
    }
    .alignItems(HorizontalAlign.Center)
    .justifyContent(FlexAlign.SpaceBetween)
    .width(80)
    .height(110)
    .padding({
      left: 12,
      right: 12,
      top: 12,
      bottom: 12
    })
    .backgroundColor(this.getThemeColors().elevation)
    .borderRadius(12)
    .shadow({
      radius: 4,
      color: this.isDarkMode ? '#FFFFFF08' : '#00000008',
      offsetX: 0,
      offsetY: 2
    })
  }

  @Builder
  DailyForecastSection() {
    Column({ space: 16 }) {
      Text('5天预报')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.getThemeColors().textPrimary)
        .alignSelf(ItemAlign.Start)

      Column({ space: 12 }) {
        ForEach(this.currentWeather.forecast, (forecast: DailyForecast) => {
          this.DailyForecastCard(forecast)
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
    })
  }

  @Builder
  DailyForecastCard(forecast: DailyForecast) {
    Row() {
      Text(forecast.date)
        .fontSize(14)
        .fontColor(this.getThemeColors().textPrimary)
        .width(60)

      Row({ space: 8 }) {
        Image($r(`app.media.weather_${forecast.condition}`))
          .width(24)
          .height(24)
          .fillColor(this.getThemeColors().primary)

        if (forecast.precipitation > 0) {
          Text(`${forecast.precipitation}%`)
            .fontSize(12)
            .fontColor(this.getThemeColors().accent)
            .width(40)
        } else {
          Blank()
            .width(40)
        }
      }
      .layoutWeight(1)

      Row({ space: 8 }) {
        Text(`${forecast.lowTemp}°`)
          .fontSize(14)
          .fontColor(this.getThemeColors().textSecondary)

        Text(`${forecast.highTemp}°`)
          .fontSize(14)
          .fontWeight(FontWeight.Medium)
          .fontColor(this.getThemeColors().textPrimary)
      }
    }
    .width('100%')
    .padding({
      left: 16,
      right: 16,
      top: 12,
      bottom: 12
    })
    .backgroundColor(this.getThemeColors().elevation)
    .borderRadius(12)
  }

  // 工具方法
  getWeatherDescription(condition: WeatherCondition): string {
    switch (condition) {
      case WeatherCondition.SUNNY:
        return '晴朗'
      case WeatherCondition.CLOUDY:
        return '多云'
      case WeatherCondition.RAINY:
        return '雨天'
      case WeatherCondition.SNOWY:
        return '雪天'
      case WeatherCondition.WINDY:
        return '大风'
      default:
        return '未知'
    }
  }

  getUVIndexText(uvIndex: number): string {
    if (uvIndex <= 2) return '低'
    if (uvIndex <= 5) return '中等'
    if (uvIndex <= 7) return '高'
    if (uvIndex <= 10) return '很高'
    return '极高'
  }
}