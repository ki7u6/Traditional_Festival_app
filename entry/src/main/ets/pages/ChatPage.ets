import router from '@ohos.router'
import http from '@ohos.net.http'

interface Festival {
  id: number
  name: string
  emoji: string
  lunarDate: string
  solarDate: string
  origin: string
  customs: string
  foods: string
  meaning: string
  category: string
}

interface ChatMsg {
  role: string
  content: string
}

interface ApiChatResponse {
  code: number
  data: string
}

@Entry
@Component
struct ChatPage {
  @State messages: ChatMsg[] = []
  @State inputText: string = ''
  @State loading: boolean = false
  @State festival: Festival | null = null
  @State showQuick: boolean = true
  @State btnQ1: string = ''
  @State btnQ2: string = ''
  @State btnQ3: string = ''
  @State btnQ4: string = ''
  @State btnQ5: string = ''
  scroller: Scroller = new Scroller()
  sessionId: string = `s${Date.now()}`

  aboutToAppear() {
    const params = router.getParams() as Record<string, string>
    if (params && params['festival']) {
      this.festival = JSON.parse(params['festival']) as Festival
    }
    const name = this.festival?.name ?? '传统节日'
    this.btnQ1 = `${name}的起源是什么`
    this.btnQ2 = `${name}有哪些传统习俗`
    this.btnQ3 = `${name}吃什么传统食物`
    this.btnQ4 = `推荐和${name}相关的节日`
    this.btnQ5 = `${name}有哪些经典诗词`

    if (this.festival) {
      this.messages.push({
        role: 'assistant',
        content: `🏮 欢迎来到华节志！\n\n为您介绍【${this.festival.emoji} ${this.festival.name}】\n\n📅 时间：${this.festival.lunarDate}（${this.festival.solarDate}）\n\n📖 起源：${this.festival.origin}\n\n🎊 习俗：${this.festival.customs}\n\n🍽️ 食物：${this.festival.foods}\n\n💡 意义：${this.festival.meaning}\n\n请点击下方快捷按钮或直接输入问题！`
      })
    } else {
      this.messages.push({
        role: 'assistant',
        content: '🏮 欢迎来到华节志！\n\n我精通中华传统节日与二十四节气文化，涵盖春节、清明、端午、中秋等13个传统节日，以及立春、冬至等24个节气。\n\n请问您想了解哪个节日呢？'
      })
    }
  }

  async sendMessage(msg?: string): Promise<void> {
    const userMsg = (msg !== undefined && msg !== '' ? msg : this.inputText).trim()
    if (userMsg === '' || this.loading) return
    this.inputText = ''
    this.showQuick = false
    this.messages.push({ role: 'user', content: userMsg })
    this.loading = true
    setTimeout((): void => { this.scroller.scrollEdge(Edge.Bottom) }, 100)

    try {
      const httpReq = http.createHttp()
      httpReq.request('http://10.0.2.2:8080/api/agent/chat', {
        method: http.RequestMethod.POST,
        header: { 'Content-Type': 'application/json' },
        extraData: JSON.stringify({
          message: userMsg,
          sessionId: this.sessionId,
          festivalId: this.festival?.id
        }),
        connectTimeout: 10000,
        readTimeout: 30000
      }, (err, data): void => {
        if (!err && data.responseCode === 200) {
          const result = JSON.parse(data.result as string) as ApiChatResponse
          this.messages.push({ role: 'assistant', content: result.data })
        } else {
          this.messages.push({ role: 'assistant', content: '⚠️ 网络连接失败，请确认SpringBoot后端已启动。' })
        }
        this.loading = false
        setTimeout((): void => { this.scroller.scrollEdge(Edge.Bottom) }, 100)
      })
    } catch (e) {
      this.messages.push({ role: 'assistant', content: '⚠️ 请求出错，请稍后再试。' })
      this.loading = false
    }
  }

  build() {
    Column() {
      // 顶部
      Row() {
        Button('← 返回').fontSize(15).fontColor('#FFFFFF').backgroundColor(Color.Transparent)
          .onClick((): void => router.back())
        Blank()
        Column() {
          Text('节日文化助手').fontSize(16).fontWeight(FontWeight.Bold).fontColor('#FFFFFF')
          Text(this.festival ? `正在聊：${this.festival.name}` : '随时为您解答')
            .fontSize(11).fontColor('#FFD700')
        }
        Blank()
        Text('🤖').fontSize(24)
      }
      .width('100%').padding({ left: 16, right: 16, top: 14, bottom: 14 }).backgroundColor('#8B1A1A')

      // 消息列表
      Scroll(this.scroller) {
        Column({ space: 12 }) {
          ForEach(this.messages, (msg: ChatMsg): void => {
            if (msg.role === 'assistant') {
              Row() {
                Text('🏮').fontSize(24).margin({ right: 8 }).alignSelf(ItemAlign.End)
                Text(msg.content).fontSize(14).fontColor('#333333')
                  .backgroundColor('#FFFFFF').borderRadius(12).padding(12)
                  .constraintSize({ maxWidth: '75%' }).lineHeight(22)
                Blank()
              }.width('100%').padding({ left: 16, right: 16 })
            } else {
              Row() {
                Blank()
                Text(msg.content).fontSize(14).fontColor('#FFFFFF')
                  .backgroundColor('#8B1A1A').borderRadius(12).padding(12)
                  .constraintSize({ maxWidth: '75%' }).lineHeight(22)
              }.width('100%').padding({ left: 16, right: 16 })
            }
          })
          if (this.loading) {
            Row() {
              Text('🏮').fontSize(24).margin({ right: 8 })
              Text('思考中...').fontSize(14).fontColor('#888888')
                .backgroundColor('#FFFFFF').borderRadius(12).padding(12)
            }.width('100%').padding({ left: 16, right: 16 })
          }
        }.padding({ top: 16, bottom: 20 })
      }.layoutWeight(1)

      // 快捷按钮区域
      if (this.showQuick) {
        Column({ space: 8 }) {
          Row({ space: 8 }) {
            Text(this.btnQ1)
              .fontSize(12).fontColor('#8B1A1A').backgroundColor('#FFE4B5')
              .borderRadius(14).padding({ left: 10, right: 10, top: 6, bottom: 6 })
              .onClick((): void => { this.sendMessage(this.btnQ1) })
            Text(this.btnQ2)
              .fontSize(12).fontColor('#8B1A1A').backgroundColor('#FFE4B5')
              .borderRadius(14).padding({ left: 10, right: 10, top: 6, bottom: 6 })
              .onClick((): void => { this.sendMessage(this.btnQ2) })
          }
          Row({ space: 8 }) {
            Text(this.btnQ3)
              .fontSize(12).fontColor('#8B1A1A').backgroundColor('#FFE4B5')
              .borderRadius(14).padding({ left: 10, right: 10, top: 6, bottom: 6 })
              .onClick((): void => { this.sendMessage(this.btnQ3) })
            Text(this.btnQ4)
              .fontSize(12).fontColor('#8B1A1A').backgroundColor('#FFE4B5')
              .borderRadius(14).padding({ left: 10, right: 10, top: 6, bottom: 6 })
              .onClick((): void => { this.sendMessage(this.btnQ4) })
          }
          Row() {
            Text(this.btnQ5)
              .fontSize(12).fontColor('#8B1A1A').backgroundColor('#FFE4B5')
              .borderRadius(14).padding({ left: 10, right: 10, top: 6, bottom: 6 })
              .onClick((): void => { this.sendMessage(this.btnQ5) })
          }
        }
        .width('100%').padding({ left: 16, right: 16, top: 8, bottom: 8 })
        .backgroundColor('#FFF8E7')
      }

      // 输入栏
      Row() {
        TextInput({ placeholder: '输入您的问题...', text: this.inputText })
          .layoutWeight(1).height(44).backgroundColor('#FFFFFF').borderRadius(22)
          .padding({ left: 16, right: 16 })
          .onChange((val: string): void => { this.inputText = val })
          .onSubmit((): void => { this.sendMessage() })
        Button('发送').height(44).width(70).fontSize(15).fontColor('#FFFFFF')
          .backgroundColor('#8B1A1A').borderRadius(22).margin({ left: 8 })
          .onClick((): void => { this.sendMessage() })
      }
      .width('100%').padding({ left: 16, right: 16, top: 6, bottom: 16 }).backgroundColor('#FFF8E7')
    }
    .width('100%').height('100%').backgroundColor('#FFF8E7')
  }
}