import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/utils/util.dart';

class AdaptiveNavigation extends StatelessWidget {
  final List<NavigationDestination> destinations;

  final int selectedIndex;
  final void Function(int index) onDestinationSelected;
  final Widget child;
  const AdaptiveNavigation({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, dimens) {
        // Tablet Layout
        if (dimens.maxWidth >= 600) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  extended: dimens.maxWidth >= 800,
                  minExtendedWidth: 180,
                  destinations: destinations
                      .map((e) => NavigationRailDestination(
                            icon: e.icon,
                            label: Text(e.label),
                          ))
                      .toList(),
                  selectedIndex: selectedIndex,
                  onDestinationSelected: onDestinationSelected,
                ),
                Expanded(child: child),
              ],
            ),
          );
        }
        // Mobile Layout
        return Scaffold(
          body: child,
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          floatingActionButton: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.colorScheme.background,
            ),
            child: FloatingActionButton(
              tooltip: 'Scan QR',
              backgroundColor: Theme.of(context).colorScheme.primary,
              shape: const CircleBorder(),
              onPressed: () {
                context.push(APP_PAGE.qrScanner.toPath);
              },
              child: Icon(
                Icons.qr_code,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
          ),
          bottomNavigationBar: NavigationBar(
            // backgroundColor: Theme.of(context).colorScheme.tertiaryContainer,
            destinations: destinations,
            selectedIndex: selectedIndex,
            onDestinationSelected: onDestinationSelected,
          ),
        );
      },
    );
  }
}
