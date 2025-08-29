part of 'app_cubit.dart';

enum AppStateStatus { initial, loading, error, showUpdate, noUpdate }

class AppState extends Equatable {
  final AppStateStatus status;
  final VersionUpdate? versionUpdate;
  final Failure? failure;
  const AppState({required this.status, this.versionUpdate, this.failure});
  AppState copyWith(
      AppStateStatus? status, VersionUpdate? versionUpdate, Failure? failure) {
    return AppState(
        status: status ?? this.status,
        versionUpdate: versionUpdate ?? this.versionUpdate,
        failure: failure ?? this.failure);
  }

  @override
  List<Object?> get props => [status, versionUpdate];
}
