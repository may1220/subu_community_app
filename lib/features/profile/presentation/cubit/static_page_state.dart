part of 'static_page_cubit.dart';

@freezed
class StaticPageState with _$StaticPageState {
  const factory StaticPageState.initial() = _Initial;
  const factory StaticPageState.success(
      {required StaticPageEntity staticPageEntity}) = _Success;
  const factory StaticPageState.error({required Failure failure}) = _Error;
}
