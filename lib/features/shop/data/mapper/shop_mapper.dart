import 'package:vshop/core/utils/core_mapper.dart';
import 'package:vshop/features/shop/data/models/shop_list_model.dart';
import 'package:vshop/features/shop/domain/entities/shop_list.dart';

class ShopListMapper implements CoreMapper<ShopsListModel, ShopList> {
  @override
  ShopList mapToDomain(ShopsListModel model) {
    var shopListModel = model.payload!.data;
    return ShopList(
        township:
            shopListModel.map((e) => TownshipMapper().mapToDomain(e)).toList());
  }

  @override
  ShopsListModel mapToModel(ShopList domain) {
    // TODO: implement mapToModel
    throw UnimplementedError();
  }
}

class ShopMapper implements CoreMapper<ShopModel, Shop> {
  @override
  Shop mapToDomain(ShopModel model) {
    return Shop(
        id: model.id,
        mmShopName: model.mmShopName,
        enShopName: model.enShopName,
        address: model.address,
        phoneNumber: model.phoneNumber,
        profileUrl: model.profilePreSign,
        bannerUrl: model.bannerPreSign,
        isActive: model.isActive);
  }

  @override
  ShopModel mapToModel(Shop domain) {
    // TODO: implement mapToModel
    throw UnimplementedError();
  }
}

class TownshipMapper implements CoreMapper<TownshipModel, Township> {
  @override
  Township mapToDomain(TownshipModel model) {
    return Township(
        id: model.id,
        mmTownshipName: model.mmTownshipName,
        enTownshipName: model.enTownshipName,
        shops: model.shops == null
            ? null
            : model.shops!.map((e) => ShopMapper().mapToDomain(e)).toList());
  }

  @override
  TownshipModel mapToModel(Township domain) {
    // TODO: implement mapToModel
    throw UnimplementedError();
  }
}
