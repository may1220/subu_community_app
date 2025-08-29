import 'package:injectable/injectable.dart';
import 'package:vshop/features/profile/data/models/static_response_model.dart';

import '../../../../core/network/api_service.dart';

abstract class ProfileDatasource {
  Future<StaticPageResponseModel> getStaticPageData(String name);
}

@LazySingleton(as: ProfileDatasource)
class ProfileDatasourceImpl implements ProfileDatasource {
  final ApiService apiService;

  ProfileDatasourceImpl(this.apiService);
  @override
  Future<StaticPageResponseModel> getStaticPageData(String name) {
    return apiService.getStaicPage(name: name);
  }
}
