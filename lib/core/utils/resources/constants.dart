import 'package:easy_localization/easy_localization.dart';

class Constants {
  static String dart = "Dark";
  static String light = "Light";
  static String appTheme = "Theme";
  static String systemDefault = "System default";

  static String appTitle = "SuBuu-Community";
  static String hotLineNumber = '09404067011';

  ///for .env key
  static String baseUrl = 'API_URL';
  static String imageUrl = 'IMAGE_URL';
  static String weatherApiUrl = 'WEATHER_API_URL';
  static String weatherAppId = 'WEATHER_APP_ID';
  static String fcmWebToken = "FCM_WEB_TOKEN";

  static String encryptKey = "ENCRYPT_KEY";
  static String userBox = "login_user";

  static String shops = 'Shops';
  static String notifications = 'Notifications'.tr();
  static String more = 'More';

  static String search = "Search";
  static String login = "Login";
  static String phoneNumber = "Phone Number";
  static String pin = "PIN";
  static String forgetPin = "Forget PIN";
  static String callHotLine = "Call HotLine";
  static String changePIN = "Change PIN";

  static String getWeatherImage(String text) {
    return "http://openweathermap.org/img/wn/$text@4x.png";
  }
}
