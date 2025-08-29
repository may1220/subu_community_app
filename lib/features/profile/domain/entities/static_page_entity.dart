import 'package:vshop/features/profile/data/models/static_response_model.dart';

class StaticPageEntity {
  final String? name;
  final String? content;
  final String? updatedAt;

  StaticPageEntity({this.name, this.content, this.updatedAt});
  factory StaticPageEntity.fromModel(StaticPageResponseModel model) {
    return StaticPageEntity(
        name: model.payload?.data?.name,
        content: model.payload?.data?.content,
        updatedAt: model.payload?.data?.updatedAt);
  }
}
