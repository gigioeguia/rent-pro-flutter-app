import '_property_step_three_base_model.dart';

// Commercial Property Model
class CommercialPropertyStepThreeModel extends AddPropertyStepThreeModel {
  CommercialPropertyStepThreeModel({
    super.propertyType,
    super.propertySize,
    super.unitNumber,
    super.parkingLot,
    super.condition,
    super.lotNumber,
    super.facilities,
    super.amenities,
    super.tenantPreference,
  });

  @override
  CommercialPropertyStepThreeModel copyWith({
    String? propertyType,
    String? propertySize,
    String? unitNumber,
    String? parkingLot,
    String? condition,
    String? lotNumber,
    List<int>? facilities,
    List<int>? amenities,
    List<String>? tenantPreference,
  }) {
    return CommercialPropertyStepThreeModel(
      propertyType: propertyType ?? this.propertyType,
      propertySize: propertySize ?? this.propertySize,
      unitNumber: unitNumber ?? this.unitNumber,
      parkingLot: parkingLot ?? this.parkingLot,
      condition: condition ?? this.condition,
      lotNumber: lotNumber ?? this.lotNumber,
      facilities: facilities ?? this.facilities,
      amenities: amenities ?? this.amenities,
      tenantPreference: tenantPreference ?? this.tenantPreference,
    );
  }

  factory CommercialPropertyStepThreeModel.fromJson(Map<String, dynamic> json) {
    final _propertyDetailsKey = json["property_detail"];
    final _propertyInfoJson = _propertyDetailsKey?["property_info"];
    final _roomInfo = json["room_info"];

    return CommercialPropertyStepThreeModel(
      propertyType: _propertyDetailsKey?["property_type"],
      propertySize: _propertyInfoJson?["property_size"],
      unitNumber: _propertyInfoJson?["unit_number"],
      parkingLot: _propertyDetailsKey?["parking_lot"],
      condition: _roomInfo?["condition"],
      lotNumber: _propertyInfoJson?["lot_number"],
      facilities: _propertyDetailsKey?["facilities"] == null
          ? null
          : List<int>.from(_propertyDetailsKey?["facilities"].map((x) => x)),
      amenities: _propertyDetailsKey?["amenities"] == null
          ? null
          : List<int>.from(_propertyDetailsKey?["amenities"].map((x) => x)),
      tenantPreference: _propertyDetailsKey?["tenant_preference"] == null
          ? null
          : List<String>.from(_propertyDetailsKey?["tenant_preference"].map((x) => x)),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      "property_type": propertyType,
      "parking_lot": parkingLot,
      "property_info": {
        "property_size": propertySize,
        "unit_number": unitNumber,
        "lot_number": lotNumber,
      },
      "room_info": {
        "condition": condition,
      },

      ...?facilities?.asMap().map((key, value) {
        return MapEntry("facilities[$key]", value);
      }),
      ...?amenities?.asMap().map((key, value) {
        return MapEntry("amenities[$key]", value);
      }),
      ...?tenantPreference?.asMap().map((key, value) {
        return MapEntry("tenant_preference[$key]", value);
      }),
    };
  }
}

// Land Property Model
class LandPropertyStepThreeModel extends AddPropertyStepThreeModel {
  LandPropertyStepThreeModel({
    super.propertyType,
    super.propertySize,
    super.lotNumber,
    super.amenities,
    super.tenantPreference,
  });

  @override
  LandPropertyStepThreeModel copyWith({
    String? propertyType,
    String? propertySize,
    String? lotNumber,
    List<int>? amenities,
    List<String>? tenantPreference,
  }) {
    return LandPropertyStepThreeModel(
      propertyType: propertyType ?? this.propertyType,
      propertySize: propertySize ?? this.propertySize,
      lotNumber: lotNumber ?? this.lotNumber,
      amenities: amenities ?? this.amenities,
      tenantPreference: tenantPreference ?? this.tenantPreference,
    );
  }

  factory LandPropertyStepThreeModel.fromJson(Map<String, dynamic> json) {
    final _propertyDetailsKey = json["property_detail"];
    final _propertyInfoKey = _propertyDetailsKey?["property_info"];

    return LandPropertyStepThreeModel(
      propertyType: _propertyDetailsKey?["property_type"],
      propertySize: _propertyInfoKey?["land_size"],
      lotNumber: _propertyInfoKey?["lot_number"],
      amenities: _propertyDetailsKey?["amenities"] == null
          ? null
          : List<int>.from(_propertyDetailsKey?["amenities"].map((x) => x)),
      tenantPreference: _propertyDetailsKey?["tenant_preference"] == null
          ? null
          : List<String>.from(_propertyDetailsKey?["tenant_preference"].map((x) => x)),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      "property_type": propertyType,
      "property_info": {
        "land_size": propertySize,
        "lot_number": lotNumber,
      },
      ...?amenities?.asMap().map((key, value) {
        return MapEntry("amenities[$key]", value);
      }),
      ...?tenantPreference?.asMap().map((key, value) {
        return MapEntry("tenant_preference[$key]", value);
      }),
    };
  }
}

// Plot Property Model
class PlotPropertyStepThreeModel extends AddPropertyStepThreeModel {
  PlotPropertyStepThreeModel({
    super.propertyType,
    super.propertySize,
    super.lotNumber,
    super.amenities,
    super.tenantPreference,
  });

  @override
  PlotPropertyStepThreeModel copyWith({
    String? propertyType,
    String? propertySize,
    String? lotNumber,
    List<int>? amenities,
    List<String>? tenantPreference,
  }) {
    return PlotPropertyStepThreeModel(
      propertyType: propertyType ?? this.propertyType,
      propertySize: propertySize ?? this.propertySize,
      lotNumber: lotNumber ?? this.lotNumber,
      amenities: amenities ?? this.amenities,
      tenantPreference: tenantPreference ?? this.tenantPreference,
    );
  }

  factory PlotPropertyStepThreeModel.fromJson(Map<String, dynamic> json) {
    final _propertyDetailsKey = json["property_detail"];
    final _propertyInfoKey = _propertyDetailsKey?["property_info"];

    return PlotPropertyStepThreeModel(
      propertyType: _propertyDetailsKey?["property_type"],
      propertySize: _propertyInfoKey?["land_size"],
      lotNumber: _propertyInfoKey?["lot_number"],
      amenities: _propertyDetailsKey?["amenities"] == null
          ? null
          : List<int>.from(_propertyDetailsKey?["amenities"].map((x) => x)),
      tenantPreference: _propertyDetailsKey?["tenant_preference"] == null
          ? null
          : List<String>.from(_propertyDetailsKey?["tenant_preference"].map((x) => x)),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      "property_type": propertyType,
      "property_info": {
        "land_size": propertySize,
        "lot_number": lotNumber,
      },
      ...?amenities?.asMap().map((key, value) {
        return MapEntry("amenities[$key]", value);
      }),
      ...?tenantPreference?.asMap().map((key, value) {
        return MapEntry("tenant_preference[$key]", value);
      }),
    };
  }
}

