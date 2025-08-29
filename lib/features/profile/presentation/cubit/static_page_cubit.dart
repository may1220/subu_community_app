import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/profile/domain/entities/static_page_entity.dart';
import 'package:vshop/features/profile/domain/usecases/static_page_usecase.dart';

part 'static_page_state.dart';
part 'static_page_cubit.freezed.dart';

@injectable
class StaticPageCubit extends Cubit<StaticPageState> {
  final StaticPageUsecase staticPageUsecase;
  StaticPageCubit(this.staticPageUsecase) : super(StaticPageState.initial());

  Future<void> getStaticData(String name) async {
    var result = await staticPageUsecase.call(name);
    result.fold((failure) => emit(StaticPageState.error(failure: failure)),
        (r) => emit(StaticPageState.success(staticPageEntity: r)));
  }
}
