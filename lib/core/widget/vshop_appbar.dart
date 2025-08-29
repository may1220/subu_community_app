import 'package:flutter/material.dart';
import 'package:vshop/core/utils/util.dart';

class VShopAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final Widget? subTitle;
  final bool? centerTitle;
  final List<Widget>? actions;
  final Widget? leading;
  final double? height;
  final AppbarType? type;
  final Color? backgroundColor;
  final Function()? onBackPressed;

  const VShopAppBar(
      {Key? key,
      required this.title,
      this.subTitle,
      this.backgroundColor,
      this.centerTitle,
      this.onBackPressed,
      this.actions,
      this.type = AppbarType.normal,
      this.height = kToolbarHeight,
      this.leading})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ModalRoute<dynamic>? parentRoute = ModalRoute.of(context);
    final bool useCloseButton =
        parentRoute is PageRoute<dynamic> && parentRoute.fullscreenDialog;

    Widget? leadIcon = leading;

    if (parentRoute?.impliesAppBarDismissal ?? false) {
      leadIcon = useCloseButton
          ? const SizedBox()
          : BackButton(
              onPressed: onBackPressed,
            );
    }

    if (leading != null) {
      leadIcon = ConstrainedBox(
        constraints: const BoxConstraints.tightFor(width: kToolbarHeight),
        child: leading!,
      );
    }

    //define for center title
    bool _getEffectiveCenterTitle(ThemeData theme) {
      bool platformCenter() {
        switch (theme.platform) {
          case TargetPlatform.android:
          case TargetPlatform.fuchsia:
          case TargetPlatform.linux:
          case TargetPlatform.windows:
            return false;
          case TargetPlatform.iOS:
          case TargetPlatform.macOS:
            return actions == null || actions!.length < 2;
        }
      }

      return centerTitle ?? theme.appBarTheme.centerTitle ?? platformCenter();
    }

    bool center = _getEffectiveCenterTitle(Theme.of(context));

    //define and arrange for action widget list
    Widget? action;

    if (useCloseButton) {
      center = useCloseButton;
      action = useCloseButton
          ? CloseButton(
              onPressed: onBackPressed,
            )
          : const SizedBox();
    } else {
      if (actions != null && actions!.isNotEmpty) {
        // assert(useCloseButton && actions!.isNotEmpty,
        //     "Action widgets can't be use at dialog mode");
        // List<Widget>? actionsWidgetList = actions!
        //     .map((widget) => ConstrainedBox(
        //           constraints:
        //               const BoxConstraints.tightFor(width: kToolbarHeight),
        //           child: widget,
        //         ))
        //     .toList();
        // action = Row(
        //   mainAxisSize: MainAxisSize.min,
        //   crossAxisAlignment: CrossAxisAlignment.center,
        //   children: actionsWidgetList,
        // );
        action = Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: actions!,
        );
      }
    }

    //define for subtitle
    Widget? subTitleWidget;
    if (subTitle != null) {
      subTitleWidget = subTitle;
    }

    //define for app bar with navigation tool bar :: reference at official app bar
    Widget appbar = NavigationToolbar(
      middle: type == AppbarType.normal
          ? Column(
              crossAxisAlignment:
                  center ? CrossAxisAlignment.center : CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                title!,
                subTitleWidget ?? const SizedBox(),
              ],
            )
          : const SizedBox(),
      leading: leadIcon,
      trailing: action,
      centerMiddle: center,
    );

    if (type == AppbarType.dialog) {
      appbar = Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Flexible(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: height ?? kToolbarHeight),
              child: appbar,
            ),
          ),
          PreferredSize(
            preferredSize: const Size(double.infinity, 1),
            child: Center(child: title),
          ),
        ],
      );
    }

    appbar = SafeArea(
        child: Align(
      alignment: Alignment.topCenter,
      child: appbar,
    ));

    return Material(
      color: backgroundColor ?? Theme.of(context).colorScheme.background,
      child: Semantics(
        explicitChildNodes: true,
        child: appbar,
      ),
    );
  }

  @override
  Size get preferredSize => Size(
      double.infinity,
      type == AppbarType.normal
          ? height ?? kToolbarHeight
          : (height ?? kToolbarHeight) + 40);
}
