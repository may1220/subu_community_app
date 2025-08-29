part of 'shop_cubit.dart';

// enum ShopStateStatus { initial, loading, success, searchSuccess, failure }

// class ShopState extends Equatable {
//   final ShopStateStatus status;
//   final ShopList? shops;
//   final ShopList? searchedShops;
//   final Failure? failure;

//   const ShopState({
//     this.status = ShopStateStatus.initial,
//     this.shops,
//     this.searchedShops,
//     this.failure,
//   });

//   ShopState copyWith(
//       {ShopStateStatus? status,
//       ShopList? shops,
//       ShopList? searchedShops,
//       Failure? failure}) {
//     return ShopState(
//         status: status ?? this.status,
//         shops: shops ?? this.shops,
//         searchedShops: searchedShops ?? this.searchedShops,
//         failure: failure ?? this.failure);
//   }

//   @override
//   List<Object?> get props => [status, shops, searchedShops, failure];
// }

@freezed
class ShopState with _$ShopState {
  const factory ShopState.initial() = _Initial;
  const factory ShopState.loading() = _Loading;
  const factory ShopState.success({
    required ShopList? shops,
  }) = _Success;
  const factory ShopState.searchSuccess({
    required ShopList? searchedShops,
    required ShopList? shops,
  }) = _SearchSuccess;
  const factory ShopState.error({required Failure failure}) = _Error;
}
