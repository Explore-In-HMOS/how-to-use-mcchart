import { McLineChart, Options } from '@mcui/mccharts'

@Entry
@Component
struct Index {
  @State graphOptions: Options = new Options({
    series: [],
    title: {
      show: false
    },
    legend: {
      show: false
    },
    grid: {
      top: 16
    },
    xAxis: {
      axisLine: { show: false },
      axisTick: { show: false },
      axisLabel: { margin: 0 }
    },
    yAxis: {
      axisLine: { show: false },
      axisTick: { show: false },
      splitLine: { show: false },
      axisLabel: { margin: 0 }
    },
    tooltip: {
      show: false
    }
  })

  aboutToAppear(): void {
    this.setData()
  }

  build() {
    Column() {
      Column() {
        McLineChart({ options: this.graphOptions })
          .backgroundColor('#ff030337')
      }
      .size({ width: '90%', height: '60%' })
    }
    .size({ width: '100%', height: '100%' })
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .backgroundColor('#ff030337')
  }

  setData() {
    this.graphOptions.setVal({
      series: [
        {
          data: [25, 22, 15, 18, 24],
          smooth: true,
          color: '#FFFFFF',
          areaStyle: {
            show: true,
            gradient: ['#FFFFFF', '#00FFFFFF']
          }
        }
      ],
      xAxis: {
        data: Array.from({ length: 5 }, (_: undefined, i: number) => `${i + 1}`)
      }
    })
  }
}