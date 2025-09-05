import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
// import 'package:image_cropper/image_cropper.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:retrofit/http.dart';
import 'package:vshop/core/network/token_interceptor.dart';
import 'package:vshop/features/app/data/models/version_update_model.dart';
import 'package:vshop/features/deposit_contract/data/models/deposit_contract_response_model.dart';
import 'package:vshop/features/fund_receieve/data/models/models.dart';
import 'package:vshop/features/home/data/models/dashboard_model.dart';
import 'package:vshop/features/home/data/models/weather_model.dart';
import 'package:vshop/features/invoice/data/models/invoice_detail_model.dart';
import 'package:vshop/features/invoice/data/models/invoice_list_model.dart';
import 'package:vshop/features/loan_contract/data/models/collect_cash_detail_response_model.dart';
import 'package:vshop/features/loan_contract/data/models/collect_cash_response_model.dart';
import 'package:vshop/features/loan_contract/data/models/create_loan_contract_model.dart';
import 'package:vshop/features/loan_contract/data/models/loan_contract_detail_model.dart';
import 'package:vshop/features/loan_contract/data/models/loan_contract_list_model.dart';
import 'package:vshop/features/loan_contract/data/models/loan_contract_precreate_response_model.dart';
import 'package:vshop/features/loan_contract/data/models/request/create/create_contract_request_model.dart';
import 'package:vshop/features/loan_contract/data/models/request/transfer_request_model.dart';
import 'package:vshop/features/loan_contract/data/models/transfer_credit_point_response_model.dart';
import 'package:vshop/features/members/data/models/member_profile_upload_model.dart';
import 'package:vshop/features/members/data/models/models.dart';
import 'package:vshop/features/members/data/models/request_model/member_change_phone_request.dart';
import 'package:vshop/features/notifications/data/models/notification_detail_model.dart';
import 'package:vshop/features/notifications/data/models/notification_list_model.dart';
import 'package:vshop/features/shop/data/models/shop_list_model.dart';
import 'package:vshop/features/transactions/data/models/transactions_list_model.dart';
import 'package:vshop/flavors.dart';
import 'package:vshop/injection/injection_container.dart';

import '../../features/invoice/data/models/order_detail_model.dart';
import '../../features/invoice/data/models/order_list_model.dart';
import '../../features/loan_contract/data/models/request/collect_cash_request_model.dart';
import '../../features/members/data/models/member_change_phone_response.dart';
import '../../features/profile/data/models/static_response_model.dart';

part 'api_service.g.dart';

@injectable
@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String? baseUrl}) = _ApiService;
  @factoryMethod
  static ApiService create({@factoryParam String? baseUrl}) {
    String url = baseUrl ?? F.apiUrl;
    print('API URL (initial): $url');

    try {
      final uri = Uri.parse(url);

      // Detect loopback host (localhost/127.0.0.1)
      final isLoopback = uri.host == 'localhost' || uri.host == '127.0.0.1';

      if (!kIsWeb && Platform.isAndroid && isLoopback) {
        // Use 10.0.2.2 for Android emulator, not hardcoded LAN IP
        url = uri.replace(host: '192.168.88.66').toString();
      }
    } catch (e) {
      print("⚠️ URL parse failed, using original: $e");
    }

    final dio = Dio(
      BaseOptions(
        baseUrl: url,
        receiveTimeout: const Duration(milliseconds: 15000),
        connectTimeout: const Duration(milliseconds: 15000),
      ),
    );

    dio.interceptors.addAll([
      getIt<AppendTokenInterceptor>(),
      if (kDebugMode)
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 90,
        ),
    ]);

    print('API URL (final): $url');
    return ApiService(dio, baseUrl: url);
  }

  @Header("Content-Type:application/json")
  @POST("/data/2.5/weather")
  Future<WeatherModel> getWeather(
    @Query("appid") String appid,
    @Query("lat") String lat,
    @Query("lon") String lon,
    @Query("units") String units,
  );

  @GET("/v1/committees/getShopList")
  Future<ShopsListModel> getShopsList({
    @Query('search_term') String? searchTerm,
  });

  @GET("/v1/committees/{committee_id}/members")
  Future<MembersListModel> getMembers(
      {@Path("committee_id") required String committeeId,
      @Query('search_term') String? searchTerm,
      @Query('page_size') int? pageSize,
      @Query('page_no') int? pageNo,
      @Query('filters[is_member_only]') bool? isMemberOnly,
      @Query('filters[status]') String? status});

  @GET("/v1/committees/{committee_id}/member-id/{member_card_id}")
  Future<MemberProfileModel> getMemberProfileWithCardId(
      {@Path('committee_id') required String committeeId,
      @Path('member_card_id') required String memberCardId});

  @PATCH("/v1/members/{member_id}/change-pin")
  Future<MemberChangePINResponse> changeMemberPIN(
    @Path('member_id') String memberId,
    @Body() MemberChangePINRequest request,
  );

  @POST("/v1/members/{member_id}/change_ph_number")
  Future<MemberChangePhoneResponse> changeMemberPhone(
    @Path('member_id') String memberId,
    @Body() MemberChangePhoneRequest request,
  );

  @GET("/v1/committees/{committee_id}/deposits")
  Future<DepositContractListResponseModel> getDepositList({
    @Path('committee_id') required String committeeId,
    @Query('page_size') int? pageSize,
    @Query('page_no') int? pageNo,
  });
  @GET("/v1/fundingHandover")
  Future<FundReceivedContractListResponseModel> getFundReceivedList({
    @Query('filters[committee_id]') required String committeeId,
    @Query('filters[status]') required String status,
    @Query('page_size') int? pageSize,
    @Query('page_no') int? pageNo,
  });

  @GET("/v1/committees/{committee_id}/loans")
  Future<LoanContractListResponseModel> getLoanList({
    @Path('committee_id') required String committeeId,
    @Query('page_size') int? pageSize,
    @Query('page_no') int? pageNo,
  });

  @GET("/v1/committees/{committee_id}/get_loan_create_data")
  Future<LoanContractPrecreateResponseModel> checkActiveLoanContract({
    @Path('committee_id') required String committeeId,
  });

  @GET("/v1/committees/{committee_id}/loans/{loan_id}")
  Future<LoanContractDetailResponseModel> getLoanContractDetail(
      {@Path("committee_id") required String committeeId,
      @Path('loan_id') required String loanId,
      @Query('filters[detail][status]') String? filterWithStatus});

  @POST("/v1/committees/{committee_id}/loans-contract/create")
  Future<CreateLoanContractResponseModel> createLoanContract({
    @Path("committee_id") required String committeeId,
    @Body() required CreateContractRequestModel request,
  });

  @POST(
      "/v1/committees/{committee_id}/loans-contract/transfer_point/one_member")
  Future<TransferCreditPointResponseModel> transferPointToOneMember({
    @Path("committee_id") required String committeeId,
    @Body() required TransferCreditRequestModel request,
  });

  @POST(
      "/v1/committees/{committee_id}/loans-contract/transfer_point/all_member")
  Future<TransferCreditPointResponseModel> transferPointToAllMember({
    @Path("committee_id") required String committeeId,
    @Body() required TransferCreditRequestModel request,
  });
  @GET(
      "/v1/committees/{committee_id}/loans/{loan_id}/contracts/{loan_detail_id}")
  Future<CollectCashDetailResponseModel> collectCashPrepare({
    @Path("committee_id") required String committeeId,
    @Path("loan_id") required String loanId,
    @Path("loan_detail_id") required String loanDetailId,
  });

  @PATCH(
      "/v1/committees/{committee_id}/loans/{loan_id}/collect/{loan_detail_id}")
  Future<CollectCashResponseModel> collectCash({
    @Path("committee_id") required String committeeId,
    @Path("loan_id") required String loanId,
    @Path("loan_detail_id") required String loanDetailId,
    @Body() required CollectCashRequestModel request,
  });

  @GET("/v1/app-versions/committee")
  Future<VersionUpdateModel> getVersionStatus();

  @GET("/v1/committees/{committee_id}/dashboard")
  Future<DashboardModel> getDashboardData({
    @Path('committee_id') required String committeeId,
  });

  @GET("/v1/committees/{committees}/transaction_history")
  Future<TransactionsListModel> getTransactions(
      {@Path('committees') required String shopId,
      @Query('filters[year]') int? currentYear,
      @Query('page_size') int? pageSize,
      @Query('page_no') int? pageNo});

  @GET("/v1/notifications/committees")
  Future<NotiListModel> getNotifications(
      {@Query('page_size') int? pageSize, @Query('page_no') int? pageNo});

  @GET("/v1/notifications/committees/{noti_id}")
  Future<NotiDetailModel> getNotificationsDetail(
      {@Path('noti_id') required String notificationId});
  @GET("/v1/one-time-tokens/")
  Future<dynamic> getOneTimeToken();

  @MultiPart()
  @POST("/v1/members/{member_id}/upload_profile")
  Future<MemberProfileUploadModel> profileImageEdit(
      {@Path('member_id') required String memberId,
      @Part(name: "member_profile_img") required File file});

  @GET("/v1/static-pages/committee")
  Future<StaticPageResponseModel> getStaicPage({@Query('name') String? name});

  @GET('/v1/settlements')
  Future<OrderResponseModel> getOrders(
      {@Query('filters[status]') String? status = 'draft',
      @Query('filters[committee_id]') String? shopId,
      @Query('page_size') int? pageSize,
      @Query('search_term') String? searchTerm,
      @Query('page_no') int? pageNo});

  @GET('/v1/invoices')
  Future<OrderDetailResponseModel> getOrderDetail(
      {@Query('filters[status]') String? status,
      @Query('filters[settlement_id]') String? settlementId,
      @Query('page_size') int? pageSize,
      @Query('search_term') String? searchTerm,
      @Query('page_no') int? pageNo});

  @GET('/v1/invoices/{invoiceId}')
  Future<InvoiceDetailResponseModel> getInvoiceDetail({
    @Path('invoiceId') required String invoiceId,
  });
  @POST('/v1/notifications/update_device_id')
  Future<dynamic> updateDeviceToken(
      {@Body() required Map<String, String> updateToken});
}
