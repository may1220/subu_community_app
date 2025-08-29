import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/exception.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/features/loan_contract/data/datasources/loan_contract_datasource.dart';
import 'package:vshop/features/loan_contract/data/mapper/loan_contract_mapper.dart';
import 'package:vshop/features/loan_contract/data/models/collect_cash_detail_response_model.dart';
import 'package:vshop/features/loan_contract/data/models/collect_cash_response_model.dart';
import 'package:vshop/features/loan_contract/data/models/create_loan_contract_model.dart';
import 'package:vshop/features/loan_contract/data/models/loan_contract_detail_model.dart';
import 'package:vshop/features/loan_contract/data/models/loan_contract_list_model.dart';
import 'package:vshop/features/loan_contract/data/models/loan_contract_precreate_response_model.dart';
import 'package:vshop/features/loan_contract/data/models/request/collect_cash_request_model.dart';
import 'package:vshop/features/loan_contract/data/models/request/create/create_contract_request_model.dart';
import 'package:vshop/features/loan_contract/data/models/request/loan_contract_detail_request_model.dart';
import 'package:vshop/features/loan_contract/data/models/request/transfer_request_model.dart';
import 'package:vshop/features/loan_contract/data/models/transfer_credit_point_response_model.dart';
import 'package:vshop/features/loan_contract/domain/entities/collect_cash_detail_response.dart';
import 'package:vshop/features/loan_contract/domain/entities/collect_cash_response.dart';
import 'package:vshop/features/loan_contract/domain/entities/create_loan_contract_response.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_detail.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_precreate_response.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_list.dart';
import 'package:vshop/features/deposit_contract/data/models/request_model/contract_request_model.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/features/loan_contract/domain/entities/transfer_credit_point_response.dart';
import 'package:vshop/features/loan_contract/domain/repositories/loan_contract_repository.dart';

@LazySingleton(as: LoanContractRepository)
class LoanContractRepositoryImpl implements LoanContractRepository {
  final LoanContractDatasource loanContractDatasource;
  var box = Hive.box<AuthResponse>("login_user");

  LoanContractRepositoryImpl(this.loanContractDatasource);
  @override
  Future<Either<Failure, LoanContractListResponse>> getLoanList(
      ContractRequestModel request) async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        String committeeId = box.get('auth_user')?.userId ?? '';
        LoanContractListResponseModel response =
            await loanContractDatasource.getLoanlist(committeeId, request);
        LoanContractListMapper mapper = LoanContractListMapper();
        LoanContractListResponse loanContract = mapper.mapToDomain(response);
        return Right(loanContract);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    } on Exception catch (e) {
      return Left(UnknownFailure('Unknown Error', 'something wrong $e'));
    }
  }

  @override
  Future<Either<Failure, LoanContractPrecreateResponse>>
      checkActiveLoanContract() async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        String committeeId = box.get('auth_user')?.userId ?? '';
        LoanContractPrecreateResponseModel model =
            await loanContractDatasource.checkActiveLoanContract(committeeId);
        LoanContractPreCreateMapper mapper = LoanContractPreCreateMapper();
        LoanContractPrecreateResponse loanContractPrecreateResponse =
            mapper.mapToDomain(model);
        return Right(loanContractPrecreateResponse);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    } on Exception catch (e) {
      return Left(UnknownFailure('Unknown Error', 'something wrong $e'));
    }
  }

  @override
  Future<Either<Failure, CreateLoanContractResponse>> createLoanContract(
      CreateContractRequestModel param) async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        dynamic tokenResponse = await loanContractDatasource.requestToken();
        var token = tokenResponse['payload']['data']['token'];

        CreateContractRequestModel requestModel = CreateContractRequestModel(
            payBackDate: param.payBackDate,
            confirmPin: param.confirmPin,
            ott: token);
        String committeeId = box.get('auth_user')?.userId ?? '';
        CreateLoanContractResponseModel model = await loanContractDatasource
            .createLoanContract(committeeId, requestModel);
        CreateLoanContractMapper mapper = CreateLoanContractMapper();
        CreateLoanContractResponse response = mapper.mapToDomain(model);
        return Right(response);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    } on Exception catch (e) {
      return Left(UnknownFailure('Unknown Error', 'something wrong $e'));
    }
  }

  @override
  Future<Either<Failure, LoanContractDetailResponse>> getLoanContractDetail(
      LoanContractDetailRequestModel param) async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        String committeeId = box.get('auth_user')?.userId ?? '';
        LoanContractDetailResponseModel model = await loanContractDatasource
            .getLoanContractDetail(committeeId, param);
        LoanContractDetailMapper mapper = LoanContractDetailMapper();
        LoanContractDetailResponse response = mapper.mapToDomain(model);
        return Right(response);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    } on Exception catch (e) {
      return Left(UnknownFailure('Unknown Error', 'something wrong $e'));
    }
  }

  @override
  Future<Either<Failure, TransferCreditPointResponse>>
      transferCreditPointToAllMember(TransferCreditRequestModel param) async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        dynamic tokenResponse = await loanContractDatasource.requestToken();
        var token = tokenResponse['payload']['data']['token'];

        TransferCreditRequestModel requestModel = TransferCreditRequestModel(
            memberId: param.memberId,
            loanId: param.loanId,
            confirmPin: param.confirmPin,
            ott: token);
        String committeeId = box.get('auth_user')?.userId ?? '';
        TransferCreditPointResponseModel model = await loanContractDatasource
            .transferCreditPointToAllMember(committeeId, requestModel);
        TransferCreditMapper mapper = TransferCreditMapper();
        TransferCreditPointResponse response = mapper.mapToDomain(model);
        return Right(response);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    } on Exception catch (e) {
      return Left(UnknownFailure('Unknown Error', 'something wrong $e'));
    }
  }

  @override
  Future<Either<Failure, TransferCreditPointResponse>>
      transferCreditPointToOneMember(TransferCreditRequestModel param) async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        dynamic tokenResponse = await loanContractDatasource.requestToken();
        var token = tokenResponse['payload']['data']['token'];

        TransferCreditRequestModel requestModel = TransferCreditRequestModel(
            memberId: param.memberId,
            loanId: param.loanId,
            confirmPin: param.confirmPin,
            ott: token);
        String committeeId = box.get('auth_user')?.userId ?? '';
        TransferCreditPointResponseModel model = await loanContractDatasource
            .transferCreditPointToOneMember(committeeId, requestModel);
        TransferCreditMapper mapper = TransferCreditMapper();
        TransferCreditPointResponse response = mapper.mapToDomain(model);
        return Right(response);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    } on Exception catch (e) {
      return Left(UnknownFailure('Unknown Error', 'something wrong $e'));
    }
  }

  @override
  Future<Either<Failure, CollectCashResponse>> collectCashFromMember(
      CollectCashParam param, CollectCashRequestModel request) async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        dynamic tokenResponse = await loanContractDatasource.requestToken();
        var token = tokenResponse['payload']['data']['token'];
        CollectCashRequestModel requestModel =
            CollectCashRequestModel(confirmPin: request.confirmPin, ott: token);

        print("CheckCashCollect ${requestModel.toJson()}");
        String committeeId = box.get('auth_user')?.userId ?? '';
        CollectCashResponseModel model = await loanContractDatasource
            .collectCashFromMember(committeeId, param, requestModel);
        CollectCashMapper mapper = CollectCashMapper();
        CollectCashResponse response = mapper.mapToDomain(model);
        return Right(response);
      } else {
        return const Left(
            ConnectionFailure('No Internet', 'Check Internet Connection!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    } on Exception catch (e) {
      return Left(UnknownFailure('Unknown Error', 'something wrong $e'));
    }
  }

  @override
  Future<Either<Failure, CollectCashDetailResponse>> collectCashDetail(
      CollectCashParam param) async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        String committeeId = box.get('auth_user')?.userId ?? '';
        CollectCashDetailResponseModel model =
            await loanContractDatasource.collectCashDetail(committeeId, param);
        CollectCashDetailMapper mapper = CollectCashDetailMapper();
        CollectCashDetailResponse response = mapper.mapToDomain(model);
        return Right(response);
      } else {
        return const Left(
            ConnectionFailure('No Internet', 'Check Internet Connection!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    } on Exception catch (e) {
      return Left(UnknownFailure('Unknown Error', 'something wrong $e'));
    }
  }
}
