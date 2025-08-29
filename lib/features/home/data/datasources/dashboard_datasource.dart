import 'package:injectable/injectable.dart';
import 'package:vshop/core/network/api_service.dart';
import 'package:vshop/features/home/data/models/dashboard_model.dart';

abstract class DashboardDatasource {
  Future<DashboardModel> getDashboardData(String committeeId);
}

@LazySingleton(as: DashboardDatasource)
class DashboardDatasourceImpl implements DashboardDatasource {
  final ApiService apiService;

  DashboardDatasourceImpl(this.apiService);
  @override
  Future<DashboardModel> getDashboardData(String committeeId) {
    return apiService.getDashboardData(committeeId: committeeId);
  }
}
