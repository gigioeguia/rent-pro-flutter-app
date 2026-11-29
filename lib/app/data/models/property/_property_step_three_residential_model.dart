import '_property_step_three_base_model.dart';

// House Property Model
class HousePropertyStepThreeModel extends AddPropertyStepThreeModel {
  HousePropertyStepThreeModel({
    super.houseType,
    super.houseTypeName,
    super.furnishings,
    super.bedrooms,
    super.bathrooms,
    super.kitchens,
    super.balcony,
    super.propertySize,
    super.condition,
    super.parkingLot,
    super.lotNumber,
    super.facilities,
    super.amenities,
    super.tenantPreference,
  });

  @override
  HousePropertyStepThreeModel copyWith({
    int? houseType,
    String? furnishings,
    String? bedrooms,
    String? bathrooms,
    String? kitchens,
    String? balcony,
    String? propertySize,
    String? condition,
    String? parkingLot,
    String? lotNumber,
    List<int>? facilities,
    List<int>? amenities,
    List<String>? tenantPreference,
  }) {
    return HousePropertyStepThreeModel(
      houseType: houseType ?? this.houseType,
      furnishings: furnishings ?? this.furnishings,
      bedrooms: bedrooms ?? this.bedrooms,
      bathrooms: bathrooms ?? this.bathrooms,
      kitchens: kitchens ?? this.kitchens,
      balcony: balcony ?? this.balcony,
      propertySize: propertySize ?? this.propertySize,
      condition: condition ?? this.condition,
      parkingLot: parkingLot ?? this.parkingLot,
      lotNumber: lotNumber ?? this.lotNumber,
      facilities: facilities ?? this.facilities,
      amenities: amenities ?? this.amenities,
      tenantPreference: tenantPreference ?? this.tenantPreference,
    );
  }

  factory HousePropertyStepThreeModel.fromJson(Map<String, dynamic> json) {
    final _propertyDetailsKey = json["property_detail"];
    final _roomInfoKey = json["room_info"];
    final _propertyInfoKey = _propertyDetailsKey?["property_info"];

    return HousePropertyStepThreeModel(
      houseType: json["house_type_id"],
      houseTypeName: json["house_type"]?["name"],
      furnishings: _propertyDetailsKey?["furnishing"],
      bedrooms: _roomInfoKey?["bedroom"],
      bathrooms: _roomInfoKey?["bathroom"],
      kitchens: _roomInfoKey?["kitchen"],
      balcony: _roomInfoKey?["balcony"],
      propertySize: _propertyInfoKey?["property_size"],
      condition: _roomInfoKey?["condition"],
      parkingLot: _propertyDetailsKey?["parking_lot"],
      lotNumber: _propertyInfoKey?["lot_number"],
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
      "house_type_id": houseType,
      "furnishing": furnishings,
      "room_info": {
        "bedroom": bedrooms,
        "bathroom": bathrooms,
        "kitchen": kitchens,
        "balcony": balcony,
        "condition": condition,
      },
      "property_info": {
        "property_size": propertySize,
        "lot_number": lotNumber,
      },
      "parking_lot": parkingLot,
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

// Apartment Property Model
class ApartmentPropertyStepThreeModel extends AddPropertyStepThreeModel {
  ApartmentPropertyStepThreeModel({
    super.buildingName,
    super.furnishings,
    super.residentialType,
    super.floorRange,
    super.unitNumber,
    super.bedrooms,
    super.bathrooms,
    super.kitchens,
    super.balcony,
    super.propertySize,
    super.condition,
    super.parkingLot,
    super.lotNumber,
    super.facilities,
    super.amenities,
    super.tenantPreference,
  });

  @override
  ApartmentPropertyStepThreeModel copyWith({
    String? buildingName,
    String? furnishings,
    String? residentialType,
    String? floorRange,
    String? unitNumber,
    String? bedrooms,
    String? bathrooms,
    String? kitchens,
    String? balcony,
    String? propertySize,
    String? condition,
    String? parkingLot,
    String? lotNumber,
    List<int>? facilities,
    List<int>? amenities,
    List<String>? tenantPreference,
  }) {
    return ApartmentPropertyStepThreeModel(
      buildingName: buildingName ?? this.buildingName,
      furnishings: furnishings ?? this.furnishings,
      residentialType: residentialType ?? this.residentialType,
      floorRange: floorRange ?? this.floorRange,
      unitNumber: unitNumber ?? this.unitNumber,
      bedrooms: bedrooms ?? this.bedrooms,
      bathrooms: bathrooms ?? this.bathrooms,
      kitchens: kitchens ?? this.kitchens,
      balcony: balcony ?? this.balcony,
      propertySize: propertySize ?? this.propertySize,
      condition: condition ?? this.condition,
      parkingLot: parkingLot ?? this.parkingLot,
      lotNumber: lotNumber ?? this.lotNumber,
      facilities: facilities ?? this.facilities,
      amenities: amenities ?? this.amenities,
      tenantPreference: tenantPreference ?? this.tenantPreference,
    );
  }

  factory ApartmentPropertyStepThreeModel.fromJson(Map<String, dynamic> json) {
    final _propertyDetailsKey = json["property_detail"];
    final _propertyInfoKey = _propertyDetailsKey?["property_info"];
    final _roomInfoKey = json["room_info"];

    return ApartmentPropertyStepThreeModel(
      buildingName: json["building_name"],
      furnishings: _propertyDetailsKey?["furnishing"],
      residentialType: _propertyDetailsKey?["residential_type"],
      floorRange: _roomInfoKey?["floor_rang"],
      unitNumber: _propertyInfoKey?["unit_number"],
      bedrooms: _roomInfoKey?["bedroom"],
      bathrooms: _roomInfoKey?["bathroom"],
      kitchens: _roomInfoKey?["kitchen"],
      balcony: _roomInfoKey?["balcony"],
      condition: _roomInfoKey?["condition"],
      propertySize: _propertyInfoKey?["property_size"],
      parkingLot: _propertyDetailsKey?["parking_lot"],
      lotNumber: _propertyInfoKey?["lot_number"],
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
      "building_name": buildingName,
      "furnishing": furnishings,
      "residential_type": residentialType,
      "room_info": {
        "floor_rang": floorRange,
        "bedroom": bedrooms,
        "bathroom": bathrooms,
        "kitchen": kitchens,
        "balcony": balcony,
        "condition": condition,
      },
      "property_info": {
        "unit_number": unitNumber,
        "property_size": propertySize,
        "lot_number": lotNumber,
      },
      "parking_lot": parkingLot,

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

// Room Property Model
class RoomPropertyStepThreeModel extends AddPropertyStepThreeModel {
  RoomPropertyStepThreeModel({
    super.residentialType,
    super.furnishings,
    super.condition,
    super.propertySize,
    super.parkingLot,
    super.facilities,
    super.amenities,
    super.tenantPreference,
  });

  @override
  RoomPropertyStepThreeModel copyWith({
    String? residentialType,
    String? furnishings,
    String? condition,
    String? propertySize,
    String? parkingLot,
    List<int>? facilities,
    List<int>? amenities,
    List<String>? tenantPreference,
  }) {
    return RoomPropertyStepThreeModel(
      residentialType: residentialType ?? this.residentialType,
      furnishings: furnishings ?? this.furnishings,
      condition: condition ?? this.condition,
      propertySize: propertySize ?? this.propertySize,
      parkingLot: parkingLot ?? this.parkingLot,
      facilities: facilities ?? this.facilities,
      amenities: amenities ?? this.amenities,
      tenantPreference: tenantPreference ?? this.tenantPreference,
    );
  }

  factory RoomPropertyStepThreeModel.fromJson(Map<String, dynamic> json) {
    final _propertyDetailsKey = json["property_detail"];
    final _roomInfoKey = json["room_info"];

    return RoomPropertyStepThreeModel(
      residentialType: _propertyDetailsKey?["residential_type"],
      furnishings: _propertyDetailsKey?["furnishing"],
      condition: _roomInfoKey?["condition"],
      propertySize: _roomInfoKey?["room_size"],
      parkingLot: _propertyDetailsKey?["parking_lot"],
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
      "residential_type": residentialType,
      "furnishing": furnishings,
      "parking_lot": parkingLot,
      "room_info": {
        "condition": condition,
        "room_size": propertySize,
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

// Bungalow Property Model
class BungalowPropertyStepThreeModel extends AddPropertyStepThreeModel {
  BungalowPropertyStepThreeModel({
    super.propertyType,
    super.propertySize,
    super.bedrooms,
    super.bathrooms,
    super.condition,
    super.parkingLot,
    super.facilities,
    super.amenities,
    super.tenantPreference,
  });

  @override
  BungalowPropertyStepThreeModel copyWith({
    String? propertyType,
    String? propertySize,
    String? bedrooms,
    String? bathrooms,
    String? condition,
    String? parkingLot,
    List<int>? facilities,
    List<int>? amenities,
    List<String>? tenantPreference,
  }) {
    return BungalowPropertyStepThreeModel(
      propertyType: propertyType ?? this.propertyType,
      propertySize: propertySize ?? this.propertySize,
      bedrooms: bedrooms ?? this.bedrooms,
      bathrooms: bathrooms ?? this.bathrooms,
      condition: condition ?? this.condition,
      parkingLot: parkingLot ?? this.parkingLot,
      facilities: facilities ?? this.facilities,
      amenities: amenities ?? this.amenities,
      tenantPreference: tenantPreference ?? this.tenantPreference,
    );
  }

  factory BungalowPropertyStepThreeModel.fromJson(Map<String, dynamic> json) {
    final _propertyDetailsKey = json["property_detail"];
    final _propertyInfoKey = _propertyDetailsKey?["property_info"];
    final _roomInfoKey = json["room_info"];

    return BungalowPropertyStepThreeModel(
      propertyType: _propertyDetailsKey?["property_type"],
      propertySize: _propertyInfoKey?["property_size"],
      bedrooms: _roomInfoKey?["bedroom"],
      bathrooms: _roomInfoKey?["bathroom"],
      condition: _roomInfoKey?["condition"],
      parkingLot: _propertyDetailsKey?["parking_lot"],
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
      "property_info": {
        "property_size": propertySize,
      },
      "room_info": {
        "bedroom": bedrooms,
        "bathroom": bathrooms,
        "condition": condition,
      },
      "parking_lot": parkingLot,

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

