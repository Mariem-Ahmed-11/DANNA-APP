/// Demo doctor directory data.
///
/// The current mobile API exposes doctors only inside a hospital detail
/// payload, so there is no public doctor-directory endpoint yet. This data is
/// used for the design preview and is clearly labelled as sample content in
/// the UI. Hospital and doctor images still come from the API only.
class DemoText {
  const DemoText({required this.en, required this.ar});

  final String en;
  final String ar;

  String resolve(bool isArabic) => isArabic ? ar : en;
}

enum DoctorSpecialty { neonatology, pediatrics, preterm }

enum DoctorAvailability { today, tomorrow, unavailable }

class DemoDoctor {
  const DemoDoctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.hospital,
    required this.experienceYears,
    required this.availability,
    required this.bio,
    required this.qualifications,
    required this.phone,
    required this.email,
  });

  final int id;
  final DemoText name;
  final DoctorSpecialty specialty;
  final DemoText hospital;
  final int experienceYears;
  final DoctorAvailability availability;
  final DemoText bio;
  final List<DemoText> qualifications;
  final String phone;
  final String email;
}

const List<DemoDoctor> demoDoctors = <DemoDoctor>[
  DemoDoctor(
    id: 1,
    name: DemoText(en: 'Dr. Sara Abdel Rahman', ar: 'د. سارة عبد الرحمن'),
    specialty: DoctorSpecialty.neonatology,
    hospital: DemoText(en: 'Al Nour Hospital', ar: 'مستشفى النور'),
    experienceYears: 10,
    availability: DoctorAvailability.today,
    bio: DemoText(
      en:
          'Neonatologist focused on preterm follow-up, feeding plans and '
          'parent counselling during the first weeks at home.',
      ar:
          'طبيبة حديثي الولادة متخصصة في متابعة المبتسرين وخطط التغذية '
          'ودعم الأهل خلال الأسابيع الأولى في المنزل.',
    ),
    qualifications: <DemoText>[
      DemoText(en: 'MD, Pediatrics', ar: 'دكتوراه في طب الأطفال'),
      DemoText(
        en: 'Neonatal intensive care fellowship',
        ar: 'زمالة الرعاية المركزة لحديثي الولادة',
      ),
      DemoText(en: 'NRP certified', ar: 'معتمدة في إنعاش حديثي الولادة'),
    ],
    phone: '+20 100 000 0001',
    email: 'sara@example.com',
  ),
  DemoDoctor(
    id: 2,
    name: DemoText(en: 'Dr. Karim Mostafa', ar: 'د. كريم مصطفى'),
    specialty: DoctorSpecialty.pediatrics,
    hospital: DemoText(en: 'Al Amal Nurseries', ar: 'حضّانات الأمل'),
    experienceYears: 8,
    availability: DoctorAvailability.tomorrow,
    bio: DemoText(
      en:
          'Pediatrician supporting newborn check-ups, growth monitoring and '
          'common feeding concerns.',
      ar:
          'طبيب أطفال يقدم فحوصات المولود ومتابعة النمو والتعامل مع '
          'مشكلات التغذية الشائعة.',
    ),
    qualifications: <DemoText>[
      DemoText(en: 'MD, Pediatrics', ar: 'دكتوراه في طب الأطفال'),
      DemoText(en: 'Newborn care diploma', ar: 'دبلوم رعاية حديثي الولادة'),
    ],
    phone: '+20 100 000 0002',
    email: 'karim@example.com',
  ),
  DemoDoctor(
    id: 3,
    name: DemoText(en: 'Dr. Hisham Adel', ar: 'د. هشام عادل'),
    specialty: DoctorSpecialty.preterm,
    hospital: DemoText(en: 'Newborn Care Center', ar: 'مركز رعاية الوليد'),
    experienceYears: 15,
    availability: DoctorAvailability.today,
    bio: DemoText(
      en:
          'Consultant in preterm care with a focus on respiratory support '
          'and long-term developmental follow-up.',
      ar:
          'استشاري رعاية المبتسرين مع تركيز على دعم التنفس والمتابعة '
          'التطورية طويلة المدى.',
    ),
    qualifications: <DemoText>[
      DemoText(en: 'MD, Neonatology', ar: 'دكتوراه في طب حديثي الولادة'),
      DemoText(en: 'NICU consultant', ar: 'استشاري رعاية مركزة للأطفال'),
      DemoText(
        en: 'Developmental follow-up diploma',
        ar: 'دبلوم المتابعة التطورية',
      ),
    ],
    phone: '+20 100 000 0003',
    email: 'hisham@example.com',
  ),
  DemoDoctor(
    id: 4,
    name: DemoText(en: 'Dr. Mona Samir', ar: 'د. منى سمير'),
    specialty: DoctorSpecialty.neonatology,
    hospital: DemoText(en: 'Al Nour Hospital', ar: 'مستشفى النور'),
    experienceYears: 6,
    availability: DoctorAvailability.today,
    bio: DemoText(
      en:
          'Neonatologist helping families with jaundice checks, feeding '
          'routines and early newborn care questions.',
      ar:
          'طبيبة حديثي الولادة تساعد الأسر في متابعة الصفراء وروتين '
          'التغذية وأسئلة الرعاية المبكرة.',
    ),
    qualifications: <DemoText>[
      DemoText(en: 'MD, Pediatrics', ar: 'دكتوراه في طب الأطفال'),
      DemoText(
        en: 'Neonatal nutrition training',
        ar: 'تدريب تغذية حديثي الولادة',
      ),
    ],
    phone: '+20 100 000 0004',
    email: 'mona@example.com',
  ),
  DemoDoctor(
    id: 5,
    name: DemoText(en: 'Dr. Yasser Fathy', ar: 'د. ياسر فتحي'),
    specialty: DoctorSpecialty.pediatrics,
    hospital: DemoText(en: 'Al Amal Nurseries', ar: 'حضّانات الأمل'),
    experienceYears: 9,
    availability: DoctorAvailability.tomorrow,
    bio: DemoText(
      en:
          'Pediatrician with an interest in newborn skin care, colic and '
          'practical support for first-time parents.',
      ar:
          'طبيب أطفال مهتم برعاية بشرة المولود والمغص والدعم العملي '
          'للأهل لأول مرة.',
    ),
    qualifications: <DemoText>[
      DemoText(en: 'MD, Pediatrics', ar: 'دكتوراه في طب الأطفال'),
      DemoText(
        en: 'Allergy and skin care training',
        ar: 'تدريب الحساسية ورعاية البشرة',
      ),
    ],
    phone: '+20 100 000 0005',
    email: 'yasser@example.com',
  ),
  DemoDoctor(
    id: 6,
    name: DemoText(en: 'Dr. Noha Ibrahim', ar: 'د. نهى إبراهيم'),
    specialty: DoctorSpecialty.preterm,
    hospital: DemoText(en: 'Newborn Care Center', ar: 'مركز رعاية الوليد'),
    experienceYears: 12,
    availability: DoctorAvailability.unavailable,
    bio: DemoText(
      en:
          'Preterm care consultant supporting feeding transitions and '
          'neurodevelopmental assessments after discharge.',
      ar:
          'استشارية رعاية مبتسرين تدعم الانتقال إلى التغذية الفموية '
          'وتقييمات النمو العصبي بعد الخروج.',
    ),
    qualifications: <DemoText>[
      DemoText(en: 'MD, Neonatology', ar: 'دكتوراه في طب حديثي الولادة'),
      DemoText(en: 'Neurodevelopment fellowship', ar: 'زمالة النمو العصبي'),
    ],
    phone: '+20 100 000 0006',
    email: 'noha@example.com',
  ),
];
