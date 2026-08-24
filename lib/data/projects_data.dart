import '../models/project.dart';

/// ============================================================
///  EASY TO EDIT — Add / update your projects here
/// ============================================================
///
/// Rules:
/// - Only add real GitHub / APK / Play Store / Live Demo links
/// - Leave a link as null if it doesn't exist
/// - isFeatured: true for the 3–4 best projects shown on Home
///
/// ───────── RECOMMENDED WAY FOR APKs (Professional) ─────────
/// Put APKs on Google Drive or GitHub Releases (best practice).
/// Assets folder mein APKs daalne se web build size bohot badi ho jati
/// hai aur slow load hota hai. Drive se update bhi easy rehta hai.
///
/// Google Drive Direct Download Link kaise banaye:
/// 1. APK Google Drive pe upload karo
/// 2. Share → Anyone with the link
/// 3. File ID copy karo (URL se /d/FILE_ID/view)
/// 4. Link banao: https://drive.google.com/uc?export=download&id=FILE_ID
///
/// Example:
///   apkUrl: 'https://drive.google.com/uc?export=download&id=1ABC123xyz',
///
/// GitHub Releases bhi best hai:
///   apkUrl: 'https://github.com/yourname/repo/releases/download/v1.0/app-release.apk',
///
/// Agar phir bhi assets use karna ho (not recommended):
///   apkUrl: 'assets/apks/weather_app.apk',
///   (pubspec.yaml mein assets/apks/ declare karna hoga)
///
/// Play Store projects (pehli 2):
///   playStoreUrl: 'https://play.google.com/store/apps/details?id=YOUR_PACKAGE'

class ProjectsData {
  static final List<Project> all = [
    // ───────── FEATURED (Play Store apps) ─────────
    Project(
      id: '1',
      title: 'Khatam e Khawajgan',
      shortDescription:
          'A spiritual Islamic app for reading and listening to Khatam-e-Khawajgan (Recital of the Masters) of the Naqshbandi Saifia order with Arabic text, translations and audio.',
      fullDescription:
          'Khatam-e-Khawajgan is a dedicated spiritual companion app that presents the traditional Naqshbandi Saifia recital of the Masters. It offers clean Arabic text in both Indopak and Uthmanic scripts, English and Urdu translations, optional transliteration, and high-quality audio playback with autoplay support. Users can switch between Abridged and Full versions, adjust font sizes, zoom levels, and choose Light or Dark theme for comfortable reading. The app is carefully designed for daily spiritual practice with a respectful traditional UI and smooth performance on both Android and iOS.',
      technologies: [
        'Flutter',
        'Dart',
        'Provider',
        'just_audio',
        'JSON',
      ],
      features: [
        'Arabic text in Indopak & Uthmanic scripts',
        'English & Urdu translations + Transliteration',
        'Audio playback with autoplay & speed control',
        'Abridged and Full versions',
        'Adjustable font size & zoom',
        'Light / Dark theme support',
        'Smooth scroll & orientation handling',
        'Clean traditional Islamic UI',
      ],
      githubUrl: 'https://github.com/alihassandev786/Khatam-e-khwajgan',
      // ← replace with your real repo
      apkUrl: null,
      playStoreUrl:
          "https://play.google.com/store/apps/details?id=com.app.khatam_a_khawajghan",
      // ← 'https://play.google.com/store/apps/details?id=com.your.package'
      liveDemoUrl: null,
      imageAsset: 'assets/images/khatam-e-khawajgan.png',
      isFeatured: true,
    ),
    Project(
      id: '2',
      title: 'Naijafit',
      shortDescription:
          'A Nigerian-focused fitness and nutrition app with AI coach, calorie tracking, meal logging of local dishes, and personalized progress insights.',
      fullDescription:
          'NaijaFit is a complete nutrition and fitness companion built specifically for Nigerian users and the diaspora. It features a rich database of local Nigerian foods with regional names, cultural context, macros and healthy swap suggestions. Users can log meals, track daily calories and macros, set personalized goals (weight loss, muscle gain or maintenance), and get AI-powered nutrition insights through an integrated coach. The app includes onboarding for body stats and goals, daily progress charts, weight tracking, meal history, reminders, profile management, and a premium subscription with free trial. Backend is powered by Supabase with OpenAI for intelligent coaching.',
      technologies: [
        'Flutter',
        'Dart',
        'Supabase',
        'OpenAI',
        'Provider / State Management',
        'In-App Purchases',
        'SharedPreferences',
      ],
      features: [
        'Nigerian food database with local names & macros',
        'AI Nutrition Coach powered by OpenAI',
        'Daily calorie & macro tracking',
        'Personalized goal setting (lose / gain / maintain)',
        'Meal logging with portion control',
        'Weight progress & daily charts',
        'Onboarding flow with body stats',
        'Premium subscription + free trial',
        'User auth & profile management (Supabase)',
        'Reminders & meal history',
      ],
      githubUrl: 'https://github.com/alihassandev786/NaiJaFIt',
      // ← replace with your real repo
      apkUrl: null,
      playStoreUrl:
          "https://play.google.com/store/apps/details?id=app.naijafit.android",
      // ← 'https://play.google.com/store/apps/details?id=com.your.package'
      liveDemoUrl: null,
      imageAsset: 'assets/images/naijafit.png',
      isFeatured: true,
    ),
    Project(
      id: '3',
      title: 'Helper App',
      shortDescription:
          'A multi-language job marketplace connecting clients and workers with job posting, applications, real-time chat, wallet and ratings support.',
      fullDescription:
          'Helpr is a complete two-sided job marketplace platform built for clients and workers. Clients can post jobs, view interested workers, select applicants, manage job lifecycle (confirm, cancel, complete) and track history. Workers can explore available jobs, apply, manage active and past jobs, and update online status. The app includes real-time chat, wallet balance, ratings, push notifications via Firebase, profile management, favorites, help & support, and full multi-language support (English, Russian, Uzbek). Built with clean architecture using GetX for state management and REST APIs.',
      technologies: [
        'Flutter',
        'Dart',
        'GetX',
        'Firebase Messaging',
        'REST API',
        'HTTP',
        'Multi-language (EN / RU / UZ)'
      ],
      features: [
        'Dual role: Client & Worker sides',
        'Job posting, explore & apply system',
        'Job lifecycle (select, confirm, complete, cancel)',
        'Real-time chat between client & worker',
        'Wallet & balance management',
        'Online/offline status for workers',
        'Push notifications (Firebase)',
        'Ratings & job history',
        'Multi-language support (English, Russian, Uzbek)',
        'Profile, favorites, settings & help support',
      ],
      githubUrl: 'https://github.com/alihassandev786/Helper',
      apkUrl:
          "https://drive.google.com/file/d/1ETpqeMUnbgkbTkhLq0gEHBUxm0SlNtqY/view?usp=drive_link",
      playStoreUrl: null,
      liveDemoUrl: null,
      imageAsset: 'assets/images/helper.png',
      isFeatured: true,
    ),
    Project(
      id: '4',
      title: 'Superior Weather',
      shortDescription:
          'A feature-rich weather app with real-time forecasts, live radar, AQI, moon phases, severe alerts, news and live video support.',
      fullDescription:
          'Superior Weather is a modern weather application that delivers accurate real-time conditions, hourly and daily forecasts, air quality index (AQI), moon phases, sun conditions and severe weather alerts. It includes an interactive radar powered by RainViewer, live video streams, weather news, and a shop section. The app uses Tomorrow.io and Open-Meteo APIs for reliable data, Firebase for secure API key management and anonymous auth, and supports temperature unit toggle (°C/°F). Designed with a clean multi-tab interface (Home, Radar, Live, More, Shop) and smooth pull-to-refresh experience.',
      technologies: [
        'Flutter',
        'Dart',
        'HTTP',
        'media_kit',
        'Firebase (Auth + Firestore)',
        'Tomorrow.io API',
        'Open-Meteo API',
        'RainViewer Radar',
      ],
      features: [
        'Real-time current weather & detailed conditions',
        'Hourly & daily forecast',
        'Air Quality Index (AQI) with pollutants',
        'Interactive weather radar',
        'Moon phases & sun conditions',
        'Severe weather alerts',
        'Live video streams',
        'Weather news section',
        'Temperature unit toggle (°C / °F)',
        'Pull-to-refresh & multi-tab navigation',
      ],
      githubUrl: 'https://github.com/alihassandev786/Superior-Weather',
      // ← replace with your real repo
      apkUrl:
          "https://drive.google.com/file/d/1WAjLhIZrlp4w7XNd3QoXoI-nNrLCscC0/view?usp=drive_link",
      // ← Drive or GitHub Releases link
      playStoreUrl: null,
      liveDemoUrl: null,
      imageAsset: 'assets/images/superiorwether.png',
      isFeatured: true,
    ),

    // ───────── OTHER PROJECTS (APK via Drive / Releases) ─────────
    Project(
      id: '5',
      title: 'Scholar(QMS)',
      shortDescription:
          'A complete teacher appraisal and quality management system with assessments, lesson observations, work plans, composite scoring and PDF reports.',
      fullDescription:
          'Scholar QMS is a professional digital platform designed for teacher and scholar appraisals. It supports the full appraisal cycle including setup, pre-assessment, lesson observation, work plan, appraisal instrument, post-assessment and composite score calculation. Users can start mid-year or annual appraisals, resume ongoing assessments, view past archives and generate official PDF reports. The app includes profile management, subscription plans, about section and a clean structured flow built with GetX for smooth state management and REST APIs for backend communication.',
      technologies: [
        'Flutter',
        'Dart',
        'GetX',
        'REST API',
        'HTTP',
        'Session Management'
      ],
      features: [
        'Full teacher appraisal cycle (Pre → Observation → Work Plan → Post)',
        'Lesson observation module',
        'Appraisal instrument with ratings',
        'Composite score calculation',
        'PDF report generation',
        'Mid-year & Annual appraisal support',
        'Assessment archive & history',
        'Subscription plans & purchase flow',
        'Profile setup & edit',
        'Clean multi-step onboarding & resume flow'
      ],
      githubUrl: 'https://github.com/alihassandev786/Scholar-QMS-',
      // ← replace
      apkUrl:
          "https://drive.google.com/file/d/1cyPj_KV7DIrEJQZFZl_qcx8D6__hDwU2/view?usp=drive_link",
      // ← 'https://drive.google.com/uc?export=download&id=YOUR_FILE_ID'
      imageAsset: 'assets/images/scholarqms.png',
    ),
    Project(
      id: '6',
      title: 'Status Alpha',
      shortDescription:
          'An all-in-one fitness and nutrition app with habit tracking, food logging via barcode, weight progress, courses, chat and achievement system.',
      fullDescription:
          'Status Alpha is a comprehensive fitness and wellness platform that helps users build healthy habits, track nutrition and monitor progress. Users can log food by searching or scanning barcodes, create custom foods, set daily targets and view daily/weekly nutrition summaries. The app includes weight tracking, daily check-ins, progress photos, exercise courses by category, habit management, motivational prompts, automatic wins/achievements, real-time chat and notifications. Built with clean architecture using Dio for networking, local storage and dedicated controllers for each module.',
      technologies: [
        'Flutter',
        'Dart',
        'Dio',
        'GetX / Controllers',
        'REST API',
        'Barcode Scanner',
        'Local Storage',
      ],
      features: [
        'Food logging with barcode scanner',
        'Custom food creation & daily targets',
        'Nutrition dashboard + daily/weekly summary',
        'Weight tracking & progress photos',
        'Daily check-in system',
        'Habit tracking & session scheduling',
        'Exercise courses by category',
        'Achievements / Automatic Wins',
        'In-app chat & notifications',
        'Monthly prompts & motivational feedback',
      ],
      githubUrl: 'https://github.com/alihassandev786/status_alpha',
      // ← replace
      apkUrl:
          "https://drive.google.com/file/d/1qBt8PMieHcFJVRZncfLf0SHrqKpmRSzp/view?usp=drive_link",
      // ← Drive or GitHub Releases link
      imageAsset: 'assets/images/statusalpha.png',
    ),
    Project(
      id: '7',
      title: 'Quote Companion',
      shortDescription:
          'A professional quote management app for service businesses to create estimates, manage clients, calculate mileage costs and track quote history.',
      fullDescription:
          'Quote Companion helps service professionals create fast and accurate customer quotes with a clean workflow. Users can save and manage client history, build professional quotes, use a free calculator with base price and mileage costs, set custom mileage tiers, and track quote status (Pending, Sent, etc.). The app includes a client directory, saved services, notifications, profile management, help center, subscription plans for pro features, and secure authentication with OTP verification. Designed for contractors and service providers who need reliable quoting tools on the go.',
      technologies: [
        'Flutter',
        'Dart',
        'REST API',
        'HTTP',
        'Session Management',
      ],
      features: [
        'Create & manage professional quotes',
        'Client directory & customer history',
        'Free quote calculator with mileage',
        'Custom mileage tiers & rates',
        'Quote status tracking (Pending / Sent)',
        'Saved services library',
        'Notifications & help center',
        'Subscription / Pro features unlock',
        'Profile, security & password management',
        'Onboarding & OTP authentication',
      ],
      githubUrl: 'https://github.com/alihassandev786/Quote-Companion',
      // ← replace
      apkUrl:
          "https://drive.google.com/file/d/1VX0NUCvUiBwmrS69CyJtEHTzFc3aWIBX/view?usp=drive_link",
      // ← Drive or GitHub Releases link
      imageAsset: 'assets/images/quotecompanion.png',
    ),
    Project(
      id: '8',
      title: 'ATO Fitness',
      shortDescription:
          'A three-role fitness gym management app connecting Members, Trainers and Owners with session booking, QR check-ins, billing, store and real-time chat.',
      fullDescription:
          'ATO Fitness is an all-in-one gym management app for Members, Trainers and Owners. Members book sessions, check in via QR, chat, shop and manage billing. Trainers handle schedules and payments, while Owners run the in-app store. Fast, role-based and built for real gym workflows.',
      technologies: [
        'Flutter',
        'Dart',
        'GetX',
        'Dio',
        'HTTP',
        'Mobile Scanner (QR)',
        'Signature Capture',
      ],
      features: [
        'Three roles: Member, Trainer & Owner',
        'Membership management & billing history',
        'Session booking & calendar scheduling',
        'QR code scanning for check-in',
        'Digital signature & liability waiver',
        'Real-time chat (individual, group, support)',
        'In-app store (apparel, drinks, snacks)',
        'Trainer session summary & payment history',
        'Ratings & notifications system',
        'Role-based dashboards & profile management',
      ],
      githubUrl: 'https://github.com/alihassandev786/ATO-Fitness',
      // ← replace
      apkUrl:
          "https://drive.google.com/file/d/1sbNpR1aReYIRD11BQRwogUIK39ZmHJil/view?usp=drive_link",
      // ← Drive or GitHub Releases link
      imageAsset: 'assets/images/atofitness.png',
    ),
    Project(
      id: '9',
      title: 'Amora IT',
      shortDescription:
          'A dual-role beauty/service booking app where business owners set up their profile, services and portfolio while clients search, book appointments and manage their loyalty rewards.',
      fullDescription:
          'A sleek service-booking app for beauty pros and their clients. Owners set up their business, showcase services and portfolio, and manage bookings. Clients discover experts, book appointments in a few taps, leave reviews and earn loyalty rewards — all wrapped in a stylish glassmorphism UI.',
      technologies: [
        'Flutter',
        'Dart',
        'REST API',
        'GetX',
      ],
      features: [
        'Dual role: Business Owner & Client',
        'Business setup, services & portfolio management',
        'Appointment booking flow (book → review → confirm)',
        'Search & featured experts discovery',
        'Likes / favorites system',
        'Reviews & ratings (write & view)',
        'Wallet & loyalty card',
        'OTP-based authentication & password recovery',
        'Notifications for both roles',
        'Onboarding with glass-effect custom UI',
      ],
      githubUrl: 'https://github.com/alihassandev786/Amourait',
      // ← replace
      apkUrl:
          "https://drive.google.com/file/d/1BrLQxVx4ZGSzl-rWZcWUdaRVCAb9l22Q/view?usp=drive_link",
      // ← Drive or GitHub Releases link
      imageAsset: 'assets/images/amorait.png',
    ),
    Project(
      id: '10',
      title: 'Safia Teaching',
      shortDescription:
          'A dedicated spiritual reading app that renders a full PDF book with fast text search, bookmarks, table of contents and light/dark reading modes.',
      fullDescription:
          'Saifia Teachings is a custom PDF reader app built specifically for a spiritual book on Sufi meditation practices. It offers a distraction-free, immersive reading experience with tap-to-hide toolbars, adjustable screen dimming, and light/dark themes with position-preserving toggle. Readers can bookmark any page with auto-generated text snippets, jump to any topic via a smart table of contents, and run lightning-fast full-text search across the whole book with highlighted results and contextual preview snippets. Built with isolate-based background text extraction and disk caching for instant, smooth performance even on large documents.',
      technologies: [
        'Flutter',
        'Dart',
        'Crypto(SHA1caching)',
        'Path Provider',
        'Syncfusion PDF & PDF Viewer',
        'Shared Preferences',
        'Isolates (compute)',
        'Diacritic Text Normalization',
      ],
      features: [
        'Full PDF book reader with custom cropping/zoom',
        'Fast full-text search with highlighted matches',
        'Smart table of contents with page-jump navigation',
        'Bookmarking with auto text snippets',
        'Light/Dark mode with reading-position preserved',
        'Adjustable screen brightness/dimming with auto mode',
        'Text selection with copy & translate',
        'Background pre-caching for instant page loads',
        'Roman numeral & printed-page mapping for preface',
        'Tap-to-hide immersive toolbar UI',
      ],
      githubUrl: 'https://github.com/alihassandev786/Safia-Teaching',
      // ← replace
      apkUrl:
          "https://drive.google.com/file/d/1h1AXBZz87tLImdLkeWV6VAtYdtBzTr7R/view?usp=drive_link",
      imageAsset: 'assets/images/safiateaching.png',
    ),
    Project(
      id: '11',
      title: 'Bravo app',
      shortDescription:
          'A peer-to-peer car rental platform where users can rent cars instantly and car owners can list their vehicles to earn money.',
      fullDescription:
          'Bravo is a complete car-sharing and rental marketplace that connects people who need a car with owners who want to earn from their vehicles. Users can browse nearby cars, filter by features, view details on a map, book instantly with calendar availability, chat with owners, make secure payments and leave ratings. Car owners (business side) can complete verification, list cars with features (AC, GPS, Bluetooth etc.), manage bookings, chat with renters and track earnings. The app includes driver license upload, approval-to-drive flow, favorites, notifications, profile management and a clean dual-role experience for renters and owners.',
      technologies: [
        'Flutter',
        'Dart',
        'REST API',
        'File Picker',
        'Maps / Location',
      ],
      features: [
        'Dual role: Renter & Car Owner / Business',
        'Browse & filter nearby cars',
        'Instant booking with calendar availability',
        'Car listing with features (AC, GPS, Bluetooth etc.)',
        'In-app chat between renter & owner',
        'Secure payments & ratings',
        'Driver license upload & verification',
        'Favorites, notifications & profile management',
        'Map overview of car locations',
        'Business dashboard for bookings & earnings',
      ],
      githubUrl: 'https://github.com/alihassandev786/Bravo',
      // ← replace
      apkUrl:
          "https://drive.google.com/file/d/1A9Y-Xv1ma9mtMPF4Q8H0rB70bzTrjfWf/view?usp=drive_link",
      imageAsset: 'assets/images/bravo.png',
    ),
  ];

  static List<Project> get featured => all.where((p) => p.isFeatured).toList();
}
