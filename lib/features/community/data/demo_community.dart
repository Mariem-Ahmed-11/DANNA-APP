/// Demo community content.
///
/// The current backend has no community endpoint, so the community is a design
/// preview. Posts, comments and likes are sample content and stay in memory for
/// the current session. Everything is clearly labelled as demo in the UI.
class CommunityText {
  const CommunityText({required this.en, required this.ar});

  final String en;
  final String ar;

  String resolve(bool isArabic) => isArabic ? ar : en;

  bool get isEmpty => en.isEmpty && ar.isEmpty;
}

enum CommunityTopic { newbornCare, feeding, sleep, hospitals, tips }

class CommunityComment {
  const CommunityComment({
    required this.id,
    required this.author,
    required this.body,
    this.isMine = false,
  });

  final int id;
  final CommunityText author;
  final CommunityText body;
  final bool isMine;
}

class CommunityPost {
  const CommunityPost({
    required this.id,
    required this.author,
    required this.topic,
    required this.body,
    required this.timeLabel,
    required this.likes,
    this.liked = false,
    this.comments = const <CommunityComment>[],
    this.isSample = true,
    this.isMine = false,
  });

  final int id;
  final CommunityText author;
  final CommunityTopic topic;
  final CommunityText body;
  final CommunityText timeLabel;
  final int likes;
  final bool liked;
  final List<CommunityComment> comments;
  final bool isSample;
  final bool isMine;

  CommunityPost copyWith({
    int? likes,
    bool? liked,
    List<CommunityComment>? comments,
  }) {
    return CommunityPost(
      id: id,
      author: author,
      topic: topic,
      body: body,
      timeLabel: timeLabel,
      likes: likes ?? this.likes,
      liked: liked ?? this.liked,
      comments: comments ?? this.comments,
      isSample: isSample,
      isMine: isMine,
    );
  }
}

const List<CommunityPost> demoCommunityPosts = <CommunityPost>[
  CommunityPost(
    id: 1,
    author: CommunityText(en: 'Nour', ar: 'نور'),
    topic: CommunityTopic.sleep,
    body: CommunityText(
      en: 'First week with the newborn. Any tips for organizing sleep?',
      ar: 'أول أسبوع مع المولود. أي نصائح لتنظيم النوم؟',
    ),
    timeLabel: CommunityText(en: '2h ago', ar: 'قبل ساعتين'),
    likes: 12,
    comments: <CommunityComment>[
      CommunityComment(
        id: 11,
        author: CommunityText(en: 'Marwa', ar: 'مروة'),
        body: CommunityText(
          en: 'We kept the room dim and used white noise. It took a few nights.',
          ar: 'أبقينا الغرفة خافتة واستخدمنا الضوضاء البيضاء. استغرق الأمر بضع ليالٍ.',
        ),
      ),
      CommunityComment(
        id: 12,
        author: CommunityText(en: 'Heba', ar: 'هبة'),
        body: CommunityText(
          en: 'A consistent bedtime feed helped us a lot.',
          ar: 'ساعدتنا رضعة ثابتة قبل النوم كثيراً.',
        ),
      ),
    ],
  ),
  CommunityPost(
    id: 2,
    author: CommunityText(en: 'Marwa', ar: 'مروة'),
    topic: CommunityTopic.hospitals,
    body: CommunityText(
      en: 'My nursery experience was reassuring, and the team was very supportive.',
      ar: 'تجربتي مع الحضّانة كانت مطمئنة، والفريق كان داعماً جداً.',
    ),
    timeLabel: CommunityText(en: '5h ago', ar: 'قبل ٥ ساعات'),
    likes: 18,
    comments: <CommunityComment>[
      CommunityComment(
        id: 21,
        author: CommunityText(en: 'Nour', ar: 'نور'),
        body: CommunityText(
          en: 'That is reassuring to hear. Which hospital was it?',
          ar: 'هذا مطمئن. أي مستشفى كان؟',
        ),
      ),
    ],
  ),
  CommunityPost(
    id: 3,
    author: CommunityText(en: 'Heba', ar: 'هبة'),
    topic: CommunityTopic.newbornCare,
    body: CommunityText(
      en: 'General question: which diapers work best for sensitive skin?',
      ar: 'سؤال عام: أي حفاضات أفضل للبشرة الحساسة؟',
    ),
    timeLabel: CommunityText(en: '1d ago', ar: 'قبل يوم'),
    likes: 9,
    comments: <CommunityComment>[
      CommunityComment(
        id: 31,
        author: CommunityText(en: 'Salma', ar: 'سلمى'),
        body: CommunityText(
          en: 'Fragrance-free wipes and diapers worked best for us.',
          ar: 'المناديل والحفاضات الخالية من العطر كانت الأفضل لنا.',
        ),
      ),
      CommunityComment(
        id: 32,
        author: CommunityText(en: 'Yasser', ar: 'ياسر'),
        body: CommunityText(
          en: 'We also used water-only cleaning for a while.',
          ar: 'استخدمنا أيضاً التنظيف بالماء فقط لفترة.',
        ),
      ),
    ],
  ),
  CommunityPost(
    id: 4,
    author: CommunityText(en: 'Salma', ar: 'سلمى'),
    topic: CommunityTopic.feeding,
    body: CommunityText(
      en: 'Cluster feeding in the evening caught me by surprise. What helped you?',
      ar: 'الرضاعة المتجمعة في المساء فاجأتني. ما الذي ساعدك؟',
    ),
    timeLabel: CommunityText(en: '2d ago', ar: 'قبل يومين'),
    likes: 24,
    comments: <CommunityComment>[
      CommunityComment(
        id: 41,
        author: CommunityText(en: 'Marwa', ar: 'مروة'),
        body: CommunityText(
          en: 'A warm bath before the evening feeds helped us.',
          ar: 'ساعدنا الحمام الدافئ قبل رضعات المساء.',
        ),
      ),
      CommunityComment(
        id: 42,
        author: CommunityText(en: 'Heba', ar: 'هبة'),
        body: CommunityText(
          en: 'Cluster feeding is exhausting. You are not alone.',
          ar: 'الرضاعة المتجمعة مرهقة. لست وحدك.',
        ),
      ),
      CommunityComment(
        id: 43,
        author: CommunityText(en: 'Nour', ar: 'نور'),
        body: CommunityText(
          en: 'Short, frequent feeds and lots of skin contact helped us.',
          ar: 'ساعدتنا الرضعات القصيرة المتكررة والتلامس الجلدي الكثير.',
        ),
      ),
    ],
  ),
  CommunityPost(
    id: 5,
    author: CommunityText(en: 'Omar', ar: 'عمر'),
    topic: CommunityTopic.tips,
    body: CommunityText(
      en: 'We started a simple bedtime routine: dim lights, feed, white noise. It made a big difference.',
      ar: 'بدأنا روتيناً بسيطاً للنوم: إضاءة خافتة، رضعة، ضوضاء بيضاء. أحدث فرقاً كبيراً.',
    ),
    timeLabel: CommunityText(en: '3d ago', ar: 'قبل ٣ أيام'),
    likes: 31,
    comments: <CommunityComment>[
      CommunityComment(
        id: 51,
        author: CommunityText(en: 'Heba', ar: 'هبة'),
        body: CommunityText(
          en: 'White noise made a big difference for us too.',
          ar: 'الضوضاء البيضاء أحدثت فرقاً كبيراً لنا أيضاً.',
        ),
      ),
    ],
  ),
];
