/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/widgets.dart';

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/credit.png
  AssetGenImage get credit => const AssetGenImage('assets/icons/credit.png');

  /// File path: assets/icons/pointOut.png
  AssetGenImage get pointOut =>
      const AssetGenImage('assets/icons/pointOut.png');

  /// File path: assets/icons/warning.svg
  String get warning => 'assets/icons/warning.svg';

  /// List of all assets
  List<dynamic> get values => [credit, pointOut, warning];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/badge.png
  AssetGenImage get badge => const AssetGenImage('assets/images/badge.png');

  /// File path: assets/images/callcenterGirl.png
  AssetGenImage get callcenterGirl =>
      const AssetGenImage('assets/images/callcenterGirl.png');

  /// File path: assets/images/confirm.png
  AssetGenImage get confirm => const AssetGenImage('assets/images/confirm.png');

  /// File path: assets/images/empty.png
  AssetGenImage get empty => const AssetGenImage('assets/images/empty.png');

  /// File path: assets/images/no_data.png
  AssetGenImage get noData => const AssetGenImage('assets/images/no_data.png');

  /// File path: assets/images/not_found.png
  AssetGenImage get notFound =>
      const AssetGenImage('assets/images/not_found.png');

  /// File path: assets/images/original.png
  AssetGenImage get original =>
      const AssetGenImage('assets/images/original.png');

  /// File path: assets/images/paid.png
  AssetGenImage get paid => const AssetGenImage('assets/images/paid.png');

  /// File path: assets/images/person.png
  AssetGenImage get person => const AssetGenImage('assets/images/person.png');

  /// File path: assets/images/sign.png
  AssetGenImage get sign => const AssetGenImage('assets/images/sign.png');

  /// File path: assets/images/signal.png
  AssetGenImage get signal => const AssetGenImage('assets/images/signal.png');

  /// File path: assets/images/something_wrong.png
  AssetGenImage get somethingWrong =>
      const AssetGenImage('assets/images/something_wrong.png');

  /// File path: assets/images/splash.png
  AssetGenImage get splash => const AssetGenImage('assets/images/splash.png');

  /// File path: assets/images/thumbnail.jpg
  AssetGenImage get thumbnail =>
      const AssetGenImage('assets/images/thumbnail.jpg');

  /// File path: assets/images/tunyatlogo.png
  AssetGenImage get tunyatlogo =>
      const AssetGenImage('assets/images/tunyatlogo.png');

  /// File path: assets/images/warning.png
  AssetGenImage get warning => const AssetGenImage('assets/images/warning.png');

  /// List of all assets
  List<AssetGenImage> get values => [
        badge,
        callcenterGirl,
        confirm,
        empty,
        noData,
        notFound,
        original,
        paid,
        person,
        sign,
        signal,
        somethingWrong,
        splash,
        thumbnail,
        tunyatlogo,
        warning
      ];
}

class $AssetsKeyGen {
  const $AssetsKeyGen();

  /// File path: assets/key/public_key.pem
  String get publicKey => 'assets/key/public_key.pem';

  /// List of all assets
  List<String> get values => [publicKey];
}

class Assets {
  Assets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsKeyGen key = $AssetsKeyGen();
}

class AssetGenImage {
  const AssetGenImage(this._assetName);

  final String _assetName;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = false,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.low,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({
    AssetBundle? bundle,
    String? package,
  }) {
    return AssetImage(
      _assetName,
      bundle: bundle,
      package: package,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
