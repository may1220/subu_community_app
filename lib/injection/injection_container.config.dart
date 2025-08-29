// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: unnecessary_lambdas
// ignore_for_file: lines_longer_than_80_chars
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;

import '../core/network/api_service.dart' as _i3;
import '../core/network/token_interceptor.dart' as _i8;
import '../core/utils/helper/network_connection.dart' as _i39;
import '../features/app/data/datasources/app_datasource.dart' as _i4;
import '../features/app/data/repositories/app_repository_impl.dart' as _i6;
import '../features/app/domain/repositories/app_repository.dart' as _i5;
import '../features/app/domain/usecases/app_usecase.dart' as _i7;
import '../features/app/presentation/cubit/app_cubit.dart' as _i68;
import '../features/auth/data/datasources/auth_user_datasource.dart' as _i10;
import '../features/auth/data/datasources/user_token_datasource.dart' as _i61;
import '../features/auth/data/repositories/auth_repository_impl.dart' as _i70;
import '../features/auth/data/repositories/user_token_repository_impl.dart'
    as _i63;
import '../features/auth/data/services/auth_services.dart' as _i9;
import '../features/auth/domain/repositories/auth_repository.dart' as _i69;
import '../features/auth/domain/repositories/user_token_repository.dart'
    as _i62;
import '../features/auth/domain/usecases/auth_usecase.dart' as _i71;
import '../features/auth/domain/usecases/user_token_usecase.dart' as _i64;
import '../features/auth/presentation/cubit/auth_cubit.dart' as _i55;
import '../features/auth/presentation/cubit/change_pin_cubit.dart' as _i72;
import '../features/auth/presentation/cubit/forgot_pin/forgot_pin_cubit.dart'
    as _i77;
import '../features/auth/presentation/cubit/user_token_cubit.dart' as _i102;
import '../features/deposit_contract/data/data.dart' as _i17;
import '../features/deposit_contract/data/datasources/deposit_contract_datasource.dart'
    as _i14;
import '../features/deposit_contract/data/repositories/deposit_contract_repository_impl.dart'
    as _i16;
import '../features/deposit_contract/domain/repositories/deposit_contract_repository.dart'
    as _i15;
import '../features/deposit_contract/domain/repositories/repositories.dart'
    as _i24;
import '../features/deposit_contract/domain/usecases/get_deposit_contract_list.dart'
    as _i23;
import '../features/deposit_contract/domain/usecases/usecase.dart' as _i76;
import '../features/deposit_contract/presentation/cubit/deposit_contract_cubit.dart'
    as _i75;
import '../features/fund_receieve/data/datasources/datasources.dart' as _i21;
import '../features/fund_receieve/data/datasources/fund_receieved_datasource.dart'
    as _i18;
import '../features/fund_receieve/data/repositories/fund_received_repository_impl.dart'
    as _i20;
import '../features/fund_receieve/domain/repositories/fund_received_repository.dart'
    as _i19;
import '../features/fund_receieve/domain/usecases/get_fundreceived_contract_list.dart'
    as _i25;
import '../features/fund_receieve/presentation/cubit/fundreceived_contract_cubit.dart'
    as _i78;
import '../features/home/data/datasources/dashboard_datasource.dart' as _i11;
import '../features/home/data/datasources/weather_datasource.dart' as _i65;
import '../features/home/data/repositories/dashboard_repository_impl.dart'
    as _i13;
import '../features/home/data/repositories/weather_repository_impl.dart'
    as _i67;
import '../features/home/domain/repositories/dashboard_repository.dart' as _i12;
import '../features/home/domain/repositories/weather_repository.dart' as _i66;
import '../features/home/domain/usecases/dashboard_usecase.dart' as _i22;
import '../features/home/domain/usecases/weather_usecase.dart' as _i79;
import '../features/home/presentation/cubit/home_cubit.dart' as _i27;
import '../features/home/presentation/cubit/weather_cubit.dart' as _i103;
import '../features/invoice/data/datasources/invoice_datasource.dart' as _i28;
import '../features/invoice/data/datasources/order_datasource.dart' as _i43;
import '../features/invoice/data/repositories/invoice_repository_impl.dart'
    as _i30;
import '../features/invoice/data/repositories/order_repository_impl.dart'
    as _i45;
import '../features/invoice/domain/repositories/invoice_repository.dart'
    as _i29;
import '../features/invoice/domain/repositories/order_repository.dart' as _i44;
import '../features/invoice/domain/usecases/invoice_usecase.dart' as _i80;
import '../features/invoice/domain/usecases/order_usecase.dart' as _i82;
import '../features/invoice/presentation/cubit/order/complete_order_cubit.dart'
    as _i106;
import '../features/invoice/presentation/cubit/order/detail/order_detail_cubit.dart'
    as _i94;
import '../features/invoice/presentation/cubit/order/draft_order_cubit.dart'
    as _i107;
import '../features/invoice/presentation/cubit/order/invoice_detail/invoice_detail_cubit.dart'
    as _i86;
import '../features/loan_contract/data/datasources/loan_contract_datasource.dart'
    as _i31;
import '../features/loan_contract/data/repositories/loan_contract_repository_impl.dart'
    as _i33;
import '../features/loan_contract/domain/repositories/loan_contract_repository.dart'
    as _i32;
import '../features/loan_contract/domain/usecases/loan_contract_usecase.dart'
    as _i59;
import '../features/loan_contract/presentation/cubit/check_active_loan_contract/check_active_loan_contract_cubit.dart'
    as _i73;
import '../features/loan_contract/presentation/cubit/check_active_loan_contract/precreated_loan_contract_cubit.dart'
    as _i46;
import '../features/loan_contract/presentation/cubit/collect_cash/collect_cash_cubit.dart'
    as _i104;
import '../features/loan_contract/presentation/cubit/collect_cash_detail/collect_cash_detail_cubit.dart'
    as _i105;
import '../features/loan_contract/presentation/cubit/create_loan_contract/create_loan_contract_cubit.dart'
    as _i74;
import '../features/loan_contract/presentation/cubit/header_panel_cubit.dart'
    as _i26;
import '../features/loan_contract/presentation/cubit/loan_contract_detail/cubit/paid_cubit.dart'
    as _i95;
import '../features/loan_contract/presentation/cubit/loan_contract_detail/cubit/to_collect_cubit.dart'
    as _i98;
import '../features/loan_contract/presentation/cubit/loan_contract_detail/cubit/to_transfer_cubit.dart'
    as _i99;
import '../features/loan_contract/presentation/cubit/loan_contract_detail/loan_contract_detail_cubit.dart'
    as _i88;
import '../features/loan_contract/presentation/cubit/loan_contract_list/loan_contract_cubit.dart'
    as _i87;
import '../features/loan_contract/presentation/cubit/transfer_credit/transfer_credit_cubit.dart'
    as _i101;
import '../features/members/data/datasources/member_datasource.dart' as _i34;
import '../features/members/data/repositories/member_repository_impl.dart'
    as _i36;
import '../features/members/domain/repositories/member_repository.dart' as _i35;
import '../features/members/domain/usecases/member_usecase.dart' as _i37;
import '../features/members/presentation/cubit/member_change_phone_cubit.dart'
    as _i89;
import '../features/members/presentation/cubit/member_change_pin_cubit.dart'
    as _i90;
import '../features/members/presentation/cubit/member_list_cubit/inactive_member_cubit.dart'
    as _i85;
import '../features/members/presentation/cubit/member_list_cubit/members_cubit.dart'
    as _i38;
import '../features/members/presentation/cubit/member_list_cubit/unverfied_member_cubit.dart'
    as _i60;
import '../features/members/presentation/cubit/member_profile/member_profile_cubit.dart'
    as _i91;
import '../features/members/presentation/cubit/profile_upload/profile_upload_cubit.dart'
    as _i50;
import '../features/notifications/data/datasources/noti_list_datasource.dart'
    as _i40;
import '../features/notifications/data/repositories/noti_list_repository_impl.dart'
    as _i42;
import '../features/notifications/domain/repositories/noti_list_repository.dart'
    as _i41;
import '../features/notifications/domain/usecases/noti_list_usecase.dart'
    as _i81;
import '../features/notifications/presentation/cubit/notification_list/notifications_cubit.dart'
    as _i93;
import '../features/notifications/presentation/cubit/notificaton_detail/notification_detail_cubit.dart'
    as _i92;
import '../features/profile/data/datasources/profile_datasource.dart' as _i47;
import '../features/profile/data/repositories/profile_repository_impl.dart'
    as _i49;
import '../features/profile/domain/repositories/profile_repository.dart'
    as _i48;
import '../features/profile/domain/usecases/static_page_usecase.dart' as _i54;
import '../features/profile/presentation/cubit/static_page_cubit.dart' as _i97;
import '../features/shop/data/datasources/shop_datasource.dart' as _i51;
import '../features/shop/data/repositories/shop_repository_impl.dart' as _i53;
import '../features/shop/domain/repositories/shop_repository.dart' as _i52;
import '../features/shop/domain/usecases/shop_usecase.dart' as _i83;
import '../features/shop/presentation/cubit/shop_cubit.dart' as _i96;
import '../features/transactions/data/datasources/transactions_datasource.dart'
    as _i56;
import '../features/transactions/data/repositories/transactions_repository_impl.dart'
    as _i58;
import '../features/transactions/domain/repositories/transactions_repository.dart'
    as _i57;
import '../features/transactions/domain/usecases/transactions_usecase.dart'
    as _i84;
import '../features/transactions/presentation/cubit/transactions_cubit.dart'
    as _i100;

// initializes the registration of main-scope dependencies inside of GetIt
_i1.GetIt init(
  _i1.GetIt getIt, {
  String? environment,
  _i2.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i2.GetItHelper(
    getIt,
    environment,
    environmentFilter,
  );
  gh.factoryParam<_i3.ApiService, String?, dynamic>((
    baseUrl,
    _,
  ) =>
      _i3.ApiService.create(baseUrl: baseUrl));
  gh.lazySingleton<_i4.AppDatasource>(
      () => _i4.AppDatasourceImpl(gh<_i3.ApiService>()));
  gh.lazySingleton<_i5.AppRepository>(
      () => _i6.AppRepositoryImpl(gh<_i4.AppDatasource>()));
  gh.lazySingleton<_i7.AppUsecase>(
      () => _i7.AppUsecase(gh<_i5.AppRepository>()));
  gh.lazySingleton<_i8.AppendTokenInterceptor>(
      () => _i8.AppendTokenInterceptor());
  gh.factoryParam<_i9.AuthApiService, String?, dynamic>((
    baseUrl,
    _,
  ) =>
      _i9.AuthApiService.create(baseUrl: baseUrl));
  gh.lazySingleton<_i10.AuthUserDatasource>(
      () => _i10.AuthUserDatasourceImpl(gh<_i9.AuthApiService>()));
  gh.lazySingleton<_i11.DashboardDatasource>(
      () => _i11.DashboardDatasourceImpl(gh<_i3.ApiService>()));
  gh.lazySingleton<_i12.DashboardRepository>(
      () => _i13.DashboardRepositoryImpl(gh<_i11.DashboardDatasource>()));
  gh.lazySingleton<_i14.DepositContractDatasource>(
      () => _i14.DepositContractDatasourceImpl(gh<_i3.ApiService>()));
  gh.lazySingleton<_i15.DepositContractRepository>(() =>
      _i16.DepositContractRepositoryImpl(gh<_i17.DepositContractDatasource>()));
  gh.lazySingleton<_i18.FundReceivedDatasource>(
      () => _i18.FundReceivedDatasourceImpl(gh<_i3.ApiService>()));
  gh.lazySingleton<_i19.FundReceivedRepository>(
      () => _i20.FundReceivedRepositoryImpl(gh<_i21.FundReceivedDatasource>()));
  gh.lazySingleton<_i22.GetDashboardData>(
      () => _i22.GetDashboardData(gh<_i12.DashboardRepository>()));
  gh.lazySingleton<_i23.GetDepositContractList>(
      () => _i23.GetDepositContractList(gh<_i24.DepositContractRepository>()));
  gh.lazySingleton<_i25.GetFundReceivedUsecase>(
      () => _i25.GetFundReceivedUsecase(gh<_i19.FundReceivedRepository>()));
  gh.lazySingleton<_i26.HeaderPanelCubit>(() => _i26.HeaderPanelCubit());
  gh.lazySingleton<_i27.HomeCubit>(
      () => _i27.HomeCubit(gh<_i22.GetDashboardData>()));
  gh.lazySingleton<_i28.InvoiceDatasource>(
      () => _i28.InvoiceDatasourceImpl(gh<_i3.ApiService>()));
  gh.lazySingleton<_i29.InvoiceRepository>(
      () => _i30.InvoiceRepositoryImpl(gh<_i28.InvoiceDatasource>()));
  gh.lazySingleton<_i31.LoanContractDatasource>(
      () => _i31.LoanContractDatasourceImpl(gh<_i3.ApiService>()));
  gh.lazySingleton<_i32.LoanContractRepository>(
      () => _i33.LoanContractRepositoryImpl(gh<_i31.LoanContractDatasource>()));
  gh.lazySingleton<_i34.MemberDatasource>(
      () => _i34.MemberDatasourceImpl(gh<_i3.ApiService>()));
  gh.lazySingleton<_i35.MemberRepository>(
      () => _i36.MemberRepositoryImpl(gh<_i34.MemberDatasource>()));
  gh.lazySingleton<_i37.MemberUsecase>(
      () => _i37.MemberUsecase(gh<_i35.MemberRepository>()));
  gh.factory<_i38.MembersCubit>(
      () => _i38.MembersCubit(gh<_i37.MemberUsecase>()));
  gh.lazySingleton<_i39.NetworkConnection>(() => _i39.NetworkConnectionImpl());
  gh.lazySingleton<_i40.NotiListDatasource>(
      () => _i40.NotiListDatasourceImpl(gh<_i3.ApiService>()));
  gh.lazySingleton<_i41.NotiListRepository>(
      () => _i42.NotiListRepositoryImpl(gh<_i40.NotiListDatasource>()));
  gh.lazySingleton<_i43.OrderDataSource>(
      () => _i43.OrderDataSourceImpl(apiService: gh<_i3.ApiService>()));
  gh.lazySingleton<_i44.OrderRepository>(
      () => _i45.OrderRepositoryImpl(dataSource: gh<_i43.OrderDataSource>()));
  gh.lazySingleton<_i46.PrecreatedLoanContractCubit>(
      () => _i46.PrecreatedLoanContractCubit());
  gh.lazySingleton<_i47.ProfileDatasource>(
      () => _i47.ProfileDatasourceImpl(gh<_i3.ApiService>()));
  gh.lazySingleton<_i48.ProfileRepository>(
      () => _i49.ProfileRespositoryImpl(gh<_i47.ProfileDatasource>()));
  gh.factory<_i50.ProfileUploadCubit>(
      () => _i50.ProfileUploadCubit(gh<_i37.MemberUsecase>()));
  gh.lazySingleton<_i51.ShopDatasource>(
      () => _i51.ShopDatasourceImple(gh<_i3.ApiService>()));
  gh.lazySingleton<_i52.ShopRepository>(
      () => _i53.ShopRepositoryImpl(gh<_i51.ShopDatasource>()));
  gh.lazySingleton<_i54.StaticPageUsecase>(
      () => _i54.StaticPageUsecase(gh<_i48.ProfileRepository>()));
  gh.lazySingleton<_i55.Ticker>(() => const _i55.Ticker());
  gh.lazySingleton<_i56.TransactionsDatasource>(
      () => _i56.TransactionsDatasourceImpl(gh<_i3.ApiService>()));
  gh.lazySingleton<_i57.TransactionsRepository>(
      () => _i58.TransactionsRepositoryImpl(gh<_i56.TransactionsDatasource>()));
  gh.lazySingleton<_i59.TransferToAllMember>(
      () => _i59.TransferToAllMember(gh<_i32.LoanContractRepository>()));
  gh.lazySingleton<_i59.TransferToOneMember>(
      () => _i59.TransferToOneMember(gh<_i32.LoanContractRepository>()));
  gh.factory<_i60.UnverfiedMemberCubit>(
      () => _i60.UnverfiedMemberCubit(gh<_i37.MemberUsecase>()));
  gh.lazySingleton<_i61.UserTokenDatasource>(
      () => _i61.UserTokenDatasourceImpl(gh<_i3.ApiService>()));
  gh.lazySingleton<_i62.UserTokenRepository>(
      () => _i63.UserTokenRepositoryImpl(gh<_i61.UserTokenDatasource>()));
  gh.lazySingleton<_i64.UserTokenUsecase>(
      () => _i64.UserTokenUsecase(gh<_i62.UserTokenRepository>()));
  gh.lazySingleton<_i65.WeatherDatasource>(() => _i65.WeatherDatasourceImpl());
  gh.lazySingleton<_i66.WeatherRepository>(
      () => _i67.WeatherRepositoryImpl(gh<_i65.WeatherDatasource>()));
  gh.factory<_i68.AppCubit>(() => _i68.AppCubit(gh<_i7.AppUsecase>()));
  gh.lazySingleton<_i69.AuthRepository>(
      () => _i70.AuthRepositoryImpl(gh<_i10.AuthUserDatasource>()));
  gh.lazySingleton<_i71.AuthUseCase>(
      () => _i71.AuthUseCase(gh<_i69.AuthRepository>()));
  gh.factory<_i72.ChangePinCubit>(
      () => _i72.ChangePinCubit(gh<_i71.AuthUseCase>()));
  gh.lazySingleton<_i59.CheckActiveLoanContract>(
      () => _i59.CheckActiveLoanContract(gh<_i32.LoanContractRepository>()));
  gh.factory<_i73.CheckActiveLoanContractCubit>(() =>
      _i73.CheckActiveLoanContractCubit(gh<_i59.CheckActiveLoanContract>()));
  gh.lazySingleton<_i59.CollectCashFromMember>(
      () => _i59.CollectCashFromMember(gh<_i32.LoanContractRepository>()));
  gh.lazySingleton<_i59.CreateLoanContract>(
      () => _i59.CreateLoanContract(gh<_i32.LoanContractRepository>()));
  gh.factory<_i74.CreateLoanContractCubit>(
      () => _i74.CreateLoanContractCubit(gh<_i59.CreateLoanContract>()));
  gh.factory<_i75.DepositContractCubit>(
      () => _i75.DepositContractCubit(gh<_i76.GetDepositContractList>()));
  gh.factory<_i77.ForgotPinCubit>(
      () => _i77.ForgotPinCubit(gh<_i71.AuthUseCase>()));
  gh.factory<_i78.FundReceivedContractCubit>(
      () => _i78.FundReceivedContractCubit(gh<_i25.GetFundReceivedUsecase>()));
  gh.lazySingleton<_i59.GetCollectCashDetail>(
      () => _i59.GetCollectCashDetail(gh<_i32.LoanContractRepository>()));
  gh.lazySingleton<_i79.GetCurrentWeather>(
      () => _i79.GetCurrentWeather(gh<_i66.WeatherRepository>()));
  gh.lazySingleton<_i80.GetInvoiceDetail>(
      () => _i80.GetInvoiceDetail(gh<_i29.InvoiceRepository>()));
  gh.lazySingleton<_i59.GetLoanContractDetail>(
      () => _i59.GetLoanContractDetail(gh<_i32.LoanContractRepository>()));
  gh.lazySingleton<_i59.GetLoanContractList>(
      () => _i59.GetLoanContractList(gh<_i32.LoanContractRepository>()));
  gh.lazySingleton<_i81.GetNotificationDetail>(
      () => _i81.GetNotificationDetail(gh<_i41.NotiListRepository>()));
  gh.lazySingleton<_i81.GetNotifications>(
      () => _i81.GetNotifications(gh<_i41.NotiListRepository>()));
  gh.lazySingleton<_i82.GetOrderDetail>(
      () => _i82.GetOrderDetail(repository: gh<_i44.OrderRepository>()));
  gh.lazySingleton<_i82.GetOrders>(
      () => _i82.GetOrders(repository: gh<_i44.OrderRepository>()));
  gh.lazySingleton<_i83.GetShopListUsecase>(
      () => _i83.GetShopListUsecase(gh<_i52.ShopRepository>()));
  gh.lazySingleton<_i84.GetTransactionsList>(
      () => _i84.GetTransactionsList(gh<_i57.TransactionsRepository>()));
  gh.factory<_i85.InactiveMemberCubit>(
      () => _i85.InactiveMemberCubit(gh<_i37.MemberUsecase>()));
  gh.factory<_i86.InvoiceDetailCubit>(
      () => _i86.InvoiceDetailCubit(gh<_i80.GetInvoiceDetail>()));
  gh.factory<_i87.LoanContractCubit>(
      () => _i87.LoanContractCubit(gh<_i59.GetLoanContractList>()));
  gh.factory<_i88.LoanContractDetailCubit>(
      () => _i88.LoanContractDetailCubit(gh<_i59.GetLoanContractDetail>()));
  gh.factory<_i89.MemberChangePhoneCubit>(
      () => _i89.MemberChangePhoneCubit(gh<_i37.MemberUsecase>()));
  gh.factory<_i90.MemberChangePinCubit>(
      () => _i90.MemberChangePinCubit(gh<_i37.MemberUsecase>()));
  gh.lazySingleton<_i91.MemberProfileCubit>(
      () => _i91.MemberProfileCubit(gh<_i37.MemberUsecase>()));
  gh.factory<_i92.NotificationDetailCubit>(
      () => _i92.NotificationDetailCubit(gh<_i81.GetNotificationDetail>()));
  gh.factory<_i93.NotificationsCubit>(
      () => _i93.NotificationsCubit(gh<_i81.GetNotifications>()));
  gh.factory<_i94.OrderDetailCubit>(
      () => _i94.OrderDetailCubit(gh<_i82.GetOrderDetail>()));
  gh.factory<_i95.PaidCubit>(() => _i95.PaidCubit(
        gh<_i59.GetLoanContractDetail>(),
        gh<_i26.HeaderPanelCubit>(),
      ));
  gh.factory<_i96.ShopCubit>(
      () => _i96.ShopCubit(gh<_i83.GetShopListUsecase>()));
  gh.factory<_i97.StaticPageCubit>(
      () => _i97.StaticPageCubit(gh<_i54.StaticPageUsecase>()));
  gh.factory<_i98.ToCollectCubit>(() => _i98.ToCollectCubit(
        gh<_i59.GetLoanContractDetail>(),
        gh<_i26.HeaderPanelCubit>(),
      ));
  gh.factory<_i99.ToTransferCubit>(() => _i99.ToTransferCubit(
        gh<_i59.GetLoanContractDetail>(),
        gh<_i26.HeaderPanelCubit>(),
      ));
  gh.factory<_i100.TransactionsCubit>(
      () => _i100.TransactionsCubit(gh<_i84.GetTransactionsList>()));
  gh.factory<_i101.TransferCreditCubit>(() => _i101.TransferCreditCubit(
        gh<_i59.TransferToOneMember>(),
        gh<_i59.TransferToAllMember>(),
      ));
  gh.lazySingleton<_i102.UserTokenCubit>(
      () => _i102.UserTokenCubit(gh<_i64.UserTokenUsecase>()));
  gh.factory<_i103.WeatherCubit>(
      () => _i103.WeatherCubit(gh<_i79.GetCurrentWeather>()));
  gh.factory<_i55.AuthCubit>(() => _i55.AuthCubit(
        gh<_i71.AuthUseCase>(),
        gh<_i55.Ticker>(),
      ));
  gh.factory<_i104.CollectCashCubit>(
      () => _i104.CollectCashCubit(gh<_i59.CollectCashFromMember>()));
  gh.factory<_i105.CollectCashDetailCubit>(
      () => _i105.CollectCashDetailCubit(gh<_i59.GetCollectCashDetail>()));
  gh.factory<_i106.CompleteOrderCubit>(
      () => _i106.CompleteOrderCubit(gh<_i82.GetOrders>()));
  gh.factory<_i107.DraftOrderCubit>(
      () => _i107.DraftOrderCubit(gh<_i82.GetOrders>()));
  return getIt;
}
