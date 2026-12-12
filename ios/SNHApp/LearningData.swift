import Foundation

/// 楽曲タイトルに含まれる単語を学ぶカード。
/// 取り上げるのは楽曲タイトル等の短いフレーズと一般的な単語のみで、歌詞の引用は一切含まない。
/// 例文はすべてこのアプリのために書き下ろしたオリジナル文。
struct WordCard: Identifiable {
    let id: String
    /// 出典となる楽曲タイトル（短いフレーズのみ）
    let songTitle: String
    /// 学ぶ単語・フレーズ
    let word: String
    let pinyin: String
    /// 日本語の意味
    let meaningJa: String
    /// 中国語での言い換え（簡体字UI向け）
    let meaningZh: String
    /// 自作例文（中国語）
    let exampleZh: String
    /// 例文の日本語訳
    let exampleJa: String
}

/// ファン文化・公演でよく使われる用語
struct GlossaryTerm: Identifiable {
    let id: String
    let term: String
    let pinyin: String
    /// 日本語の解説
    let explanationJa: String
    /// 中国語の解説
    let explanationZh: String
}

enum LearningData {
    static let wordCards: [WordCard] = [
        WordCard(id: "w01", songTitle: "无尽旋转", word: "旋转", pinyin: "xuánzhuǎn",
                 meaningJa: "回転する、回る", meaningZh: "转动、打转",
                 exampleZh: "风车在风中慢慢旋转。", exampleJa: "風車が風の中でゆっくり回る。"),
        WordCard(id: "w02", songTitle: "无尽旋转", word: "无尽", pinyin: "wújìn",
                 meaningJa: "果てしない、尽きない", meaningZh: "没有尽头",
                 exampleZh: "夜空中有无尽的星星。", exampleJa: "夜空には果てしない星がある。"),
        WordCard(id: "w03", songTitle: "飞翔入手", word: "飞翔", pinyin: "fēixiáng",
                 meaningJa: "（鳥などが）飛び回る、飛翔する", meaningZh: "在空中回旋飞行",
                 exampleZh: "小鸟在蓝天上自由飞翔。", exampleJa: "小鳥が青空を自由に飛び回る。"),
        WordCard(id: "w04", songTitle: "马尾与发圈", word: "马尾", pinyin: "mǎwěi",
                 meaningJa: "ポニーテール", meaningZh: "马尾辫",
                 exampleZh: "她今天扎了一个高马尾。", exampleJa: "彼女は今日、高いポニーテールをした。"),
        WordCard(id: "w05", songTitle: "马尾与发圈", word: "发圈", pinyin: "fàquān",
                 meaningJa: "ヘアゴム", meaningZh: "扎头发用的圈",
                 exampleZh: "我买了一个蓝色的发圈。", exampleJa: "青いヘアゴムを買った。"),
        WordCard(id: "w06", songTitle: "爱的幸运曲奇", word: "幸运", pinyin: "xìngyùn",
                 meaningJa: "幸運な、ついている", meaningZh: "运气好",
                 exampleZh: "能遇见你，我觉得很幸运。", exampleJa: "あなたに出会えて、とても幸運だと思う。"),
        WordCard(id: "w07", songTitle: "爱的幸运曲奇", word: "曲奇", pinyin: "qǔqí",
                 meaningJa: "クッキー", meaningZh: "饼干的一种",
                 exampleZh: "这块曲奇是巧克力味的。", exampleJa: "このクッキーはチョコレート味だ。"),
        WordCard(id: "w08", songTitle: "万圣节之夜", word: "万圣节", pinyin: "wànshèngjié",
                 meaningJa: "ハロウィン", meaningZh: "西方的传统节日，在10月31日",
                 exampleZh: "万圣节的晚上，孩子们穿上了有趣的服装。", exampleJa: "ハロウィンの夜、子どもたちは面白い衣装を着た。"),
        WordCard(id: "w09", songTitle: "源动力", word: "动力", pinyin: "dònglì",
                 meaningJa: "原動力、やる気", meaningZh: "推动前进的力量",
                 exampleZh: "朋友的鼓励是我前进的动力。", exampleJa: "友達の励ましが、私の前に進む原動力だ。"),
        WordCard(id: "w10", songTitle: "梦想岛", word: "梦想", pinyin: "mèngxiǎng",
                 meaningJa: "夢、理想", meaningZh: "理想、愿望",
                 exampleZh: "她的梦想是成为一名歌手。", exampleJa: "彼女の夢は歌手になることだ。"),
        WordCard(id: "w11", songTitle: "梦想岛", word: "岛", pinyin: "dǎo",
                 meaningJa: "島", meaningZh: "四面环水的陆地",
                 exampleZh: "这座小岛上只有几十户人家。", exampleJa: "この小さな島には数十世帯しかいない。"),
        WordCard(id: "w12", songTitle: "公主披风", word: "公主", pinyin: "gōngzhǔ",
                 meaningJa: "お姫様、王女", meaningZh: "国王的女儿",
                 exampleZh: "故事里的公主住在高高的塔里。", exampleJa: "物語のお姫様は高い塔に住んでいる。"),
        WordCard(id: "w13", songTitle: "公主披风", word: "披风", pinyin: "pīfēng",
                 meaningJa: "マント、外套", meaningZh: "披在肩上的外衣、斗篷",
                 exampleZh: "他披上一件红色的披风。", exampleJa: "彼は赤いマントを羽織った。"),
        WordCard(id: "w14", songTitle: "那不勒斯的黎明", word: "黎明", pinyin: "límíng",
                 meaningJa: "夜明け、黎明", meaningZh: "天快亮的时候",
                 exampleZh: "黎明时分，海面被染成了金色。", exampleJa: "夜明け時、海面は金色に染まった。"),
        WordCard(id: "w15", songTitle: "新航路", word: "航路", pinyin: "hánglù",
                 meaningJa: "航路、進路", meaningZh: "飞机或船只航行的路线",
                 exampleZh: "这条航路连接着两座城市。", exampleJa: "この航路は2つの都市を結んでいる。"),
        WordCard(id: "w16", songTitle: "春夏秋冬", word: "春夏秋冬", pinyin: "chūn xià qiū dōng",
                 meaningJa: "春夏秋冬、四季", meaningZh: "一年四季",
                 exampleZh: "这里春夏秋冬都很美。", exampleJa: "ここは四季を通して美しい。"),
        WordCard(id: "w17", songTitle: "夜蝶", word: "蝶", pinyin: "dié",
                 meaningJa: "蝶（＝蝴蝶）", meaningZh: "蝴蝶",
                 exampleZh: "一只白色的蝴蝶落在花上。", exampleJa: "白い蝶が花にとまった。"),
    ]

    static let glossary: [GlossaryTerm] = [
        GlossaryTerm(id: "g01", term: "公演", pinyin: "gōngyǎn",
                     explanationJa: "劇場などで定期的に行われるステージ公演。", explanationZh: "在剧场等场所定期举行的舞台演出。"),
        GlossaryTerm(id: "g02", term: "剧场", pinyin: "jùchǎng",
                     explanationJa: "劇場。専用劇場での公演が活動の中心になる。", explanationZh: "剧场。组合以专属剧场的演出为活动中心。"),
        GlossaryTerm(id: "g03", term: "舞台", pinyin: "wǔtái",
                     explanationJa: "ステージ、舞台そのもの。", explanationZh: "舞台本身。"),
        GlossaryTerm(id: "g04", term: "排练", pinyin: "páiliàn",
                     explanationJa: "公演に向けたリハーサル、練習。", explanationZh: "为演出进行的练习和彩排。"),
        GlossaryTerm(id: "g05", term: "巡演", pinyin: "xúnyǎn",
                     explanationJa: "各地を回るツアー公演。", explanationZh: "到各地进行的巡回演出。"),
        GlossaryTerm(id: "g06", term: "专辑", pinyin: "zhuānjí",
                     explanationJa: "アルバム。", explanationZh: "音乐专辑。"),
        GlossaryTerm(id: "g07", term: "单曲", pinyin: "dānqǔ",
                     explanationJa: "シングル。", explanationZh: "单曲、单曲唱片。"),
        GlossaryTerm(id: "g08", term: "握手会", pinyin: "wòshǒuhuì",
                     explanationJa: "ファンがメンバーと短時間握手できるイベント。", explanationZh: "粉丝可以与成员短暂握手的活动。"),
        GlossaryTerm(id: "g09", term: "击掌会", pinyin: "jīzhǎng huì",
                     explanationJa: "ハイタッチ会。", explanationZh: "与成员击掌的活动。"),
        GlossaryTerm(id: "g10", term: "合影", pinyin: "héyǐng",
                     explanationJa: "記念撮影。撮影会などで使う言葉。", explanationZh: "合影留念。"),
        GlossaryTerm(id: "g11", term: "门票", pinyin: "ménpiào",
                     explanationJa: "公演チケット。", explanationZh: "演出门票。"),
        GlossaryTerm(id: "g12", term: "周边", pinyin: "zhōubiān",
                     explanationJa: "グッズ全般のこと。", explanationZh: "官方商品、周边产品。"),
        GlossaryTerm(id: "g13", term: "应援", pinyin: "yìngyuán",
                     explanationJa: "応援すること、応援活動全般。", explanationZh: "为偶像加油助威的活动。"),
        GlossaryTerm(id: "g14", term: "荧光棒", pinyin: "yíngguāngbàng",
                     explanationJa: "ペンライト。", explanationZh: "演唱会用的荧光棒。"),
        GlossaryTerm(id: "g15", term: "总选举", pinyin: "zǒng xuǎnjǔ",
                     explanationJa: "ファン投票で選抜メンバーを決める大型イベント。", explanationZh: "由粉丝投票决定选拔成员的大型活动。"),
        GlossaryTerm(id: "g16", term: "生诞祭", pinyin: "shēngdànjì",
                     explanationJa: "メンバーの誕生日を祝う公演やイベント。", explanationZh: "为成员庆祝生日的公演或活动。"),
        GlossaryTerm(id: "g17", term: "粉丝", pinyin: "fěnsī",
                     explanationJa: "ファン。", explanationZh: "粉丝、支持者。"),
        GlossaryTerm(id: "g18", term: "偶像", pinyin: "ǒuxiàng",
                     explanationJa: "アイドル。", explanationZh: "偶像。"),
        GlossaryTerm(id: "g19", term: "成员", pinyin: "chéngyuán",
                     explanationJa: "メンバー。", explanationZh: "团体的成员。"),
        GlossaryTerm(id: "g20", term: "队长", pinyin: "duìzhǎng",
                     explanationJa: "チームのキャプテン。", explanationZh: "队伍的队长。"),
        GlossaryTerm(id: "g21", term: "兼任", pinyin: "jiānrèn",
                     explanationJa: "複数のチームを掛け持ちすること。", explanationZh: "同时属于两个队伍。"),
        GlossaryTerm(id: "g22", term: "升格", pinyin: "shēnggé",
                     explanationJa: "予備生から正規メンバーへ上がること。", explanationZh: "从预备生晋升为正式成员。"),
        GlossaryTerm(id: "g23", term: "预备生", pinyin: "yùbèishēng",
                     explanationJa: "正規メンバーへの昇格を目指す研究生。", explanationZh: "以晋升正式成员为目标的练习生。"),
        GlossaryTerm(id: "g24", term: "毕业", pinyin: "bìyè",
                     explanationJa: "グループを離れること（卒業）。", explanationZh: "离开团体。"),
        GlossaryTerm(id: "g25", term: "直播", pinyin: "zhíbō",
                     explanationJa: "ライブ配信。", explanationZh: "网络直播。"),
        GlossaryTerm(id: "g26", term: "弹幕", pinyin: "dànmù",
                     explanationJa: "配信や動画に流れるコメント。", explanationZh: "直播或视频中滚动的评论。"),
        GlossaryTerm(id: "g27", term: "推", pinyin: "tuī",
                     explanationJa: "「推す」こと。応援するメンバーを指す場合もある。", explanationZh: "支持某位成员；也可指所支持的成员。"),
    ]
}
