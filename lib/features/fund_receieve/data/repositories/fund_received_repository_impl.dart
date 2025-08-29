import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/exception.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';
import 'package:vshop/features/fund_receieve/data/datasources/datasources.dart';
import 'package:vshop/features/fund_receieve/data/models/models.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/features/deposit_contract/data/data.dart';

import '../../domain/entities/fundreceived_contract_response.dart';
import '../../domain/repositories/fund_received_repository.dart';

@LazySingleton(as: FundReceivedRepository)
class FundReceivedRepositoryImpl implements FundReceivedRepository {
  final FundReceivedDatasource fundReceivedDatasource;
  var box = Hive.box<AuthResponse>("login_user");

  FundReceivedRepositoryImpl(this.fundReceivedDatasource);
  @override
  Future<Either<Failure, FundReceivedContractListResponse>> getFundReceivedList(
      ContractRequestModel request) async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        String committeeId = box.get('auth_user')?.userId ?? '';

        FundReceivedContractListResponseModel response =
            await fundReceivedDatasource.getFundReceivedList(
                committeeId, request);

        FundReceivedContractListResponse fundReceivedListResponse =
            FundReceivedContractListResponse.fromModel(response);

        return Right(fundReceivedListResponse);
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
}
