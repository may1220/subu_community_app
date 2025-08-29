import 'package:flutter/material.dart';
import 'package:vshop/core/utils/util.dart';

class VShopThemeButton extends StatelessWidget {
  final String? name;
  final Color? color;
  final TextStyle? textStyle;
  final double? width;
  final double? height;
  final bool? loading;
  final Widget? child;

  final ButtonType? buttonType;
  final VoidCallback onPressed;

  const VShopThemeButton(
      {Key? key,
      this.child,
      this.width,
      this.height,
      this.buttonType = ButtonType.fill,
      required this.onPressed,
      this.color,
      this.loading = false,
      required this.name,
      this.textStyle})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    switch (buttonType) {
      case ButtonType.fill:
        return AnimatedContainer(
          width: width ?? (loading! ? 65 : MediaQuery.of(context).size.width),
          height: height ?? 50,
          duration: const Duration(milliseconds: 300),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(80.0),
              ),
              backgroundColor: Theme.of(context).colorScheme.primary,
            ),
            onPressed: loading! ? null : onPressed,
            child: loading!
                ? const SizedBox(
                    height: 15,
                    width: 15,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                    ))
                : Text(name!, style: textStyle ?? context.buttonText!),
          ),
        );
      case ButtonType.text:
        return SizedBox(
            width: width,
            height: height ?? 50,
            child: TextButton(
              onPressed: loading! ? null : onPressed,
              child: !loading!
                  ? Text(name!,
                      style: textStyle ??
                          context.buttonText!.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          ))
                  : const SizedBox(
                      height: 15,
                      width: 15,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                      )),
            ));
      case ButtonType.outline:
        return AnimatedContainer(
          width: width ?? (loading! ? 50 : MediaQuery.of(context).size.width),
          height: height ?? 50,
          duration: const Duration(milliseconds: 300),
          child: OutlinedButton(
            style: ElevatedButton.styleFrom(
                side: BorderSide(color: context.colorScheme.primary),
                shape: StadiumBorder(side: BorderSide.none)),
            onPressed: loading! ? null : onPressed,
            child: loading!
                ? const SizedBox(
                    height: 15,
                    width: 15,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                    ))
                : Text(name!,
                    style: textStyle ??
                        context.buttonText!
                            .toColor(color: context.colorScheme.primary)),
          ),
        );

      default:
        return AnimatedContainer(
          width: width ?? (loading! ? 50 : MediaQuery.of(context).size.width),
          height: height ?? 50,
          duration: const Duration(milliseconds: 300),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(80.0),
              ),
              backgroundColor: Theme.of(context).colorScheme.primary,
            ),
            onPressed: loading! ? null : onPressed,
            child: loading!
                ? const SizedBox(
                    height: 15,
                    width: 15,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                    ))
                : Text(name!, style: textStyle ?? context.buttonText!),
          ),
        );
    }
  }
}
