import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart' as go;
import 'package:go_router/go_router.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/lang/locale_keys.g.dart';
import '../widgets/adaptive_navigation.dart';

class RootLayout extends StatelessWidget {
  final Widget child;
  final String location;
  const RootLayout({
    required this.child,
    this.location = '',
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const navigationRailKey = ValueKey('navigationRailKey');
    List<Destination> destinationsList = [
      Destination(
        label: context.isEn
            ? LocaleKeys.home_hometab.tr()
            : LocaleKeys.home_hometab.tr(),
        icon: const Icon(Icons.home_outlined),
        route: APP_PAGE.home.toPath,
      ),
      Destination(
        label: context.isEn
            ? LocaleKeys.home_shopstab.tr()
            : LocaleKeys.home_shopstab.tr(),
        icon: const Icon(Icons.store_outlined),
        route: APP_PAGE.shops.toPath,
      ),
      Destination(
        label: context.isEn
            ? LocaleKeys.home_notificationtab.tr()
            : LocaleKeys.home_notificationtab.tr(),
        icon: const Icon(Icons.notifications_outlined),
        route: APP_PAGE.notifications.toPath,
      ),
      Destination(
        label: context.isEn
            ? LocaleKeys.home_moretab.tr()
            : LocaleKeys.home_moretab.tr(),
        icon: const Icon(Icons.more_horiz_outlined),
        route: APP_PAGE.more.toPath,
      ),
    ];

    void onSelected(int index) {
      final destination = destinationsList[index];
      go.GoRouter.of(context).go(destination.route);
    }

    int _locationToTabIndex(String location) {
      final index =
          destinationsList.indexWhere((t) => location.startsWith(t.route));
      // if index not found (-1), return 0
      return index < 0 ? 0 : index;
    }

    return AdaptiveNavigation(
      key: navigationRailKey,
      destinations: destinationsList
          .map((e) => NavigationDestination(
                icon: e.icon,
                label: e.label,
              ))
          .toList(),
      selectedIndex: _locationToTabIndex(location),
      onDestinationSelected: onSelected,
      child: child,
    );
  }
}

class Destination {
  const Destination({
    required this.route,
    required this.label,
    required this.icon,
  });

  final String route;
  final String label;
  final Icon icon;
}
