import 'models/education.dart';
import 'models/experience.dart';
import 'models/glance_item.dart';
import 'models/hero_highlight.dart';
import 'models/project.dart';
import 'models/service.dart';
import 'models/skill_group.dart';

abstract final class PortfolioContent {
  static const name = 'Padma Ojha';
  static const title =
      'Senior Flutter Engineer | Mobile Application Developer | Mobile Product Engineer';
  static const location = 'Ahmedabad, Gujarat, India';
  static const email = 'padmaojha1110@gmail.com';
  static const linkedInUrl = 'https://linkedin.com/in/padma-ojha';
  static const githubUrl = 'https://github.com/OjhaPadma';
  static const mailto = 'mailto:padmaojha1110@gmail.com';
  static const resumeAssetPath = 'assets/resume/Padma_Ojha.pdf';
  static const resumeWebPath = 'resume/Padma_Ojha.pdf';
  static const profileImagePath = 'assets/images/profile.jpg';
  static const siteTitle = 'Padma Ojha | Senior Flutter Developer';
  static const metaDescription =
      'Senior Flutter developer with 7 years in mobile and 5 years shipping iOS and Android apps. Architecture, APIs, Firebase, payments, and CI/CD.';

  static const heroSummary =
      'Mobile developer with 7 years of experience, including 5 years shipping multi-platform iOS and Android apps with Flutter and Dart. I take products from architecture through release — clean UI, reliable APIs, payments, crash-free quality, and weekly store pipelines.';

  /// Availability badge shown above the name in the hero.
  static const availability = 'Open to work';

  /// Quick facts for the hero's "at a glance" card. Values repeat facts stated
  /// elsewhere on the page, so change them together.
  static const atAGlance = [
    GlanceItem(label: 'Role', value: 'Senior Flutter Engineer'),
    GlanceItem(label: 'Experience', value: '7 years in mobile, 5 with Flutter'),
    GlanceItem(label: 'Location', value: location),
    GlanceItem(label: 'Platforms', value: 'iOS and Android'),
  ];

  /// Proof points for the hero strip. Each value is drawn from the career
  /// facts above; add or change them only with verified figures.
  static const heroHighlights = [
    HeroHighlight(value: '7 yrs', label: 'Mobile app development'),
    HeroHighlight(value: '5 yrs', label: 'Specialising in Flutter'),
    HeroHighlight(value: '2 platforms', label: 'iOS and Android apps shipped'),
    HeroHighlight(value: 'Weekly', label: 'Store releases via CI/CD'),
  ];

  static const skillGroups = [
    SkillGroup(
      title: 'UI',
      items: ['Material Design', 'Custom widgets', 'Animations', 'Gestures'],
    ),
    SkillGroup(
      title: 'Core',
      items: ['Dart', 'Flutter SDK', 'Isolates', 'RxDart'],
    ),
    SkillGroup(
      title: 'Networking',
      items: ['REST', 'Dio', 'WebSockets', 'JSON', 'Bluetooth', 'SMS'],
    ),
    SkillGroup(
      title: 'Persistence',
      items: ['ObjectBox', 'Hive', 'SQLite', 'SharedPreferences', 'Firestore'],
    ),
    SkillGroup(
      title: 'Architecture',
      items: [
        'MVVM',
        'Clean Architecture',
        'Repository Pattern',
        'SOLID',
        'DI',
      ],
    ),
    SkillGroup(
      title: 'State',
      items: ['GetX', 'Provider', 'BLoC/Cubit', 'Riverpod'],
    ),
    SkillGroup(
      title: 'Backend & Cloud',
      items: ['Firebase', 'Supabase', 'FCM'],
    ),
    SkillGroup(
      title: 'Deployment',
      items: [
        'Play Console',
        'App Store Connect',
        'GitHub Actions',
        'Fastlane',
      ],
    ),
    SkillGroup(
      title: 'Testing',
      items: ['Unit tests', 'Widget tests', 'Cross-device QA'],
    ),
    SkillGroup(
      title: 'Tools',
      items: [
        'Android Studio',
        'VS Code',
        'Xcode',
        'Git',
        'Postman',
        'Bruno',
        'Figma',
      ],
    ),
  ];

  static const services = [
    ServiceOffering(
      title: 'Flutter app development',
      description:
          'New iOS and Android products from analysis through store release, with a consistent experience across screen sizes.',
      iconName: 'phone',
    ),
    ServiceOffering(
      title: 'Android-to-Flutter migration',
      description:
          'Unify duplicated native work into one Flutter codebase without dropping the quality bar on either platform.',
      iconName: 'sync',
    ),
    ServiceOffering(
      title: 'Performance and stability',
      description:
          'Profile rebuilds, cut cold start, and keep crash-free sessions high with Sentry and Crashlytics.',
      iconName: 'speed',
    ),
    ServiceOffering(
      title: 'Release pipelines',
      description:
          'Weekly Play and App Store delivery with GitHub Actions, Fastlane, Gradle, and Xcode configuration.',
      iconName: 'rocket',
    ),
  ];

  static const projects = [
    Project(
      name: 'CoffeeWeb',
      tagline:
          'Flutter platform for the global coffee trade: live prices, news, chat and subscriptions.',
      platformLabel: 'Flutter · iOS & Android',
      description:
          'iOS and Android app covering live market quotes, industry news, community chat, subscriptions, weather, reports and an in-app assistant chat. Built Aug 2023 – May 2026.',
      tech: [
        'Flutter',
        'GetX',
        'WebSockets',
        'Supabase',
        'Firebase',
        'Shorebird',
      ],
      features: [
        'Live market terminal over WebSockets with clean reconnect',
        'Community and personal chat on Supabase Realtime',
        'Stripe, Razorpay, PayPal and in-app purchases',
        'Custom server-driven layout system (STAC)',
        'Push and local notifications, deep links',
      ],
      role: [
        'Senior Software Engineer.',
        'Built the app from scratch, set up the architecture and flavors.',
        'Led code reviews and mentored 3 junior Flutter developers.',
      ],
      challenges: [
        'Keeping the app fast with heavy data. I moved JSON parsing to isolates and removed unnecessary widget rebuilds.',
      ],
      outcomes: [
        '100K+ downloads on Google Play.',
        'Cold start cut by about 40%.',
        'Crash-free sessions above 99%.',
        'Weekly store releases and OTA patches through Shorebird.',
      ],
      links: [
        ProjectLink(
          label: 'Google Play',
          url:
              'https://play.google.com/store/apps/details?id=com.coffeeweb.app',
        ),
        ProjectLink(
          label: 'App Store',
          url: 'https://apps.apple.com/in/app/coffeeweb/id1618878403',
        ),
        ProjectLink(
          label: 'Case study',
          url: 'https://github.com/OjhaPadma/coffeeweb-case-study',
        ),
      ],
      toConfirm: ['screenshots'],
    ),
    Project(
      name: 'Bhade Makaan',
      tagline:
          'Mobile CRM for small rental property brokers: properties, leads and follow-ups in one place.',
      platformLabel: 'Flutter · Supabase',
      status: 'In planning',
      description:
          'A mobile-first app from AdiVah Labs for independent rental brokers in Gujarat, starting in Ranip, Ahmedabad.',
      tech: ['Flutter', 'Supabase'],
      problem:
          'Brokers track properties in notebooks and WhatsApp chats, forget follow-ups and lose leads. Generic CRMs are too complex and costly for them.',
      audience:
          'Independent rental brokers, ages 25–55, mostly on Android and WhatsApp, preferring Gujarati or Hindi.',
      techStack:
          'Flutter for the app, Supabase as the backend (Postgres, auth, storage).',
      featuresTitle: 'Planned MVP features',
      features: [
        'Mobile number and OTP login; English, Gujarati, Hindi',
        'Property and lead management with stages',
        '“Today” screen with follow-up reminders',
        'One-tap WhatsApp property cards',
        'Basic rule-based matching and a simple dashboard',
      ],
      outcomes: ['In planning. No launch results to report yet.'],
      toConfirm: ['my role'],
    ),
    Project(
      name: 'Expenz',
      tagline: 'AI-powered expense management app.',
      platformLabel: 'Flutter',
      description: 'An AI-powered expense management app.',
      tech: ['Flutter'],
      toConfirm: [
        'the problem',
        'the audience',
        'my role',
        'which AI and expense features are live',
        'challenges',
        'outcome',
        'screenshots',
      ],
    ),
    Project(
      name: 'Doc Scanner with Text Recognition',
      tagline: 'Mobile document-scanning app with text recognition.',
      platformLabel: 'Flutter',
      description:
          'A mobile document scanner that recognises text in scanned documents.',
      tech: ['Flutter'],
      toConfirm: [
        'the problem',
        'the audience',
        'my role',
        'confirmed features',
        'challenges',
        'outcome',
        'screenshots',
      ],
    ),
  ];

  static const experience = [
    Experience(
      role: 'Senior Software Engineer – Flutter',
      company: 'CoffeeWeb Technologies Pvt. Ltd.',
      location: 'Bangalore, India',
      dates: 'Aug 2023 – May 2026',
      bullets: [
        'Built the CoffeeWeb iOS and Android app from scratch with Flutter, MVVM, and GetX across auth, profile, news, subscriptions, notifications, theme, and community.',
        'Integrated REST APIs with Dio plus Stripe, Razorpay, PayPal, and Apple IAP; used RxDart and background queues for reliable sync.',
        'Cut cold-start time ~40%, kept crash-free sessions above 99% with Sentry and Crashlytics, and shipped weekly via GitHub Actions and Fastlane.',
        'Led code reviews and mentored 3 junior Flutter developers.',
      ],
    ),
    Experience(
      role: 'Software Engineer – Mobile Development',
      company: 'IT Plus I Software Pvt. Ltd.',
      location: 'Bangalore, India',
      dates: 'Mar 2022 – Aug 2023',
      bullets: [
        'Shipped native Android and Flutter apps for business clients with Material and HIG-aligned UI.',
        'Migrated Android modules to Flutter to unify the codebase and shorten later feature work.',
        'Partnered with QA to catch production issues before release.',
      ],
    ),
    Experience(
      role: 'Mobile Application Developer',
      company: 'Calcite Software Solutions LLP',
      location: 'Bangalore, India',
      dates: 'Nov 2020 – Feb 2022',
      bullets: [
        'Built Android and Flutter apps across finance, retail, and enterprise clients.',
        'Designed reusable UI and REST modules that sped up subsequent features.',
      ],
    ),
  ];

  static const earlyCareer = Experience(
    role: 'Early career',
    company: 'Freelance, Arun Data Processing, K Track Devices',
    location: 'India',
    dates: 'Mar 2015 – Nov 2020',
    bullets: [
      'Freelance Flutter and Android delivery (2019–2020), Java/Android at Arun Data Processing, and embedded C/C++ GPS firmware with Bluetooth and SMS at K Track Devices.',
    ],
  );

  static const education = Education(
    degree: 'Bachelor of Computer Applications (BCA)',
    institution: 'Jai Narain Vyas University (JNVU)',
    university: 'Jodhpur',
  );
}
