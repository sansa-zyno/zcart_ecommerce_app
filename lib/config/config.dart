import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:zcart/helper/get_color_from.hex.dart';

class MyConfig {
  static const String appName = "My Ecommerce App";
  static const String appUrl = "https://your_url";
  static const String appApiUrl = 'https://your_url/api/';

  /// APP COLORS
  static const Color primaryColor = Colors.teal;
  static const Color accentColor = Color(0xff921006);

  ///App Gradient Colors
  static final Color gradientColor1 = HexColor("#B12704");
  static final Color gradientColor2 = HexColor("#F75463");

  static Widget loadingIndicator({
    required Color color,
    required Duration duration,
    required double size,
  }) =>
      SpinKitRing(color: color, size: size, duration: duration);

  /// FACEBOOK LOGIN
  static const bool isFacebookLoginActive = true;

  /// GOOGLE LOGIN
  static const bool isGoogleLoginActive = true;

  /// APPLE LOGIN
  static const bool isAppleLoginActive = true;

  // Theme
  static const bool isDynamicThemeActive = true;

  ///[Payment gateway API key]
  static const String zcartApiKey = "your_api_key";
  static const String zcartSecretKey = "your_secret_key";
  static const String zcartIV = "your_iv";

  /// Dont change the code below
  MyConfig._();
}
