import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/vshop_appbar.dart';
import 'package:vshop/features/home/presentation/cubit/home_cubit.dart';
import 'package:vshop/features/home/presentation/cubit/weather_cubit.dart';
import 'package:vshop/features/home/presentation/widgets/home_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<HomeCubit>().getInitialData();
    return Scaffold(
      appBar: VShopAppBar(
        height: 70,
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  return state.maybeWhen(
                      success: (dashboardEntity) => Text(
                            '${dashboardEntity.committeeInfoEntity?.mmName}',
                            style: context.vshop20,
                            overflow: TextOverflow.ellipsis,
                          ),
                      orElse: () => const SizedBox());
                },
              ),
            ),
          ],
        ),
        subTitle: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            return state.maybeWhen(
                success: (dashboardEntity) => Text(
                      '${dashboardEntity.committeeInfoEntity?.phoneNo}',
                      style: context.bodyMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                orElse: () => const SizedBox());
          },
        ),
        centerTitle: false,
        actions: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () {
                  context.read<HomeCubit>().getDashboardData();
                },
              ),
              BlocBuilder<WeatherCubit, WeatherState>(
                  builder: (context, state) {
                if (state is WeatherLoaded) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${state.weatherEntity.temperature?.toInt()} °C',
                              textAlign: TextAlign.end,
                              style: context.bodyLarge,
                            ),
                            Text(
                              state.weatherEntity.description.toString(),
                              textAlign: TextAlign.end,
                              style: context.caption,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                        CachedNetworkImage(
                          imageUrl: Constants.getWeatherImage(
                              '${state.weatherEntity.iconString}'),
                          errorWidget: (context, url, error) {
                            return const SizedBox();
                          },
                        )
                      ],
                    ),
                  );
                }
                return const SizedBox();
              }),
            ],
          ),
        ],
      ),
      body: const HomeBody(),
    );
  }
}
