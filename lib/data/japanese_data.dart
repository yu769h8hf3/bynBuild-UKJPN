import 'package:lingomaster/models/learning_models.dart';

class JapaneseData {
  // All 46 basic Hiragana + Dakuten/Handakuten
  static const List<KanaChar> hiragana = [
    KanaChar(symbol: 'あ', romaji: 'a', arabicSound: 'أ', row: 'a', type: 'hiragana'),
    KanaChar(symbol: 'い', romaji: 'i', arabicSound: 'إي', row: 'a', type: 'hiragana'),
    KanaChar(symbol: 'う', romaji: 'u', arabicSound: 'أو', row: 'a', type: 'hiragana'),
    KanaChar(symbol: 'え', romaji: 'e', arabicSound: 'إِ', row: 'a', type: 'hiragana'),
    KanaChar(symbol: 'お', romaji: 'o', arabicSound: 'أُ', row: 'a', type: 'hiragana'),

    KanaChar(symbol: 'か', romaji: 'ka', arabicSound: 'كا', row: 'k', type: 'hiragana'),
    KanaChar(symbol: 'き', romaji: 'ki', arabicSound: 'كي', row: 'k', type: 'hiragana'),
    KanaChar(symbol: 'く', romaji: 'ku', arabicSound: 'كو', row: 'k', type: 'hiragana'),
    KanaChar(symbol: 'け', romaji: 'ke', arabicSound: 'كِ', row: 'k', type: 'hiragana'),
    KanaChar(symbol: 'こ', romaji: 'ko', arabicSound: 'كُ', row: 'k', type: 'hiragana'),

    KanaChar(symbol: 'さ', romaji: 'sa', arabicSound: 'سا', row: 's', type: 'hiragana'),
    KanaChar(symbol: 'し', romaji: 'shi', arabicSound: 'شي', row: 's', type: 'hiragana'),
    KanaChar(symbol: 'す', romaji: 'su', arabicSound: 'سو', row: 's', type: 'hiragana'),
    KanaChar(symbol: 'せ', romaji: 'se', arabicSound: 'سِ', row: 's', type: 'hiragana'),
    KanaChar(symbol: 'そ', romaji: 'so', arabicSound: 'سُ', row: 's', type: 'hiragana'),

    KanaChar(symbol: 'た', romaji: 'ta', arabicSound: 'تا', row: 't', type: 'hiragana'),
    KanaChar(symbol: 'ち', romaji: 'chi', arabicSound: 'تشي', row: 't', type: 'hiragana'),
    KanaChar(symbol: 'つ', romaji: 'tsu', arabicSound: 'تسو', row: 't', type: 'hiragana'),
    KanaChar(symbol: 'て', romaji: 'te', arabicSound: 'تِ', row: 't', type: 'hiragana'),
    KanaChar(symbol: 'と', romaji: 'to', arabicSound: 'تُ', row: 't', type: 'hiragana'),

    KanaChar(symbol: 'な', romaji: 'na', arabicSound: 'نا', row: 'n', type: 'hiragana'),
    KanaChar(symbol: 'に', romaji: 'ni', arabicSound: 'ني', row: 'n', type: 'hiragana'),
    KanaChar(symbol: 'ぬ', romaji: 'nu', arabicSound: 'نو', row: 'n', type: 'hiragana'),
    KanaChar(symbol: 'ね', romaji: 'ne', arabicSound: 'نِ', row: 'n', type: 'hiragana'),
    KanaChar(symbol: 'の', romaji: 'no', arabicSound: 'نُ', row: 'n', type: 'hiragana'),

    KanaChar(symbol: 'は', romaji: 'ha', arabicSound: 'ها', row: 'h', type: 'hiragana'),
    KanaChar(symbol: 'ひ', romaji: 'hi', arabicSound: 'هي', row: 'h', type: 'hiragana'),
    KanaChar(symbol: 'ふ', romaji: 'fu', arabicSound: 'فو', row: 'h', type: 'hiragana'),
    KanaChar(symbol: 'へ', romaji: 'he', arabicSound: 'هِ', row: 'h', type: 'hiragana'),
    KanaChar(symbol: 'ほ', romaji: 'ho', arabicSound: 'هُ', row: 'h', type: 'hiragana'),

    KanaChar(symbol: 'ま', romaji: 'ma', arabicSound: 'ما', row: 'm', type: 'hiragana'),
    KanaChar(symbol: 'み', romaji: 'mi', arabicSound: 'مي', row: 'm', type: 'hiragana'),
    KanaChar(symbol: 'む', romaji: 'mu', arabicSound: 'مو', row: 'm', type: 'hiragana'),
    KanaChar(symbol: 'め', romaji: 'me', arabicSound: 'مِ', row: 'm', type: 'hiragana'),
    KanaChar(symbol: 'も', romaji: 'mo', arabicSound: 'مُ', row: 'm', type: 'hiragana'),

    KanaChar(symbol: 'や', romaji: 'ya', arabicSound: 'يا', row: 'y', type: 'hiragana'),
    KanaChar(symbol: 'ゆ', romaji: 'yu', arabicSound: 'يو', row: 'y', type: 'hiragana'),
    KanaChar(symbol: 'よ', romaji: 'yo', arabicSound: 'يُ', row: 'y', type: 'hiragana'),

    KanaChar(symbol: 'ら', romaji: 'ra', arabicSound: 'را', row: 'r', type: 'hiragana'),
    KanaChar(symbol: 'り', romaji: 'ri', arabicSound: 'ري', row: 'r', type: 'hiragana'),
    KanaChar(symbol: 'る', romaji: 'ru', arabicSound: 'رو', row: 'r', type: 'hiragana'),
    KanaChar(symbol: 'れ', romaji: 're', arabicSound: 'رِ', row: 'r', type: 'hiragana'),
    KanaChar(symbol: 'ろ', romaji: 'ro', arabicSound: 'رُ', row: 'r', type: 'hiragana'),

    KanaChar(symbol: 'わ', romaji: 'wa', arabicSound: 'وا', row: 'w', type: 'hiragana'),
    KanaChar(symbol: 'を', romaji: 'wo', arabicSound: 'وُ (أداة)', row: 'w', type: 'hiragana'),
    KanaChar(symbol: 'ん', romaji: 'n', arabicSound: 'نْ', row: 'w', type: 'hiragana'),

    // Dakuten / Handakuten
    KanaChar(symbol: 'が', romaji: 'ga', arabicSound: 'جا (مصرية)', row: 'g', type: 'hiragana'),
    KanaChar(symbol: 'ぎ', romaji: 'gi', arabicSound: 'جي', row: 'g', type: 'hiragana'),
    KanaChar(symbol: 'ぐ', romaji: 'gu', arabicSound: 'جو', row: 'g', type: 'hiragana'),
    KanaChar(symbol: 'げ', romaji: 'ge', arabicSound: 'جِ', row: 'g', type: 'hiragana'),
    KanaChar(symbol: 'ご', romaji: 'go', arabicSound: 'جُ', row: 'g', type: 'hiragana'),

    KanaChar(symbol: 'ざ', romaji: 'za', arabicSound: 'زا', row: 'z', type: 'hiragana'),
    KanaChar(symbol: 'じ', romaji: 'ji', arabicSound: 'جي (معطشة)', row: 'z', type: 'hiragana'),
    KanaChar(symbol: 'ず', romaji: 'zu', arabicSound: 'زو', row: 'z', type: 'hiragana'),
    KanaChar(symbol: 'ぜ', romaji: 'ze', arabicSound: 'زِ', row: 'z', type: 'hiragana'),
    KanaChar(symbol: 'ぞ', romaji: 'zo', arabicSound: 'زُ', row: 'z', type: 'hiragana'),

    KanaChar(symbol: 'だ', romaji: 'da', arabicSound: 'دا', row: 'd', type: 'hiragana'),
    KanaChar(symbol: 'ぢ', romaji: 'ji', arabicSound: 'جي', row: 'd', type: 'hiragana'),
    KanaChar(symbol: 'づ', romaji: 'zu', arabicSound: 'زو', row: 'd', type: 'hiragana'),
    KanaChar(symbol: 'で', romaji: 'de', arabicSound: 'دِ', row: 'd', type: 'hiragana'),
    KanaChar(symbol: 'ど', romaji: 'do', arabicSound: 'دُ', row: 'd', type: 'hiragana'),

    KanaChar(symbol: 'ば', romaji: 'ba', arabicSound: 'با', row: 'b', type: 'hiragana'),
    KanaChar(symbol: 'び', romaji: 'bi', arabicSound: 'بي', row: 'b', type: 'hiragana'),
    KanaChar(symbol: 'ぶ', romaji: 'bu', arabicSound: 'بو', row: 'b', type: 'hiragana'),
    KanaChar(symbol: 'べ', romaji: 'be', arabicSound: 'بِ', row: 'b', type: 'hiragana'),
    KanaChar(symbol: 'ぼ', romaji: 'bo', arabicSound: 'بُ', row: 'b', type: 'hiragana'),

    KanaChar(symbol: 'ぱ', romaji: 'pa', arabicSound: 'پا', row: 'p', type: 'hiragana'),
    KanaChar(symbol: 'ぴ', romaji: 'pi', arabicSound: 'پي', row: 'p', type: 'hiragana'),
    KanaChar(symbol: 'ぷ', romaji: 'pu', arabicSound: 'پو', row: 'p', type: 'hiragana'),
    KanaChar(symbol: 'ぺ', romaji: 'pe', arabicSound: 'پِ', row: 'p', type: 'hiragana'),
    KanaChar(symbol: 'ぽ', romaji: 'po', arabicSound: 'پُ', row: 'p', type: 'hiragana'),
  ];

  // All 46 basic Katakana + Dakuten/Handakuten
  static const List<KanaChar> katakana = [
    KanaChar(symbol: 'ア', romaji: 'a', arabicSound: 'أ', row: 'a', type: 'katakana'),
    KanaChar(symbol: 'イ', romaji: 'i', arabicSound: 'إي', row: 'a', type: 'katakana'),
    KanaChar(symbol: 'ウ', romaji: 'u', arabicSound: 'أو', row: 'a', type: 'katakana'),
    KanaChar(symbol: 'エ', romaji: 'e', arabicSound: 'إِ', row: 'a', type: 'katakana'),
    KanaChar(symbol: 'オ', romaji: 'o', arabicSound: 'أُ', row: 'a', type: 'katakana'),

    KanaChar(symbol: 'カ', romaji: 'ka', arabicSound: 'كا', row: 'k', type: 'katakana'),
    KanaChar(symbol: 'キ', romaji: 'ki', arabicSound: 'كي', row: 'k', type: 'katakana'),
    KanaChar(symbol: 'ク', romaji: 'ku', arabicSound: 'كو', row: 'k', type: 'katakana'),
    KanaChar(symbol: 'ケ', romaji: 'ke', arabicSound: 'كِ', row: 'k', type: 'katakana'),
    KanaChar(symbol: 'コ', romaji: 'ko', arabicSound: 'كُ', row: 'k', type: 'katakana'),

    KanaChar(symbol: 'サ', romaji: 'sa', arabicSound: 'سا', row: 's', type: 'katakana'),
    KanaChar(symbol: 'シ', romaji: 'shi', arabicSound: 'شي', row: 's', type: 'katakana'),
    KanaChar(symbol: 'ス', romaji: 'su', arabicSound: 'سو', row: 's', type: 'katakana'),
    KanaChar(symbol: 'セ', romaji: 'se', arabicSound: 'سِ', row: 's', type: 'katakana'),
    KanaChar(symbol: 'ソ', romaji: 'so', arabicSound: 'سُ', row: 's', type: 'katakana'),

    KanaChar(symbol: 'タ', romaji: 'ta', arabicSound: 'تا', row: 't', type: 'katakana'),
    KanaChar(symbol: 'チ', romaji: 'chi', arabicSound: 'تشي', row: 't', type: 'katakana'),
    KanaChar(symbol: 'ツ', romaji: 'tsu', arabicSound: 'تسو', row: 't', type: 'katakana'),
    KanaChar(symbol: 'テ', romaji: 'te', arabicSound: 'تِ', row: 't', type: 'katakana'),
    KanaChar(symbol: 'ト', romaji: 'to', arabicSound: 'تُ', row: 't', type: 'katakana'),

    KanaChar(symbol: 'ナ', romaji: 'na', arabicSound: 'نا', row: 'n', type: 'katakana'),
    KanaChar(symbol: 'ニ', romaji: 'ni', arabicSound: 'ني', row: 'n', type: 'katakana'),
    KanaChar(symbol: 'ヌ', romaji: 'nu', arabicSound: 'نو', row: 'n', type: 'katakana'),
    KanaChar(symbol: 'ネ', romaji: 'ne', arabicSound: 'نِ', row: 'n', type: 'katakana'),
    KanaChar(symbol: 'ノ', romaji: 'no', arabicSound: 'نُ', row: 'n', type: 'katakana'),

    KanaChar(symbol: 'ハ', romaji: 'ha', arabicSound: 'ها', row: 'h', type: 'katakana'),
    KanaChar(symbol: 'ヒ', romaji: 'hi', arabicSound: 'هي', row: 'h', type: 'katakana'),
    KanaChar(symbol: 'フ', romaji: 'fu', arabicSound: 'فو', row: 'h', type: 'katakana'),
    KanaChar(symbol: 'ヘ', romaji: 'he', arabicSound: 'هِ', row: 'h', type: 'katakana'),
    KanaChar(symbol: 'ホ', romaji: 'ho', arabicSound: 'هُ', row: 'h', type: 'katakana'),

    KanaChar(symbol: 'マ', romaji: 'ma', arabicSound: 'ما', row: 'm', type: 'katakana'),
    KanaChar(symbol: 'ミ', romaji: 'mi', arabicSound: 'مي', row: 'm', type: 'katakana'),
    KanaChar(symbol: 'ム', romaji: 'mu', arabicSound: 'مو', row: 'm', type: 'katakana'),
    KanaChar(symbol: 'メ', romaji: 'me', arabicSound: 'مِ', row: 'm', type: 'katakana'),
    KanaChar(symbol: 'モ', romaji: 'mo', arabicSound: 'مُ', row: 'm', type: 'katakana'),

    KanaChar(symbol: 'ヤ', romaji: 'ya', arabicSound: 'يا', row: 'y', type: 'katakana'),
    KanaChar(symbol: 'ユ', romaji: 'yu', arabicSound: 'يو', row: 'y', type: 'katakana'),
    KanaChar(symbol: 'ヨ', romaji: 'yo', arabicSound: 'يُ', row: 'y', type: 'katakana'),

    KanaChar(symbol: 'ラ', romaji: 'ra', arabicSound: 'را', row: 'r', type: 'katakana'),
    KanaChar(symbol: 'リ', romaji: 'ri', arabicSound: 'ري', row: 'r', type: 'katakana'),
    KanaChar(symbol: 'ル', romaji: 'ru', arabicSound: 'رو', row: 'r', type: 'katakana'),
    KanaChar(symbol: 'レ', romaji: 're', arabicSound: 'رِ', row: 'r', type: 'katakana'),
    KanaChar(symbol: 'ロ', romaji: 'ro', arabicSound: 'رُ', row: 'r', type: 'katakana'),

    KanaChar(symbol: 'ワ', romaji: 'wa', arabicSound: 'وا', row: 'w', type: 'katakana'),
    KanaChar(symbol: 'ヲ', romaji: 'wo', arabicSound: 'وُ', row: 'w', type: 'katakana'),
    KanaChar(symbol: 'ン', romaji: 'n', arabicSound: 'نْ', row: 'w', type: 'katakana'),

    // Dakuten / Handakuten
    KanaChar(symbol: 'ガ', romaji: 'ga', arabicSound: 'جا (مصرية)', row: 'g', type: 'katakana'),
    KanaChar(symbol: 'ギ', romaji: 'gi', arabicSound: 'جي', row: 'g', type: 'katakana'),
    KanaChar(symbol: 'グ', romaji: 'gu', arabicSound: 'جو', row: 'g', type: 'katakana'),
    KanaChar(symbol: 'ゲ', romaji: 'ge', arabicSound: 'جِ', row: 'g', type: 'katakana'),
    KanaChar(symbol: 'ゴ', romaji: 'go', arabicSound: 'جُ', row: 'g', type: 'katakana'),

    KanaChar(symbol: 'ザ', romaji: 'za', arabicSound: 'زا', row: 'z', type: 'katakana'),
    KanaChar(symbol: 'ジ', romaji: 'ji', arabicSound: 'جي (معطشة)', row: 'z', type: 'katakana'),
    KanaChar(symbol: 'ズ', romaji: 'zu', arabicSound: 'زو', row: 'z', type: 'katakana'),
    KanaChar(symbol: 'ゼ', romaji: 'ze', arabicSound: 'زِ', row: 'z', type: 'katakana'),
    KanaChar(symbol: 'ゾ', romaji: 'zo', arabicSound: 'زُ', row: 'z', type: 'katakana'),

    KanaChar(symbol: 'ダ', romaji: 'da', arabicSound: 'دا', row: 'd', type: 'katakana'),
    KanaChar(symbol: 'ヂ', romaji: 'ji', arabicSound: 'جي', row: 'd', type: 'katakana'),
    KanaChar(symbol: 'ヅ', romaji: 'zu', arabicSound: 'زو', row: 'd', type: 'katakana'),
    KanaChar(symbol: 'デ', romaji: 'de', arabicSound: 'دِ', row: 'd', type: 'katakana'),
    KanaChar(symbol: 'ド', romaji: 'do', arabicSound: 'دُ', row: 'd', type: 'katakana'),

    KanaChar(symbol: 'バ', romaji: 'ba', arabicSound: 'با', row: 'b', type: 'katakana'),
    KanaChar(symbol: 'ビ', romaji: 'bi', arabicSound: 'بي', row: 'b', type: 'katakana'),
    KanaChar(symbol: 'ブ', romaji: 'bu', arabicSound: 'بو', row: 'b', type: 'katakana'),
    KanaChar(symbol: 'ベ', romaji: 'be', arabicSound: 'بِ', row: 'b', type: 'katakana'),
    KanaChar(symbol: 'ボ', romaji: 'bo', arabicSound: 'بُ', row: 'b', type: 'katakana'),

    KanaChar(symbol: 'パ', romaji: 'pa', arabicSound: 'پا', row: 'p', type: 'katakana'),
    KanaChar(symbol: 'ピ', romaji: 'pi', arabicSound: 'پي', row: 'p', type: 'katakana'),
    KanaChar(symbol: 'プ', romaji: 'pu', arabicSound: 'پو', row: 'p', type: 'katakana'),
    KanaChar(symbol: 'ペ', romaji: 'pe', arabicSound: 'پِ', row: 'p', type: 'katakana'),
    KanaChar(symbol: 'ポ', romaji: 'po', arabicSound: 'پُ', row: 'p', type: 'katakana'),
  ];

  // Essential Kanji N5 - N1
  static const List<KanjiItem> kanji = [
    // N5
    KanjiItem(id: 'kj_1', char: '日', level: LevelCode.n5, meaningAr: 'شمس / يوم', onyomi: 'ニチ / ジツ', kunyomi: 'ひ / か', romaji: 'nichi / hi', exampleWord: '日本', exampleReading: 'にほん (nihon)', exampleAr: 'اليابان'),
    KanjiItem(id: 'kj_2', char: '月', level: LevelCode.n5, meaningAr: 'قمر / شهر', onyomi: 'ゲツ / ガツ', kunyomi: 'つき', romaji: 'getsu / tsuki', exampleWord: '月曜日', exampleReading: 'げつようび (getsuyoubi)', exampleAr: 'يوم الإثنين'),
    KanjiItem(id: 'kj_3', char: '水', level: LevelCode.n5, meaningAr: 'ماء', onyomi: 'スイ', kunyomi: 'みず', romaji: 'sui / mizu', exampleWord: '水曜日', exampleReading: 'すいようび (suiyoubi)', exampleAr: 'يوم الأربعاء'),
    KanjiItem(id: 'kj_4', char: '火', level: LevelCode.n5, meaningAr: 'نار', onyomi: 'カ', kunyomi: 'ひ', romaji: 'ka / hi', exampleWord: '火山', exampleReading: 'かざん (kazan)', exampleAr: 'بركان'),
    KanjiItem(id: 'kj_5', char: '木', level: LevelCode.n5, meaningAr: 'شجرة / خشب', onyomi: 'モク / ボク', kunyomi: 'き', romaji: 'moku / ki', exampleWord: '木曜日', exampleReading: 'もくようび (mokuyoubi)', exampleAr: 'يوم الخميس'),
    KanjiItem(id: 'kj_6', char: '人', level: LevelCode.n5, meaningAr: 'إنسان / شخص', onyomi: 'ジン / ニン', kunyomi: 'ひと', romaji: 'jin / hito', exampleWord: '日本人', exampleReading: 'にほんじん (nihonjin)', exampleAr: 'شخص ياباني'),
    KanjiItem(id: 'kj_7', char: '山', level: LevelCode.n5, meaningAr: 'جبل', onyomi: 'サン', kunyomi: 'やま', romaji: 'san / yama', exampleWord: '富士山', exampleReading: 'ふじさん (fujisan)', exampleAr: 'جبل فوجي'),
    KanjiItem(id: 'kj_8', char: '川', level: LevelCode.n5, meaningAr: 'نهر', onyomi: 'セン', kunyomi: 'かわ', romaji: 'sen / kawa', exampleWord: '川', exampleReading: 'かわ (kawa)', exampleAr: 'نهر'),
    KanjiItem(id: 'kj_9', char: '大', level: LevelCode.n5, meaningAr: 'كبير', onyomi: 'ダイ / タイ', kunyomi: 'おお', romaji: 'dai / oo', exampleWord: '大学', exampleReading: 'だいがく (daigaku)', exampleAr: 'جامعة'),
    KanjiItem(id: 'kj_10', char: '学', level: LevelCode.n5, meaningAr: 'دراسة / علم', onyomi: 'ガク', kunyomi: 'まな(ぶ)', romaji: 'gaku / manabu', exampleWord: '学生', exampleReading: 'がくせい (gakusei)', exampleAr: 'طالب'),

    // N4
    KanjiItem(id: 'kj_11', char: '語', level: LevelCode.n4, meaningAr: 'لغة / كلمة', onyomi: 'ゴ', kunyomi: 'かた(る)', romaji: 'go / kataru', exampleWord: '日本語', exampleReading: 'にほんご (nihongo)', exampleAr: 'اللغة اليابانية'),
    KanjiItem(id: 'kj_12', char: '書', level: LevelCode.n4, meaningAr: 'كتابة', onyomi: 'ショ', kunyomi: 'か(く)', romaji: 'sho / kaku', exampleWord: '辞書', exampleReading: 'じしょ (jisho)', exampleAr: 'قاموس'),
    KanjiItem(id: 'kj_13', char: '読', level: LevelCode.n4, meaningAr: 'قراءة', onyomi: 'ドク', kunyomi: 'よ(む)', romaji: 'doku / yomu', exampleWord: '読書', exampleReading: 'どくしょ (dokusho)', exampleAr: 'مطالعة / قراءة الكتب'),
    KanjiItem(id: 'kj_14', char: '聞', level: LevelCode.n4, meaningAr: 'سمع / سؤال', onyomi: 'ブン', kunyomi: 'き(く)', romaji: 'bun / kiku', exampleWord: '新聞', exampleReading: 'しんぶん (shinbun)', exampleAr: 'صحيفة'),
    KanjiItem(id: 'kj_15', char: '駅', level: LevelCode.n4, meaningAr: 'محطة قطار', onyomi: 'エキ', kunyomi: '-', romaji: 'eki', exampleWord: '東京駅', exampleReading: 'とうきょうえき (toukyou eki)', exampleAr: 'محطة طوكيو'),
    KanjiItem(id: 'kj_16', char: '心', level: LevelCode.n4, meaningAr: 'قلب / روح', onyomi: 'シン', kunyomi: 'こころ', romaji: 'shin / kokoro', exampleWord: '安心', exampleReading: 'あんしん (anshin)', exampleAr: 'طمأنينة'),
    KanjiItem(id: 'kj_17', char: '力', level: LevelCode.n4, meaningAr: 'قوة / طاقة', onyomi: 'リョク', kunyomi: 'ちから', romaji: 'ryoku / chikara', exampleWord: '努力', exampleReading: 'どりょく (doryoku)', exampleAr: 'مجهود'),

    // N3
    KanjiItem(id: 'kj_18', char: '愛', level: LevelCode.n3, meaningAr: 'حب', onyomi: 'アイ', kunyomi: '-', romaji: 'ai', exampleWord: '愛情', exampleReading: 'あいじょう (aijou)', exampleAr: 'مودة'),
    KanjiItem(id: 'kj_19', char: '夢', level: LevelCode.n3, meaningAr: 'حلم', onyomi: 'ム', kunyomi: 'ゆめ', romaji: 'mu / yume', exampleWord: '夢', exampleReading: 'ゆめ (yume)', exampleAr: 'حلم'),
    KanjiItem(id: 'kj_20', char: '信', level: LevelCode.n3, meaningAr: 'ثقة / إيمان', onyomi: 'シン', kunyomi: 'しん(じる)', romaji: 'shin / shinjiru', exampleWord: '信頼', exampleReading: 'しんらい (shinrai)', exampleAr: 'ثقة'),
    KanjiItem(id: 'kj_21', char: '感', level: LevelCode.n3, meaningAr: 'شعور / إحساس', onyomi: 'カン', kunyomi: '-', romaji: 'kan', exampleWord: '感謝', exampleReading: 'かんしゃ (kansha)', exampleAr: 'امتنان / شكر'),
    KanjiItem(id: 'kj_22', char: '決', level: LevelCode.n3, meaningAr: 'قرار', onyomi: 'ケツ', kunyomi: 'き(める)', romaji: 'ketsu / kimeru', exampleWord: '決定', exampleReading: 'けってい (kettei)', exampleAr: 'قرار نهائي'),
    KanjiItem(id: 'kj_23', char: '伝', level: LevelCode.n3, meaningAr: 'نقل / إيصال', onyomi: 'デン', kunyomi: 'つた(える)', romaji: 'den / tsutaeru', exampleWord: '伝統', exampleReading: 'でんとう (dentou)', exampleAr: 'تقاليد'),

    // N2
    KanjiItem(id: 'kj_24', char: '環', level: LevelCode.n2, meaningAr: 'بيئة / حلقة', onyomi: 'カン', kunyomi: '-', romaji: 'kan', exampleWord: '環境', exampleReading: 'かんきょう (kankyou)', exampleAr: 'البيئة'),
    KanjiItem(id: 'kj_25', char: '経', level: LevelCode.n2, meaningAr: 'اقتصاد / مرور', onyomi: 'ケイ', kunyomi: 'へ(る)', romaji: 'kei / heru', exampleWord: '経験', exampleReading: 'けいけん (keiken)', exampleAr: 'خبرة'),
    KanjiItem(id: 'kj_26', char: '政', level: LevelCode.n2, meaningAr: 'سياسة / حكم', onyomi: 'セイ', kunyomi: 'まつりごと', romaji: 'sei', exampleWord: '政治', exampleReading: 'せいじ (seiji)', exampleAr: 'سياسة'),
    KanjiItem(id: 'kj_27', char: '創', level: LevelCode.n2, meaningAr: 'إبداع / إنشاء', onyomi: 'ソウ', kunyomi: 'つく(る)', romaji: 'sou / tsukuru', exampleWord: '創造', exampleReading: 'そうぞう (souzou)', exampleAr: 'إبداع'),
    KanjiItem(id: 'kj_28', char: '準', level: LevelCode.n2, meaningAr: 'معيار / استعداد', onyomi: 'ジュン', kunyomi: '-', romaji: 'jun', exampleWord: '準備', exampleReading: 'じゅんび (junbi)', exampleAr: 'تحضير / استعداد'),
    KanjiItem(id: 'kj_29', char: '評', level: LevelCode.n2, meaningAr: 'تقييم / نقد', onyomi: 'ヒョウ', kunyomi: '-', romaji: 'hyou', exampleWord: '評価', exampleReading: 'ひょうか (hyouka)', exampleAr: 'تقييم'),

    // N1
    KanjiItem(id: 'kj_30', char: '貫', level: LevelCode.n1, meaningAr: 'اختراق / ثبات على مبدأ', onyomi: 'カン', kunyomi: 'つらぬ(く)', romaji: 'kan / tsuranuku', exampleWord: '一貫', exampleReading: 'いっかん (ikkan)', exampleAr: 'اتساق / ثبات'),
    KanjiItem(id: 'kj_31', char: '徹', level: LevelCode.n1, meaningAr: 'إتقان شامل / نفاذ', onyomi: 'テツ', kunyomi: '-', romaji: 'tetsu', exampleWord: '徹底', exampleReading: 'てってい (tettei)', exampleAr: 'دقة وإتقان كامل'),
    KanjiItem(id: 'kj_32', char: '慎', level: LevelCode.n1, meaningAr: 'حذر / تحفّظ', onyomi: 'シン', kunyomi: 'つつし(む)', romaji: 'shin / tsutsushimu', exampleWord: '慎重', exampleReading: 'しんちょう (shinchou)', exampleAr: 'حذر شديد'),
    KanjiItem(id: 'kj_33', char: '曖', level: LevelCode.n1, meaningAr: 'غموض', onyomi: 'アイ', kunyomi: '-', romaji: 'ai', exampleWord: '曖昧', exampleReading: 'あいまい (aimai)', exampleAr: 'غامض'),
    KanjiItem(id: 'kj_34', char: '毅', level: LevelCode.n1, meaningAr: 'عزيمة قوية', onyomi: 'キ', kunyomi: '-', romaji: 'ki', exampleWord: '毅然', exampleReading: 'きぜん (kizen)', exampleAr: 'حازم / صلب'),
    KanjiItem(id: 'kj_35', char: '韻', level: LevelCode.n1, meaningAr: 'إيقاع / قافية', onyomi: 'イン', kunyomi: '-', romaji: 'in', exampleWord: '韻律', exampleReading: 'いんりつ (inritsu)', exampleAr: 'وزن وإيقاع'),
  ];

  static const List<VocabItem> vocab = [
    // N5
    VocabItem(id: 'jp_v_1', lang: CourseLang.japanese, level: LevelCode.n5, term: 'こんにちは', reading: 'konnichiwa', meaningAr: 'مرحبًا / نهارك سعيد', category: 'تحيات', example: 'こんにちは、元気ですか。', exampleReading: 'Konnichiwa, genki desu ka.', exampleAr: 'مرحبًا، كيف حالك؟'),
    VocabItem(id: 'jp_v_2', lang: CourseLang.japanese, level: LevelCode.n5, term: 'ありがとう', reading: 'arigatou', meaningAr: 'شكرًا', category: 'تحيات', example: 'ありがとうございます。', exampleReading: 'Arigatou gozaimasu.', exampleAr: 'شكرًا جزيلًا لك.'),
    VocabItem(id: 'jp_v_3', lang: CourseLang.japanese, level: LevelCode.n5, term: '水 (みず)', reading: 'mizu', meaningAr: 'ماء', category: 'طعام وشراب', example: '水をください。', exampleReading: 'Mizu o kudasai.', exampleAr: 'أعطني ماءً من فضلك.'),
    VocabItem(id: 'jp_v_4', lang: CourseLang.japanese, level: LevelCode.n5, term: '本 (ほん)', reading: 'hon', meaningAr: 'كتاب', category: 'تعليم', example: '本を読みます。', exampleReading: 'Hon o yomimasu.', exampleAr: 'أقرأ كتابًا.'),
    VocabItem(id: 'jp_v_5', lang: CourseLang.japanese, level: LevelCode.n5, term: '食べる (たべる)', reading: 'taberu', meaningAr: 'يأكل', category: 'أفعال', example: 'すしを食べます。', exampleReading: 'Sushi o tabemasu.', exampleAr: 'آكل السوشي.'),
    VocabItem(id: 'jp_v_6', lang: CourseLang.japanese, level: LevelCode.n5, term: '行く (いく)', reading: 'iku', meaningAr: 'يذهب', category: 'أفعال', example: '学校に行きます。', exampleReading: 'Gakkou ni ikimasu.', exampleAr: 'أذهب إلى المدرسة.'),
    VocabItem(id: 'jp_v_7', lang: CourseLang.japanese, level: LevelCode.n5, term: '先生 (せんせい)', reading: 'sensei', meaningAr: 'معلم / أستاذ', category: 'أشخاص', example: '田中さんは先生です。', exampleReading: 'Tanaka-san wa sensei desu.', exampleAr: 'السيد تاناكا معلم.'),
    VocabItem(id: 'jp_v_8', lang: CourseLang.japanese, level: LevelCode.n5, term: '友達 (ともだち)', reading: 'tomodachi', meaningAr: 'صديق', category: 'أشخاص', example: '友達と話します。', exampleReading: 'Tomodachi to hanashimasu.', exampleAr: 'أتحدث مع صديقي.'),
    VocabItem(id: 'jp_v_9', lang: CourseLang.japanese, level: LevelCode.n5, term: '大きい (おおきい)', reading: 'ookii', meaningAr: 'كبير', category: 'صفات', example: 'この部屋は大きいです。', exampleReading: 'Kono heya wa ookii desu.', exampleAr: 'هذه الغرفة كبيرة.'),
    VocabItem(id: 'jp_v_10', lang: CourseLang.japanese, level: LevelCode.n5, term: '時間 (じかん)', reading: 'jikan', meaningAr: 'وقت', category: 'وقت', example: '時間がありません。', exampleReading: 'Jikan ga arimasen.', exampleAr: 'ليس لدي وقت.'),
    VocabItem(id: 'jp_v_11', lang: CourseLang.japanese, level: LevelCode.n5, term: '日本 (にほん)', reading: 'nihon', meaningAr: 'اليابان', category: 'أماكن', example: '日本に行きたいです。', exampleReading: 'Nihon ni ikitai desu.', exampleAr: 'أريد الذهاب إلى اليابان.'),
    VocabItem(id: 'jp_v_12', lang: CourseLang.japanese, level: LevelCode.n5, term: '学ぶ (まなぶ)', reading: 'manabu', meaningAr: 'يتعلم', category: 'أفعال', example: '毎日日本語を学びます。', exampleReading: 'Mainichi nihongo o manabimasu.', exampleAr: 'أتعلم اليابانية كل يوم.'),

    // N4
    VocabItem(id: 'jp_v_13', lang: CourseLang.japanese, level: LevelCode.n4, term: '空港 (くうこう)', reading: 'kuukou', meaningAr: 'مطار', category: 'سفر', example: '空港までタクシーで行きます。', exampleReading: 'Kuukou made takushii de ikimasu.', exampleAr: 'أذهب إلى المطار بسيارة أجرة.'),
    VocabItem(id: 'jp_v_14', lang: CourseLang.japanese, level: LevelCode.n4, term: '天気 (てんき)', reading: 'tenki', meaningAr: 'طقس', category: 'طبيعة', example: '今日はいい天気ですね。', exampleReading: 'Kyou wa ii tenki desu ne.', exampleAr: 'الطقس جميل اليوم، أليس كذلك؟'),
    VocabItem(id: 'jp_v_15', lang: CourseLang.japanese, level: LevelCode.n4, term: '切符 (きっぷ)', reading: 'kippu', meaningAr: 'تذكرة', category: 'سفر', example: '電車の切符を買いました。', exampleReading: 'Densha no kippu o kaimashita.', exampleAr: 'اشتريت تذكرة قطار.'),
    VocabItem(id: 'jp_v_16', lang: CourseLang.japanese, level: LevelCode.n4, term: '辞書 (じしょ)', reading: 'jisho', meaningAr: 'قاموس', category: 'تعليم', example: '辞書で言葉を調べます。', exampleReading: 'Jisho de kotoba o shirabemasu.', exampleAr: 'أبحث عن الكلمات في القاموس.'),
    VocabItem(id: 'jp_v_17', lang: CourseLang.japanese, level: LevelCode.n4, term: '約束 (やくそく)', reading: 'yakusoku', meaningAr: 'وعد / موعد', category: 'حياة يومية', example: '明日友達と約束があります。', exampleReading: 'Ashita tomodachi to yakusoku ga arimasu.', exampleAr: 'لدي موعد مع صديق غدًا.'),
    VocabItem(id: 'jp_v_18', lang: CourseLang.japanese, level: LevelCode.n4, term: '説明 (せつめい)', reading: 'setsumei', meaningAr: 'شرح / توضيح', category: 'تعليم', example: 'もう一度説明してください。', exampleReading: 'Mou ichido setsumei shite kudasai.', exampleAr: 'من فضلك اشرح مرة أخرى.'),
    VocabItem(id: 'jp_v_19', lang: CourseLang.japanese, level: LevelCode.n4, term: '準備 (じゅんび)', reading: 'junbi', meaningAr: 'تحضير / استعداد', category: 'تنظيم', example: '旅行の準備をしました。', exampleReading: 'Ryokou no junbi o shimashita.', exampleAr: 'أعددتُ للرحلة.'),
    VocabItem(id: 'jp_v_20', lang: CourseLang.japanese, level: LevelCode.n4, term: '安全 (あんぜん)', reading: 'anzen', meaningAr: 'أمان / آمن', category: 'صفات', example: 'この町はとても安全です。', exampleReading: 'Kono machi wa totemo anzen desu.', exampleAr: 'هذه المدينة آمنة جدًا.'),
    VocabItem(id: 'jp_v_21', lang: CourseLang.japanese, level: LevelCode.n4, term: '借りる (かりる)', reading: 'kariru', meaningAr: 'يستعير', category: 'أفعال', example: 'ペンを借りてもいいですか。', exampleReading: 'Pen o karite mo ii desu ka.', exampleAr: 'هل يمكنني استعارة القلم؟'),
    VocabItem(id: 'jp_v_22', lang: CourseLang.japanese, level: LevelCode.n4, term: '覚える (おぼえる)', reading: 'oboeru', meaningAr: 'يحفظ / يتذكر', category: 'أفعال', example: '漢字を十個覚えました。', exampleReading: 'Kanji o jukko oboemashita.', exampleAr: 'حفظتُ عشرة رموز كانجي.'),
    VocabItem(id: 'jp_v_23', lang: CourseLang.japanese, level: LevelCode.n4, term: '特別 (とくべつ)', reading: 'tokubetsu', meaningAr: 'خاص / مميز', category: 'صفات', example: '今日は特別な日です。', exampleReading: 'Kyou wa tokubetsu na hi desu.', exampleAr: 'اليوم يوم مميز.'),
    VocabItem(id: 'jp_v_24', lang: CourseLang.japanese, level: LevelCode.n4, term: '将来 (しょうらい)', reading: 'shourai', meaningAr: 'المستقبل', category: 'وقت', example: '将来日本に住みたいです。', exampleReading: 'Shourai nihon ni sumitai desu.', exampleAr: 'أريد العيش في اليابان مستقبلًا.'),

    // N3
    VocabItem(id: 'jp_v_25', lang: CourseLang.japanese, level: LevelCode.n3, term: '経験 (けいけん)', reading: 'keiken', meaningAr: 'خبرة / تجربة', category: 'عمل', example: '素晴らしい経験でした。', exampleReading: 'Subarashii keiken deshita.', exampleAr: 'كانت تجربة رائعة.'),
    VocabItem(id: 'jp_v_26', lang: CourseLang.japanese, level: LevelCode.n3, term: '努力 (どりょく)', reading: 'doryoku', meaningAr: 'مجهود / سعي', category: 'تفكير', example: '努力は必ず実ります。', exampleReading: 'Doryoku wa kanarazu minorimasu.', exampleAr: 'الجهد يؤتي ثماره حتمًا.'),
    VocabItem(id: 'jp_v_27', lang: CourseLang.japanese, level: LevelCode.n3, term: '環境 (かんきょう)', reading: 'kankyou', meaningAr: 'بيئة', category: 'مجتمع', example: '環境を守りましょう。', exampleReading: 'Kankyou o mamorimashou.', exampleAr: 'لنحمِ البيئة.'),
    VocabItem(id: 'jp_v_28', lang: CourseLang.japanese, level: LevelCode.n3, term: '機会 (きかい)', reading: 'kikai', meaningAr: 'فرصة', category: 'عمل', example: 'いい機会をもらいました。', exampleReading: 'Ii kikai o moraimashita.', exampleAr: 'حصلتُ على فرصة جيدة.'),
    VocabItem(id: 'jp_v_29', lang: CourseLang.japanese, level: LevelCode.n3, term: '文化 (ぶんか)', reading: 'bunka', meaningAr: 'ثقافة', category: 'مجتمع', example: '日本の文化に興味があります。', exampleReading: 'Nihon no bunka ni kyoumi ga arimasu.', exampleAr: 'أنا مهتم بالثقافة اليابانية.'),
    VocabItem(id: 'jp_v_30', lang: CourseLang.japanese, level: LevelCode.n3, term: '解決 (かいけつ)', reading: 'kaiketsu', meaningAr: 'حل مشكلة', category: 'عمل', example: '問題を早く解決したい。', exampleReading: 'Mondai o hayaku kaiketsu shitai.', exampleAr: 'أريد حل المشكلة بسرعة.'),
    VocabItem(id: 'jp_v_31', lang: CourseLang.japanese, level: LevelCode.n3, term: '自信 (じしん)', reading: 'jishin', meaningAr: 'ثقة بالنفس', category: 'شعور', example: '自信を持って話してください。', exampleReading: 'Jishin o motte hanashite kudasai.', exampleAr: 'تحدث بثقة من فضلك.'),
    VocabItem(id: 'jp_v_32', lang: CourseLang.japanese, level: LevelCode.n3, term: '結果 (けっか)', reading: 'kekka', meaningAr: 'نتيجة', category: 'دراسة', example: '試験の結果が出ました。', exampleReading: 'Shiken no kekka ga demashita.', exampleAr: 'ظهرت نتيجة الامتحان.'),
    VocabItem(id: 'jp_v_33', lang: CourseLang.japanese, level: LevelCode.n3, term: '目的 (もくてき)', reading: 'mokuteki', meaningAr: 'هدف / غاية', category: 'تفكير', example: '勉強の目的は何ですか。', exampleReading: 'Benkyou no mokuteki wa nan desu ka.', exampleAr: 'ما هدفك من الدراسة؟'),
    VocabItem(id: 'jp_v_34', lang: CourseLang.japanese, level: LevelCode.n3, term: '習慣 (しゅうかん)', reading: 'shuukan', meaningAr: 'عادة', category: 'حياة يومية', example: '良い習慣を続けます。', exampleReading: 'Yoi shuukan o tsuzukemasu.', exampleAr: 'أستمر على العادات الجيدة.'),
    VocabItem(id: 'jp_v_35', lang: CourseLang.japanese, level: LevelCode.n3, term: '信頼 (しんらい)', reading: 'shinrai', meaningAr: 'ثقة متبادلة', category: 'علاقات', example: '信頼関係が大切です。', exampleReading: 'Shinrai kankei ga taisetsu desu.', exampleAr: 'علاقة الثقة مهمة.'),
    VocabItem(id: 'jp_v_36', lang: CourseLang.japanese, level: LevelCode.n3, term: '感謝 (かんしゃ)', reading: 'kansha', meaningAr: 'شكر وامتنان', category: 'شعور', example: '家族に感謝しています。', exampleReading: 'Kazoku ni kansha shite imasu.', exampleAr: 'أنا ممتن لعائلتي.'),

    // N2
    VocabItem(id: 'jp_v_37', lang: CourseLang.japanese, level: LevelCode.n2, term: '影響 (えいきょう)', reading: 'eikyou', meaningAr: 'تأثير', category: 'أكاديمي', example: '気候変動は生活に影響を与える。', exampleReading: 'Kikou hendou wa seikatsu ni eikyou o ataeru.', exampleAr: 'تغير المناخ يؤثر على الحياة.'),
    VocabItem(id: 'jp_v_38', lang: CourseLang.japanese, level: LevelCode.n2, term: '戦略 (せんりゃく)', reading: 'senryaku', meaningAr: 'استراتيجية', category: 'أعمال', example: '新しい戦略を立てた。', exampleReading: 'Atarashii senryaku o tateta.', exampleAr: 'وضعنا استراتيجية جديدة.'),
    VocabItem(id: 'jp_v_39', lang: CourseLang.japanese, level: LevelCode.n2, term: '効率 (こうりつ)', reading: 'kouritsu', meaningAr: 'كفاءة', category: 'أعمال', example: '仕事の効率が上がりました。', exampleReading: 'Shigoto no kouritsu ga agarimashita.', exampleAr: 'ارتفعت كفاءة العمل.'),
    VocabItem(id: 'jp_v_40', lang: CourseLang.japanese, level: LevelCode.n2, term: '比較 (ひかく)', reading: 'hikaku', meaningAr: 'مقارنة', category: 'تحليل', example: '二つの案を比較します。', exampleReading: 'Futatsu no an o hikaku shimasu.', exampleAr: 'سأقارن بين المقترحين.'),
    VocabItem(id: 'jp_v_41', lang: CourseLang.japanese, level: LevelCode.n2, term: '維持 (いじ)', reading: 'iji', meaningAr: 'الحفاظ على', category: 'أفعال', example: '健康を維持するために運動する。', exampleReading: 'Kenkou o iji suru tame ni undou suru.', exampleAr: 'أتمرن للحفاظ على الصحة.'),
    VocabItem(id: 'jp_v_42', lang: CourseLang.japanese, level: LevelCode.n2, term: '評価 (ひょうか)', reading: 'hyouka', meaningAr: 'تقييم', category: 'أعمال', example: '彼の努力は高く評価された。', exampleReading: 'Kare no doryoku wa takaku hyouka sareta.', exampleAr: 'حظي مجهوده بتقييم عالٍ.'),
    VocabItem(id: 'jp_v_43', lang: CourseLang.japanese, level: LevelCode.n2, term: '交渉 (こうしょう)', reading: 'koushou', meaningAr: 'تفاوض', category: 'أعمال', example: '契約条件を交渉しています。', exampleReading: 'Keiyaku jouken o koushou shite imasu.', exampleAr: 'نتفاوض على شروط العقد.'),
    VocabItem(id: 'jp_v_44', lang: CourseLang.japanese, level: LevelCode.n2, term: '創造 (そうぞう)', reading: 'souzou', meaningAr: 'إبداع / ابتكار', category: 'فن وفكر', example: '新しい価値を創造する。', exampleReading: 'Atarashii kachi o souzou suru.', exampleAr: 'نبتكر قيمة جديدة.'),
    VocabItem(id: 'jp_v_45', lang: CourseLang.japanese, level: LevelCode.n2, term: '適応 (てきおう)', reading: 'tekiou', meaningAr: 'تكيّف', category: 'مجتمع', example: '変化に適応することが重要だ。', exampleReading: 'Henka ni tekiou suru koto ga juuyou da.', exampleAr: 'من المهم التكيف مع التغيير.'),
    VocabItem(id: 'jp_v_46', lang: CourseLang.japanese, level: LevelCode.n2, term: '責任 (せきにん)', reading: 'sekinin', meaningAr: 'مسؤولية', category: 'أعمال', example: '最後まで責任を持ちます。', exampleReading: 'Saigo made sekinin o mochimasu.', exampleAr: 'أتحمل المسؤولية حتى النهاية.'),
    VocabItem(id: 'jp_v_47', lang: CourseLang.japanese, level: LevelCode.n2, term: '分析 (ぶんせき)', reading: 'bunseki', meaningAr: 'تحليل', category: 'أكاديمي', example: 'データを分析しています。', exampleReading: 'Deeta o bunseki shite imasu.', exampleAr: 'أقوم بتحليل البيانات.'),
    VocabItem(id: 'jp_v_48', lang: CourseLang.japanese, level: LevelCode.n2, term: '視点 (してん)', reading: 'shiten', meaningAr: 'وجهة نظر / منظور', category: 'تفكير', example: '違う視点から考えてみよう。', exampleReading: 'Chigau shiten kara kangaete miyou.', exampleAr: 'لنفكر من منظور مختلف.'),

    // N1
    VocabItem(id: 'jp_v_49', lang: CourseLang.japanese, level: LevelCode.n1, term: '曖昧 (あいまい)', reading: 'aimai', meaningAr: 'غامض / غير محدد', category: 'أكاديمي', example: '曖昧な表現を避けるべきだ。', exampleReading: 'Aimai na hyougen o sakeru beki da.', exampleAr: 'ينبغي تجنب التعبيرات الغامضة.'),
    VocabItem(id: 'jp_v_50', lang: CourseLang.japanese, level: LevelCode.n1, term: '徹底 (てってい)', reading: 'tettei', meaningAr: 'إتقان كامل / صرامة', category: 'أعمال', example: '品質管理を徹底しています。', exampleReading: 'Hinshitsu kanri o tettei shite imasu.', exampleAr: 'نطبق مراقبة الجودة بدقة تامة.'),
    VocabItem(id: 'jp_v_51', lang: CourseLang.japanese, level: LevelCode.n1, term: '一貫 (いっかん)', reading: 'ikkan', meaningAr: 'اتساق / ثبات', category: 'فكر', example: '一貫した方針が必要です。', exampleReading: 'Ikkan shita houshin ga hitsuyou desu.', exampleAr: 'نحتاج إلى سياسة متسقة.'),
    VocabItem(id: 'jp_v_52', lang: CourseLang.japanese, level: LevelCode.n1, term: '慎重 (しんちょう)', reading: 'shinchou', meaningAr: 'حذر وتأنٍ', category: 'صفات', example: '慎重に判断してください。', exampleReading: 'Shinchou ni handan shite kudasai.', exampleAr: 'يرجى الحكم بتأنٍ وحذر.'),
    VocabItem(id: 'jp_v_53', lang: CourseLang.japanese, level: LevelCode.n1, term: '緩和 (かんわ)', reading: 'kanwa', meaningAr: 'تخفيف', category: 'سياسة واقتصاد', example: '規制を緩和する議論が進む。', exampleReading: 'Kisei o kanwa suru giron ga susumu.', exampleAr: 'يتقدم النقاش حول تخفيف القيود.'),
    VocabItem(id: 'jp_v_54', lang: CourseLang.japanese, level: LevelCode.n1, term: '妥協 (だきょう)', reading: 'dakyou', meaningAr: 'تسوية / تنازل وسط', category: 'أعمال', example: '品質について妥協しません。', exampleReading: 'Hinshitsu ni tsuite dakyou shimasen.', exampleAr: 'لا أتهاون في الجودة.'),
    VocabItem(id: 'jp_v_55', lang: CourseLang.japanese, level: LevelCode.n1, term: '把握 (はあく)', reading: 'haaku', meaningAr: 'إدراك وفهم دقيق', category: 'أعمال', example: '現状を正確に把握する。', exampleReading: 'Genjou o seikaku ni haaku suru.', exampleAr: 'نستوعب الوضع الراهن بدقة.'),
    VocabItem(id: 'jp_v_56', lang: CourseLang.japanese, level: LevelCode.n1, term: '洗練 (せんれん)', reading: 'senren', meaningAr: 'مصقول / راقٍ', category: 'أدبي', example: '洗練されたデザインですね。', exampleReading: 'Senren sareta dezain desu ne.', exampleAr: 'إنه تصميم أنيق ومصقول.'),
    VocabItem(id: 'jp_v_57', lang: CourseLang.japanese, level: LevelCode.n1, term: '合意 (ごうい)', reading: 'goui', meaningAr: 'اتفاق / إجماع', category: 'سياسة وأعمال', example: '全員が合意に達しました。', exampleReading: 'Zen\'in ga goui ni tasshimashita.', exampleAr: 'توصل الجميع إلى اتفاق.'),
    VocabItem(id: 'jp_v_58', lang: CourseLang.japanese, level: LevelCode.n1, term: '軽減 (けいげん)', reading: 'keigen', meaningAr: 'تقليل العبء أو الأثر', category: 'أكاديمي', example: '負担を軽減する仕組みを作る。', exampleReading: 'Futan o keigen suru shikumi o tsukuru.', exampleAr: 'ننشئ آلية لتخفيف العبء.'),
    VocabItem(id: 'jp_v_59', lang: CourseLang.japanese, level: LevelCode.n1, term: '精緻 (せいち)', reading: 'seichi', meaningAr: 'بالغ الدقة', category: 'أكاديمي', example: '精緻な分析が求められます。', exampleReading: 'Seichi na bunseki ga motomeraremasu.', exampleAr: 'مطلوب تحليل بالغ الدقة.'),
    VocabItem(id: 'jp_v_60', lang: CourseLang.japanese, level: LevelCode.n1, term: '微妙 (びみょう)', reading: 'bimyou', meaningAr: 'فارق دقيق / حساس', category: 'لغة', example: '言葉の微妙な違いを学ぶ。', exampleReading: 'Kotoba no bimyou na chigai o manabu.', exampleAr: 'نتعلم الفروق الدقيقة بين الكلمات.'),
  ];

  static const List<GrammarRule> grammar = [
    // N5
    GrammarRule(
      id: 'jp_g_1', lang: CourseLang.japanese, level: LevelCode.n5,
      title: 'الجملة الاسمية (は ... です)',
      formula: 'A は B です',
      explanationAr: 'الأداة は (تُنطق wa) تحدد الموضوع، وです تجعل الجملة مهذبة وتفيد الكينونة (يكون).',
      examples: [
        ExampleSentence(text: '私は学生です。', reading: 'Watashi wa gakusei desu.', translationAr: 'أنا طالب.'),
        ExampleSentence(text: 'これは本です。', reading: 'Kore wa hon desu.', translationAr: 'هذا كتاب.'),
      ],
    ),
    GrammarRule(
      id: 'jp_g_2', lang: CourseLang.japanese, level: LevelCode.n5,
      title: 'الأداة を للمفعول به',
      formula: 'Noun + を + Verb(ます)',
      explanationAr: 'تُوضع を (تُنطق o) مباشرة بعد المفعول به قبل الفعل.',
      examples: [
        ExampleSentence(text: '水を飲みます。', reading: 'Mizu o nomimasu.', translationAr: 'أشرب الماء.'),
        ExampleSentence(text: '日本語を勉強します。', reading: 'Nihongo o benkyou shimasu.', translationAr: 'أدرس اللغة اليابانية.'),
      ],
    ),
    GrammarRule(
      id: 'jp_g_3', lang: CourseLang.japanese, level: LevelCode.n5,
      title: 'صيغة السؤال (か)',
      formula: 'Sentence + か',
      explanationAr: 'إضافة か في نهاية الجملة المهذبة تحوّلها فورًا إلى سؤال دون تغيير ترتيب الكلمات.',
      examples: [
        ExampleSentence(text: '元気ですか。', reading: 'Genki desu ka.', translationAr: 'هل أنت بخير؟'),
        ExampleSentence(text: 'これは何ですか。', reading: 'Kore wa nan desu ka.', translationAr: 'ما هذا؟'),
      ],
    ),

    // N4
    GrammarRule(
      id: 'jp_g_4', lang: CourseLang.japanese, level: LevelCode.n4,
      title: 'التعبير عن الرغبة (〜たい)',
      formula: 'Verb Stem + たいです',
      explanationAr: 'تُستخدم لقول "أريد أن أفعل كذا". تُصرف بنفس طريقة الصفات المنتهية بـ い.',
      examples: [
        ExampleSentence(text: '日本に行きたいです。', reading: 'Nihon ni ikitai desu.', translationAr: 'أريد الذهاب إلى اليابان.'),
        ExampleSentence(text: 'ラーメンを食べたいです。', reading: 'Raamen o tabetai desu.', translationAr: 'أريد أكل الرامن.'),
      ],
    ),
    GrammarRule(
      id: 'jp_g_5', lang: CourseLang.japanese, level: LevelCode.n4,
      title: 'الطلب المهذب (〜てください)',
      formula: 'Verb(て-form) + ください',
      explanationAr: 'تُستخدم للطلب بلطف بمعنى "من فضلك افعل كذا".',
      examples: [
        ExampleSentence(text: 'もう一度言ってください。', reading: 'Mou ichido itte kudasai.', translationAr: 'من فضلك قلها مرة أخرى.'),
        ExampleSentence(text: 'ここに書いてください。', reading: 'Koko ni kaite kudasai.', translationAr: 'من فضلك اكتب هنا.'),
      ],
    ),
    GrammarRule(
      id: 'jp_g_6', lang: CourseLang.japanese, level: LevelCode.n4,
      title: 'طلب الإذن (〜てもいいですか)',
      formula: 'Verb(て-form) + もいいですか',
      explanationAr: 'معناها "هل يسمح لي أن أفعل...؟".',
      examples: [
        ExampleSentence(text: '写真を撮ってもいいですか。', reading: 'Shashin o totte mo ii desu ka.', translationAr: 'هل يمكنني التقاط صورة؟'),
        ExampleSentence(text: 'ペンを借りてもいいですか。', reading: 'Pen o karite mo ii desu ka.', translationAr: 'هل يمكنني استعارة القلم؟'),
      ],
    ),

    // N3
    GrammarRule(
      id: 'jp_g_7', lang: CourseLang.japanese, level: LevelCode.n3,
      title: 'لأجل / بسبب (〜ために)',
      formula: 'Verb(dict) / Noun の + ために',
      explanationAr: 'تعبر عن الهدف المقصود أو السبب المباشر.',
      examples: [
        ExampleSentence(text: '試験に合格するために勉強します。', reading: 'Shiken ni goukaku suru tame ni benkyou shimasu.', translationAr: 'أدرس من أجل النجاح في الامتحان.'),
        ExampleSentence(text: '雨のために中止になりました。', reading: 'Ame no tame ni chuushi ni narimashita.', translationAr: 'أُلغي بسبب المطر.'),
      ],
    ),
    GrammarRule(
      id: 'jp_g_8', lang: CourseLang.japanese, level: LevelCode.n3,
      title: 'المحاولة والتجربة (〜てみる)',
      formula: 'Verb(て-form) + みる',
      explanationAr: 'تُفيد "أن تجرّب فعل شيء لترى النتيجة".',
      examples: [
        ExampleSentence(text: '食べてみてください。', reading: 'Tabete mite kudasai.', translationAr: 'جرّب أن تتذوقه من فضلك.'),
        ExampleSentence(text: '先生に聞いてみます。', reading: 'Sensei ni kiite mimasu.', translationAr: 'سأجرّب سؤال المعلم.'),
      ],
    ),
    GrammarRule(
      id: 'jp_g_9', lang: CourseLang.japanese, level: LevelCode.n3,
      title: 'يجب / ينبغي (〜べきだ)',
      formula: 'Verb(dict) + べきだ',
      explanationAr: 'تعبر عن نصيحة قوية أو واجب أخلاقي أو منطقي.',
      examples: [
        ExampleSentence(text: 'もっと早く寝るべきだ。', reading: 'Motto hayaku neru beki da.', translationAr: 'ينبغي أن تنام أبكر.'),
        ExampleSentence(text: '約束を守るべきです。', reading: 'Yakusoku o mamoru beki desu.', translationAr: 'يجب الالتزام بالوعد.'),
      ],
    ),

    // N2
    GrammarRule(
      id: 'jp_g_10', lang: CourseLang.japanese, level: LevelCode.n2,
      title: 'بالرغم من (〜にもかかわらず)',
      formula: 'Sentence / Noun + にもかかわらず',
      explanationAr: 'تعبير رسمي يعني "على الرغم من" ويستخدم في التقارير والمقالات.',
      examples: [
        ExampleSentence(text: '大雨にもかかわらず、試合は行われた。', reading: 'Ooame ni mo kakawarazu, shiai wa okonawareta.', translationAr: 'رغم المطر الغزير، أُقيمت المباراة.'),
        ExampleSentence(text: '忙しいにもかかわらず来てくれた。', reading: 'Isogashii ni mo kakawarazu kite kureta.', translationAr: 'جاء رغم انشغاله.'),
      ],
    ),
    GrammarRule(
      id: 'jp_g_11', lang: CourseLang.japanese, level: LevelCode.n2,
      title: 'تعلّق الأمر بـ / بالنسبة إلى (〜にとって)',
      formula: 'Noun + にとって',
      explanationAr: 'توضح وجهة النظر أو من يتأثر بالأمر.',
      examples: [
        ExampleSentence(text: '私にとって家族が一番大切です。', reading: 'Watashi ni totte kazoku ga ichiban taisetsu desu.', translationAr: 'بالنسبة لي العائلة هي الأهم.'),
        ExampleSentence(text: '初心者にとって漢字は難しい。', reading: 'Shoshinsha ni totte kanji wa muzukashii.', translationAr: 'الكانجي صعب بالنسبة للمبتدئين.'),
      ],
    ),
    GrammarRule(
      id: 'jp_g_12', lang: CourseLang.japanese, level: LevelCode.n2,
      title: 'على أساس / بناءً على (〜に基づいて)',
      formula: 'Noun + に基づいて',
      explanationAr: 'شائعة في الكتابة الأكاديمية والأعمال بمعنى "استنادًا إلى".',
      examples: [
        ExampleSentence(text: '調査に基づいて計画を立てた。', reading: 'Chousa ni motozuite keikaku o tateta.', translationAr: 'وضعنا الخطة بناءً على الدراسة.'),
        ExampleSentence(text: '事実に基づいて話します。', reading: 'Jijitsu ni motozuite hanashimasu.', translationAr: 'أتحدث استنادًا إلى الحقائق.'),
      ],
    ),

    // N1
    GrammarRule(
      id: 'jp_g_13', lang: CourseLang.japanese, level: LevelCode.n1,
      title: 'لا مفر من (〜ざるを得ない)',
      formula: 'Verb(ない-stem) + ざるを得ない',
      explanationAr: 'تعبير متقدم يعني "ليس أمامي خيار سوى أن..." رغم عدم الرغبة.',
      examples: [
        ExampleSentence(text: '計画を変更せざるを得ない。', reading: 'Keikaku o henkou sezaru o enai.', translationAr: 'لا مفر من تغيير الخطة.'),
        ExampleSentence(text: '事実を認めざるを得なかった。', reading: 'Jijitsu o mitomezaru o enakatta.', translationAr: 'اضطررتُ للاعتراف بالحقيقة.'),
      ],
    ),
    GrammarRule(
      id: 'jp_g_14', lang: CourseLang.japanese, level: LevelCode.n1,
      title: 'بمناسبة / عند (〜に際して)',
      formula: 'Noun / Verb(dict) + に際して',
      explanationAr: 'أسلوب رسمي رفيع يُستخدم في الخطابات والمناسبات الهامة.',
      examples: [
        ExampleSentence(text: '出発に際して注意事項を伝えた。', reading: 'Shuppatsu ni saishite chuui jikou o tsutaeta.', translationAr: 'عند المغادرة أبلغتُ بالتعليمات.'),
        ExampleSentence(text: '新プロジェクト開始に際して挨拶します。', reading: 'Shin purojekuto kaishi ni saishite aisatsu shimasu.', translationAr: 'أُلقي كلمة بمناسبة بدء المشروع الجديد.'),
      ],
    ),
    GrammarRule(
      id: 'jp_g_15', lang: CourseLang.japanese, level: LevelCode.n1,
      title: 'دون تهاون / في غاية (〜を極めて)',
      formula: 'Na-adj / Noun + を極めて',
      explanationAr: 'تعبير أدبي متقدم يفيد بلوغ الصفة أقصى درجاتها.',
      examples: [
        ExampleSentence(text: '対応は丁寧を極めていた。', reading: 'Taiou wa teinei o kiwamete ita.', translationAr: 'كان التعامل في غاية اللطف والاحترام.'),
        ExampleSentence(text: 'この研究は重要を極める。', reading: 'Kono kenkyuu wa juuyou o kiwameru.', translationAr: 'هذا البحث بالغ الأهمية.'),
      ],
    ),
  ];

  static const List<ReadingPassage> readings = [
    ReadingPassage(
      id: 'jp_r_n5', lang: CourseLang.japanese, level: LevelCode.n5,
      title: '私の朝 (صباحي)',
      content: '私は六時に起きます。朝ごはんを食べて、水を飲みます。それから学校に行きます。毎日日本語を勉強します。',
      reading: 'Watashi wa roku-ji ni okimasu. Asagohan o tabete, mizu o nomimasu. Sorekara gakkou ni ikimasu. Mainichi nihongo o benkyou shimasu.',
      translationAr: 'أستيقظ الساعة السادسة. أتناول الفطور وأشرب الماء. بعد ذلك أذهب إلى المدرسة. أدرس اللغة اليابانية كل يوم.',
      questionAr: 'في أي ساعة يستيقظ المتحدث؟',
      options: ['الخامسة', 'السادسة', 'السابعة', 'الثامنة'],
      correctIndex: 1,
    ),
    ReadingPassage(
      id: 'jp_r_n4', lang: CourseLang.japanese, level: LevelCode.n4,
      title: '東京の旅行 (رحلة طوكيو)',
      content: '先週、友達と東京に行きました。東京駅で写真を撮って、おいしいラーメンを食べました。天気がよかったので、とても楽しかったです。',
      reading: 'Senshuu, tomodachi to Toukyou ni ikimashita. Toukyou-eki de shashin o totte, oishii raamen o tabemashita. Tenki ga yokatta node, totemo tanoshikatta desu.',
      translationAr: 'في الأسبوع الماضي ذهبتُ إلى طوكيو مع صديقي. التقطنا صورًا في محطة طوكيو وأكلنا رامن لذيذًا. ولأن الطقس كان جميلًا فقد كانت الرحلة ممتعة جدًا.',
      questionAr: 'لماذا كانت الرحلة ممتعة جدًا؟',
      options: ['لأن القطار رخيص', 'لأن الطقس كان جميلًا', 'لأنها كانت قصيرة', 'لأنه سافر وحده'],
      correctIndex: 1,
    ),
    ReadingPassage(
      id: 'jp_r_n3', lang: CourseLang.japanese, level: LevelCode.n3,
      title: '勉強の習慣 (عادة الدراسة)',
      content: '外国語を上手になるためには、毎日少しずつ練習することが大切です。新しい言葉を覚えるだけでなく、自分で文を書いてみると記憶に残ります。',
      reading: 'Gaikokugo o jouzu ni naru tame ni wa, mainichi sukoshi zutsu renshuu suru koto ga taisetsu desu. Atarashii kotoba o oboeru dake de naku, jibun de bun o kaite miru to kioku ni nokorimasu.',
      translationAr: 'لكي تتقن لغة أجنبية، من المهم التدرب قليلًا كل يوم. ليس فقط حفظ الكلمات الجديدة، بل إن محاولة كتابة جمل بنفسك يثبتها في الذاكرة.',
      questionAr: 'ما الذي يساعد على تثبيت الكلمات في الذاكرة؟',
      options: ['النوم مباشرة', 'كتابة جمل بنفسك', 'الحفظ دون مراجعة', 'الدراسة مرة شهريًا'],
      correctIndex: 1,
    ),
    ReadingPassage(
      id: 'jp_r_n2', lang: CourseLang.japanese, level: LevelCode.n2,
      title: '環境と生活 (البيئة والحياة)',
      content: '都市の生活は便利であるにもかかわらず、環境問題が増えています。私たちは省エネを心がけ、持続可能な未来を作るために行動する責任があります。',
      reading: 'Toshi no seikatsu wa benri de aru ni mo kakawarazu, kankyou mondai ga fuete imasu. Watashitachi wa shouene o kokorogake, jizoku kanou na mirai o tsukuru tame ni koudou suru sekinin ga arimasu.',
      translationAr: 'رغم أن الحياة في المدن مريحة، فإن المشكلات البيئية تتزايد. تقع علينا مسؤولية توفير الطاقة والعمل من أجل بناء مستقبل مستدام.',
      questionAr: 'ما المسؤولية المذكورة في النص؟',
      options: ['الانتقال للريف', 'توفير الطاقة وبناء مستقبل مستدام', 'زيادة المصانع', 'تجاهل التلوث'],
      correctIndex: 1,
    ),
    ReadingPassage(
      id: 'jp_r_n1', lang: CourseLang.japanese, level: LevelCode.n1,
      title: '翻訳の難しさ (صعوبة الترجمة)',
      content: '正確な翻訳を行うには、単なる辞書的な意味を把握するだけでは不十分である。文脈に応じて言葉の微妙な違いを見極め、読み手に自然に伝わる表現を選び抜く力が求められる。',
      reading: 'Seikaku na hon\'yaku o okonau ni wa, tannaru jishoteki na imi o haaku suru dake de wa fujuubun de aru. Bunmyaku ni oujite kotoba no bimyou na chigai o mikiwame, yomite ni shizen ni tsutawaru hyougen o erabinuku chikara ga motomerareru.',
      translationAr: 'لإجراء ترجمة دقيقة، لا يكفي مجرد فهم المعنى القاموسي. بل تتطلب قدرة على تمييز الفروق الدقيقة للكلمات حسب السياق واختيار تعبير يصل للقارئ بشكل طبيعي.',
      questionAr: 'ما المطلوب إلى جانب المعنى القاموسي؟',
      options: ['الترجمة الحرفية السريعة', 'فهم السياق والفروق الدقيقة للكلمات', 'اختصار النص للنصف', 'حذف الصفات'],
      correctIndex: 1,
    ),
  ];

  static const List<SentenceExercise> sentences = [
    SentenceExercise(id: 'jp_s_1', lang: CourseLang.japanese, level: LevelCode.n5, promptAr: 'أنا طالب.', answerTokens: ['私', 'は', '学生', 'です'], extraTokens: ['を', '本'], readingHint: 'Watashi wa gakusei desu'),
    SentenceExercise(id: 'jp_s_2', lang: CourseLang.japanese, level: LevelCode.n5, promptAr: 'أشرب الماء.', answerTokens: ['水', 'を', '飲みます'], extraTokens: ['は', '学校'], readingHint: 'Mizu o nomimasu'),
    SentenceExercise(id: 'jp_s_3', lang: CourseLang.japanese, level: LevelCode.n5, promptAr: 'أتعلم اليابانية كل يوم.', answerTokens: ['毎日', '日本語', 'を', '学びます'], extraTokens: ['水', 'に'], readingHint: 'Mainichi nihongo o manabimasu'),

    SentenceExercise(id: 'jp_s_4', lang: CourseLang.japanese, level: LevelCode.n4, promptAr: 'أريد الذهاب إلى اليابان.', answerTokens: ['日本', 'に', '行きたい', 'です'], extraTokens: ['を', '本'], readingHint: 'Nihon ni ikitai desu'),
    SentenceExercise(id: 'jp_s_5', lang: CourseLang.japanese, level: LevelCode.n4, promptAr: 'من فضلك اشرح مرة أخرى.', answerTokens: ['もう一度', '説明', 'して', 'ください'], extraTokens: ['が', '明日'], readingHint: 'Mou ichido setsumei shite kudasai'),
    SentenceExercise(id: 'jp_s_6', lang: CourseLang.japanese, level: LevelCode.n4, promptAr: 'اشتريت تذكرة القطار.', answerTokens: ['電車', 'の', '切符', 'を', '買いました'], extraTokens: ['に', '天気'], readingHint: 'Densha no kippu o kaimashita'),

    SentenceExercise(id: 'jp_s_7', lang: CourseLang.japanese, level: LevelCode.n3, promptAr: 'أدرس للنجاح في الامتحان.', answerTokens: ['試験', 'に', '合格する', 'ために', '勉強します'], extraTokens: ['より', '雨'], readingHint: 'Shiken ni goukaku suru tame ni benkyou shimasu'),
    SentenceExercise(id: 'jp_s_8', lang: CourseLang.japanese, level: LevelCode.n3, promptAr: 'أنا مهتم بالثقافة اليابانية.', answerTokens: ['日本', 'の', '文化', 'に', '興味', 'があります'], extraTokens: ['を', '水'], readingHint: 'Nihon no bunka ni kyoumi ga arimasu'),
    SentenceExercise(id: 'jp_s_9', lang: CourseLang.japanese, level: LevelCode.n3, promptAr: 'يجب الالتزام بالوعد.', answerTokens: ['約束', 'を', '守る', 'べきです'], extraTokens: ['も', 'から'], readingHint: 'Yakusoku o mamoru beki desu'),

    SentenceExercise(id: 'jp_s_10', lang: CourseLang.japanese, level: LevelCode.n2, promptAr: 'بالنسبة لي العائلة هي الأهم.', answerTokens: ['私', 'にとって', '家族', 'が', '一番', '大切です'], extraTokens: ['を', 'まで'], readingHint: 'Watashi ni totte kazoku ga ichiban taisetsu desu'),
    SentenceExercise(id: 'jp_s_11', lang: CourseLang.japanese, level: LevelCode.n2, promptAr: 'أتحدث استنادًا إلى الحقائق.', answerTokens: ['事実', 'に', '基づいて', '話します'], extraTokens: ['から', 'だけ'], readingHint: 'Jijitsu ni motozuite hanashimasu'),
    SentenceExercise(id: 'jp_s_12', lang: CourseLang.japanese, level: LevelCode.n2, promptAr: 'رغم المطر الغزير أقيمت المباراة.', answerTokens: ['大雨', 'にもかかわらず', '試合', 'は', '行われた'], extraTokens: ['を', 'ために'], readingHint: 'Ooame ni mo kakawarazu shiai wa okonawareta'),

    SentenceExercise(id: 'jp_s_13', lang: CourseLang.japanese, level: LevelCode.n1, promptAr: 'لا مفر من تغيير الخطة.', answerTokens: ['計画', 'を', '変更', 'せざるを得ない'], extraTokens: ['に', 'べき'], readingHint: 'Keikaku o henkou sezaru o enai'),
    SentenceExercise(id: 'jp_s_14', lang: CourseLang.japanese, level: LevelCode.n1, promptAr: 'ينبغي تجنب التعبيرات الغامضة.', answerTokens: ['曖昧な', '表現', 'を', '避ける', 'べきだ'], extraTokens: ['が', 'だけ'], readingHint: 'Aimai na hyougen o sakeru beki da'),
    SentenceExercise(id: 'jp_s_15', lang: CourseLang.japanese, level: LevelCode.n1, promptAr: 'نتعلم الفروق الدقيقة بين الكلمات.', answerTokens: ['言葉', 'の', '微妙な', '違い', 'を', '学ぶ'], extraTokens: ['に', 'より'], readingHint: 'Kotoba no bimyou na chigai o manabu'),
  ];
}
