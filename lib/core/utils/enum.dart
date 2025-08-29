import 'package:flutter/material.dart';

import 'resources/app_colors.dart';

enum AppbarType { dialog, normal }

enum ButtonType { text, fill, outline }

enum TextFieldType { fill, outline, nrc6digit }

enum NotiFicationType { info, warning, error, success }

enum DropDownType { small, large }

enum DialogType { error, success }

IconData getNotificationIconData(String? type) {
  IconData iconData;
  if (type == NotiFicationType.info.name) {
    iconData = Icons.mail_outline_rounded;
  } else if (type == NotiFicationType.warning.name) {
    iconData = Icons.warning_amber_rounded;
  } else if (type == NotiFicationType.error.name) {
    iconData = Icons.cancel_outlined;
  } else if (type == NotiFicationType.success.name) {
    iconData = Icons.check_circle_outline_outlined;
  } else {
    iconData = Icons.warning_amber_rounded;
  }
  return iconData;
}

Color getNotificationColor(String? type) {
  Color color;
  if (type == NotiFicationType.info.name) {
    color = AppColors.informationColor;
  } else if (type == NotiFicationType.warning.name) {
    color = AppColors.warningColor;
  } else if (type == NotiFicationType.error.name) {
    color = AppColors.errorColor;
  } else if (type == NotiFicationType.success.name) {
    color = AppColors.successColor;
  } else {
    color = AppColors.informationColor;
  }

  return color;
}
