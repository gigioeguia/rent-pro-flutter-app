import '../../../core/core.dart';

abstract class AddPropertyStepModelBase {
  Map<String, dynamic> toJson();

  AddPropertyStepModelBase copyWith();
}

//-----------------Add Property Step One-----------------//
class AddPropertyStepOneModel extends AddPropertyStepModelBase {
  final int? categoryId;
  final PropertyType? propertyType;

  AddPropertyStepOneModel({
    this.categoryId,
    this.propertyType,
  });

  @override
  AddPropertyStepOneModel copyWith({
    int? categoryId,
    PropertyType? propertyType,
  }) {
    return AddPropertyStepOneModel(
      categoryId: categoryId ?? this.categoryId,
      propertyType: propertyType ?? this.propertyType,
    );
  }

  factory AddPropertyStepOneModel.fromJson(Map<String, dynamic> json) {
    return AddPropertyStepOneModel(
      propertyType: json["type"] == null ? null : PropertyType.fromString(json["type"]),
      categoryId: json["category_id"] ?? json["category"]?["id"],
    );
  }
  @override
  Map<String, dynamic> toJson() {
    return {
      "category_id": categoryId,
      "type": propertyType?.name,
    };
  }
}
