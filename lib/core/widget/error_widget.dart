import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/space_divider.dart';
import 'package:vshop/gen/assets.gen.dart';

class FailureErrorWidget extends StatelessWidget {
  final Failure failure;
  final Function()? onRefresh;

  const FailureErrorWidget({
    this.onRefresh,
    required this.failure,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ErrorChild(
      onRefresh: onRefresh,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          failure is ConnectionFailure
              ? Assets.images.signal.image(
                  width: 125,
                  height: 125,
                )
              : Assets.images.somethingWrong.image(
                  width: 125,
                  height: 125,
                ),
          VerticalSpaceDivider(16),
          Text(
            failure.props.first.toString(),
            style: context.headlineMedium!
                .copyWith(color: Theme.of(context).colorScheme.error)
                .toMedium,
            textAlign: TextAlign.center,
          ),
          Text(
            failure.props.last.toString(),
            style: context.bodyLarge,
            textAlign: TextAlign.center,
          ),
          VerticalSpaceDivider(16),
        ],
      ),
    );
  }
}

class ErrorChild extends StatelessWidget {
  final Widget? child;
  final Function()? onRefresh;

  const ErrorChild({super.key, this.child, this.onRefresh});

  @override
  Widget build(BuildContext context) {
    RefreshController _refreshController =
        RefreshController(initialRefresh: false);

    void _onRefresh() async {
      onRefresh == null ? () {} : onRefresh!();
      await Future.delayed(const Duration(milliseconds: 1000));
      _refreshController.refreshCompleted();
    }

    return onRefresh == null
        ? child ?? const SizedBox()
        : SmartRefresher(
            enablePullDown: true,
            onRefresh: _onRefresh,
            controller: _refreshController,
            child: child);
  }
}
