import 'package:flutter/material.dart';
import 'package:vshop/core/utils/util.dart';

class VShopDropDownButton extends StatefulWidget {
  final DropDownType type;
  final void Function(String?) onChanged;
  final List<String> menuItems;
  final double? verticlePadding;
  final double? horizontalPadding;
  const VShopDropDownButton({
    Key? key,
    required this.menuItems,
    this.type = DropDownType.large,
    this.horizontalPadding,
    this.verticlePadding,
    required this.onChanged,
  }) : super(key: key);

  @override
  State<VShopDropDownButton> createState() => _VShopDropDownButtonState();
}

class _VShopDropDownButtonState extends State<VShopDropDownButton> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
        isExpanded: true,
        borderRadius: BorderRadius.circular(25),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
              vertical: widget.type == DropDownType.large ? 14 : 4,
              horizontal: 12.0),
          focusedBorder: OutlineInputBorder(
              borderSide:
                  BorderSide(color: Theme.of(context).colorScheme.outline),
              borderRadius: const BorderRadius.all(Radius.circular(60.0))),
          enabledBorder: OutlineInputBorder(
              borderSide:
                  BorderSide(color: Theme.of(context).colorScheme.outline),
              borderRadius: const BorderRadius.all(Radius.circular(60.0))),
          border: OutlineInputBorder(
              borderSide:
                  BorderSide(color: Theme.of(context).colorScheme.outline),
              borderRadius: const BorderRadius.all(Radius.circular(60.0))),
        ),
        hint: Text(widget.menuItems.first),
        items: widget.menuItems
            .map((e) => DropdownMenuItem(
                value: e,
                child: Text(e,
                    style: widget.type == DropDownType.large
                        ? context.vshop20
                        : context.bodyLarge)))
            .toList(),
        onChanged: (value) {
          widget.onChanged(value);
        });
  }
}
