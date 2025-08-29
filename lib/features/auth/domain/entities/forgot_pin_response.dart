import '../../data/models/forgot_pin_model.dart';

class ForgotPinResponse {
  final String? relatedCsPhone;

  ForgotPinResponse({this.relatedCsPhone});
  factory ForgotPinResponse.fromModel(ForgotPinModel model) {
    return ForgotPinResponse(
        relatedCsPhone: model.payload?.data?.relatedCSPhone);
  }
}
