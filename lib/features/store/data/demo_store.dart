/// Demo baby-store catalog.
///
/// There is no store API in the current backend, so the store is a design
/// preview. Products, prices and orders are sample data and are clearly
/// labelled as such in the UI. Product imagery comes from the bundled
/// reference photos supplied with the DANNA handoff package.
class StoreText {
  const StoreText({required this.en, required this.ar});

  final String en;
  final String ar;

  String resolve(bool isArabic) => isArabic ? ar : en;
}

enum StoreCategory {
  clothing,
  feeding,
  care,
  hygiene,
  sleeping,
  toys,
  essentials,
}

class DemoProduct {
  const DemoProduct({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.price,
    required this.assetPath,
    required this.highlights,
  });

  final int id;
  final StoreText name;
  final StoreText description;
  final StoreCategory category;
  final int price;
  final String assetPath;
  final List<StoreText> highlights;
}

const StoreText storeBannerTitle = StoreText(
  en: 'Newborn essentials\nCurated for the first weeks',
  ar: 'أساسيات المولود\nمختارة للأسابيع الأولى',
);

const List<DemoProduct> demoProducts = <DemoProduct>[
  DemoProduct(
    id: 1,
    name: StoreText(en: 'Feeding bottle', ar: 'زجاجة رضاعة'),
    description: StoreText(
      en:
          'A 250 ml bottle with a slow-flow nipple for the first feeds. '
          'Designed to be easy to clean and gentle for newborns.',
      ar:
          'زجاجة سعة ٢٥٠ مل بحلمة بطيئة التدفق للرضعات الأولى. مصممة '
          'لسهولة التنظيف ولطيفة على المولود.',
    ),
    category: StoreCategory.feeding,
    price: 150,
    assetPath: 'assets/images/reference_store_product_1.jpg',
    highlights: <StoreText>[
      StoreText(en: 'BPA-free, 250 ml', ar: 'خالية من BPA، ٢٥٠ مل'),
      StoreText(en: 'Anti-colic nipple', ar: 'حلمة مضادة للمغص'),
      StoreText(en: 'Dishwasher safe', ar: 'آمنة في غسالة الأطباق'),
    ],
  ),
  DemoProduct(
    id: 2,
    name: StoreText(en: 'Body oil', ar: 'زيت الجسم'),
    description: StoreText(
      en:
          'A light, fragrance-free oil for newborn massage and dry skin. '
          'Absorbs quickly and is suitable for daily use.',
      ar:
          'زيت خفيف بلا عطر لتدليك المولود والبشرة الجافة. يمتص سريعاً '
          'ومناسب للاستخدام اليومي.',
    ),
    category: StoreCategory.care,
    price: 90,
    assetPath: 'assets/images/reference_store_product_2.jpg',
    highlights: <StoreText>[
      StoreText(en: 'Fragrance-free', ar: 'بلا عطر'),
      StoreText(en: '200 ml bottle', ar: 'عبوة ٢٠٠ مل'),
      StoreText(en: 'Newborn friendly', ar: 'مناسب لحديثي الولادة'),
    ],
  ),
  DemoProduct(
    id: 3,
    name: StoreText(en: 'Newborn socks', ar: 'شرابات مواليد'),
    description: StoreText(
      en:
          'Soft cotton socks that stay on small feet. Pack of three pairs '
          'in neutral colours.',
      ar:
          'شرابات قطنية ناعمة تبقى ثابتة على القدم الصغيرة. عبوة من '
          'ثلاثة أزواج بألوان هادئة.',
    ),
    category: StoreCategory.clothing,
    price: 60,
    assetPath: 'assets/images/reference_store_product_3.jpg',
    highlights: <StoreText>[
      StoreText(en: 'Pack of 3 pairs', ar: 'عبوة من ٣ أزواج'),
      StoreText(en: '0–3 months', ar: '٠–٣ أشهر'),
      StoreText(en: 'Soft cotton', ar: 'قطن ناعم'),
    ],
  ),
  DemoProduct(
    id: 4,
    name: StoreText(en: 'Silicone pacifier', ar: 'لهاية سيليكون'),
    description: StoreText(
      en:
          'An orthodontic silicone pacifier with a breathable shield. '
          'A calm-down option for the first months.',
      ar:
          'لهاية سيليكون لتقويم الأسنان بدرع يسمح بمرور الهواء. خيار '
          'لتهدئة المولود في الأشهر الأولى.',
    ),
    category: StoreCategory.essentials,
    price: 80,
    assetPath: 'assets/images/reference_store_product_4.jpg',
    highlights: <StoreText>[
      StoreText(en: '0–6 months', ar: '٠–٦ أشهر'),
      StoreText(en: 'BPA-free silicone', ar: 'سيليكون خالٍ من BPA'),
      StoreText(en: 'Breathable shield', ar: 'درع يسمح بمرور الهواء'),
    ],
  ),
  DemoProduct(
    id: 5,
    name: StoreText(en: 'Soft hairbrush', ar: 'فرشاة ناعمة'),
    description: StoreText(
      en:
          'Extra-soft bristles for newborn hair and gentle scalp care, '
          'with an easy-grip handle for parents.',
      ar:
          'شعيرات فائقة النعومة لشعر المولود والعناية اللطيفة بفروة '
          'الرأس، بمقبض سهل للأهل.',
    ),
    category: StoreCategory.hygiene,
    price: 70,
    assetPath: 'assets/images/reference_store_product_5.jpg',
    highlights: <StoreText>[
      StoreText(en: 'Extra-soft bristles', ar: 'شعيرات فائقة النعومة'),
      StoreText(en: 'Easy-grip handle', ar: 'مقبض سهل الإمساك'),
      StoreText(en: 'For daily care', ar: 'للعناية اليومية'),
    ],
  ),
  DemoProduct(
    id: 6,
    name: StoreText(en: 'Baby wipes', ar: 'مناديل مبللة'),
    description: StoreText(
      en:
          'Fragrance-free wipes for sensitive newborn skin. A practical '
          'pack for the changing bag.',
      ar:
          'مناديل بلا عطر لبشرة المولود الحساسة. عبوة عملية لحقيبة '
          'التغيير.',
    ),
    category: StoreCategory.hygiene,
    price: 45,
    assetPath: 'assets/images/reference_store_product_6.jpg',
    highlights: <StoreText>[
      StoreText(en: '72 sheets', ar: '٧٢ منديلاً'),
      StoreText(en: 'Fragrance-free', ar: 'بلا عطر'),
      StoreText(en: 'Sensitive skin', ar: 'للبشرة الحساسة'),
    ],
  ),
];

DemoProduct? demoProductById(int id) {
  for (final product in demoProducts) {
    if (product.id == id) return product;
  }
  return null;
}
