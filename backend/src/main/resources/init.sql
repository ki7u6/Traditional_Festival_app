-- 创建数据库
CREATE DATABASE IF NOT EXISTS festival_db DEFAULT CHARSET utf8mb4;
USE festival_db;

-- 节日表
CREATE TABLE IF NOT EXISTS festival (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL COMMENT '节日名称',
    category VARCHAR(20) COMMENT '分类',
    lunar_date VARCHAR(50) COMMENT '农历日期',
    solar_date VARCHAR(50) COMMENT '阳历日期',
    origin TEXT COMMENT '起源',
    customs TEXT COMMENT '习俗',
    foods VARCHAR(200) COMMENT '传统食物',
    meaning TEXT COMMENT '文化意义',
    emoji VARCHAR(10) COMMENT '图标',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 聊天记录表
CREATE TABLE IF NOT EXISTS chat_history (
    id INT PRIMARY KEY AUTO_INCREMENT,
    session_id VARCHAR(50) COMMENT '会话ID',
    role VARCHAR(10) COMMENT 'user或assistant',
    content TEXT COMMENT '消息内容',
    festival_id INT COMMENT '关联节日ID',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 插入节日数据
INSERT INTO festival (name, category, lunar_date, solar_date, origin, customs, foods, meaning, emoji) VALUES
('春节', '传统节日', '正月初一', '2025年1月29日',
 '春节历史悠久，起源于殷商时期的祭神祭祖活动，距今已有4000多年历史。',
 '贴春联、放鞭炮、拜年、压岁钱、守岁、舞龙舞狮',
 '饺子,年糕,汤圆,鱼,春卷',
 '春节是中华民族最重要的传统节日，象征着辞旧迎新、阖家团圆。',
 '🏮'),
('元宵节', '传统节日', '正月十五', '2025年2月12日',
 '元宵节起源于汉朝，汉文帝将正月十五定为元宵节，有2000多年历史。',
 '赏花灯、猜灯谜、舞龙、踩高跷、放烟花',
 '汤圆,元宵,花灯饼',
 '元宵节象征团圆美满，是春节之后第一个重要节日。',
 '🎑'),
('清明节', '传统节日', '公历4月4-6日', '2025年4月4日',
 '清明节源自上古时代的祖先信仰与春祭礼俗，距今已有2500多年历史。',
 '扫墓祭祖、踏青、放风筝、插柳、荡秋千',
 '青团,清明粑,艾草糍粑',
 '清明节是中国最重要的祭祀节日，体现了中华民族慎终追远的文化传统。',
 '🌿'),
('端午节', '传统节日', '五月初五', '2025年5月31日',
 '端午节起源于对古代龙图腾的祭祀，后纪念爱国诗人屈原，距今2000多年。',
 '赛龙舟、包粽子、挂艾草、佩香囊、饮雄黄酒',
 '粽子,绿豆糕,咸鸭蛋',
 '端午节承载着爱国主义精神和驱邪避疫的美好愿望。',
 '🐉'),
('七夕节', '传统节日', '七月初七', '2025年8月28日',
 '七夕节源于牛郎织女的民间传说，是中国传统的爱情节日，距今2000多年。',
 '乞巧、观星、穿针引线、摆贡品',
 '巧果,瓜果,饺子',
 '七夕节寄托了中国人对美好爱情的向往，被称为中国情人节。',
 '⭐'),
('中秋节', '传统节日', '八月十五', '2025年10月6日',
 '中秋节起源于古代对月神的崇拜，唐朝开始盛行，距今1000多年历史。',
 '赏月、吃月饼、提灯笼、猜灯谜、饮桂花酒',
 '月饼,柚子,芋头,桂花糕',
 '中秋节象征团圆和思念，"但愿人长久，千里共婵娟"是其最佳写照。',
 '🌕'),
('重阳节', '传统节日', '九月初九', '2025年10月28日',
 '重阳节起源于战国时代，九九重阳有长久长寿之意，距今2000多年。',
 '登高、赏菊、插茱萸、饮菊花酒、吃重阳糕',
 '重阳糕,菊花酒,羊肉',
 '重阳节现已成为老人节，体现了中华民族尊老敬老的传统美德。',
 '🦯'),
('冬至', '传统节日', '公历12月21-23日', '2025年12月22日',
 '冬至是二十四节气之一，也是中国传统节日，历史可追溯到2500年前。',
 '祭祀祖先、家庭聚餐、吃饺子、吃汤圆',
 '饺子,汤圆,羊肉汤,赤豆粥',
 '冬至象征阴极之至、阳气始生，是中国传统历法的重要节点。',
 '❄️');
