import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/vshop_constrained_box.dart';

class VShopPinWidget extends StatelessWidget {
  const VShopPinWidget(
      {Key? key,
      required this.textPinController,
      required this.validator,
      this.onChanged,
      this.onSubmitted,
      this.focusNode,
      this.textInputAction,
      this.onCompleted})
      : super(key: key);
  final TextInputAction? textInputAction;
  final TextEditingController textPinController;
  final Function(String?)? onChanged;
  final Function(String?)? onSubmitted;
  final FocusNode? focusNode;

  final Function(String?)? onCompleted;
  final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return VShopConstrainedBox(
      child: Pinput(
        controller: textPinController,
        textInputAction: textInputAction,
        focusNode: focusNode,
        onCompleted: onCompleted,
        onChanged: onChanged,
        validator: validator,
        closeKeyboardWhenCompleted: false,
        focusedPinTheme: PinTheme(
          width: 50,
          height: 50,
          textStyle: context.vshop20,
          decoration: BoxDecoration(
            color: context.colorScheme.secondary,
            borderRadius: BorderRadius.circular(50),
          ),
        ),
        errorPinTheme: PinTheme(
          width: 50,
          height: 50,
          textStyle: context.vshop20,
          decoration: BoxDecoration(
            color: context.colorScheme.tertiaryContainer,
            border: Border.all(
              color: context.colorScheme.error,
            ),
            borderRadius: BorderRadius.circular(50),
          ),
        ),
        onSubmitted: onSubmitted,
        obscureText: true,
        obscuringCharacter: '*',
        keyboardType: TextInputType.number,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        length: 6,
        errorBuilder: (errorText, pin) {
          return Padding(
            padding: const EdgeInsets.only(top: 8.0, left: 32),
            child: Text('$errorText',
                style: context.bodySmall!
                    .copyWith(color: Theme.of(context).colorScheme.error)),
          );
        },
        defaultPinTheme: PinTheme(
          width: 50,
          height: 50,
          textStyle: context.vshop20,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.tertiaryContainer,
            borderRadius: BorderRadius.circular(50),
          ),
        ),
      ),
    );
  }
}
