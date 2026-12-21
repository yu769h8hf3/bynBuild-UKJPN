import 'package:lingomaster/models/learning_models.dart';

class EnglishData {
  static const List<EnglishLetter> alphabet = [
    EnglishLetter(upper: 'A', lower: 'a', nameAr: 'إي', soundAr: 'أ / آ', exampleWord: 'Apple', exampleAr: 'تفاحة'),
    EnglishLetter(upper: 'B', lower: 'b', nameAr: 'بي', soundAr: 'ب', exampleWord: 'Book', exampleAr: 'كتاب'),
    EnglishLetter(upper: 'C', lower: 'c', nameAr: 'سي', soundAr: 'ك / س', exampleWord: 'Cat', exampleAr: 'قطة'),
    EnglishLetter(upper: 'D', lower: 'd', nameAr: 'دي', soundAr: 'د', exampleWord: 'Door', exampleAr: 'باب'),
    EnglishLetter(upper: 'E', lower: 'e', nameAr: 'إي', soundAr: 'إ / ي', exampleWord: 'Egg', exampleAr: 'بيضة'),
    EnglishLetter(upper: 'F', lower: 'f', nameAr: 'إف', soundAr: 'ف', exampleWord: 'Fish', exampleAr: 'سمكة'),
    EnglishLetter(upper: 'G', lower: 'g', nameAr: 'جي', soundAr: 'ج (مصرية) / ج', exampleWord: 'Go', exampleAr: 'يذهب'),
    EnglishLetter(upper: 'H', lower: 'h', nameAr: 'إتش', soundAr: 'هـ', exampleWord: 'House', exampleAr: 'منزل'),
    EnglishLetter(upper: 'I', lower: 'i', nameAr: 'آي', soundAr: 'إ / آي', exampleWord: 'Ice', exampleAr: 'ثلج'),
    EnglishLetter(upper: 'J', lower: 'j', nameAr: 'جاي', soundAr: 'ج (معطشة)', exampleWord: 'Juice', exampleAr: 'عصير'),
    EnglishLetter(upper: 'K', lower: 'k', nameAr: 'كاي', soundAr: 'ك', exampleWord: 'Key', exampleAr: 'مفتاح'),
    EnglishLetter(upper: 'L', lower: 'l', nameAr: 'إل', soundAr: 'ل', exampleWord: 'Light', exampleAr: 'ضوء'),
    EnglishLetter(upper: 'M', lower: 'm', nameAr: 'إم', soundAr: 'م', exampleWord: 'Moon', exampleAr: 'قمر'),
    EnglishLetter(upper: 'N', lower: 'n', nameAr: 'إن', soundAr: 'ن', exampleWord: 'Name', exampleAr: 'اسم'),
    EnglishLetter(upper: 'O', lower: 'o', nameAr: 'أو', soundAr: 'أو', exampleWord: 'Open', exampleAr: 'يفتح'),
    EnglishLetter(upper: 'P', lower: 'p', nameAr: 'بي (ثقيلة)', soundAr: 'پ', exampleWord: 'Pen', exampleAr: 'قلم'),
    EnglishLetter(upper: 'Q', lower: 'q', nameAr: 'كيو', soundAr: 'كْو', exampleWord: 'Queen', exampleAr: 'ملكة'),
    EnglishLetter(upper: 'R', lower: 'r', nameAr: 'آر', soundAr: 'ر', exampleWord: 'Road', exampleAr: 'طريق'),
    EnglishLetter(upper: 'S', lower: 's', nameAr: 'إس', soundAr: 'س', exampleWord: 'Sun', exampleAr: 'شمس'),
    EnglishLetter(upper: 'T', lower: 't', nameAr: 'تي', soundAr: 'ت', exampleWord: 'Time', exampleAr: 'وقت'),
    EnglishLetter(upper: 'U', lower: 'u', nameAr: 'يو', soundAr: 'أ / يو', exampleWord: 'Up', exampleAr: 'أعلى'),
    EnglishLetter(upper: 'V', lower: 'v', nameAr: 'ڤي', soundAr: 'ڤ', exampleWord: 'Voice', exampleAr: 'صوت'),
    EnglishLetter(upper: 'W', lower: 'w', nameAr: 'دبليو', soundAr: 'و', exampleWord: 'Water', exampleAr: 'ماء'),
    EnglishLetter(upper: 'X', lower: 'x', nameAr: 'إكس', soundAr: 'كس', exampleWord: 'Box', exampleAr: 'صندوق'),
    EnglishLetter(upper: 'Y', lower: 'y', nameAr: 'واي', soundAr: 'ي / آي', exampleWord: 'Yes', exampleAr: 'نعم'),
    EnglishLetter(upper: 'Z', lower: 'z', nameAr: 'زيد', soundAr: 'ز', exampleWord: 'Zero', exampleAr: 'صفر'),
  ];

  static const List<VocabItem> vocab = [
    // N5
    VocabItem(id: 'en_v_1', lang: CourseLang.english, level: LevelCode.n5, term: 'Hello', reading: '/həˈloʊ/', meaningAr: 'مرحبًا', category: 'تحيات', example: 'Hello, my name is Omar.', exampleReading: 'هيلو، ماي نيم إز عمر.', exampleAr: 'مرحبًا، اسمي عمر.'),
    VocabItem(id: 'en_v_2', lang: CourseLang.english, level: LevelCode.n5, term: 'Thank you', reading: '/ˈθæŋk juː/', meaningAr: 'شكرًا لك', category: 'تحيات', example: 'Thank you for your help.', exampleReading: 'ثانك يو فور يور هيلب.', exampleAr: 'شكرًا لك على مساعدتك.'),
    VocabItem(id: 'en_v_3', lang: CourseLang.english, level: LevelCode.n5, term: 'Water', reading: '/ˈwɔːtər/', meaningAr: 'ماء', category: 'طعام وشراب', example: 'Please give me some water.', exampleReading: 'بليز جيف مي سام ووتر.', exampleAr: 'من فضلك أعطني بعض الماء.'),
    VocabItem(id: 'en_v_4', lang: CourseLang.english, level: LevelCode.n5, term: 'Book', reading: '/bʊk/', meaningAr: 'كتاب', category: 'تعليم', example: 'I read a book every day.', exampleReading: 'آي ريد أ بوك إيفري داي.', exampleAr: 'أقرأ كتابًا كل يوم.'),
    VocabItem(id: 'en_v_5', lang: CourseLang.english, level: LevelCode.n5, term: 'Go', reading: '/ɡoʊ/', meaningAr: 'يذهب', category: 'أفعال', example: 'We go to school by bus.', exampleReading: 'وي جو تو سكول باي باس.', exampleAr: 'نذهب إلى المدرسة بالحافلة.'),
    VocabItem(id: 'en_v_6', lang: CourseLang.english, level: LevelCode.n5, term: 'Eat', reading: '/iːt/', meaningAr: 'يأكل', category: 'أفعال', example: 'They eat breakfast at seven.', exampleReading: 'ذَي إيت بريكفاست آت سيفن.', exampleAr: 'يأكلون الفطور الساعة السابعة.'),
    VocabItem(id: 'en_v_7', lang: CourseLang.english, level: LevelCode.n5, term: 'Family', reading: '/ˈfæməli/', meaningAr: 'عائلة', category: 'أسماء', example: 'My family is very kind.', exampleReading: 'ماي فاميلي إز فيري كايند.', exampleAr: 'عائلتي لطيفة جدًا.'),
    VocabItem(id: 'en_v_8', lang: CourseLang.english, level: LevelCode.n5, term: 'Time', reading: '/taɪm/', meaningAr: 'وقت', category: 'أسماء', example: 'What time is it now?', exampleReading: 'وات تايم إز إت ناو؟', exampleAr: 'كم الساعة الآن؟'),
    VocabItem(id: 'en_v_9', lang: CourseLang.english, level: LevelCode.n5, term: 'Good', reading: '/ɡʊd/', meaningAr: 'جيد', category: 'صفات', example: 'That is a good idea.', exampleReading: 'ذات إز أ جود آيديا.', exampleAr: 'هذه فكرة جيدة.'),
    VocabItem(id: 'en_v_10', lang: CourseLang.english, level: LevelCode.n5, term: 'Big', reading: '/bɪɡ/', meaningAr: 'كبير', category: 'صفات', example: 'Tokyo is a big city.', exampleReading: 'طوكيو إز أ بيج سيتي.', exampleAr: 'طوكيو مدينة كبيرة.'),
    VocabItem(id: 'en_v_11', lang: CourseLang.english, level: LevelCode.n5, term: 'Friend', reading: '/frend/', meaningAr: 'صديق', category: 'أسماء', example: 'He is my best friend.', exampleReading: 'هي إز ماي بيست فريند.', exampleAr: 'هو أعز أصدقائي.'),
    VocabItem(id: 'en_v_12', lang: CourseLang.english, level: LevelCode.n5, term: 'Learn', reading: '/lɜːrn/', meaningAr: 'يتعلّم', category: 'أفعال', example: 'I want to learn Japanese.', exampleReading: 'آي وونت تو ليرن جابانيز.', exampleAr: 'أريد أن أتعلم اليابانية.'),

    // N4
    VocabItem(id: 'en_v_13', lang: CourseLang.english, level: LevelCode.n4, term: 'Airport', reading: '/ˈerpɔːrt/', meaningAr: 'مطار', category: 'سفر', example: 'We arrived at the airport early.', exampleReading: 'وي أرايفد آت ذي إيربورت إيرلي.', exampleAr: 'وصلنا إلى المطار مبكرًا.'),
    VocabItem(id: 'en_v_14', lang: CourseLang.english, level: LevelCode.n4, term: 'Ticket', reading: '/ˈtɪkɪt/', meaningAr: 'تذكرة', category: 'سفر', example: 'I bought a train ticket.', exampleReading: 'آي بوت أ ترين تيكت.', exampleAr: 'اشتريت تذكرة قطار.'),
    VocabItem(id: 'en_v_15', lang: CourseLang.english, level: LevelCode.n4, term: 'Weather', reading: '/ˈweðər/', meaningAr: 'طقس', category: 'طبيعة', example: 'The weather is sunny today.', exampleReading: 'ذا ويذر إز صاني توداي.', exampleAr: 'الطقس مشمس اليوم.'),
    VocabItem(id: 'en_v_16', lang: CourseLang.english, level: LevelCode.n4, term: 'Decide', reading: '/dɪˈsaɪd/', meaningAr: 'يقرّر', category: 'أفعال', example: 'Did you decide where to go?', exampleReading: 'ديد يو ديسايد وير تو جو؟', exampleAr: 'هل قررت أين ستذهب؟'),
    VocabItem(id: 'en_v_17', lang: CourseLang.english, level: LevelCode.n4, term: 'Healthy', reading: '/ˈhelθi/', meaningAr: 'صحي', category: 'صفات', example: 'Eating vegetables keeps you healthy.', exampleReading: 'إيتنج فيجيتابلز كيبس يو هيلثي.', exampleAr: 'أكل الخضروات يبقيك صحيًا.'),
    VocabItem(id: 'en_v_18', lang: CourseLang.english, level: LevelCode.n4, term: 'Price', reading: '/praɪs/', meaningAr: 'سعر', category: 'تسوق', example: 'What is the price of this phone?', exampleReading: 'وات إز ذا برايس أوف ذيس فون؟', exampleAr: 'ما سعر هذا الهاتف؟'),
    VocabItem(id: 'en_v_19', lang: CourseLang.english, level: LevelCode.n4, term: 'Explain', reading: '/ɪkˈspleɪn/', meaningAr: 'يشرح', category: 'أفعال', example: 'Could you explain this rule again?', exampleReading: 'كود يو إكسبلين ذيس رول أجين؟', exampleAr: 'هل يمكنك شرح هذه القاعدة مرة أخرى؟'),
    VocabItem(id: 'en_v_20', lang: CourseLang.english, level: LevelCode.n4, term: 'Remember', reading: '/rɪˈmembər/', meaningAr: 'يتذكّر', category: 'أفعال', example: 'I remember our first meeting.', exampleReading: 'آي ريميمبر أور فيرست ميتنج.', exampleAr: 'أتذكر لقاءنا الأول.'),
    VocabItem(id: 'en_v_21', lang: CourseLang.english, level: LevelCode.n4, term: 'Important', reading: '/ɪmˈpɔːrtnt/', meaningAr: 'مهم', category: 'صفات', example: 'Daily practice is very important.', exampleReading: 'ديلي براكتيس إز فيري إمبورتانت.', exampleAr: 'الممارسة اليومية مهمة جدًا.'),
    VocabItem(id: 'en_v_22', lang: CourseLang.english, level: LevelCode.n4, term: 'Borrow', reading: '/ˈbɑːroʊ/', meaningAr: 'يستعير', category: 'أفعال', example: 'May I borrow your pen?', exampleReading: 'ماي آي بارو يور بين؟', exampleAr: 'هل يمكنني استعارة قلمك؟'),
    VocabItem(id: 'en_v_23', lang: CourseLang.english, level: LevelCode.n4, term: 'Kitchen', reading: '/ˈkɪtʃɪn/', meaningAr: 'مطبخ', category: 'منزل', example: 'She is cooking in the kitchen.', exampleReading: 'شي إز كوكنج إن ذا كيتشن.', exampleAr: 'هي تطبخ في المطبخ.'),
    VocabItem(id: 'en_v_24', lang: CourseLang.english, level: LevelCode.n4, term: 'Weekend', reading: '/ˈwiːkend/', meaningAr: 'عطلة نهاية الأسبوع', category: 'وقت', example: 'Have a great weekend!', exampleReading: 'هاف أ جريت ويك إند!', exampleAr: 'أتمنى لك عطلة نهاية أسبوع رائعة!'),

    // N3
    VocabItem(id: 'en_v_25', lang: CourseLang.english, level: LevelCode.n3, term: 'Experience', reading: '/ɪkˈspɪriəns/', meaningAr: 'خبرة / تجربة', category: 'عمل', example: 'She has five years of experience.', exampleReading: 'شي هاز فايف ييرز أوف إكسبيرينس.', exampleAr: 'لديها خمس سنوات من الخبرة.'),
    VocabItem(id: 'en_v_26', lang: CourseLang.english, level: LevelCode.n3, term: 'Improve', reading: '/ɪmˈpruːv/', meaningAr: 'يحسّن / يطوّر', category: 'أفعال', example: 'Reading helps improve vocabulary.', exampleReading: 'ريدنج هيلبس إمبروف فوكابولاري.', exampleAr: 'القراءة تساعد على تحسين المفردات.'),
    VocabItem(id: 'en_v_27', lang: CourseLang.english, level: LevelCode.n3, term: 'Environment', reading: '/ɪnˈvaɪrənmənt/', meaningAr: 'بيئة', category: 'مجتمع', example: 'We must protect the environment.', exampleReading: 'وي ماست بروتيكت ذي إنفايرونمنت.', exampleAr: 'يجب أن نحمي البيئة.'),
    VocabItem(id: 'en_v_28', lang: CourseLang.english, level: LevelCode.n3, term: 'Opportunity', reading: '/ˌɑːpərˈtuːnəti/', meaningAr: 'فرصة', category: 'عمل', example: 'This job is a great opportunity.', exampleReading: 'ذيس جوب إز أ جريت أوبورتيونيتي.', exampleAr: 'هذه الوظيفة فرصة رائعة.'),
    VocabItem(id: 'en_v_29', lang: CourseLang.english, level: LevelCode.n3, term: 'Achieve', reading: '/əˈtʃiːv/', meaningAr: 'يحقّق', category: 'أفعال', example: 'You can achieve your goals with effort.', exampleReading: 'يو كان أتشيف يور جولز ويذ إيفورت.', exampleAr: 'يمكنك تحقيق أهدافك بالمجهود.'),
    VocabItem(id: 'en_v_30', lang: CourseLang.english, level: LevelCode.n3, term: 'Confident', reading: '/ˈkɑːnfɪdənt/', meaningAr: 'واثق', category: 'صفات', example: 'He feels confident during interviews.', exampleReading: 'هي فيلز كونفيدنت ديورنج إنترفيوز.', exampleAr: 'يشعر بالثقة أثناء المقابلات.'),
    VocabItem(id: 'en_v_31', lang: CourseLang.english, level: LevelCode.n3, term: 'Solution', reading: '/səˈluːʃn/', meaningAr: 'حل', category: 'تفكير', example: 'We found a simple solution.', exampleReading: 'وي فاوند أ سيمبل سوليوشن.', exampleAr: 'وجدنا حلًا بسيطًا.'),
    VocabItem(id: 'en_v_32', lang: CourseLang.english, level: LevelCode.n3, term: 'Research', reading: '/rɪˈsɜːrtʃ/', meaningAr: 'بحث علمي', category: 'تعليم', example: 'I am doing research on history.', exampleReading: 'آي أم دوينج ريسيرتش أون هيستوري.', exampleAr: 'أجري بحثًا عن التاريخ.'),
    VocabItem(id: 'en_v_33', lang: CourseLang.english, level: LevelCode.n3, term: 'Avoid', reading: '/əˈvɔɪd/', meaningAr: 'يتجنّب', category: 'أفعال', example: 'Try to avoid common mistakes.', exampleReading: 'تراي تو أفويد كومون ميستيكس.', exampleAr: 'حاول تجنّب الأخطاء الشائعة.'),
    VocabItem(id: 'en_v_34', lang: CourseLang.english, level: LevelCode.n3, term: 'Schedule', reading: '/ˈskedʒuːl/', meaningAr: 'جدول زمني', category: 'تنظيم', example: 'Let me check my schedule.', exampleReading: 'ليت مي تشيك ماي سكيجول.', exampleAr: 'دعني أراجع جدولي الزمني.'),
    VocabItem(id: 'en_v_35', lang: CourseLang.english, level: LevelCode.n3, term: 'Culture', reading: '/ˈkʌltʃər/', meaningAr: 'ثقافة', category: 'مجتمع', example: 'Japanese culture values respect.', exampleReading: 'جابانيز كالتشر فاليوز ريسبكت.', exampleAr: 'الثقافة اليابانية تقدر الاحترام.'),
    VocabItem(id: 'en_v_36', lang: CourseLang.english, level: LevelCode.n3, term: 'Reliable', reading: '/rɪˈlaɪəbl/', meaningAr: 'موثوق به', category: 'صفات', example: 'She is a reliable teammate.', exampleReading: 'شي إز أ ريلايبل تيم ميت.', exampleAr: 'إنها زميلة موثوقة.'),

    // N2
    VocabItem(id: 'en_v_37', lang: CourseLang.english, level: LevelCode.n2, term: 'Negotiate', reading: '/nɪˈɡoʊʃieɪt/', meaningAr: 'يتفاوض', category: 'أعمال', example: 'They negotiated a fair contract.', exampleReading: 'ذي نيجوشيتد أ فير كونتراكت.', exampleAr: 'تفاوضوا على عقد عادل.'),
    VocabItem(id: 'en_v_38', lang: CourseLang.english, level: LevelCode.n2, term: 'Strategy', reading: '/ˈstrætədʒi/', meaningAr: 'استراتيجية', category: 'أعمال', example: 'Our marketing strategy worked well.', exampleReading: 'أور ماركتنج ستراتيجي ووركد ويل.', exampleAr: 'نجحت استراتيجيتنا التسويقية بشكل جيد.'),
    VocabItem(id: 'en_v_39', lang: CourseLang.english, level: LevelCode.n2, term: 'Significant', reading: '/sɪɡˈnɪfɪkənt/', meaningAr: 'ملحوظ / ذو أهمية كبيرة', category: 'صفات', example: 'There was a significant increase in sales.', exampleReading: 'ذير واز أ سيجنيفيكانت إنكريس إن سيلز.', exampleAr: 'كانت هناك زيادة ملحوظة في المبيعات.'),
    VocabItem(id: 'en_v_40', lang: CourseLang.english, level: LevelCode.n2, term: 'Consequence', reading: '/ˈkɑːnsɪkwens/', meaningAr: 'نتيجة / عاقبة', category: 'أسماء', example: 'Every choice has a consequence.', exampleReading: 'إيفري تشويس هاز أ كونسيكوينس.', exampleAr: 'كل قرار له عاقبة.'),
    VocabItem(id: 'en_v_41', lang: CourseLang.english, level: LevelCode.n2, term: 'Efficient', reading: '/ɪˈfɪʃnt/', meaningAr: 'كفء / فعّال', category: 'صفات', example: 'We need a more efficient workflow.', exampleReading: 'وي نيد أ مور إفيشنت وورك فلو.', exampleAr: 'نحتاج إلى سير عمل أكثر كفاءة.'),
    VocabItem(id: 'en_v_42', lang: CourseLang.english, level: LevelCode.n2, term: 'Analyze', reading: '/ˈænəlaɪz/', meaningAr: 'يحلّل', category: 'أفعال', example: 'Analysts analyze market trends.', exampleReading: 'أناليستس أنالايز ماركت تريندز.', exampleAr: 'يحلل المحللون اتجاهات السوق.'),
    VocabItem(id: 'en_v_43', lang: CourseLang.english, level: LevelCode.n2, term: 'Contribute', reading: '/kənˈtrɪbjuːt/', meaningAr: 'يساهم', category: 'أفعال', example: 'Everyone can contribute to success.', exampleReading: 'إيفري وان كان كونتريبيوت تو ساكسيس.', exampleAr: 'يمكن للجميع المساهمة في النجاح.'),
    VocabItem(id: 'en_v_44', lang: CourseLang.english, level: LevelCode.n2, term: 'Perspective', reading: '/pərˈspektɪv/', meaningAr: 'منظور / وجهة نظر', category: 'تفكير', example: 'Travel gives you a new perspective.', exampleReading: 'ترافل جيفز يو أ نيو بيرسبيكتيف.', exampleAr: 'السفر يمنحك منظورًا جديدًا.'),
    VocabItem(id: 'en_v_45', lang: CourseLang.english, level: LevelCode.n2, term: 'Adapt', reading: '/əˈdæpt/', meaningAr: 'يتكيّف', category: 'أفعال', example: 'Businesses must adapt to change.', exampleReading: 'بيزنسز ماست أدابت تو تشينج.', exampleAr: 'يجب على الشركات التكيف مع التغيير.'),
    VocabItem(id: 'en_v_46', lang: CourseLang.english, level: LevelCode.n2, term: 'Sustainable', reading: '/səˈsteɪnəbl/', meaningAr: 'مستدام', category: 'بيئة', example: 'Solar power is sustainable energy.', exampleReading: 'سولار باور إز ساستينابل إنرجي.', exampleAr: 'الطاقة الشمسية طاقة مستدامة.'),
    VocabItem(id: 'en_v_47', lang: CourseLang.english, level: LevelCode.n2, term: 'Prioritize', reading: '/praɪˈɔːrətaɪz/', meaningAr: 'يرتّب الأولويات', category: 'تنظيم', example: 'Learn to prioritize urgent tasks.', exampleReading: 'ليرن تو برايورايتايز إيرجنت تاسكس.', exampleAr: 'تعلّم ترتيب أولويات المهام العاجلة.'),
    VocabItem(id: 'en_v_48', lang: CourseLang.english, level: LevelCode.n2, term: 'Flexible', reading: '/ˈfleksəbl/', meaningAr: 'مرن', category: 'صفات', example: 'Flexible hours improve productivity.', exampleReading: 'فليكسبل أورز إمبروف برودكتيفيتي.', exampleAr: 'ساعات العمل المرنة تحسن الإنتاجية.'),

    // N1
    VocabItem(id: 'en_v_49', lang: CourseLang.english, level: LevelCode.n1, term: 'Articulate', reading: '/ɑːrˈtɪkjuleɪt/', meaningAr: 'يعبّر بطلاقة وفصاحة', category: 'أكاديمي', example: 'She articulated her vision clearly.', exampleReading: 'شي آرتيكيوليتد هير فيجن كليرلي.', exampleAr: 'عبّرت عن رؤيتها بوضوح وفصاحة.'),
    VocabItem(id: 'en_v_50', lang: CourseLang.english, level: LevelCode.n1, term: 'Ambiguous', reading: '/æmˈbɪɡjuəs/', meaningAr: 'غامض / يحتمل أكثر من معنى', category: 'صفات', example: 'The contract clause was ambiguous.', exampleReading: 'ذا كونتراكت كلوز واز أمبيجيوس.', exampleAr: 'كان بند العقد غامضًا.'),
    VocabItem(id: 'en_v_51', lang: CourseLang.english, level: LevelCode.n1, term: 'Pragmatic', reading: '/præɡˈmætɪk/', meaningAr: 'عملي / واقعي', category: 'تفكير', example: 'We need a pragmatic approach.', exampleReading: 'وي نيد أ براجماتيك أبروتش.', exampleAr: 'نحتاج إلى نهج عملي.'),
    VocabItem(id: 'en_v_52', lang: CourseLang.english, level: LevelCode.n1, term: 'Scrutinize', reading: '/ˈskruːtənaɪz/', meaningAr: 'يدقّق / يفحص بدقة', category: 'أكاديمي', example: 'Auditors scrutinized every report.', exampleReading: 'أوديتورز سكروتينايزد إيفري ريبورت.', exampleAr: 'فحص المدققون كل تقرير بدقة.'),
    VocabItem(id: 'en_v_53', lang: CourseLang.english, level: LevelCode.n1, term: 'Mitigate', reading: '/ˈmɪtɪɡeɪt/', meaningAr: 'يخفّف من حدة', category: 'أعمال', example: 'Backup plans mitigate financial risk.', exampleReading: 'باك أب بلانز ميتيجيت فاينانشال ريسك.', exampleAr: 'تخفف الخطط البديلة من المخاطر المالية.'),
    VocabItem(id: 'en_v_54', lang: CourseLang.english, level: LevelCode.n1, term: 'Resilient', reading: '/rɪˈzɪliənt/', meaningAr: 'قادر على التعافي / صلب أمام الصعاب', category: 'صفات', example: 'Resilient teams bounce back fast.', exampleReading: 'ريزيليانت تيمز باونس باك فاست.', exampleAr: 'تتعافى الفرق المرنة بسرعة.'),
    VocabItem(id: 'en_v_55', lang: CourseLang.english, level: LevelCode.n1, term: 'Ubiquitous', reading: '/juːˈbɪkwɪtəs/', meaningAr: 'منتشر في كل مكان', category: 'أكاديمي', example: 'Smartphones have become ubiquitous.', exampleReading: 'سمارتفونز هاف بيكام يوبيكويتاس.', exampleAr: 'أصبحت الهواتف الذكية منتشرة في كل مكان.'),
    VocabItem(id: 'en_v_56', lang: CourseLang.english, level: LevelCode.n1, term: 'Eloquent', reading: '/ˈeləkwənt/', meaningAr: 'بليغ / فصيح', category: 'أدبي', example: 'He delivered an eloquent speech.', exampleReading: 'هي ديليفرد أن إيلوكوينت سبيتش.', exampleAr: 'ألقى خطابًا بليغًا.'),
    VocabItem(id: 'en_v_57', lang: CourseLang.english, level: LevelCode.n1, term: 'Consensus', reading: '/kənˈsensəs/', meaningAr: 'إجماع', category: 'سياسة وأعمال', example: 'The board reached a consensus.', exampleReading: 'ذا بورد ريتشد أ كونسينساس.', exampleAr: 'توصل مجلس الإدارة إلى إجماع.'),
    VocabItem(id: 'en_v_58', lang: CourseLang.english, level: LevelCode.n1, term: 'Paradigm', reading: '/ˈpærədaɪm/', meaningAr: 'نموذج فكري / نمط', category: 'أكاديمي', example: 'AI created a new paradigm shift.', exampleReading: 'إيه آي كرييتد أ نيو بارادايم شيفت.', exampleAr: 'أحدث الذكاء الاصطناعي تحولًا جذريًا في النمط.'),
    VocabItem(id: 'en_v_59', lang: CourseLang.english, level: LevelCode.n1, term: 'Alleviate', reading: '/əˈliːvieɪt/', meaningAr: 'يخفف (ألمًا أو مشكلة)', category: 'أفعال', example: 'Policy changes helped alleviate poverty.', exampleReading: 'بوليسي تشينجز هيلبد أليفييت بوفيرتي.', exampleAr: 'ساعدت تغييرات السياسات في تخفيف الفقر.'),
    VocabItem(id: 'en_v_60', lang: CourseLang.english, level: LevelCode.n1, term: 'Nuance', reading: '/ˈnuːɑːns/', meaningAr: 'فارق دقيق في المعنى', category: 'لغة', example: 'Translation requires understanding nuance.', exampleReading: 'ترانسليشن ريكوايرز أندرستاندنج نيوانس.', exampleAr: 'تتطلب الترجمة فهم الفروق الدقيقة.'),
  ];

  static const List<GrammarRule> grammar = [
    // N5
    GrammarRule(
      id: 'en_g_1', lang: CourseLang.english, level: LevelCode.n5,
      title: 'أفعال الكينونة (am / is / are)',
      formula: 'I am | He/She/It is | You/We/They are',
      explanationAr: 'تُستخدم لتكوين الجملة الاسمية في الإنجليزية (التعريف بالاسم أو الصفة أو المكان).',
      examples: [
        ExampleSentence(text: 'I am a student.', reading: 'آي أم أ ستيودنت.', translationAr: 'أنا طالب.'),
        ExampleSentence(text: 'She is happy today.', reading: 'شي إز هابي توداي.', translationAr: 'هي سعيدة اليوم.'),
      ],
    ),
    GrammarRule(
      id: 'en_g_2', lang: CourseLang.english, level: LevelCode.n5,
      title: 'المضارع البسيط (Present Simple)',
      formula: 'Subject + Verb (s/es مع he/she/it)',
      explanationAr: 'يعبّر عن العادات اليومية والحقائق الثابتة. نضيف s للفعل مع المفرد الغائب.',
      examples: [
        ExampleSentence(text: 'I drink coffee every morning.', reading: 'آي درينك كوفي إيفري مورنينج.', translationAr: 'أشرب القهوة كل صباح.'),
        ExampleSentence(text: 'He works in Cairo.', reading: 'هي ووركس إن كايرو.', translationAr: 'هو يعمل في القاهرة.'),
      ],
    ),
    GrammarRule(
      id: 'en_g_3', lang: CourseLang.english, level: LevelCode.n5,
      title: 'أدوات النكرة والمعرفة (a / an / the)',
      formula: 'a + ساكن | an + متحرك | the + معرّف',
      explanationAr: 'تُوضع a قبل المفرد المبدوء بصوت ساكن، وan قبل صوت متحرك (a, e, i, o, u)، وthe للشيء المحدد.',
      examples: [
        ExampleSentence(text: 'I ate an apple.', reading: 'آي إيت أن آبل.', translationAr: 'أكلتُ تفاحة.'),
        ExampleSentence(text: 'The book is on the desk.', reading: 'ذا بوك إز أون ذا ديسك.', translationAr: 'الكتاب على المكتب.'),
      ],
    ),

    // N4
    GrammarRule(
      id: 'en_g_4', lang: CourseLang.english, level: LevelCode.n4,
      title: 'الماضي البسيط (Past Simple)',
      formula: 'Subject + Verb-ed / Irregular V2',
      explanationAr: 'يصف حدثًا انتهى في الماضي. في النفي نستخدم didn\'t + مصدر الفعل.',
      examples: [
        ExampleSentence(text: 'We visited Aswan last winter.', reading: 'وي فيزتد أسوان لاست وينتر.', translationAr: 'زرنا أسوان الشتاء الماضي.'),
        ExampleSentence(text: 'She didn\'t call me yesterday.', reading: 'شي ديدنت كول مي يسترداي.', translationAr: 'لم تتصل بي أمس.'),
      ],
    ),
    GrammarRule(
      id: 'en_g_5', lang: CourseLang.english, level: LevelCode.n4,
      title: 'المقارنة والتفضيل (Comparatives)',
      formula: 'adj + er than / more + adj than',
      explanationAr: 'للمقارنة بين شيئين نضيف er للصفات القصيرة وmore للصفات الطويلة.',
      examples: [
        ExampleSentence(text: 'My bag is heavier than yours.', reading: 'ماي باج إز هيفيار ذان يورز.', translationAr: 'حقيبتي أثقل من حقيبتك.'),
        ExampleSentence(text: 'This lesson is more useful.', reading: 'ذيس ليسون إز مور يوسفل.', translationAr: 'هذا الدرس أكثر فائدة.'),
      ],
    ),
    GrammarRule(
      id: 'en_g_6', lang: CourseLang.english, level: LevelCode.n4,
      title: 'المستقبل (will / be going to)',
      formula: 'will + V1 | am/is/are going to + V1',
      explanationAr: 'نستخدم will للقرارات السريعة والوعود، وgoing to للخطط المسبقة.',
      examples: [
        ExampleSentence(text: 'I will help you right now.', reading: 'آي ويل هيلب يو رايت ناو.', translationAr: 'سأساعدك حالًا.'),
        ExampleSentence(text: 'They are going to travel next month.', reading: 'ذَي آر جوينج تو ترافل نكست مانث.', translationAr: 'سيسافرون الشهر القادم.'),
      ],
    ),

    // N3
    GrammarRule(
      id: 'en_g_7', lang: CourseLang.english, level: LevelCode.n3,
      title: 'المضارع التام (Present Perfect)',
      formula: 'have / has + Past Participle (V3)',
      explanationAr: 'يربط الماضي بالحاضر، ويُستخدم للخبرات أو أحداث ما زال أثرها مستمرًا.',
      examples: [
        ExampleSentence(text: 'I have studied Japanese for two years.', reading: 'آي هاف ستاديد جابانيز فور تو ييرز.', translationAr: 'درستُ اليابانية لمدة عامين (وما زلت).'),
        ExampleSentence(text: 'She has just finished the project.', reading: 'شي هاز جاست فينشد ذا بروجيكت.', translationAr: 'لقد أنهت المشروع للتو.'),
      ],
    ),
    GrammarRule(
      id: 'en_g_8', lang: CourseLang.english, level: LevelCode.n3,
      title: 'الجملة الشرطية الأولى (First Conditional)',
      formula: 'If + Present Simple, will + V1',
      explanationAr: 'تعبر عن احتمال حقيقي في المستقبل إذا تحقق الشرط في الحاضر.',
      examples: [
        ExampleSentence(text: 'If you study daily, you will succeed.', reading: 'إف يو ستادي ديلي، يو ويل ساكسيد.', translationAr: 'إذا ذاكرت يوميًا فستنجح.'),
        ExampleSentence(text: 'If it rains, we will stay home.', reading: 'إف إت رينز، وي ويل ستاي هوم.', translationAr: 'إذا أمطرت فسنبقى في المنزل.'),
      ],
    ),
    GrammarRule(
      id: 'en_g_9', lang: CourseLang.english, level: LevelCode.n3,
      title: 'الأفعال الناقصة (Modal Verbs)',
      formula: 'can / should / must / might + V1',
      explanationAr: 'تُعبّر عن القدرة والنصيحة والإلزام والاحتمال، ويتبعها دائمًا مصدر الفعل.',
      examples: [
        ExampleSentence(text: 'You should sleep eight hours.', reading: 'يو شود سليب إيت أورز.', translationAr: 'يجب أن تنام ثماني ساعات.'),
        ExampleSentence(text: 'He might arrive late.', reading: 'هي مايت أرايف ليت.', translationAr: 'قد يصل متأخرًا.'),
      ],
    ),

    // N2
    GrammarRule(
      id: 'en_g_10', lang: CourseLang.english, level: LevelCode.n2,
      title: 'المبني للمجهول (Passive Voice)',
      formula: 'be (في الزمن المطلوب) + V3',
      explanationAr: 'نركز على الفعل أو المفعول به بدلًا من الفاعل، وهو شائع جدًا في الأخبار والأبحاث.',
      examples: [
        ExampleSentence(text: 'This app was built in Flutter.', reading: 'ذيس آب واز بيلت إن فلاتر.', translationAr: 'تم بناء هذا التطبيق بفلاتر.'),
        ExampleSentence(text: 'English is spoken worldwide.', reading: 'إنجليش إز سبوكن وورلدوايد.', translationAr: 'يُتحدث بالإنجليزية حول العالم.'),
      ],
    ),
    GrammarRule(
      id: 'en_g_11', lang: CourseLang.english, level: LevelCode.n2,
      title: 'الكلام المنقول (Reported Speech)',
      formula: 'said / told + that + تراجع الزمن للخلف',
      explanationAr: 'عند نقل كلام شخص آخر غالبًا ما يعود الفعل خطوة زمنية للماضي.',
      examples: [
        ExampleSentence(text: 'He said that he was busy.', reading: 'هي سيد ذات هي واز بيزي.', translationAr: 'قال إنه كان مشغولًا.'),
        ExampleSentence(text: 'She told me she had finished.', reading: 'شي تولد مي شي هاد فينشد.', translationAr: 'أخبرتني أنها قد انتهت.'),
      ],
    ),
    GrammarRule(
      id: 'en_g_12', lang: CourseLang.english, level: LevelCode.n2,
      title: 'ضمائر الوصل (Relative Clauses)',
      formula: 'who (عاقل) | which (غير عاقل) | where (مكان)',
      explanationAr: 'تربط بين جملتين لإضافة معلومات إضافية دون تكرار الاسم.',
      examples: [
        ExampleSentence(text: 'The teacher who helped me is kind.', reading: 'ذا تيتشر هو هيلبد مي إز كايند.', translationAr: 'المعلم الذي ساعدني لطيف.'),
        ExampleSentence(text: 'This is the city where I grew up.', reading: 'ذيس إز ذا سيتي وير آي جرو أب.', translationAr: 'هذه هي المدينة التي نشأتُ فيها.'),
      ],
    ),

    // N1
    GrammarRule(
      id: 'en_g_13', lang: CourseLang.english, level: LevelCode.n1,
      title: 'الشرط الثالث (Third Conditional)',
      formula: 'If + had + V3, would have + V3',
      explanationAr: 'يُستخدم لتخيل نتيجة مختلفة لحدث وقع بالفعل في الماضي (الندم أو التحليل).',
      examples: [
        ExampleSentence(text: 'If I had left earlier, I would have caught the train.', reading: 'إف آي هاد ليفت إيرليار، آي وود هاف كوت ذا ترين.', translationAr: 'لو كنت قد غادرت أبكر للحقتُ بالقطار.'),
        ExampleSentence(text: 'Had she known, she would have warned us.', reading: 'هاد شي نون، شي وود هاف وورند أس.', translationAr: 'لو كانت تعلم لكانت حذرتنا.'),
      ],
    ),
    GrammarRule(
      id: 'en_g_14', lang: CourseLang.english, level: LevelCode.n1,
      title: 'القلب للتأكيد (Inversion)',
      formula: 'Never / Not only / Rarely + Auxiliary + Subject',
      explanationAr: 'أسلوب بلاغي رسمي يضع كلمة النفي أو التكرار في بداية الجملة ثم يقلب الفاعل والفعل المساعد.',
      examples: [
        ExampleSentence(text: 'Never have I seen such dedication.', reading: 'نيفر هاف آي سين ساتش ديديكيشن.', translationAr: 'لم أرَ في حياتي مثل هذا التفاني.'),
        ExampleSentence(text: 'Not only did he pass, but he topped the class.', reading: 'نوت أونلي ديد هي باس، بات هي توبد ذا كلاس.', translationAr: 'لم ينجح فحسب، بل تصدّر الصف.'),
      ],
    ),
    GrammarRule(
      id: 'en_g_15', lang: CourseLang.english, level: LevelCode.n1,
      title: 'صيغة التمني الرسمية (Subjunctive Mood)',
      formula: 'recommend / insist / vital + that + Subject + V1',
      explanationAr: 'في التوصيات والطلبات الرسمية نستخدم الفعل في صورته المجردة حتى مع المفرد الغائب.',
      examples: [
        ExampleSentence(text: 'It is essential that he be present.', reading: 'إت إز إيسينشال ذات هي بي بريزنت.', translationAr: 'من الضروري أن يكون حاضرًا.'),
        ExampleSentence(text: 'They insisted that she submit the report.', reading: 'ذَي إنسستد ذات شي سابميت ذا ريبورت.', translationAr: 'أصرّوا على أن تقدّم التقرير.'),
      ],
    ),
  ];

  static const List<ReadingPassage> readings = [
    ReadingPassage(
      id: 'en_r_n5', lang: CourseLang.english, level: LevelCode.n5,
      title: 'My Daily Routine',
      content: 'My name is Sami. I wake up at seven o\'clock. I eat breakfast and drink tea. Then I go to work by bus. In the evening, I read a book and learn English.',
      reading: 'ماي نيم إز سامي. آي ويك أب آت سيفن أوكلوك...',
      translationAr: 'اسمي سامي. أستيقظ الساعة السابعة. أتناول الفطور وأشرب الشاي. ثم أذهب للعمل بالحافلة. في المساء أقرأ كتابًا وأتعلم الإنجليزية.',
      questionAr: 'كيف يذهب سامي إلى العمل؟',
      options: ['بالسيارة', 'بالحافلة', 'سيرًا على الأقدام', 'بالدراجة'],
      correctIndex: 1,
    ),
    ReadingPassage(
      id: 'en_r_n4', lang: CourseLang.english, level: LevelCode.n4,
      title: 'A Trip to Tokyo',
      content: 'Last summer, Nadia traveled to Tokyo. She visited quiet shrines, rode fast trains, and tried ramen for the first time. Before the trip, she practiced basic phrases every weekend.',
      reading: 'لاست سمر، نادية ترافلد تو طوكيو...',
      translationAr: 'في الصيف الماضي سافرت نادية إلى طوكيو. زارت الأضرحة الهادئة وركبت القطارات السريعة وجربت الرامن لأول مرة. وقبل الرحلة تدربت على عبارات أساسية كل عطلة نهاية أسبوع.',
      questionAr: 'ماذا فعلت نادية قبل السفر؟',
      options: ['تعلمت الطبخ', 'تدربت على عبارات أساسية', 'اشترت سيارة', 'انتقلت لمدينة أخرى'],
      correctIndex: 1,
    ),
    ReadingPassage(
      id: 'en_r_n3', lang: CourseLang.english, level: LevelCode.n3,
      title: 'Building Better Habits',
      content: 'Fluency rarely comes from studying for five hours once a week. Instead, short daily sessions create stronger memory pathways. If you review twenty words and write three sentences each day, progress becomes visible within a month.',
      reading: 'فلوينسي ريرلي كامز فروم ستادينج...',
      translationAr: 'نادرًا ما تأتي الطلاقة من الدراسة خمس ساعات مرة في الأسبوع. بل الجلسات اليومية القصيرة تبني مسارات ذاكرة أقوى. إذا راجعت عشرين كلمة وكتبت ثلاث جمل يوميًا فسيظهر التقدم خلال شهر.',
      questionAr: 'ما الطريقة الأكثر فعالية حسب النص؟',
      options: ['الدراسة 5 ساعات أسبوعيًا', 'الحفظ دون كتابة', 'جلسات يومية قصيرة ومنتظمة', 'التوقف لمدة شهر'],
      correctIndex: 2,
    ),
    ReadingPassage(
      id: 'en_r_n2', lang: CourseLang.english, level: LevelCode.n2,
      title: 'Remote Work Perspectives',
      content: 'Although remote work offers flexible schedules and saves commuting time, managers still need clear communication strategies. Teams that document decisions carefully tend to remain efficient and avoid misunderstandings.',
      reading: 'أولذو ريموت وورك أوفرز فليكسبل سكيجولز...',
      translationAr: 'رغم أن العمل عن بُعد يوفر جداول مرنة ويوفر وقت التنقل، لا يزال المديرون بحاجة إلى استراتيجيات تواصل واضحة. وتميل الفرق التي توثق قراراتها بعناية إلى البقاء فعالة وتجنب سوء الفهم.',
      questionAr: 'لماذا تبقى بعض الفرق عن بُعد فعّالة؟',
      options: ['لأنها تعمل ليلًا', 'لأنها توثّق قراراتها بعناية', 'لأنها لا تستخدم الإنترنت', 'لأنها تلغي الاجتماعات تمامًا'],
      correctIndex: 1,
    ),
    ReadingPassage(
      id: 'en_r_n1', lang: CourseLang.english, level: LevelCode.n1,
      title: 'The Art of Translation',
      content: 'Literal translation often fails to preserve tone and cultural nuance. Skilled translators scrutinize context, identify pragmatic intent, and articulate the message naturally in the target language without distorting the original meaning.',
      reading: 'ليترال ترانسليشن أوفن فيلز تو بريسيرف تون...',
      translationAr: 'غالبًا ما تفشل الترجمة الحرفية في الحفاظ على النبرة والفروق الثقافية الدقيقة. يدقق المترجمون المهرة في السياق ويحددون القصد العملي ويصوغون الرسالة بطلاقة في اللغة الهدف دون تحريف المعنى الأصلي.',
      questionAr: 'ما العيب الرئيسي للترجمة الحرفية؟',
      options: ['أنها أبطأ دائمًا', 'أنها قد تفقد النبرة والفروق الدقيقة', 'أنها لا تحتاج إلى لغة أصلية', 'أنها قصيرة جدًا'],
      correctIndex: 1,
    ),
  ];

  static const List<SentenceExercise> sentences = [
    SentenceExercise(id: 'en_s_1', lang: CourseLang.english, level: LevelCode.n5, promptAr: 'أنا أتعلم اللغة الإنجليزية كل يوم.', answerTokens: ['I', 'learn', 'English', 'every', 'day'], extraTokens: ['she', 'book'], readingHint: 'آي ليرن إنجليش إيفري داي'),
    SentenceExercise(id: 'en_s_2', lang: CourseLang.english, level: LevelCode.n5, promptAr: 'هي صديقتي الجيدة.', answerTokens: ['She', 'is', 'my', 'good', 'friend'], extraTokens: ['are', 'big'], readingHint: 'شي إز ماي جود فريند'),
    SentenceExercise(id: 'en_s_3', lang: CourseLang.english, level: LevelCode.n5, promptAr: 'أعطني بعض الماء من فضلك.', answerTokens: ['Please', 'give', 'me', 'some', 'water'], extraTokens: ['go', 'cat'], readingHint: 'بليز جيف مي سام ووتر'),

    SentenceExercise(id: 'en_s_4', lang: CourseLang.english, level: LevelCode.n4, promptAr: 'وصلنا إلى المطار مبكرًا.', answerTokens: ['We', 'arrived', 'at', 'the', 'airport', 'early'], extraTokens: ['late', 'buy'], readingHint: 'وي أرايفد آت ذي إيربورت إيرلي'),
    SentenceExercise(id: 'en_s_5', lang: CourseLang.english, level: LevelCode.n4, promptAr: 'سأساعدك في شرح هذه القاعدة.', answerTokens: ['I', 'will', 'help', 'you', 'explain', 'this', 'rule'], extraTokens: ['was', 'did'], readingHint: 'آي ويل هيلب يو إكسبلين ذيس رول'),
    SentenceExercise(id: 'en_s_6', lang: CourseLang.english, level: LevelCode.n4, promptAr: 'الطقس مشمس اليوم.', answerTokens: ['The', 'weather', 'is', 'sunny', 'today'], extraTokens: ['yesterday', 'rain'], readingHint: 'ذا ويذر إز صاني توداي'),

    SentenceExercise(id: 'en_s_7', lang: CourseLang.english, level: LevelCode.n3, promptAr: 'إذا ذاكرت يوميًا فستنجح.', answerTokens: ['If', 'you', 'study', 'daily', 'you', 'will', 'succeed'], extraTokens: ['did', 'never'], readingHint: 'إف يو ستادي ديلي، يو ويل ساكسيد'),
    SentenceExercise(id: 'en_s_8', lang: CourseLang.english, level: LevelCode.n3, promptAr: 'يجب أن نحمي البيئة.', answerTokens: ['We', 'must', 'protect', 'the', 'environment'], extraTokens: ['avoid', 'maybe'], readingHint: 'وي ماست بروتيكت ذي إنفايرونمنت'),
    SentenceExercise(id: 'en_s_9', lang: CourseLang.english, level: LevelCode.n3, promptAr: 'القراءة تساعد في تحسين المفردات.', answerTokens: ['Reading', 'helps', 'improve', 'your', 'vocabulary'], extraTokens: ['slow', 'was'], readingHint: 'ريدنج هيلبس إمبروف يور فوكابولاري'),

    SentenceExercise(id: 'en_s_10', lang: CourseLang.english, level: LevelCode.n2, promptAr: 'هذا التطبيق تم بناؤه بلغة فلاتر.', answerTokens: ['This', 'app', 'was', 'built', 'in', 'Flutter'], extraTokens: ['are', 'build'], readingHint: 'ذيس آب واز بيلت إن فلاتر'),
    SentenceExercise(id: 'en_s_11', lang: CourseLang.english, level: LevelCode.n2, promptAr: 'نحتاج إلى سير عمل أكثر كفاءة.', answerTokens: ['We', 'need', 'a', 'more', 'efficient', 'workflow'], extraTokens: ['most', 'delay'], readingHint: 'وي نيد أ مور إفيشنت وورك فلو'),
    SentenceExercise(id: 'en_s_12', lang: CourseLang.english, level: LevelCode.n2, promptAr: 'السفر يمنحك منظورًا جديدًا.', answerTokens: ['Travel', 'gives', 'you', 'a', 'new', 'perspective'], extraTokens: ['took', 'old'], readingHint: 'ترافل جيفز يو أ نيو بيرسبيكتيف'),

    SentenceExercise(id: 'en_s_13', lang: CourseLang.english, level: LevelCode.n1, promptAr: 'لم أرَ في حياتي مثل هذا التفاني.', answerTokens: ['Never', 'have', 'I', 'seen', 'such', 'dedication'], extraTokens: ['saw', 'always'], readingHint: 'نيفر هاف آي سين ساتش ديديكيشن'),
    SentenceExercise(id: 'en_s_14', lang: CourseLang.english, level: LevelCode.n1, promptAr: 'توصل مجلس الإدارة إلى إجماع.', answerTokens: ['The', 'board', 'reached', 'a', 'clear', 'consensus'], extraTokens: ['broke', 'ambiguity'], readingHint: 'ذا بورد ريتشد أ كلير كونسينساس'),
    SentenceExercise(id: 'en_s_15', lang: CourseLang.english, level: LevelCode.n1, promptAr: 'الترجمة تتطلب فهم الفروق الدقيقة.', answerTokens: ['Translation', 'requires', 'understanding', 'cultural', 'nuance'], extraTokens: ['forgets', 'literal'], readingHint: 'ترانسليشن ريكوايرز أندرستاندنج كالتشرال نيوانس'),
  ];
}
