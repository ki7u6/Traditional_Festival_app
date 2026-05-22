import router from '@ohos.router'

interface Festival {
  id: number
  name: string
  category: string
  lunarDate: string
  solarDate: string
  origin: string
  customs: string
  foods: string
  meaning: string
  emoji: string
  solarMonth: number
  solarDay: number
}

@Entry
@Component
struct Index {
  @State searchKeyword: string = ''
  @State selectedCategory: string = '全部'
  @State todayFestival: string = ''
  @State daysToNext: number = 0
  @State upcomingFestivals: Festival[] = []
  @State emojiFloat: boolean = false
  @StorageLink('favoriteIds') favoriteIds: number[] = []
  categories: string[] = ['全部', '传统节日', '节气', '收藏']
  private floatTimer: number = -1

  private allFestivals: Festival[] = [
    { id: 1, name: '春节', category: '传统节日', lunarDate: '正月初一', solarDate: '2025年1月29日', origin: '春节历史悠久，起源于殷商时期祭神祭祖活动，距今已有数千年历史。', customs: '贴春联、放鞭炮、拜年、压岁钱、守岁、团圆饭', foods: '饺子、汤圆、年糕、鱼、腊肉', meaning: '辞旧迎新、阖家团圆、祈福纳祥', emoji: '🏮', solarMonth: 1, solarDay: 29 },
    { id: 2, name: '元宵节', category: '传统节日', lunarDate: '正月十五', solarDate: '2025年2月12日', origin: '元宵节起源于汉朝，汉文帝将正月十五定为元宵节。', customs: '赏花灯、猜灯谜、舞龙舞狮、踩高跷', foods: '元宵、汤圆、桂花糕', meaning: '团圆美满、祈福安康', emoji: '🏮', solarMonth: 2, solarDay: 12 },
    { id: 3, name: '龙抬头', category: '传统节日', lunarDate: '二月初二', solarDate: '2025年3月2日', origin: '传说龙抬头之日，万物复苏，龙王行云布雨。', customs: '剃龙头、吃龙食、祭龙、引龙回', foods: '猪头肉、春饼、面条', meaning: '风调雨顺、纳祥转运', emoji: '🐉', solarMonth: 3, solarDay: 2 },
    { id: 4, name: '上巳节', category: '传统节日', lunarDate: '三月初三', solarDate: '2025年4月1日', origin: '古代祓楔祈福、踏青游春的节日。', customs: '踏青、祓楔、放风筝', foods: '荠菜煮鸡蛋、五色饭', meaning: '祛除不祥、祈求安康', emoji: '🌿', solarMonth: 4, solarDay: 1 },
    { id: 5, name: '清明节', category: '传统节日', lunarDate: '公历4月', solarDate: '2025年4月4日', origin: '源自上古时代的祖先信仰与春祭礼俗，距今2500多年历史。', customs: '扫墓祭祖、踏青、放风筝、插柳', foods: '青团、寒食、馓子', meaning: '缅怀先人、亲近自然', emoji: '🌿', solarMonth: 4, solarDay: 4 },
    { id: 6, name: '端午节', category: '传统节日', lunarDate: '五月初五', solarDate: '2025年5月31日', origin: '纪念爱国诗人屈原，距今2000多年历史。', customs: '赛龙舟、包粽子、挂艾草、佩香囊', foods: '粽子、雄黄酒、咸鸭蛋', meaning: '爱国情怀、驱邪避灾', emoji: '🐉', solarMonth: 5, solarDay: 31 },
    { id: 7, name: '七夕节', category: '传统节日', lunarDate: '七月初七', solarDate: '2025年8月28日', origin: '源于牛郎织女的民间传说。', customs: '乞巧、观星、穿针引线', foods: '巧果、酥糖、瓜果', meaning: '爱情忠贞、浪漫祈福', emoji: '⭐', solarMonth: 8, solarDay: 28 },
    { id: 8, name: '中元节', category: '传统节日', lunarDate: '七月十五', solarDate: '2025年9月6日', origin: '祭祀祖先、超度亡魂的传统节日。', customs: '祭祖、放河灯、焚纸锭', foods: '水饺、糕点、素食', meaning: '缅怀先祖、祈福平安', emoji: '🕯️', solarMonth: 9, solarDay: 6 },
    { id: 9, name: '中秋节', category: '传统节日', lunarDate: '八月十五', solarDate: '2025年10月6日', origin: '起源于对月神的崇拜，唐朝开始盛行。', customs: '赏月、吃月饼、提灯笼、猜灯谜', foods: '月饼、桂花酒、石榴、芋头', meaning: '团圆美满、思念亲人', emoji: '🌕', solarMonth: 10, solarDay: 6 },
    { id: 10, name: '重阳节', category: '传统节日', lunarDate: '九月初九', solarDate: '2025年10月28日', origin: '起源于战国时代，九九重阳有长久长寿之意。', customs: '登高、赏菊、插茱萸、饮菊花酒', foods: '重阳糕、菊花酒、螃蟹', meaning: '敬老爱老、祈福长寿', emoji: '⛰️', solarMonth: 10, solarDay: 28 },
    { id: 11, name: '寒衣节', category: '传统节日', lunarDate: '十月初一', solarDate: '2025年11月20日', origin: '为祖先送寒衣，祈求冬日温暖平安。', customs: '祭祖、送寒衣、烧纸', foods: '饺子、面食', meaning: '缅怀先人、祈福温暖', emoji: '🧥', solarMonth: 11, solarDay: 20 },
    { id: 12, name: '腊八节', category: '传统节日', lunarDate: '腊月初八', solarDate: '2026年1月17日', origin: '起源于佛教祭祀，后演变为民间节日。', customs: '喝腊八粥、腌腊八蒜', foods: '腊八粥、腊八蒜、腊八面', meaning: '感恩祈福、辞旧迎新', emoji: '🍚', solarMonth: 1, solarDay: 17 },
    { id: 13, name: '小年', category: '传统节日', lunarDate: '腊月二十三', solarDate: '2026年2月4日', origin: '祭灶节，民间传说灶王爷上天汇报。', customs: '祭灶、扫尘、吃糖瓜', foods: '糖瓜、关东糖、火烧', meaning: '辞旧迎新、祈福来年', emoji: '🧨', solarMonth: 2, solarDay: 4 },
    { id: 14, name: '立春', category: '节气', lunarDate: '正月初', solarDate: '2025年2月3日', origin: '二十四节气之首，标志春季开始。', customs: '咬春、迎春、鞭春牛', foods: '春饼、春卷、萝卜', meaning: '万物复苏、迎春纳福', emoji: '🌱', solarMonth: 2, solarDay: 3 },
    { id: 15, name: '雨水', category: '节气', lunarDate: '正月中旬', solarDate: '2025年2月18日', origin: '降雨开始，雨量渐增。', customs: '回娘家、占稻色', foods: '罐罐肉、春笋', meaning: '春雨贵如油、万物生长', emoji: '🌧️', solarMonth: 2, solarDay: 18 },
    { id: 16, name: '惊蛰', category: '节气', lunarDate: '二月初', solarDate: '2025年3月5日', origin: '春雷始鸣，惊醒蛰伏地下的昆虫。', customs: '祭白虎、打小人、吃梨', foods: '梨、炒虫、芋头', meaning: '万物复苏、春雷乍动', emoji: '🐛', solarMonth: 3, solarDay: 5 },
    { id: 17, name: '春分', category: '节气', lunarDate: '二月中旬', solarDate: '2025年3月20日', origin: '昼夜平分，春季正中。', customs: '竖蛋、吃春菜、踏青', foods: '春菜、太阳糕', meaning: '阴阳平衡、生机盎然', emoji: '🌞', solarMonth: 3, solarDay: 20 },
    { id: 18, name: '清明', category: '节气', lunarDate: '三月初', solarDate: '2025年4月4日', origin: '天气清澈明朗，万物欣欣向荣。', customs: '踏青、扫墓、插柳', foods: '青团、寒食', meaning: '气清景明、缅怀先人', emoji: '🌿', solarMonth: 4, solarDay: 4 },
    { id: 19, name: '谷雨', category: '节气', lunarDate: '三月中旬', solarDate: '2025年4月20日', origin: '雨生百谷，农作物生长最佳时节。', customs: '祭仓颉、赏牡丹、摘茶', foods: '谷雨茶、香椿', meaning: '雨生百谷、丰收在望', emoji: '🌾', solarMonth: 4, solarDay: 20 },
    { id: 20, name: '立夏', category: '节气', lunarDate: '四月初', solarDate: '2025年5月6日', origin: '夏季开始，万物繁茂生长。', customs: '立夏蛋、称人、尝新', foods: '立夏蛋、蚕豆、青梅', meaning: '告别春天、迎接夏日', emoji: '☀️', solarMonth: 5, solarDay: 6 },
    { id: 21, name: '小满', category: '节气', lunarDate: '四月中旬', solarDate: '2025年5月21日', origin: '夏熟作物籽粒开始饱满。', customs: '祭车神、祭蚕、吃苦菜', foods: '苦菜、苦瓜、桑葚', meaning: '小得盈满、祈盼丰收', emoji: '🌾', solarMonth: 5, solarDay: 21 },
    { id: 22, name: '芒种', category: '节气', lunarDate: '五月初', solarDate: '2025年6月5日', origin: '有芒麦子快收，有芒稻子可种。', customs: '送花神、安苗、插秧', foods: '青梅、粽子、绿豆汤', meaning: '农忙时节、颗粒归仓', emoji: '🌾', solarMonth: 6, solarDay: 5 },
    { id: 23, name: '夏至', category: '节气', lunarDate: '五月中旬', solarDate: '2025年6月21日', origin: '白昼最长、黑夜最短的一天。', customs: '祭神祀祖、消夏避伏', foods: '夏至面、绿豆汤', meaning: '阳极之至、平安度夏', emoji: '☀️', solarMonth: 6, solarDay: 21 },
    { id: 24, name: '小暑', category: '节气', lunarDate: '六月初', solarDate: '2025年7月7日', origin: '天气开始炎热，但未到最热。', customs: '食新、晒书画', foods: '饺子、莲藕、绿豆汤', meaning: '暑气渐盛、防暑养生', emoji: '🔥', solarMonth: 7, solarDay: 7 },
    { id: 25, name: '大暑', category: '节气', lunarDate: '六月中旬', solarDate: '2025年7月23日', origin: '一年中最热的节气。', customs: '喝伏茶、晒伏姜', foods: '仙草、荔枝、冬瓜汤', meaning: '酷热至极、防暑降温', emoji: '🔥', solarMonth: 7, solarDay: 23 },
    { id: 26, name: '立秋', category: '节气', lunarDate: '七月初', solarDate: '2025年8月7日', origin: '秋季开始，万物收获的季节。', customs: '贴秋膘、啃秋、晒秋', foods: '西瓜、肉类、茄子', meaning: '告别盛夏、迎接金秋', emoji: '🍂', solarMonth: 8, solarDay: 7 },
    { id: 27, name: '处暑', category: '节气', lunarDate: '七月中旬', solarDate: '2025年8月23日', origin: '暑气终止，天气逐渐转凉。', customs: '祭祖、迎秋、放河灯', foods: '鸭子、白丸子、龙眼', meaning: '暑气消退、平安迎秋', emoji: '🍃', solarMonth: 8, solarDay: 23 },
    { id: 28, name: '白露', category: '节气', lunarDate: '八月初', solarDate: '2025年9月7日', origin: '天气转凉，清晨草木凝结白露。', customs: '祭禹王、喝白露茶', foods: '白露茶、米酒、番薯', meaning: '天凉凝露、养生安康', emoji: '💧', solarMonth: 9, solarDay: 7 },
    { id: 29, name: '秋分', category: '节气', lunarDate: '八月中旬', solarDate: '2025年9月22日', origin: '昼夜平分，秋季正中。', customs: '竖蛋、祭月、吃秋菜', foods: '秋菜、汤圆、芋头', meaning: '阴阳平衡、丰收喜悦', emoji: '🌙', solarMonth: 9, solarDay: 22 },
    { id: 30, name: '寒露', category: '节气', lunarDate: '九月初', solarDate: '2025年10月8日', origin: '气温更低，露水寒冷。', customs: '登高、赏菊、饮菊花酒', foods: '菊花酒、芝麻、螃蟹', meaning: '天寒露重、养生保健', emoji: '❄️', solarMonth: 10, solarDay: 8 },
    { id: 31, name: '霜降', category: '节气', lunarDate: '九月中旬', solarDate: '2025年10月24日', origin: '秋季最后一个节气，开始出现霜。', customs: '赏菊、登高、吃柿子', foods: '柿子、萝卜、牛肉', meaning: '霜降至、防寒养生', emoji: '❄️', solarMonth: 10, solarDay: 24 },
    { id: 32, name: '立冬', category: '节气', lunarDate: '十月初', solarDate: '2025年11月7日', origin: '冬季开始，万物收藏。', customs: '祭祖、进补、吃饺子', foods: '饺子、羊肉、鸡汤', meaning: '收藏万物、进补养生', emoji: '❄️', solarMonth: 11, solarDay: 7 },
    { id: 33, name: '小雪', category: '节气', lunarDate: '十月中旬', solarDate: '2025年11月22日', origin: '开始下雪，但雪量较小。', customs: '腌腊肉、晒鱼干', foods: '糍粑、腊肉、羊肉汤', meaning: '小雪封山、储备过冬', emoji: '❄️', solarMonth: 11, solarDay: 22 },
    { id: 34, name: '大雪', category: '节气', lunarDate: '十一月初', solarDate: '2025年12月7日', origin: '雪量增大，地面可能积雪。', customs: '腌肉、进补、赏雪', foods: '羊肉、萝卜、红枣', meaning: '大雪封河、温补养生', emoji: '❄️', solarMonth: 12, solarDay: 7 },
    { id: 35, name: '冬至', category: '节气', lunarDate: '十一月中旬', solarDate: '2025年12月22日', origin: '白昼最短、黑夜最长的一天。', customs: '祭祖、家庭聚餐、吃饺子', foods: '饺子、汤圆、羊肉汤', meaning: '阴极之至、团圆平安', emoji: '❄️', solarMonth: 12, solarDay: 22 },
    { id: 36, name: '小寒', category: '节气', lunarDate: '十二月初', solarDate: '2026年1月5日', origin: '天气寒冷，但未到极点。', customs: '进补、探梅、赏雪景', foods: '腊八粥、糯米饭、羊肉', meaning: '寒冷渐盛、静待新春', emoji: '❄️', solarMonth: 1, solarDay: 5 },
    { id: 37, name: '大寒', category: '节气', lunarDate: '十二月中旬', solarDate: '2026年1月20日', origin: '一年中最冷的节气，冬去春来。', customs: '尾牙祭、扫尘、备年货', foods: '鸡汤、糯米饭、年糕', meaning: '严寒至极、迎祥纳福', emoji: '❄️', solarMonth: 1, solarDay: 20 },
  ]

  aboutToAppear() {
    this.calcTodayInfo()
    this.upcomingFestivals = this.getUpcoming()
    this.floatTimer = setInterval((): void => {
      this.emojiFloat = !this.emojiFloat
    }, 1500)
  }

  aboutToDisappear() {
    if (this.floatTimer >= 0) {
      clearInterval(this.floatTimer)
    }
  }

  calcDiff(now: Date, month: number, day: number): number {
    const year = now.getFullYear()
    let fest = new Date(year, month - 1, day)
    fest.setHours(0, 0, 0, 0)
    if (fest.getTime() < now.getTime()) {
      fest = new Date(year + 1, month - 1, day)
      fest.setHours(0, 0, 0, 0)
    }
    return Math.round((fest.getTime() - now.getTime()) / 86400000)
  }

  calcTodayInfo() {
    const now = new Date()
    now.setHours(0, 0, 0, 0)
    let minDays = 99999
    let nextName = ''
    for (const f of this.allFestivals) {
      const diff = this.calcDiff(now, f.solarMonth, f.solarDay)
      if (diff === 0) {
        this.todayFestival = `🎉 今天是${f.name}！`
        this.daysToNext = 0
        return
      }
      if (diff < minDays) {
        minDays = diff
        nextName = f.name
      }
    }
    this.todayFestival = `距离${nextName}`
    this.daysToNext = minDays
  }

  getDaysToFestival(f: Festival): number {
    const now = new Date()
    now.setHours(0, 0, 0, 0)
    return this.calcDiff(now, f.solarMonth, f.solarDay)
  }

  toggleFavorite(id: number) {
    const idx = this.favoriteIds.indexOf(id)
    if (idx >= 0) {
      const arr = [...this.favoriteIds]
      arr.splice(idx, 1)
      this.favoriteIds = arr
    } else {
      this.favoriteIds = [...this.favoriteIds, id]
    }
  }

  getUpcoming(): Festival[] {
    const now = new Date()
    now.setHours(0, 0, 0, 0)
    return [...this.allFestivals]
      .sort((a, b) => this.calcDiff(now, a.solarMonth, a.solarDay) - this.calcDiff(now, b.solarMonth, b.solarDay))
      .slice(0, 5)
  }

  getBannerColors(f: Festival): string[] {
    if (f.category === '传统节日') return ['#8B1A1A', '#C4302A']
    const m = f.solarMonth
    if (m >= 2 && m <= 4) return ['#2D6A3A', '#4A9A5A']
    if (m >= 5 && m <= 7) return ['#B85A00', '#E07820']
    if (m >= 8 && m <= 10) return ['#7A4A00', '#B87020']
    return ['#1A3A7A', '#2A5AAA']
  }

  @Builder
  BannerCard(festival: Festival) {
    Column({ space: 6 }) {
      Text(festival.emoji)
        .fontSize(72)
        .scale({ x: this.emojiFloat ? 1.14 : 1.0, y: this.emojiFloat ? 1.14 : 1.0 })
        .animation({ duration: 900, curve: Curve.EaseInOut })
      Text(festival.name)
        .fontSize(24).fontWeight(FontWeight.Bold).fontColor('#FFFFFF')
      Text(festival.lunarDate)
        .fontSize(13).fontColor('rgba(255,255,255,0.85)')
      Row({ space: 8 }) {
        Text(festival.category)
          .fontSize(11).fontColor('#FFFFFF')
          .backgroundColor('rgba(255,255,255,0.25)')
          .borderRadius(10).padding({ left: 8, right: 8, top: 3, bottom: 3 })
        Text(this.getDaysToFestival(festival) === 0 ? '🎉 今天！' : `${this.getDaysToFestival(festival)}天后`)
          .fontSize(11).fontColor('#FFFFFF')
          .backgroundColor('rgba(0,0,0,0.2)')
          .borderRadius(10).padding({ left: 8, right: 8, top: 3, bottom: 3 })
      }.margin({ top: 4 })
    }
    .width('100%').height(200)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .linearGradient({
      angle: 135,
      colors: [
        [this.getBannerColors(festival)[0], 0.0],
        [this.getBannerColors(festival)[1], 1.0]
      ]
    })
    .onClick(() => router.pushUrl({ url: 'pages/DetailPage', params: { festival: JSON.stringify(festival) } }))
  }

  @Builder
  FestivalItem(festival: Festival) {
    Row() {
      Row() {
        Text(festival.emoji).fontSize(36).margin({ right: 14 })
        Column() {
          Text(festival.name).fontSize(18).fontWeight(FontWeight.Bold).fontColor('#5C1A1A')
          Text(festival.lunarDate).fontSize(13).fontColor('#888888').margin({ top: 3 })
          Text(festival.customs).fontSize(12).fontColor('#AAAAAA').margin({ top: 2 }).maxLines(1)
        }
        .alignItems(HorizontalAlign.Start).layoutWeight(1)
        this.DaysTag(this.getDaysToFestival(festival))
      }
      .layoutWeight(1)
      .onClick(() => router.pushUrl({ url: 'pages/DetailPage', params: { festival: JSON.stringify(festival) } }))
      Text(this.favoriteIds.includes(festival.id) ? '❤️' : '🤍')
        .fontSize(22).margin({ left: 10 })
        .onClick(() => this.toggleFavorite(festival.id))
    }
    .padding(16).backgroundColor('#FFFFFF').borderRadius(12).width('100%')
  }

  @Builder
  DaysTag(days: number) {
    Text(days === 0 ? '今天' : `${days}天后`)
      .fontSize(12)
      .fontColor(days === 0 ? '#FFFFFF' : '#8B1A1A')
      .backgroundColor(days === 0 ? '#8B1A1A' : '#FFE4B5')
      .borderRadius(10)
      .padding({ left: 8, right: 8, top: 3, bottom: 3 })
  }

  build() {
    Column() {
      Row() {
        Column() {
          Text('🏮 华节志').fontSize(22).fontWeight(FontWeight.Bold).fontColor('#FFFFFF')
          Text(this.daysToNext === 0 ? this.todayFestival : `${this.todayFestival} 还有${this.daysToNext}天`)
            .fontSize(11).fontColor('#FFD700').margin({ top: 2 })
        }
        .alignItems(HorizontalAlign.Start)
        Blank()
        Button('AI问答')
          .fontSize(14).fontColor('#FFD700').backgroundColor(Color.Transparent)
          .border({ width: 1, color: '#FFD700', radius: 16 })
          .padding({ left: 14, right: 14, top: 6, bottom: 6 })
          .onClick(() => router.pushUrl({ url: 'pages/ChatPage' }))
      }
      .width('100%').padding({ left: 20, right: 20, top: 16, bottom: 16 })
      .backgroundColor('#8B1A1A')

      Swiper() {
        ForEach(this.upcomingFestivals, (f: Festival) => {
          this.BannerCard(f)
        })
      }
      .autoPlay(true)
      .interval(3000)
      .loop(true)
      .width('100%')
      .cachedCount(2)

      TextInput({ placeholder: '搜索节日或节气...', text: this.searchKeyword })
        .width('90%').height(44).margin({ top: 12, bottom: 8 })
        .backgroundColor('#FFFFFF').borderRadius(22)
        .padding({ left: 16, right: 16 })
        .onChange((val) => { this.searchKeyword = val })

      Row({ space: 10 }) {
        ForEach(this.categories, (cat: string) => {
          Text(cat)
            .fontSize(13)
            .fontColor(this.selectedCategory === cat ? '#FFFFFF' : '#8B1A1A')
            .backgroundColor(this.selectedCategory === cat ? '#8B1A1A' : '#FFE4B5')
            .borderRadius(16).padding({ left: 14, right: 14, top: 6, bottom: 6 })
            .onClick(() => { this.selectedCategory = cat })
        })
      }
      .width('100%').padding({ left: 16, right: 16, bottom: 10 })

      List({ space: 12 }) {
        ForEach(this.allFestivals.filter(f => {
          const matchCat = this.selectedCategory === '全部' ||
            (this.selectedCategory === '收藏' ? this.favoriteIds.includes(f.id) : f.category === this.selectedCategory)
          const matchSearch = this.searchKeyword === '' ||
            f.name.includes(this.searchKeyword) ||
            f.customs.includes(this.searchKeyword) ||
            f.foods.includes(this.searchKeyword)
          return matchCat && matchSearch
        }), (festival: Festival) => {
          ListItem() {
            this.FestivalItem(festival)
          }
        })
      }
      .width('100%')
      .layoutWeight(1)
      .padding({ left: 16, right: 16, bottom: 16 })
    }
    .width('100%').height('100%').backgroundColor('#FFF8E7')
  }
}