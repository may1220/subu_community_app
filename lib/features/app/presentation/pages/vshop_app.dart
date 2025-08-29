import 'package:app_settings/app_settings.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:vshop/config/app_scroll%20_behavior.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vshop/features/app/presentation/cubit/app_cubit.dart';
import 'package:vshop/features/app/presentation/cubit/theme_cubit.dart';
import 'package:vshop/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:vshop/features/auth/presentation/cubit/user_token_cubit.dart';
import 'package:vshop/features/deposit_contract/presentation/cubit/deposit_contract_cubit.dart';
import 'package:vshop/features/fund_receieve/presentation/cubit/fundreceived_contract_cubit.dart';
import 'package:vshop/features/home/presentation/cubit/home_cubit.dart';
import 'package:vshop/features/home/presentation/cubit/weather_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/check_active_loan_contract/check_active_loan_contract_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/check_active_loan_contract/precreated_loan_contract_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/header_panel_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_detail/cubit/paid_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_detail/cubit/to_collect_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_detail/cubit/to_transfer_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_list/loan_contract_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/transfer_credit/transfer_credit_cubit.dart';
import 'package:vshop/features/shop/presentation/cubit/shop_cubit.dart';
import 'package:vshop/firebase_setting.dart' as firebase_config;
import 'package:vshop/injection/injection_container.dart' as di;

import '../../../invoice/presentation/cubit/order/complete_order_cubit.dart';
import '../../../invoice/presentation/cubit/order/detail/order_detail_cubit.dart';
import '../../../invoice/presentation/cubit/order/draft_order_cubit.dart';
import '../../../invoice/presentation/cubit/order/invoice_detail/invoice_detail_cubit.dart';
import '../../../members/presentation/cubit/member_profile/member_profile_cubit.dart';

class VShopApp extends StatefulWidget {
  const VShopApp({super.key});

  @override
  State<VShopApp> createState() => _VShopAppState();
}

class _VShopAppState extends State<VShopApp> {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  @override
  void initState() {
    listenFCMAppOpen();
    super.initState();
  }

  Future<void> getToken() async {
    String? token = await messaging.getToken();
    var tokenStream = messaging.onTokenRefresh;
    tokenStream.listen((event) {
      debugPrint("refresh token in stream");
    });
  }

  Future<void> listenFCMAppOpen() async {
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
      debugPrint('NotiPermission Granted');
    } else if (notificationPermission.authorizationStatus ==
        AuthorizationStatus.provisional) {
      debugPrint('NotiPermission Pro Granted');
    } else {
      debugPrint('NotiPermission Ungranted');
    }
    getToken();

    ///FCM Listen for app open
    FirebaseMessaging.onMessage.listen(firebase_config.showFlutterNotification);
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    ///Define for parent Bloc

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => di.getIt<WeatherCubit>()..getWeather(),
        ),
        BlocProvider(
          create: (_) => di.getIt<UserTokenCubit>(),
        ),
        BlocProvider(create: (_) => di.getIt<AppCubit>()..appStart()),
        BlocProvider(create: (_) => di.getIt<AuthCubit>()),
        BlocProvider(create: (_) => di.getIt<DepositContractCubit>()),
        BlocProvider(create: (_) => di.getIt<FundReceivedContractCubit>()),
        BlocProvider(create: (_) => di.getIt<LoanContractCubit>()),
        BlocProvider(
          create: (_) => di.getIt<CheckActiveLoanContractCubit>(),
        ),
        BlocProvider(
          create: (_) => di.getIt<PrecreatedLoanContractCubit>(),
        ),
        BlocProvider(
          create: (_) => di.getIt<HomeCubit>(),
        ),
        BlocProvider(
          create: (_) => di.getIt<ShopCubit>(),
        ),
        BlocProvider(
          create: (_) => di.getIt<HeaderPanelCubit>(),
        ),
        BlocProvider(
          create: (context) => di.getIt<TransferCreditCubit>(),
        ),
        BlocProvider(
          create: (_) => di.getIt<ToTransferCubit>(),
        ),
        BlocProvider(
          create: (_) => di.getIt<ToCollectCubit>(),
        ),
        BlocProvider(
          create: (_) => di.getIt<PaidCubit>(),
        ),
        BlocProvider(
          create: (_) => ThemeCubit(),
        ),
        BlocProvider(
          create: (_) => di.getIt<DraftOrderCubit>(),
        ),
        BlocProvider(
          create: (_) => di.getIt<CompleteOrderCubit>(),
        ),
        BlocProvider(create: (_) => di.getIt<OrderDetailCubit>()),
        BlocProvider(create: (_) => di.getIt<InvoiceDetailCubit>()),
        BlocProvider(
          create: (context) => di.getIt<MemberProfileCubit>(),
        ),
      ],
      child: const App(),
    );
  }
}

class App extends StatelessWidget {
  const App({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, state) {
        debugPrint('ThemeAPP## $state');
        return MaterialApp.router(
          title: Constants.appTitle,
          debugShowCheckedModeBanner: !kReleaseMode,
          theme: AppTheme(lightColorScheme).lightTheme(),
          themeMode: state,
          darkTheme: AppTheme(darkColorScheme).darkTheme(),
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          routerConfig: appRouter,
          scrollBehavior: AppScrollBehavior(),
        );
      },
    );
  }
}
