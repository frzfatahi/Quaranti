class PestPrediction {
  final int classIndex;
  final String className;
  final double probability;

  PestPrediction({
    required this.classIndex,
    required this.className,
    required this.probability,
  });
}

class PestInfo {
  final String name;
  final String host;
  final String distribution;
  final String damage;

  PestInfo({
    required this.name,
    required this.host,
    required this.distribution,
    required this.damage,
  });
}

final List<PestInfo> pestInfoList = [
  PestInfo(name: 'Adoxophyes orana', host: 'میوه‌ها و درختان میوه', distribution: 'اروپا، خاورمیانه', damage: 'خوردگی برگ و میوه'),
  PestInfo(name: 'Amrasca biguttula', host: 'برنج، سبزیجات', distribution: 'آسیا', damage: 'خوردگی برگ و ریزش چسبنده'),
  PestInfo(name: 'Anastrepha ludens', host: 'مرکبات، میوه‌ها', distribution: 'آمریکای مرکزی و شمالی', damage: 'خوردگی میوه و فساد داخلی'),
  PestInfo(name: 'Anastrepha suspensa', host: 'میوه‌های پهن‌برگ', distribution: 'شمال آمریکا، کارائیب', damage: 'خوردگی میوه و کاهش کیفیت'),
  PestInfo(name: 'Anoplophora chinensis', host: 'درختان میوه و جنگلی', distribution: 'آسیا و اروپا', damage: 'خوردگی شاخه و تنه'),
  PestInfo(name: 'Anoplophora glabripennis', host: 'درختان پهن‌برگ', distribution: 'آمریکا، اروپا، آسیا', damage: 'خوردگی چوب و خشکیدگی'),
  PestInfo(name: 'Bactrocera cucurbitae', host: 'کدو، خیار، میوه‌ها', distribution: 'آسیا، اقیانوسیه', damage: 'خوردگی میوه و آلودگی محصول'),
  PestInfo(name: 'Bactrocera dorsalis', host: 'میوه‌های گرمسیری', distribution: 'آسیا و آفریقا', damage: 'خوردگی میوه و کاهش قیمت'),
  PestInfo(name: 'Bactrocera papayae', host: 'پاپایا و میوه‌های دیگر', distribution: 'آسیا و اقیانوسیه', damage: 'خوردگی میوه و فساد'),
  PestInfo(name: 'Bactrocera tryoni', host: 'میوه‌های گرمسیری و سبزیجات', distribution: 'استرالیا', damage: 'خوردگی میوه و خسارت اقتصادی'),
  PestInfo(name: 'Blitopertha orientalis', host: 'نمایش گیاهان زینتی', distribution: 'آسیا و اروپا', damage: 'خوردگی برگ و گل'),
  PestInfo(name: 'Cacoecimorpha pronubana', host: 'درختان میوه، انگور، گل‌ها', distribution: 'اروپا، آسیا، آمریکای شمالی', damage: 'خوردگی برگ و نومهی ریشه'),
  PestInfo(name: 'Ceratitis cosyra', host: 'میوه‌های گرمسیری', distribution: 'آفریقا', damage: 'خوردگی میوه و فساد داخلی'),
  PestInfo(name: 'Cicadulina mbila', host: 'ذرت، بلغور', distribution: 'آفریقا', damage: 'انتقال ویروس و برگ‌سوختگی'),
  PestInfo(name: 'Conotrachelus nenuphar', host: 'هسته‌دارها، سیب', distribution: 'آمریکای شمالی', damage: 'خوردگی میوه و تشکیل تونل'),
  PestInfo(name: 'Cosmopolites sordidus', host: 'نیشکر، موز', distribution: 'آسیا، آفریقا، آمریکای لاتین', damage: 'خوردگی ریشه و ضعف گیاه'),
  PestInfo(name: 'Cryptoblabes gnidiella', host: 'میوه‌ها و درختان میوه', distribution: 'مدیترانه و آمریکای جنوبی', damage: 'خوردگی میوه و کپک‌زدگی'),
  PestInfo(name: 'Dendroctonus micans', host: 'کاج', distribution: 'اروپا و آسیا', damage: 'خوردگی چوب و خشکیدگی'),
  PestInfo(name: 'Diatraea saccharalis', host: 'نیشکر، ذرت', distribution: 'آمریکای شمالی و جنوبی', damage: 'خوردگی ساقه و ضعف رشد'),
  PestInfo(name: 'Earias fabia', host: 'بادنجان، تنباکو', distribution: 'آسیا و افریقا', damage: 'خوردگی میوه و سوراخ‌کردگی برگ'),
  PestInfo(name: 'Epiphyas postvittana', host: 'درختان میوه و گیاهان زینتی', distribution: 'نیوزیلند، اروپا، آمریکا', damage: 'خوردگی برگ و میوه'),
  PestInfo(name: 'Epitrix tuberis', host: 'سیب‌زمینی', distribution: 'آمریکای شمالی و اروپا', damage: 'خوردگی برگ و ریشه'),
  PestInfo(name: 'Eudocima fullonia', host: 'انگور، مرکبات، موز', distribution: 'آسیا، اقیانوسیه، آفریقا', damage: 'خوردگی میوه و لکه‌رویی'),
  PestInfo(name: 'Gilpinia hercyniae', host: 'کاج', distribution: 'اروپا و آمریکای شمالی', damage: 'خوردگی سوزن و شاخه‌ها'),
  PestInfo(name: 'Gonipterus scutellatus', host: 'اکالپتوس', distribution: 'استرالیا، اروپا، آفریقا', damage: 'خوردگی برگ و کاهش رشد'),
  PestInfo(name: 'Helicoverpa zea', host: 'ذرت، گوجه‌فرنگی، پنبه', distribution: 'آمریکای شمالی و مرکزی', damage: 'خوردگی میوه و برگ'),
  PestInfo(name: 'Liriomyza huidobrensis', host: 'سبزیجات، گل‌ها', distribution: 'آمریکا، اروپا، آسیا', damage: 'خوردگی برگ و ایجاد لکه‌ها'),
  PestInfo(name: 'Lymantria monacha', host: 'درختان پهن‌برگ', distribution: 'اروپا، آسیا', damage: 'خوردگی سوزن و برگ'),
  PestInfo(name: 'Monochamus alternatus', host: 'کاج، صنوبر', distribution: 'آسیا شرقی', damage: 'خوردگی چوب و انتقال نماتد'),
  PestInfo(name: 'Monochamus urussovi', host: 'کاج و درختان مخروطی', distribution: 'روسیه و آسیای شمالی', damage: 'خوردگی چوب'),
  PestInfo(name: 'Perkinsiella saccharicida', host: 'نیشکر', distribution: 'آفریقا و آسیا', damage: 'انتقال ویروس و کاهش رشد'),
  PestInfo(name: 'Pissodes castaneus', host: 'کاج', distribution: 'اروپا و آسیا', damage: 'خوردگی چوب و خشکیدگی'),
  PestInfo(name: 'Popillia japonica', host: 'علف‌ها، درختان میوه', distribution: 'ژاپن، اروپا، آمریکا', damage: 'خوردگی برگ و ریشه'),
  PestInfo(name: 'Prays oleae', host: 'زیتون', distribution: 'مدیترانه', damage: 'خوردگی گل و میوه زیتون'),
  PestInfo(name: 'Pristiphora abietina', host: 'کاج', distribution: 'اروپا و آسیا', damage: 'خوردگی سوزن و شاخه‌ها'),
  PestInfo(name: 'Spodoptera eridania', host: 'سبزیجات، تنباکو', distribution: 'آمریکای جنوبی و مرکزی', damage: 'خوردگی برگ و ساقه'),
  PestInfo(name: 'Spodoptera frugiperda', host: 'ذرت، برنج، پنبه', distribution: 'آمریکا، آفریقا، آسیا', damage: 'خوردگی برگ و کاهش تولید'),
  PestInfo(name: 'Sternochetus mangiferae', host: 'انبه', distribution: 'آسیا، آفریقا، آمریکای لاتین', damage: 'خوردگی هسته و میوه'),
  PestInfo(name: 'Thaumatopoea pityocampa', host: 'کاج و صنوبر', distribution: 'مدیترانه، اروپا', damage: 'خوردگی سوزن‌ها و آنت‌گذاری'),
  PestInfo(name: 'Viteus vitifoliae', host: 'انگور', distribution: 'اروپا، آمریکا', damage: 'خوردگی ریشه و ضعف گیاه'),
];
