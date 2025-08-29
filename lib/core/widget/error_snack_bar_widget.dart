import 'package:flutter/material.dart';
import 'package:vshop/core/utils/util.dart';

enum SnackBarType { success, error }

void showSnackBar(BuildContext context,
    {required String message, SnackBarType? type = SnackBarType.error}) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      backgroundColor: type == SnackBarType.success
          ? AppColors.successColor
          : Theme.of(context).colorScheme.error,
      content: Text(
        message,
        style: TextStyle(color: Theme.of(context).colorScheme.onError),
      )));
}
