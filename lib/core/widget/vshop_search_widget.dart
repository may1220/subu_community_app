import 'package:flutter/material.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/space_divider.dart';

class VShopSearchForm extends StatelessWidget {
  final bool? withQr;
  final String? Function(String?)? validator;
  final Function(String)? onFieldSubmitted;
  final Function()? onQRButtonClick;
  final Function()? onClearText;
  final TextEditingController controller;
  final String? hintText;

  const VShopSearchForm({
    Key? key,
    this.withQr = false,
    this.onFieldSubmitted,
    this.onQRButtonClick,
    required this.controller,
    this.validator,
    this.hintText,
    this.onClearText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.tertiaryContainer,
          borderRadius: BorderRadius.circular(25)),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.search,
                color: Theme.of(context).colorScheme.primary),
            onPressed: () {
              if (controller.text.isNotEmpty) {
                onFieldSubmitted == null
                    ? null
                    : onFieldSubmitted!(controller.text);
              }
            },
          ),
          Expanded(
            child: TextFormField(
              controller: controller,
              keyboardType: TextInputType.text,
              cursorColor: Theme.of(context).colorScheme.onSurfaceVariant,
              style: context.bodyLarge!.copyWith(
                fontWeight: FontWeightManager.normal,
              ),
              decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 10,
                  ),
                  hintText: hintText ?? 'Search',
                  hintStyle: context.bodyLarge!.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant),
                  prefixIconColor: AppColors.primaryColor,
                  border: InputBorder.none),
              onFieldSubmitted: ((value) {
                if (value.isNotEmpty) {
                  onFieldSubmitted == null ? null : onFieldSubmitted!(value);
                }
              }),
              onChanged: (value) {
                if (value.isEmpty) {
                  onClearText == null ? null : onClearText!();
                }
              },
            ),
          ),
          HorizontalSpaceDivider(8),
          withQr!
              ? IconButton(
                  icon: Icon(Icons.qr_code,
                      color: Theme.of(context).colorScheme.primary),
                  onPressed: onQRButtonClick,
                )
              : SizedBox(),
        ],
      ),
    );
  }
}
