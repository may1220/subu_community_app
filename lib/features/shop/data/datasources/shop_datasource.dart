import 'package:injectable/injectable.dart';
import 'package:vshop/core/network/api_service.dart';
import 'package:vshop/features/shop/data/models/shop_list_model.dart';

abstract class ShopDatasource {
  Future<ShopsListModel> getShopList(String? searchTerm);
}

@LazySingleton(as: ShopDatasource)
class ShopDatasourceImple implements ShopDatasource {
  final ApiService apiService;

  ShopDatasourceImple(this.apiService);

  @override
  Future<ShopsListModel> getShopList(String? searchTerm) {
    return apiService.getShopsList(searchTerm: searchTerm);
  }
}
