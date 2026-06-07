import '../models/project_model.dart';

class ProjectsData {
  static const List<Project> projects = [
    Project(
      title: 'CratCash',
      category: 'FinTech Platform',
      description:
          'Leading development of a state-of-the-art digital payments and financial services platform (Under Development). CratCash is designed to explore next-generation mobile banking, including secure NFC payments, smart savings, and instant cryptocurrency and fiat transfers, backed by face verification security.',
      features: [
        'Implemented face verification using Google ML Kit & TFLite.',
        'Integrated NFC Tap-to-Pay for contactless transactions.',
        'Added accessibility features (Text-to-Speech).',
        'Developed C# ASP.NET Core backend REST APIs.',
      ],
      tags: ['Flutter', 'Kotlin', 'C#', 'ASP.NET Core', 'ML Kit', 'TFLite', 'NFC'],
      imagePath: 'assets/projects/cratcash_web.png',
      screenshots: null,
      isWorkInProgress: true,
    ),
    Project(
      title: 'SekiApp',
      category: 'Digital Exchange Platform',
      description:
          'A comprehensive digital asset exchange and lifestyle platform engineered by Wiseki Technologies. SekiApp serves as an all-in-one hub allowing users to seamlessly store, buy, sell, and swap cryptocurrencies (Bitcoin, Ethereum, USDT, USDC, XRP) with instant fiat payouts to Naira, trade over 200 categories of gift cards, generate virtual dollar cards for international purchases, and pay utility bills.',
      features: [
        'Integrated secure blockchain payment gateways for rapid cryptocurrency transactions and swaps.',
        'Supported exchange of over 200 categories of gift cards with instant Naira cashout.',
        'Engineered virtual credit card issuing infrastructure (Visa and Mastercard) for international web transactions.',
        'Embedded KYC client verification powered by MetaMap.',
        'Implemented utility bill payment APIs for airtime, data, and power grids.',
        'Integrated OneSignal notification systems and Intercom live customer service.',
      ],
      tags: ['Flutter', 'Node.js', 'MetaMap', 'OneSignal', 'Intercom', 'Blockchain APIs', 'Virtual Cards'],
      projectUrl: 'https://www.sekiapp.com/',
      androidUrl: 'https://play.google.com/store/apps/details?id=com.wiseki.sekiapp',
      iosUrl: 'https://apps.apple.com/ng/app/sekiapp/id1622624126',
      imagePath: 'assets/projects/sekiapp_web.png',
      screenshots: null,
    ),
    Project(
      title: 'Plug.ng',
      category: 'Bills Payment Platform',
      description:
          'A comprehensive utility billing and payments platform serving as a seamless plug for digital financial services. Users can buy airtime, top-up data, pay electricity bills, renew TV subscriptions, purchase exam scratch cards (WAEC), book event tickets, and generate secure virtual dollar cards for international payments, all with lightning-fast transactions and competitive rates.',
      features: [
        'Integrated payment gateways for rapid airtime top-ups, data subscriptions, and cable TV renewals.',
        'Created widgets for electricity billing, utility systems, and WAEC exam card issuance.',
        'Built ticketing transaction flows for booking local events and shows.',
        'Designed secure virtual card issuing services (Visa and Mastercard) for international web purchases.',
        'Optimized mobile performance and reduced transaction load times.',
      ],
      tags: ['Flutter', 'REST APIs', 'Firebase', 'State Management', 'Virtual Cards', 'Utility APIs'],
      projectUrl: 'https://plug.ng/',
      androidUrl: 'https://play.google.com/store/apps/details?id=com.plugdot.plugng&pli=1',
      iosUrl: 'https://apps.apple.com/us/app/plug-ng-data-airtime-cards/id6745476904',
      imagePath: 'assets/projects/plug_web.png',
      screenshots: null,
    ),
    Project(
      title: 'ShopNig',
      category: 'E-Commerce Platform',
      description:
          'A next-generation multi-vendor e-commerce platform and consumer marketplace powered by Wiseki. ShopNig connects buyers with a vast directory of consumer goods, gadgets, smart home appliances, and accessories, supporting nationwide delivery networks, online wallet checkout systems, and secure transaction workflows.',
      features: [
        'Integrated payment processors (Flutterwave) and secure customer checkout systems.',
        'Designed intuitive catalog navigation, dynamic product filtering, and multi-vendor inventory flows.',
        'Optimized asset storage and high-resolution product image load times.',
        'Created unified tracking and logistics gateways for nationwide delivery.',
      ],
      tags: ['Flutter', 'Flutterwave', 'E-Commerce', 'State Management', 'Inventory Flow'],
      projectUrl: 'https://shopnig.com/',
      androidUrl: 'https://play.google.com/store/apps/details?id=com.wiseki.shopnig&hl=en-US',
      imagePath: 'assets/projects/shopnig_web.png',
      screenshots: null,
    ),
    Project(
      title: 'SiteVisi',
      category: 'Property Inspection',
      description:
          'A cross-platform construction site management and real-time monitoring application engineered from a single codebase. SiteVisi enables project managers and construction supervisors to track on-site activities clearly using geo-location tagged pictures, comprehensive analytics, and project progress reporting.',
      features: [
        'Built responsive layouts adapting smoothly across Android, iOS, and Web platforms.',
        'Implemented geo-location photo logging and real-time database synchronization.',
        'Applied clean architecture principles for maximum scaling and maintainability.',
        'Engineered offline logging support to function seamlessly on low-end on-site devices.',
      ],
      tags: ['Flutter', 'Clean Architecture', 'Real-time Database', 'Responsive UI'],
      projectUrl: 'https://sitevisi.com/',
      androidUrl: 'https://play.google.com/store/apps/details?id=com.sitevisi.app',
      imagePath: 'assets/projects/sitevisi_web.png',
      screenshots: null,
    ),
  ];
}
