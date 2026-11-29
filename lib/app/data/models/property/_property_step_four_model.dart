import '_property_step_one_model.dart';

//-----------------Add Property Step Four-----------------//
class AddPropertyStepFourModel extends AddPropertyStepModelBase {
  AddPropertyStepFourModel({
    this.rentAmount,
    this.saleAmount,
    this.securityDeposit,
    this.securityDepositPeriod,
    this.utilityDeposit,
    this.lateFee,
    this.lateFeeAfterDays,
    this.minimumRentalPeriod,
  });

  final num? rentAmount;
  final num? saleAmount;
  final num? securityDeposit;
  final ({String? unit, String? value})? securityDepositPeriod;
  final num? utilityDeposit;
  final num? lateFee;
  final int? lateFeeAfterDays;
  final ({String? unit, String? value})? minimumRentalPeriod;

  String? get securityDepositPeriodString {
    if (securityDepositPeriod?.unit == null && securityDepositPeriod?.value == null) {
      return null;
    }
    return "${securityDepositPeriod?.value ?? "0"} ${securityDepositPeriod?.unit ?? ""}";
  }

  String? get minimumRentalPeriodString {
    if (minimumRentalPeriod?.unit == null && minimumRentalPeriod?.value == null) {
      return null;
    }
    return "${minimumRentalPeriod?.value ?? "0"} ${minimumRentalPeriod?.unit ?? ""}";
  }

  @override
  AddPropertyStepFourModel copyWith({
    num? rentAmount,
    num? saleAmount,
    num? securityDeposit,
    ({String? unit, String? value})? securityDepositPeriod,
    num? utilityDeposit,
    num? lateFee,
    int? lateFeeAfterDays,
    ({String? unit, String? value})? minimumRentalPeriod,
  }) {
    return AddPropertyStepFourModel(
      rentAmount: rentAmount ?? this.rentAmount,
      saleAmount: saleAmount ?? this.saleAmount,
      securityDeposit: securityDeposit ?? this.securityDeposit,
      securityDepositPeriod: securityDepositPeriod ?? this.securityDepositPeriod,
      utilityDeposit: utilityDeposit ?? this.utilityDeposit,
      lateFee: lateFee ?? this.lateFee,
      lateFeeAfterDays: lateFeeAfterDays ?? this.lateFeeAfterDays,
      minimumRentalPeriod: minimumRentalPeriod ?? this.minimumRentalPeriod,
    );
  }

  factory AddPropertyStepFourModel.fromJson(Map<String, dynamic> json) {
    return AddPropertyStepFourModel(
      rentAmount: json["monthly_rent"] ?? json["rent_info"]?["monthly_rent"],
      saleAmount: json["sale_amount"],
      securityDeposit: json["security_deposit"],
      securityDepositPeriod: (
        unit: json["rent_info"]?["security_deposit_unit"],
        value: json["rent_info"]?["security_deposit_value"],
      ),
      utilityDeposit: json["utility_deposit"],
      lateFee: json["late_fee"],
      lateFeeAfterDays: json["late_fee_after_days"],
      minimumRentalPeriod: (
        unit: json["rent_info"]?["min_rental_unit"],
        value: json["rent_info"]?["min_rental_value"],
      ),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      if (saleAmount != null && saleAmount! > 0) ...{
        "sale_amount": saleAmount,
      } else ...{
        "security_deposit": securityDeposit,
        "utility_deposit": utilityDeposit,
        "late_fee": lateFee,
        "late_fee_after_days": lateFeeAfterDays,
        "rent_info": {
          "monthly_rent": rentAmount,
          "security_deposit_unit": securityDepositPeriod?.unit,
          "security_deposit_value": securityDepositPeriod?.value,
          "min_rental_unit": minimumRentalPeriod?.unit,
          "min_rental_value": minimumRentalPeriod?.value,
        },
      },
    };
  }
}

class UnitRentPricingStepModel extends AddPropertyStepFourModel {
  UnitRentPricingStepModel({
    this.id,
    super.rentAmount,
    super.saleAmount,
    super.securityDeposit,
    super.securityDepositPeriod,
    super.utilityDeposit,
    super.lateFee,
    super.lateFeeAfterDays,
    super.minimumRentalPeriod,
  });

  final int? id;

  @override
  UnitRentPricingStepModel copyWith({
    int? id,
    num? rentAmount,
    num? saleAmount,
    num? securityDeposit,
    ({String? unit, String? value})? securityDepositPeriod,
    num? utilityDeposit,
    num? lateFee,
    int? lateFeeAfterDays,
    ({String? unit, String? value})? minimumRentalPeriod,
  }) {
    return UnitRentPricingStepModel(
      id: id ?? this.id,
      rentAmount: rentAmount ?? this.rentAmount,
      saleAmount: saleAmount ?? this.saleAmount,
      securityDeposit: securityDeposit ?? this.securityDeposit,
      securityDepositPeriod: securityDepositPeriod ?? this.securityDepositPeriod,
      utilityDeposit: utilityDeposit ?? this.utilityDeposit,
      lateFee: lateFee ?? this.lateFee,
      lateFeeAfterDays: lateFeeAfterDays ?? this.lateFeeAfterDays,
      minimumRentalPeriod: minimumRentalPeriod ?? this.minimumRentalPeriod,
    );
  }

  factory UnitRentPricingStepModel.fromJson(Map<String, dynamic> json) {
    return UnitRentPricingStepModel(
      id: json["id"],
      rentAmount: json["monthly_rent"] ?? json["rent_info"]?["monthly_rent"],
      saleAmount: json["sale_amount"],
      securityDeposit: json["security_deposit"],
      securityDepositPeriod: (
        unit: json["security_deposit_unit"],
        value: json["security_deposit_value"],
      ),
      utilityDeposit: json["utility_deposit"],
      lateFee: json["late_fee"],
      lateFeeAfterDays: json["late_fee_after_days"],
      minimumRentalPeriod: (
        unit: json["min_rental_unit"],
        value: json["min_rental_value"],
      ),
    );
  }
}

class UnitOrFlatRentPricing extends AddPropertyStepFourModel {
  UnitOrFlatRentPricing({
    this.rentPricingData,
    this.apiUnitIds,
  });
  final List<UnitRentPricingStepModel>? rentPricingData;
  final List<int>? apiUnitIds;

  @override
  num? get rentAmount => rentPricingData?.firstOrNull?.rentAmount;

  @override
  num? get saleAmount => rentPricingData?.firstOrNull?.saleAmount;

  @override
  UnitOrFlatRentPricing copyWith({
    num? rentAmount,
    num? saleAmount,
    num? securityDeposit,
    ({String? unit, String? value})? securityDepositPeriod,
    num? utilityDeposit,
    num? lateFee,
    int? lateFeeAfterDays,
    ({String? unit, String? value})? minimumRentalPeriod,
    List<UnitRentPricingStepModel>? rentPricingData,
  }) {
    return UnitOrFlatRentPricing(
      rentPricingData: rentPricingData ?? this.rentPricingData,
      apiUnitIds: apiUnitIds,
    );
  }

  factory UnitOrFlatRentPricing.fromJson(Map<String, dynamic> json) {
    final _pricingJson = json["units"];
    return UnitOrFlatRentPricing(
      rentPricingData: _pricingJson == null
          ? null
          : List<UnitRentPricingStepModel>.from(_pricingJson!.map((x) => UnitRentPricingStepModel.fromJson(x))),

      apiUnitIds: _pricingJson == null ? null : List<int>.from(_pricingJson!.map((x) => x["id"])),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      ...?rentPricingData?.asMap().map((key, value) {
        return MapEntry("units[$key]", {
          "monthly_rent": value.rentAmount,
          "sale_amount": value.saleAmount,
          "security_deposit": value.securityDeposit,
          "security_deposit_unit": value.securityDepositPeriod?.unit,
          "security_deposit_value": value.securityDepositPeriod?.value,
          "utility_deposit": value.utilityDeposit,
          "late_fee": value.lateFee,
          "late_fee_after_days": value.lateFeeAfterDays,
          "min_rental_unit": value.minimumRentalPeriod?.unit,
          "min_rental_value": value.minimumRentalPeriod?.value,
        });
      }),
    };
  }
}

