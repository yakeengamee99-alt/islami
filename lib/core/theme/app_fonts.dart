import 'package:flutter/painting.dart';
import 'package:islami/core/theme/app_colors.dart';

TextStyle titleLarge({double? size, FontWeight? weight, Color? colors}) {
  return TextStyle(
    fontSize: size ?? 28,
    fontWeight: weight ?? .bold,
    color: colors ?? AppColors.white,

    fontFamily: "janna",
  );
}

TextStyle titleMedium({double? size, FontWeight? weight, Color? colors}) {
  return TextStyle(
    fontSize: size ?? 24,
    fontWeight: weight ?? .bold,
    color: colors ?? AppColors.white,

    fontFamily: "janna",
  );
}

TextStyle titleSmall({double? size, FontWeight? weight, Color? colors}) {
  return TextStyle(
    fontSize: size ?? 20,
    fontWeight: weight ?? .bold,
    color: colors ?? AppColors.white,

    fontFamily: "janna",
  );
}

TextStyle labelLarge({double? size, FontWeight? weight, Color? colors}) {
  return TextStyle(
    fontSize: size ?? 20,
    fontWeight: weight ?? .normal,
    color: colors ?? AppColors.white,

    fontFamily: "janna",
  );
}

TextStyle labelMedium({double? size, FontWeight? weight, Color? colors}) {
  return TextStyle(
    fontSize: size ?? 16,
    fontWeight: weight ?? .normal,
    color: colors ?? AppColors.white,

    fontFamily: "janna",
  );
}

TextStyle labelSmall({double? size, FontWeight? weight, Color? colors}) {
  return TextStyle(
    fontSize: size ?? 14,
    fontWeight: weight ?? .normal,
    color: colors ?? AppColors.white,

    fontFamily: "janna",
  );
}

TextStyle bodyLarge({double? size, FontWeight? weight, Color? colors}) {
  return TextStyle(
    fontSize: size ?? 16,
    fontWeight: weight ?? .bold,
    color: colors ?? AppColors.white,

    fontFamily: "janna",
  );
}

TextStyle bodyMedium({double? size, FontWeight? weight, Color? colors}) {
  return TextStyle(
    fontSize: size ?? 14,
    fontWeight: weight ?? .bold,
    color: colors ?? AppColors.white,

    fontFamily: "janna",
  );
}

TextStyle bodySmall({double? size, FontWeight? weight, Color? colors}) {
  return TextStyle(
    fontSize: size ?? 12,
    fontWeight: weight ?? .bold,
    color: colors ?? AppColors.white,

    fontFamily: "janna",
  );
}
