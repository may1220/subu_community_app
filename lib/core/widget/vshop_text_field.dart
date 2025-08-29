import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/util.dart';

class VShopTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextFieldType? type;
  final String name;
  final TextInputType keyboardType;
  final bool? showLabel;
  final Function(String)? onFieldSubmitted;
  final double? verticlePadding;
  final double? horizontalPadding;
  final FocusNode? focusNode;
  final List<TextInputFormatter>? inputFormatters;

  const VShopTextFormField({
    Key? key,
    this.focusNode,
    this.type = TextFieldType.fill,
    this.onFieldSubmitted,
    this.horizontalPadding,
    this.verticlePadding,
    this.showLabel = true,
    required this.controller,
    this.validator,
    this.inputFormatters,
    required this.name,
    required this.keyboardType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: focusNode,
      inputFormatters: inputFormatters ??
          [
            LengthLimitingTextInputFormatter(
                type == TextFieldType.nrc6digit ? 6 : null),
          ],
      controller: controller,
      validator: validator,
      style: type == TextFieldType.nrc6digit
          ? const TextStyle(letterSpacing: 10)
          : context.bodyLarge!.toNormal,
      //autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        label: showLabel!
            ? Text(
                name,
                style: context.vshop20!
                    .copyWith(color: context.colorScheme.onSurfaceVariant),
              )
            : null,
        hintText: name,
        hintStyle: TextStyle(
            color: context.colorScheme.onSurface.withOpacity(0.5),
            fontWeight: FontWeightManager.normal),
        filled: type == TextFieldType.fill,
        fillColor: context.colorScheme.tertiaryContainer,
        contentPadding: EdgeInsets.symmetric(
            vertical: verticlePadding ?? 14,
            horizontal: horizontalPadding ?? 22),
        focusedBorder: OutlineInputBorder(
            borderSide:
                BorderSide(color: context.colorScheme.tertiaryContainer),
            borderRadius: const BorderRadius.all(Radius.circular(80.0))),
        enabledBorder: OutlineInputBorder(
            borderSide:
                BorderSide(color: context.colorScheme.tertiaryContainer),
            borderRadius: const BorderRadius.all(Radius.circular(80.0))),
        border: OutlineInputBorder(
            borderSide:
                BorderSide(color: context.colorScheme.tertiaryContainer),
            borderRadius: const BorderRadius.all(Radius.circular(80.0))),
      ),
      keyboardType: keyboardType,
      cursorColor: Colors.grey.shade600,
      onFieldSubmitted: onFieldSubmitted,
    );
  }
}
