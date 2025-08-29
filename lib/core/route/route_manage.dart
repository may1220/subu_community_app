import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/fullscreen_page.dart';
import 'package:vshop/core/widget/id_manual_request_page.dart';
import 'package:vshop/features/auth/presentation/cubit/user_token_cubit.dart';
import 'package:vshop/features/fund_receieve/domain/entities/fundreceived_contract_response.dart';
import 'package:vshop/features/fund_receieve/presentation/cubit/fundreceived_contract_cubit.dart';
import 'package:vshop/features/fund_receieve/presentation/pages/fund_received_contract_page.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_detail.dart';
import 'package:vshop/features/loan_contract/presentation/widgets/collect_cash_detail_dialog.dart';
import 'package:vshop/features/loan_contract/presentation/widgets/loan_contract_precreate_dialog.dart';
import 'package:vshop/core/widget/qr_scanner_page.dart';
import 'package:vshop/features/auth/presentation/pages/change_pin_page.dart';
import 'package:vshop/features/auth/presentation/pages/forgetpin_page.dart';
import 'package:vshop/features/auth/presentation/pages/login_page.dart';
import 'package:vshop/features/deposit_contract/deposit_contract.dart';
import 'package:vshop/features/deposit_contract/presentation/cubit/deposit_contract_cubit.dart';
import 'package:vshop/features/deposit_contract/presentation/pages/deposit_contract_detail_page.dart';
import 'package:vshop/features/deposit_contract/presentation/pages/deposit_contract_page.dart';
import 'package:vshop/features/home/presentation/pages/home_page.dart';
import 'package:vshop/features/home/presentation/pages/root_layout.dart';
import 'package:vshop/features/loan_contract/presentation/pages/active_loan_contract_detail_page.dart';
import 'package:vshop/features/loan_contract/presentation/pages/close_loan_contract_detail_page.dart';
import 'package:vshop/features/loan_contract/presentation/pages/create_loan_contract_page.dart';
import 'package:vshop/features/loan_contract/presentation/pages/loan_contract_page.dart';
import 'package:vshop/features/loan_contract/presentation/widgets/paid_detail_dialog.dart';
import 'package:vshop/features/loan_contract/presentation/widgets/transfer_detail_dialog.dart';
import 'package:vshop/features/members/presentation/pages/member_changepin_page.dart';
import 'package:vshop/features/members/presentation/pages/member_list_page.dart';
import 'package:vshop/features/members/presentation/pages/member_profile_page.dart';
import 'package:vshop/features/notifications/presentation/pages/notification_detail_page.dart';
import 'package:vshop/features/notifications/presentation/pages/notifications_page.dart';
import 'package:vshop/features/profile/presentation/pages/profile_page.dart';
import 'package:vshop/features/profile/presentation/pages/static_page.dart';
import 'package:vshop/features/shop/domain/entities/shop_list.dart';
import 'package:vshop/features/shop/presentation/pages/shop_detail_page.dart';
import 'package:vshop/features/shop/presentation/pages/shop_list_page.dart';
import 'package:vshop/features/app/presentation/pages/splash.dart';
import 'package:vshop/features/transactions/presentation/pages/transaction_page.dart';
import 'package:vshop/injection/injection_container.dart';
import '../../features/auth/presentation/pages/check_phoneNo_page.dart';
import '../../features/fund_receieve/presentation/pages/fund_received_detail_page.dart';
import '../../features/invoice/presentation/pages/invoice_detail_page.dart';
import '../../features/invoice/presentation/pages/order_detail_page.dart';
import '../../features/invoice/presentation/pages/order_page.dart';
import '../../features/loan_contract/domain/entities/loan_contract_precreate_response.dart';
import '../../features/members/presentation/widgets/member_phone_change.dart';

//final GoRouter reotere = GoRouter(routes: $appRoutes);
final GoRouter appRouter = GoRouter(
  initialLocation: APP_PAGE.splash.toPath,
  refreshListenable: GoRouterRefreshStream(getIt<UserTokenCubit>().stream),
  redirect: (context, state) {
    debugPrint('in route ${state.matchedLocation}');
    if (state.matchedLocation == APP_PAGE.forgotPin.toPath ||
        state.matchedLocation == APP_PAGE.checkPhoneForForgotPin.toPath ||
        state.matchedLocation == APP_PAGE.changePin.toPath) {
      return null;
    }
    debugPrint('${getIt<UserTokenCubit>().state}');
    if (getIt<UserTokenCubit>().state ==
        const UserTokenState.unauthenticate()) {
      debugPrint('User Unauthenticated in route');
      return APP_PAGE.login.toPath;
    }
  },
  routes: <RouteBase>[
    GoRoute(
      name: APP_PAGE.login.toName,
      path: APP_PAGE.login.toPath,
      pageBuilder: (context, state) => const MaterialPage(child: LoginPage()),
    ),
    GoRoute(
      name: APP_PAGE.splash.toName,
      path: APP_PAGE.splash.toPath,
      pageBuilder: (context, state) => const MaterialPage(child: SplashPage()),
    ),
    GoRoute(
        name: APP_PAGE.home.toName,
        path: APP_PAGE.home.toPath,
        pageBuilder: (context, state) => NoTransitionPage(
                child: RootLayout(
              location: state.uri.toString(),
              child: const HomePage(),
            )),
        routes: [
          GoRoute(
            path: 'transactions-lists',
            pageBuilder: (context, state) =>
                const MaterialPage(child: TransactionListPage()),
          ),
          GoRoute(
              name: APP_PAGE.orders.toName,
              path: 'orders',
              pageBuilder: (context, state) =>
                  const MaterialPage(child: OrderPage()),
              routes: [
                GoRoute(
                    name: APP_PAGE.orderDetail.toName,
                    path: 'order-detail',
                    pageBuilder: (context, state) {
                      Map order = state.extra as Map<String, dynamic>;

                      return MaterialPage(
                          fullscreenDialog: false,
                          child: OrderDetailPage(order: order));
                    },
                    routes: [
                      GoRoute(
                          name: APP_PAGE.invoiceDetail.toName,
                          path: 'invoice-detail',
                          pageBuilder: (context, state) {
                            String invoiceId = (state.extra) as String;
                            return MaterialPage(
                                fullscreenDialog: true,
                                child: InvoiceDetailPage(
                                  invoiceId: invoiceId,
                                ));
                          }),
                    ]),
              ]),
          GoRoute(
              name: APP_PAGE.depositContract.toName,
              path: 'deposit-contract',
              pageBuilder: (context, state) =>
                  const MaterialPage(child: DepositContractPage()),
              routes: [
                GoRoute(
                  name: APP_PAGE.depositContractDetail.toName,
                  path: ':deposit_id',
                  pageBuilder: (context, state) {
                    String? i = state.pathParameters['deposit_id'];
                    List<DepositContract>? list =
                        context.read<DepositContractCubit>().state.depositList;
                    DepositContract deposit =
                        list!.firstWhere((element) => (element.id == i));
                    return MaterialPage(
                        fullscreenDialog: true,
                        child: DepositContractDetailPage(
                            depositContract: deposit));
                  },
                ),
              ]),
          GoRoute(
              name: APP_PAGE.fundReceiveContract.toName,
              path: 'fundReceived-contract',
              pageBuilder: (context, state) =>
                  const MaterialPage(child: FundReceivedContractPage()),
              routes: [
                GoRoute(
                  name: APP_PAGE.fundReceiveContractDetail.toName,
                  path: ':fundReceived_id',
                  pageBuilder: (context, state) {
                    String? i = state.pathParameters['fundReceived_id'];
                    List<FundReceivedContract>? list = context
                        .read<FundReceivedContractCubit>()
                        .state
                        .fundReceivedList;
                    FundReceivedContract fundReceivedContract =
                        list!.firstWhere((element) => (element.id == i));
                    return MaterialPage(
                        fullscreenDialog: true,
                        child: FundReceivedContractDetailPage(
                            fundReceivedContract: fundReceivedContract));
                  },
                ),
              ]),
          GoRoute(
              name: APP_PAGE.loanContract.toName,
              path: 'loan-contract',
              pageBuilder: (context, state) =>
                  const MaterialPage(child: LoanContractPage()),
              routes: [
                GoRoute(
                  name: APP_PAGE.closedLoanContractDetail.toName,
                  path: ':loan_id/closed',
                  pageBuilder: (context, state) {
                    String? loanId = state.pathParameters['loan_id'];
                    return MaterialPage(
                        fullscreenDialog: true,
                        child: CloseLoanContractDetail(loanId: loanId!));
                  },
                ),
                GoRoute(
                    name: APP_PAGE.activeLoanContractDetail.toName,
                    path: ':loan_id/active',
                    pageBuilder: (context, state) {
                      String? loanId = state.pathParameters['loan_id'];
                      return MaterialPage(
                          fullscreenDialog: true,
                          child: ActiveLoanContractDetail(loanId: loanId!));
                    },
                    routes: [
                      GoRoute(
                        name: APP_PAGE.transferCreditPoint.toName,
                        path: 'transfer',
                        pageBuilder: (context, state) {
                          TransferDetailData transferDetailData =
                              state.extra as TransferDetailData;
                          return MaterialPage(
                              fullscreenDialog: true,
                              child: TransferDetailDialog(
                                  transferDetailData: transferDetailData));
                        },
                      ),
                      GoRoute(
                        name: APP_PAGE.collectCashDetail.toName,
                        path: 'collect_cash',
                        pageBuilder: (context, state) {
                          CollectCashDetailData collectCashDetailData =
                              state.extra as CollectCashDetailData;
                          return MaterialPage(
                              fullscreenDialog: true,
                              child: CollectCashDetailDialog(
                                  collectCashDetailData:
                                      collectCashDetailData));
                        },
                      ),
                      GoRoute(
                        name: APP_PAGE.paidDetail.toName,
                        path: 'paid',
                        pageBuilder: (context, state) {
                          ContractDetail contractDetail =
                              state.extra as ContractDetail;
                          return MaterialPage(
                              fullscreenDialog: true,
                              child: PaidDetailDialog(
                                  contractDetail: contractDetail));
                        },
                      ),
                    ]),
                GoRoute(
                    name: APP_PAGE.createLoanContract.toName,
                    path: 'create-loan-Contract',
                    pageBuilder: (context, state) {
                      LoanContractPrecreateData data =
                          state.extra as LoanContractPrecreateData;
                      return MaterialPage(
                          child: CreateLoanContractPage(
                        data: data,
                      ));
                    },
                    routes: [
                      GoRoute(
                        name: APP_PAGE.preCreatedLoanContracted.toName,
                        path: 'pre-create-loan-contract-data',
                        pageBuilder: (context, state) {
                          LoanContractPrecreateResponse data =
                              state.extra as LoanContractPrecreateResponse;
                          return MaterialPage(
                              fullscreenDialog: true,
                              child: LoanContractPrecreateDialog(
                                  preCreateData: data));
                        },
                      ),
                    ]),
              ]),
          GoRoute(
              name: APP_PAGE.members.toName,
              path: 'members',
              pageBuilder: (context, state) {
                int? unverifiedCount = state.extra as int;

                return MaterialPage(
                    child: MemberListPage(
                  unverifiedCount: unverifiedCount,
                ));
              },
              routes: [
                GoRoute(
                    name: APP_PAGE.memberProfile.toName,
                    path: ':id',
                    pageBuilder: (context, state) {
                      String? data = state.pathParameters['id'];

                      return MaterialPage(
                          child: MemberProfilePage(
                        memberId: data!,
                      ));
                    },
                    routes: [
                      GoRoute(
                        name: APP_PAGE.memberChangePin.toName,
                        path: 'member-change-pin',
                        pageBuilder: (context, state) {
                          var data = state.extra as String;
                          return MaterialPage(
                              fullscreenDialog: true,
                              child: MemberChangePINPage(
                                memberId: data,
                              ));
                        },
                      ),
                      GoRoute(
                        name: APP_PAGE.memberChangePhone.toName,
                        path: 'member-change-phone',
                        pageBuilder: (context, state) {
                          var data = state.extra as String;
                          return MaterialPage(
                              fullscreenDialog: true,
                              child: MemberChangePhonePage(
                                memberId: data,
                              ));
                        },
                      ),
                    ]),
              ]),
        ]),
    GoRoute(
      //  name: Routes.forgotPin,
      path: APP_PAGE.checkPhoneForForgotPin.toPath,
      pageBuilder: (context, state) {
        return const MaterialPage(
            fullscreenDialog: true, child: CheckPhoneNoPage());
      },
    ),
    GoRoute(
      //  name: Routes.forgotPin,
      path: APP_PAGE.forgotPin.toPath,
      pageBuilder: (context, state) {
        var phoneNumber = state.extra as String;

        return MaterialPage(
            fullscreenDialog: true,
            child: ForgetPinPage(
              phoneNumber: phoneNumber,
            ));
      },
    ),
    GoRoute(
      name: APP_PAGE.changePin.toName,
      path: APP_PAGE.changePin.toPath,
      pageBuilder: (context, state) {
        return const MaterialPage(
            fullscreenDialog: true, child: ChangePINPage());
      },
    ),
    GoRoute(
      name: APP_PAGE.qrScanner.toName,
      path: APP_PAGE.qrScanner.toPath,
      pageBuilder: (context, state) {
        bool data = (state.extra ?? false) as bool;
        return MaterialPage(
            fullscreenDialog: true,
            child: QRScannerPage(
              pushFromSearch: data,
            ));
      },
    ),
    GoRoute(
      path: APP_PAGE.typeManual.toPath,
      pageBuilder: (context, state) {
        return const MaterialPage(
            fullscreenDialog: true, child: IdManualRequestPage());
      },
    ),
    GoRoute(
      name: APP_PAGE.fullScreenDialog.toName,
      path: APP_PAGE.fullScreenDialog.toPath,
      pageBuilder: (context, state) {
        FullScreenDialogData data = state.extra as FullScreenDialogData;
        return MaterialPage(
            fullscreenDialog: true, child: FullScreenDialogPage(data: data));
      },
    ),
    GoRoute(
        //name: RoutesName.shops,
        path: APP_PAGE.shops.toPath,
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: RootLayout(child: ShopListPage())),
        routes: [
          GoRoute(
            //  name: RoutesName.notifications,
            path: "details",
            pageBuilder: (context, state) {
              var shop = state.extra as Shop;
              return MaterialPage(
                  fullscreenDialog: true,
                  child: ShopDetailPage(
                    shopItem: shop,
                  ));
            },
          ),
        ]),
    GoRoute(
        //  name: RoutesName.notifications,
        path: APP_PAGE.notifications.toPath,
        pageBuilder: (context, state) => const NoTransitionPage(
            child: RootLayout(child: NotificationsPage())),
        routes: [
          GoRoute(
              name: APP_PAGE.notificationDetail.toName,
              path: ':notificationId',
              pageBuilder: (context, state) {
                String notificationId =
                    state.pathParameters['notificationId'] ?? '';
                return MaterialPage(
                    fullscreenDialog: true,
                    child: NotificationDetailPage(
                      notificationId: notificationId,
                    ));
              }),
        ]),
    GoRoute(
        // name: RoutesName.more,
        path: APP_PAGE.more.toPath,
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: RootLayout(child: ProfilePage())),
        routes: [
          GoRoute(
            //  name: RoutesName.notifications,
            path: "static",
            name: APP_PAGE.staticPage.toName,
            pageBuilder: (context, state) {
              var title = state.extra as String?;
              return MaterialPage(child: StaticPage(title: title ?? ""));
            },
          ),
        ]),
  ],
);

@TypedGoRoute<LoginRoute>(
  path: '/login',
)
class LoginRoute extends GoRouteData {
  const LoginRoute({this.fromPage});

  final String? fromPage;

  @override
  Widget build(BuildContext context, GoRouterState state) => const LoginPage();
}
