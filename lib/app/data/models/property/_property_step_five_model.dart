import '../models.dart' as model show Phone;
import '_property_step_one_model.dart';

//-----------------Add Property Step Five-----------------//
class AddPropertyStepFiveModel extends AddPropertyStepModelBase {
  final String? fullName;
  final String? emailAddress;
  final model.Phone? whatsappNumber;
  final bool hideEmail;

  AddPropertyStepFiveModel({
    this.fullName,
    this.emailAddress,
    this.whatsappNumber,
    this.hideEmail = false,
  });

  @override
  AddPropertyStepFiveModel copyWith({
    String? fullName,
    String? emailAddress,
    model.Phone? whatsappNumber,
    bool? hideEmail,
  }) {
    return AddPropertyStepFiveModel(
      fullName: fullName ?? this.fullName,
      emailAddress: emailAddress ?? this.emailAddress,
      whatsappNumber: whatsappNumber ?? this.whatsappNumber,
      hideEmail: hideEmail ?? this.hideEmail,
    );
  }

  factory AddPropertyStepFiveModel.fromJson(Map<String, dynamic> json) {
    final _propertyDetailsKey = json["property_detail"];
    return AddPropertyStepFiveModel(
      fullName: _propertyDetailsKey?["full_name"],
      emailAddress: _propertyDetailsKey?["email"],
      whatsappNumber: _propertyDetailsKey?["phone"] == null
          ? null
          : model.Phone.fromJson(_propertyDetailsKey?["phone"]),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      "full_name": fullName,
      "email": emailAddress,
      "phone": whatsappNumber?.toJson(),
    };
  }
}

//-----------------Add Property Step Five-----------------//

