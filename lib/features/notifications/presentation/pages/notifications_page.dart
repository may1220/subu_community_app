import 'package:app_settings/app_settings.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/empty_search_widget.dart';
import 'package:vshop/core/widget/error_widget.dart';
import 'package:vshop/features/notifications/domain/entities/notification_list.dart';
import 'package:vshop/features/notifications/presentation/cubit/notification_list/notifications_cubit.dart';
import 'package:vshop/features/notifications/presentation/widgets/notification_item.dart';
import 'package:vshop/injection/injection_container.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  @override
  void initState() {
    getNotificationPermissin();
    super.initState();
  }

  Future<void> getNotificationPermissin() async {
    try {
      var notificationPermission = await FirebaseMessaging.instance
          .requestPermission(
              alert: true,
              announcement: true,
              badge: true,
              sound: true,
              criticalAlert: true,
              provisional: true)
          .catchError((error, stackTrace) {
        debugPrint('$error $stackTrace');
      });

      if (notificationPermission.authorizationStatus ==
          AuthorizationStatus.authorized) {
        debugPrint('UserP Granted');
      } else if (notificationPermission.authorizationStatus ==
          AuthorizationStatus.provisional) {
        debugPrint('UserP pro Granted');
      } else {
        AppSettings.openAppSettings(type: AppSettingsType.notification);
        debugPrint('UserP Ungranted');
      }
    } on Exception catch (e) {
      debugPrint('$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<NotificationsCubit>()..getNotifications(),
      child: Scaffold(
          appBar: AppBar(
              title: Text(
            APP_PAGE.notifications.toTitle,
          )),
          body: const NotifiicationBody()),
    );
  }
}

class NotifiicationBody extends StatelessWidget {
  const NotifiicationBody({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    RefreshController _refreshController =
        RefreshController(initialRefresh: false);

    void _onRefresh() async {
      context.read<NotificationsCubit>().getNotifications();
      // monitor network fetch
      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use refreshFailed()

      _refreshController.refreshCompleted();
    }

    void _onLoading() async {
      context.read<NotificationsCubit>().loadMore();

      // monitor network fetch

      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use loadFailed(),if no data return,use LoadNodata()

      _refreshController.loadComplete();
    }

    return BlocBuilder<NotificationsCubit, NotificationsState>(
      builder: (context, state) {
        return SmartRefresher(
          enablePullDown: true,
          enablePullUp: true,
          onRefresh: _onRefresh,
          onLoading: _onLoading,
          controller: _refreshController,
          child: state.maybeWhen(
            loading: () => const Center(
              child: CircularProgressIndicator(),
            ),
            success: (notiList, hasReachMax, currentPage) {
              if (notiList == null || notiList.isEmpty) {
                return const EmptyWidget(
                  type: EmptyWidgetType.fetch,
                );
              }
              return ListView.builder(
                  itemCount: notiList.length,
                  itemBuilder: ((context, index) {
                    return NotificationItem(
                      onTab: () {
                        context.goNamed(APP_PAGE.notificationDetail.toName,
                            queryParameters: {
                              'notificationId': notiList[index].id
                            });
                      },
                      notificationData: NotificationData(
                          id: notiList[index].id,
                          body: notiList[index].body,
                          updatedAt: notiList[index].updatedAt,
                          type: notiList[index].type,
                          title: notiList[index].title),
                    );
                  }));
            },
            error: (failure) => FailureErrorWidget(failure: failure),
            orElse: () => const SizedBox(),
          ),
        );
      },
    );
  }
}
