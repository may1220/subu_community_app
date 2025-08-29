import 'package:injectable/injectable.dart';
import 'package:vshop/core/network/api_service.dart';
import 'package:vshop/features/app/data/models/version_update_model.dart';

abstract class AppDatasource {
  Future<VersionUpdateModel> getVersionStatus();
}

@LazySingleton(as: AppDatasource)
class AppDatasourceImpl implements AppDatasource {
  final ApiService apiService;

  AppDatasourceImpl(this.apiService);
  @override
  Future<VersionUpdateModel> getVersionStatus() {
    return apiService.getVersionStatus();
  }
}
