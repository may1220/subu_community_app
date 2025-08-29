import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:vshop/core/widget/vshop_padding_container.dart';
import 'package:vshop/features/profile/presentation/cubit/static_page_cubit.dart';
import 'package:vshop/injection/injection_container.dart';

class StaticPage extends StatelessWidget {
  final String title;
  const StaticPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<StaticPageCubit>()..getStaticData(title),
      child: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: StaticPageBody(),
      ),
    );
  }
}

class StaticPageBody extends StatelessWidget {
  const StaticPageBody({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StaticPageCubit, StaticPageState>(
      builder: (context, state) {
        return state.maybeWhen(
            success: (staticPageEntity) => SingleChildScrollView(
                  child: VShopCustomPadding(
                    child: Html(
                      data: staticPageEntity.content ?? "",
                      onLinkTap: (url, attributes, element) {
                        launchUrlString(url ?? '');
                      },
                    ),
                  ),
                ),
            orElse: (() => SizedBox()));
      },
    );
  }
}
