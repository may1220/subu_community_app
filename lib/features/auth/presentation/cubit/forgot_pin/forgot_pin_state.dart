part of 'forgot_pin_cubit.dart';

@freezed
class ForgotPinState with _$ForgotPinState {
  const factory ForgotPinState.initial() = _Initial;

  const factory ForgotPinState.loading() = _Loading;
  const factory ForgotPinState.loaded({required ForgotPinResponse response}) =
      _Loaded;
  const factory ForgotPinState.error({required Failure failure}) = _Error;
}
