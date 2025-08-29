import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/core/widget/confirm_dialog.dart';
import 'package:vshop/core/widget/error_snack_bar_widget.dart';

void showServerErrorAlert(BuildContext context, Failure failure) {
  if (failure is UserDeactivateFailure) {
    showConfirmDialog(
      context: context,
      '${failure.props.first}',
      '${failure.props.last}',
      onPressedOK: () {
        context.pop();
      },
    );
  } else if (failure is LoginAttemptExceedFailure) {
    showConfirmDialog(
        context: context,
        'Attempt Exceed',
        '${failure.props.last}', onPressedOK: () {
      context.pop();
    }, dismissable: false);
  } else {
    showSnackBar(context, message: failure.props.last.toString());
  }
}
