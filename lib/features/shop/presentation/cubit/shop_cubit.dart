import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/shop/domain/entities/shop_list.dart';
import 'package:vshop/features/shop/domain/usecases/shop_usecase.dart';

part 'shop_state.dart';
part 'shop_cubit.freezed.dart';

@injectable
class ShopCubit extends Cubit<ShopState> {
  final GetShopListUsecase getShopListUsecase;
  ShopCubit(this.getShopListUsecase) : super(const ShopState.initial());

  void getInitialShops() async {
    if (state == const ShopState.initial()) {
      getShops();
    }
  }

  void getShops() async {
    emit(const ShopState.loading());
    var result = await getShopListUsecase.call();
    result.fold((l) => emit(ShopState.error(failure: l)),
        (r) => emit(ShopState.success(shops: r)));
  }

  void searchShops(String? searchTerm) async {
    var shops = state.maybeWhen(
      searchSuccess: (searchedShops, shops) {
        return shops;
      },
      success: (shops) {
        return shops;
      },
      orElse: () {},
    );
    emit(const ShopState.loading());

    var result = await getShopListUsecase.call(searchTerm: searchTerm);
    result.fold((l) => emit(ShopState.error(failure: l)), (r) {
      emit(ShopState.searchSuccess(shops: shops, searchedShops: r));
    });
  }

  void clearSearch() {
    var shop = state.maybeWhen(
      searchSuccess: (searchedShops, shops) {
        emit(ShopState.success(shops: shops));
      },
      success: (shops) {
        emit(ShopState.success(shops: shops));
      },
      orElse: () {},
    );
  }
}
