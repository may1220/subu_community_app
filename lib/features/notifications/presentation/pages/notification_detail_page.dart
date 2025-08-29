import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/vshop_padding_container.dart';
import 'package:vshop/features/notifications/presentation/cubit/notificaton_detail/notification_detail_cubit.dart';
import 'package:vshop/injection/injection_container.dart';

class NotificationDetailPage extends StatelessWidget {
  final String notificationId;
  const NotificationDetailPage({super.key, required this.notificationId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<NotificationDetailCubit>()
        ..getNotificationDetail(notificationId: notificationId),
      child: const NotificationDetailBody(),
    );
  }
}

class NotificationDetailBody extends StatelessWidget {
  const NotificationDetailBody({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationDetailCubit, NotificationDetailState>(
      builder: (context, state) {
        return state.maybeWhen(
            loading: () => const Center(
                  child: CircularProgressIndicator(),
                ),
            success: (notificationDetail) {
              return Scaffold(
                appBar: AppBar(
                  backgroundColor: context.colorScheme.secondary,
                  automaticallyImplyLeading: false,
                  actions: const [
                    Row(
                      children: [
                        CloseButton(),
                      ],
                    )
                  ],
                ),
                body: SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 300,
                            padding: const EdgeInsets.only(
                              bottom: 45,
                            ),
                            child: Container(
                              //  height: 255,
                              padding: const EdgeInsets.only(
                                //  top: 40,
                                left: 16,
                                right: 16,
                                //  bottom: 90,
                              ),
                              color: context.colorScheme.secondary,
                              child: Center(
                                child: AutoSizeText(
                                  notificationDetail.body!,
                                  style: context.vshop20,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: Container(
                                width: 90,
                                height: 90,
                                decoration: BoxDecoration(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    borderRadius: BorderRadius.circular(50)),
                                child: Icon(
                                  getNotificationIconData(
                                      notificationDetail.type!),
                                  size: 45,
                                  color:
                                      Theme.of(context).colorScheme.onPrimary,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      Expanded(
                        child: VShopCustomPadding(
                          verticle: 24,
                          child: Text(
                            notificationDetail.body!,
                            style: context.bodyLarge,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
            orElse: () => const SizedBox());
      },
    );
  }
}
