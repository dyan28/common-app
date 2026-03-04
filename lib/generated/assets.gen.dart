/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsFontsGen {
  const $AssetsFontsGen();

  /// File path: assets/fonts/Sf_Pro_Display_Medium.otf
  String get sfProDisplayMedium => 'assets/fonts/Sf_Pro_Display_Medium.otf';

  /// File path: assets/fonts/Sf_Pro_Display_Regular.otf
  String get sfProDisplayRegular => 'assets/fonts/Sf_Pro_Display_Regular.otf';

  /// List of all assets
  List<String> get values => [sfProDisplayMedium, sfProDisplayRegular];
}

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/ic_attachment.svg
  SvgGenImage get icAttachment =>
      const SvgGenImage('assets/icons/ic_attachment.svg');

  /// File path: assets/icons/ic_back_ios.svg
  SvgGenImage get icBackIos =>
      const SvgGenImage('assets/icons/ic_back_ios.svg');

  /// File path: assets/icons/ic_image.svg
  SvgGenImage get icImage => const SvgGenImage('assets/icons/ic_image.svg');

  /// File path: assets/icons/ic_online.svg
  SvgGenImage get icOnline => const SvgGenImage('assets/icons/ic_online.svg');

  /// File path: assets/icons/ic_phone.svg
  SvgGenImage get icPhone => const SvgGenImage('assets/icons/ic_phone.svg');

  /// File path: assets/icons/ic_search.svg
  SvgGenImage get icSearch => const SvgGenImage('assets/icons/ic_search.svg');

  /// File path: assets/icons/ic_send.svg
  SvgGenImage get icSend => const SvgGenImage('assets/icons/ic_send.svg');

  /// File path: assets/icons/ic_smile.svg
  SvgGenImage get icSmile => const SvgGenImage('assets/icons/ic_smile.svg');

  /// File path: assets/icons/ic_voice.svg
  SvgGenImage get icVoice => const SvgGenImage('assets/icons/ic_voice.svg');

  /// File path: assets/icons/ic_voice_play.svg
  SvgGenImage get icVoicePlay =>
      const SvgGenImage('assets/icons/ic_voice_play.svg');

  /// List of all assets
  List<SvgGenImage> get values => [
        icAttachment,
        icBackIos,
        icImage,
        icOnline,
        icPhone,
        icSearch,
        icSend,
        icSmile,
        icVoice,
        icVoicePlay
      ];
}

class Assets {
  const Assets._();

  static const $AssetsFontsGen fonts = $AssetsFontsGen();
  static const $AssetsIconsGen icons = $AssetsIconsGen();
}

class SvgGenImage {
  const SvgGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
  }) : _isVecFormat = false;

  const SvgGenImage.vec(
    this._assetName, {
    this.size,
    this.flavors = const {},
  }) : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter: colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
