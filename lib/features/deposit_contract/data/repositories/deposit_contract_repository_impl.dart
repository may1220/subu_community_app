import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/exception.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/features/deposit_contract/data/data.dart';
import 'package:vshop/features/deposit_contract/data/mapper/deposit_contract_mapper.dart';
import 'package:vshop/features/deposit_contract/domain/entities/entities.dart';
import 'package:vshop/features/deposit_contract/domain/repositories/deposit_contract_repository.dart';

@LazySingleton(as: DepositContractRepository)
class DepositContractRepositoryImpl implements DepositContractRepository {
  final DepositContractDatasource depositContractDatasource;
  var box = Hive.box<AuthResponse>("login_user");

  DepositContractRepositoryImpl(this.depositContractDatasource);
  @override
  Future<Either<Failure, DepositContractListResponse>> getDepositList(
      ContractRequestModel request) async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        String committeeId = box.get('auth_user')?.userId ?? '';

        DepositContractListResponseModel response =
            await depositContractDatasource.getDepositContractList(
                committeeId, request);
        DepositContractListMapper mapper = DepositContractListMapper();
        DepositContractListResponse depositContract =
            mapper.mapToDomain(response);
        return Right(depositContract);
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
