import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'core/utils/util.dart';

enum Flavor {
  DEV,
  STAGING,
  PROD,
}

class F {
  static Flavor? appFlavor;

  static String get name => appFlavor?.name ?? '';

  static String get title {
    switch (appFlavor) {
      case Flavor.DEV:
        return 'Tun Yat Community Dev';
      case Flavor.STAGING:
        return 'Tun Yat Community Staging';
      case Flavor.PROD:
        return 'Tun Yat Community';
      default:
        return 'title';
    }
  }

  static String get fileName {
    switch (appFlavor) {
      case Flavor.DEV:
        return '.env.development';
      case Flavor.STAGING:
        return '.env.staging';
      case Flavor.PROD:
        return '.env';
      default:
        return '.env';
    }
  }

  static String get apiUrl {
    return dotenv.get(Constants.baseUrl, fallback: 'URL not found');
  }

  static String get imageUrl {
    return dotenv.get(Constants.imageUrl, fallback: 'URL not found');
  }

  static String get weatherApiUrl {
    return dotenv.get(Constants.weatherApiUrl, fallback: 'URL not found');
  }

  static String get weatherAppId {
    return dotenv.get(Constants.weatherAppId, fallback: 'URL not found');
  }

  static String get encryptKey {
    return dotenv.get(Constants.encryptKey,
        fallback: 'Encrypted key not found');
  }

  static String get fcmWebToken {
    return dotenv.get(Constants.fcmWebToken,
        fallback: 'FCMWeb token not found');
  }
}
