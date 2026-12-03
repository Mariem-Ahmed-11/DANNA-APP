// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_decorations.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/danna_image.dart';
import '../../../core/widgets/premium_content_cards.dart';
import '../../../core/widgets/premium_surface.dart';

class CommunityPage extends StatefulWidget {
  const CommunityPage({super.key});

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage> {
  final Set<int> _liked = <int>{};

  @override
  Widget build(BuildContext context) {
    final ar = Localizations.localeOf(context).languageCode == 'ar';
    final posts = <Map<String, String>>[
      {
        'author': ar ? 'نور' : 'Nour',
        'body': ar
            ? 'أول أسبوع مع المولود، حد عنده نصايح لتنظيم النوم؟'
            : 'First week with the newborn. Any tips for organizing sleep?',
      },
      {
        'author': ar ? 'مروة' : 'Marwa',
        'body': ar ? 'تجربتي مع الحضّانة كانت مريحة، والفريق متعاون جدًا' : 'My nursery experience was reassuring, and the team was very supportive.',
      },
      {
        'author': ar ? 'هبة' : 'Heba',
        'body': ar
            ? 'سؤال عام: إيه أفضل أنواع الحفاضات للحساسية؟'
            : 'General question: which diapers work best for sensitive skin?',
      },
    ];

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg,
          MediaQuery.paddingOf(context).top + AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.floatingNavSpace(context),
        ),
        children: <Widget>[
          Text(
            ar ? 'المجتمع' : 'Community',
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w800, color: AppColors.navy),
          ),
          const SizedBox(height: AppSpacing.md),
          for (var i = 0; i < posts.length; i++) ...[
            CommunityPostCard(
              author: posts[i]['author']!,
              body: posts[i]['body']!,
              actions: Row(
                children: <Widget>[
                  IconButton(
                    tooltip: ar ? 'إعجاب' : 'Like',
                    onPressed: () => setState(() {
                      if (_liked.contains(i)) {
                        _liked.remove(i);
                      } else {
                        _liked.add(i);
                      }
                    }),
                    color: _liked.contains(i)
                        ? AppColors.primary
                        : AppColors.onSurfaceMuted,
                    icon: Icon(
                      _liked.contains(i)
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                    ),
                  ),
                  Text(
                    ar ? '١٢' : '12',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  IconButton(
                    tooltip: ar ? 'تعليق' : 'Comment',
                    onPressed: () {},
                    icon: const Icon(Icons.chat_bubble_outline_rounded),
                  ),
                  Text(
                    ar ? '٥' : '5',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: ar ? 'مشاركة' : 'Share',
                    onPressed: () {},
                    icon: const Icon(Icons.share_outlined),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          Text(
            ar
                ? 'المجتمع لا يغني عن استشارة الطبيب.'
                : 'The community does not replace medical advice.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: AppColors.onSurfaceMuted),
          ),
        ],
      ),
    );
  }
}

class StorePage extends StatefulWidget {
  const StorePage({super.key});

  @override
  State<StorePage> createState() => _StorePageState();
}

class _StorePageState extends State<StorePage> {
  String _category = 'الكل';
  int _cartCount = 0;

  @override
  Widget build(BuildContext context) {
    final ar = Localizations.localeOf(context).languageCode == 'ar';
    final categories = ar
        ? <String>['الكل', 'ملابس', 'تغذية', 'عناية', 'نوم']
        : <String>['All', 'Clothing', 'Feeding', 'Care', 'Sleep'];
    _category = categories.contains(_category) ? _category : categories.first;
    final products = <Map<String, Object>>[
      {
        'name': ar ? 'زجاجة رضاعة' : 'Feeding bottle',
        'price': ar ? '١٥٠ ج' : '150 EGP',
        'asset': 'assets/images/reference_store_product_1.jpg',
      },
      {
        'name': ar ? 'زيت الجسم' : 'Body oil',
        'price': ar ? '٩٠ ج' : '90 EGP',
        'asset': 'assets/images/reference_store_product_2.jpg',
      },
      {
        'name': ar ? 'شرابات مواليد' : 'Newborn socks',
        'price': ar ? '٦٠ ج' : '60 EGP',
        'asset': 'assets/images/reference_store_product_3.jpg',
      },
      {
        'name': ar ? 'لهاية سيليكون' : 'Silicone pacifier',
        'price': ar ? '٨٠ ج' : '80 EGP',
        'asset': 'assets/images/reference_store_product_4.jpg',
      },
      {
        'name': ar ? 'فرشاة ناعمة' : 'Soft brush',
        'price': ar ? '٧٠ ج' : '70 EGP',
        'asset': 'assets/images/reference_store_product_5.jpg',
      },
      {
        'name': ar ? 'مناديل مبللة' : 'Baby wipes',
        'price': ar ? '٤٥ ج' : '45 EGP',
        'asset': 'assets/images/reference_store_product_6.jpg',
      },
    ];

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg,
          MediaQuery.paddingOf(context).top + AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.floatingNavSpace(context),
        ),
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  ar ? 'المتجر' : 'Baby Store',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.navy,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            height: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              boxShadow: AppDecorations.floatingShadow,
            ),
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset(
                    'assets/images/reference_store_banner.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: <Color>[
                        AppColors.navy.withValues(alpha: 0.88),
                        AppColors.primary.withValues(alpha: 0.4),
                        Colors.transparent,
                      ],
                      stops: const <double>[0, 0.65, 1],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          ar
                              ? 'أساسيات المولود\nخصم ١٥٪'
                              : 'Newborn essentials\n15% OFF',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                color: Colors.white,
                                fontSize: 21,
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: ar,
            child: Row(
              children: <Widget>[
                for (final category in categories)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      end: AppSpacing.sm,
                    ),
                    child: ChoiceChip(
                      label: Text(category),
                      selected: _category == category,
                      onSelected: (_) => setState(() => _category = category),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: AppSpacing.md,
              crossAxisSpacing: AppSpacing.md,
              childAspectRatio: 0.91,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return PremiumSurface(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    SizedBox(
                      height: 100,
                      child: DannaImage(
                        assetPath: product['asset']! as String,
                        borderRadius: 14,
                        semanticLabel: product['name']! as String,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      product['name']! as String,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleSmall
                          ?.copyWith(fontSize: 13.5),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            product['price']! as String,
                            style: Theme.of(context).textTheme.titleSmall
                                ?.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        ),
                        IconButton(
                          constraints: const BoxConstraints.tightFor(
                            width: 34,
                            height: 34,
                          ),
                          padding: EdgeInsets.zero,
                          style: IconButton.styleFrom(
                            backgroundColor: AppColors.navy,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            setState(() => _cartCount++);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  ar
                                      ? 'أُضيف للسلة ($_cartCount)'
                                      : 'Added to cart ($_cartCount)',
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.add_rounded, size: 18),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class DoctorsPage extends StatefulWidget {
  const DoctorsPage({super.key});

  @override
  State<DoctorsPage> createState() => _DoctorsPageState();
}

class _DoctorsPageState extends State<DoctorsPage> {
  String _specialty = 'الكل';
  final TextEditingController _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ar = Localizations.localeOf(context).languageCode == 'ar';
    final specialties = ar
        ? <String>['الكل', 'حديثي الولادة', 'أطفال', 'رعاية مبتسرين']
        : <String>['All', 'Neonatology', 'Pediatrics', 'Preterm care'];
    if (!specialties.contains(_specialty)) _specialty = specialties.first;
    final doctors = <Map<String, String>>[
      {
        'name': ar ? 'د. سارة' : 'Dr. Sara',
        'avatar': ar ? 'س' : 'S',
        'specialty': specialties[1],
        'hospital': ar ? 'مستشفى النور' : 'Al Nour Hospital',
        'experience': ar ? '١٠ سنوات' : '10 years',
        'availability': ar ? 'متاح اليوم' : 'Available today',
      },
      {
        'name': ar ? 'د. كريم' : 'Dr. Karim',
        'avatar': ar ? 'ك' : 'K',
        'specialty': specialties[2],
        'hospital': ar ? 'حضّانات الأمل' : 'Al Amal Nurseries',
        'experience': ar ? '٨ سنوات' : '8 years',
        'availability': ar ? 'متاح غدًا' : 'Available tomorrow',
      },
      {
        'name': ar ? 'د. هشام' : 'Dr. Hisham',
        'avatar': ar ? 'ه' : 'H',
        'specialty': specialties[3],
        'hospital': ar ? 'مركز رعاية الوليد' : 'Newborn Care Center',
        'experience': ar ? '١٥ سنة' : '15 years',
        'availability': ar ? 'متاح اليوم' : 'Available today',
      },
      {
        'name': ar ? 'د. منى' : 'Dr. Mona',
        'avatar': ar ? 'م' : 'M',
        'specialty': specialties[1],
        'hospital': ar ? 'مستشفى النور' : 'Al Nour Hospital',
        'experience': ar ? '٦ سنوات' : '6 years',
        'availability': ar ? 'متاح اليوم' : 'Available today',
      },
      {
        'name': ar ? 'د. ياسر' : 'Dr. Yasser',
        'avatar': ar ? 'ي' : 'Y',
        'specialty': specialties[2],
        'hospital': ar ? 'حضّانات الأمل' : 'Al Amal Nurseries',
        'experience': ar ? '٩ سنوات' : '9 years',
        'availability': ar ? 'متاح غدًا' : 'Available tomorrow',
      },
      {
        'name': ar ? 'د. نهى' : 'Dr. Noha',
        'avatar': ar ? 'ن' : 'N',
        'specialty': specialties[3],
        'hospital': ar ? 'مركز رعاية الوليد' : 'Newborn Care Center',
        'experience': ar ? '١٢ سنة' : '12 years',
        'availability': ar ? 'غير متاح' : 'Unavailable',
      },
    ];
    final query = _search.text.trim();
    final filtered = doctors.where((doctor) {
      final matchesSpecialty =
          _specialty == specialties.first || doctor['specialty'] == _specialty;
      final matchesQuery =
          query.isEmpty || doctor.values.any((value) => value.contains(query));
      return matchesSpecialty && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(ar ? 'الأطباء' : 'Doctors'),
        actions: <Widget>[
          Center(
            child: Padding(
              padding: const EdgeInsetsDirectional.only(end: AppSpacing.lg),
              child: Text(
                ar ? '${filtered.length} أطباء' : '${filtered.length} doctors',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.xxl,
        ),
        children: <Widget>[
          TextField(
            controller: _search,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: ar
                  ? 'ابحثي باسم الطبيب أو المستشفى'
                  : 'Search by doctor or hospital',
              prefixIcon: const Icon(Icons.search_rounded),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: ar,
            child: Row(
              children: <Widget>[
                for (final specialty in specialties)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      end: AppSpacing.sm,
                    ),
                    child: ChoiceChip(
                      label: Text(specialty),
                      selected: _specialty == specialty,
                      onSelected: (_) => setState(() => _specialty = specialty),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          for (final doctor in filtered) ...[
            PremiumSurface(
              radius: 24,
              padding: const EdgeInsets.all(14),
              borderColor: const Color(0xFFEDF3F5),
              child: Row(
                children: <Widget>[
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: AppColors.primarySoft,
                    foregroundColor: AppColors.primary,
                    child: Text(
                      doctor['avatar']!,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                doctor['name']!,
                                style: Theme.of(context).textTheme.titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w800),
                              ),
                            ),
                            const Icon(
                              Icons.verified_rounded,
                              color: AppColors.primary,
                              size: 18,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          doctor['specialty']!,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        Text(
                          '${doctor['hospital']} · ${ar ? 'خبرة' : 'Experience'} ${doctor['experience']}',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: AppColors.onSurfaceMuted),
                        ),
                        const SizedBox(height: 7),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color:
                                doctor['availability'] ==
                                    (ar ? 'غير متاح' : 'Unavailable')
                                ? const Color(0xFFFDF3D9)
                                : const Color(0xFFE5F6F3),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 3,
                            ),
                            child: Text(
                              doctor['availability']!,
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(
                                    color:
                                        doctor['availability'] ==
                                            (ar ? 'غير متاح' : 'Unavailable')
                                        ? const Color(0xFFA47714)
                                        : AppColors.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    constraints: const BoxConstraints.tightFor(
                      width: 36,
                      height: 36,
                    ),
                    padding: EdgeInsets.zero,
                    style: IconButton.styleFrom(
                      backgroundColor: const Color(0xFFF0F6F8),
                      foregroundColor: AppColors.navy,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => showModalBottomSheet<void>(
                      context: context,
                      builder: (_) => Padding(
                        padding: const EdgeInsets.all(AppSpacing.xl),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            Text(
                              doctor['name']!,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              '${doctor['specialty']} · ${doctor['hospital']}',
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            FilledButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text(ar ? 'إغلاق' : 'Close'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    icon: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          Text(
            ar
                ? 'بيانات عرض تصميمية. معلومات الأطباء وصورهم تضيفها المستشفيات الموثقة.'
                : 'Sample data. Verified hospitals provide doctors’ details and photos.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: AppColors.onSurfaceMuted),
          ),
        ],
      ),
    );
  }
}

class HealthLibraryPage extends StatelessWidget {
  const HealthLibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ar = Localizations.localeOf(context).languageCode == 'ar';
    final items = <Map<String, String>>[
      {
        'title': ar ? 'الرعاية المبكرة للمولود' : 'Early newborn care',
        'body': ar
            ? 'دليل أساسي للتغذية والنوم والتنبيه المبكر.'
            : 'A basic guide to feeding, sleep and early warning signs.',
      },
      {
        'title': ar
            ? 'علامات تحتاج مراجعة طبيب'
            : 'Signs that need medical review',
        'body': ar
            ? 'تعرفي على العلامات التي تستدعي التواصل مع المختص.'
            : 'Learn which signs require professional contact.',
      },
      {
        'title': ar ? 'التغذية الطبيعية' : 'Breastfeeding',
        'body': ar
            ? 'نصائح آمنة للرضاعة الطبيعية المبكرة.'
            : 'Safe tips for early breastfeeding.',
      },
    ];
    return Scaffold(
      appBar: AppBar(title: Text(ar ? 'المكتبة الصحية' : 'Health Library')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: <Widget>[
          for (final item in items) ...[
            PremiumSurface(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      color: AppColors.goldSoft,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.menu_book_rounded,
                      color: AppColors.gold,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          item['title']!,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item['body']!,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
        ],
      ),
    );
  }
}
