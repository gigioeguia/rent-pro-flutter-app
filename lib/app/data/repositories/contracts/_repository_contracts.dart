import 'dart:io';

import 'package:fdevs_fitkit/fdevs_fitkit.dart' show Either;

import '../../models/models.dart';

/// Contratos abstractos (interfaces) de los repositorios críticos.
///
/// Definen el conjunto de métodos públicos que cada implementación debe
/// satisfacer. No contienen estado ni dependencias de `Ref`/`HTTPDioClient`,
/// lo que permite sustituirlas por mocks en tests.
abstract class IPaymentsRepository {
  Future<PaginatedListModel<SecurityDepositDetails>> getSecurityDepositList({
    int page = 1,
    String? search,
    String? status,
    String? fromDate,
    String? toDate,
    bool noPaging = false,
  });

  Future<SecurityDepositDetailsModel> getSecurityDepositDetails(int id);

  Future<PaginatedListModel<RentPaymentDetails>> getRentPaymentList({
    int page = 1,
    String? search,
    String? status,
    String? fromDate,
    String? toDate,
    bool noPaging = false,
  });

  Future<OfflinePaymentMethodModel> getOfflinePaymentMethodList();

  Future<Either<String, String>> manageOfflinePayment({
    required int gatewayId,
    required int invoiceId,
    required File invoiceReceipt,
    String? paymentNote,
    required String paymentType,
  });

  Future<PaginatedListModel<RefundRequestDetails>> getRefundRequestList({
    int page = 1,
    String? status,
    String? fromDate,
    String? toDate,
  });

  Future<RefundReasonModel> getRefundReasonList();

  Future<Either<String, RefundRequestDetails>> manageRefundRequest({
    int? id,
    required RefundRequestDetails data,
  });

  Future<Either<String, RefundRequestDetailsModel>> makeRefundPayment({
    required int id,
    required File file,
  });

  Future<Either<String, RefundRequestDetailsModel>> approveRefundPayment(int id);

  Future<InvoiceDetailsModel> getInvoiceDetails(String invoicePath);
}

abstract class IPropertyRepository {
  Future<PaginatedListModel<PropertyModel>> getProperties({
    int page = 1,
    String? search,
    int? status,
    String? sorting,
    int? categoryId,
    String? country,
    int? perPage,
    bool showRecommended = false,
    bool noPaging = false,
    bool availableForRent = false,
    String? type,
  });

  Future<PropertyResponseModel> getProperty(int id);

  Future<PropertyModel> manageProperty(PropertyModel data);

  Future<String> deleteProperty(int id);

  Future<String> changePropertyVisibility({
    required int id,
    required bool isPublished,
  });

  Future<HouseTypeListModel> getHouseType();

  Future<Either<String, PropertyReview>> manageReview({
    int? id,
    required int propertyId,
    required double rating,
    required String comment,
  });

  Future<PaginatedListModel<FavoriteProperty>> getFavorites({int page = 1});

  Future<String> createFavorite(int propertyId);

  Future<String> deleteFavorite(int favoriteId);

  // FacilityRepoMixin
  Future<FacilityAmenityListModel> getFacilities({
    int page = 1,
    bool noPaging = false,
    String? search,
  });

  Future<FacilityAmenity> manageFacility(FacilityAmenity data);

  Future<String> deleteFacility(int id);

  // AmenityRepoMixin
  Future<FacilityAmenityListModel> getAmenities({
    int page = 1,
    bool noPaging = false,
    String? search,
  });

  Future<FacilityAmenity> manageAmenity(FacilityAmenity data);

  Future<String> deleteAmenity(int id);
}

abstract class IMyRentRepository {
  Future<PaginatedListModel<RentDetails>> getRentList({
    int page = 1,
    String? search,
    String? status,
    bool noPaging = false,
  });

  Future<RentDetailsModel> getRentDetails(int id);

  Future<Either<String, RentDetailsModel>> manageRentInvite({
    int? id,
    required RentDetails data,
  });

  Future<Either<String, RentDetailsModel>> approveRent(int id);

  Future<Either<String, RentDetailsModel>> cancelRent(
    int id, {
    required String title,
    required String reason,
  });

  Future<Either<String, RentDetailsModel>> acceptRent(int id);

  Future<Either<String, RentDetailsModel>> processRent(
    int id,
    File agreementFile,
  );
}

abstract class IMaintenanceRepository {
  Future<PaginatedListModel<Maintenance>> getMaintenanceList({
    int page = 1,
    String? search,
    String? status,
  });

  Future<MaintenanceDetailsModel> getMaintenanceDetails(int id);

  Future<Either<String, MaintenanceDetailsModel>> manageMaintenance({
    int? id,
    required Maintenance data,
  });

  Future<Either<String, MaintenanceDetailsModel>> rejectMaintenance(
    int id, {
    required String note,
  });

  Future<Either<String, MaintenanceDetailsModel>> approveMaintenance(
    int id, {
    required int laborId,
    required num totalCosting,
    required String comments,
  });

  Future<Either<String, MaintenanceDetailsModel>> completeMaintenance(
    int id, {
    required String comments,
  });

  Future<MaintenanceReportModel> getMaintenanceReport({
    String? fromDate,
    String? toDate,
    int? propertyId,
  });
}

abstract class IApplicationRepository {
  Future<PaginatedListModel<Application>> getApplicationList({
    int page = 1,
    String? search,
    int? status,
  });

  Future<ApplicationDetailsModel> getApplicationDetails(int id);

  Future<ApplicationDetailsModel> manageApplication(Application data);

  Future<Either<String, ApplicationDetailsModel>> processApplication(
    int id,
    File agreementFile,
  );

  Future<Either<String, ApplicationDetailsModel>> signApplication(
    int id,
    File agreementFile,
  );

  Future<Either<String, ApplicationDetailsModel>> rejectApplication(
    int id, {
    required String reason,
  });

  Future<Either<String, ApplicationDetailsModel>> approveApplication(int id);
}

abstract class ICommonRepository {
  Future<LegalInfoModel> getTermsCondition();

  Future<LegalInfoModel> getAboutUs();

  Future<NotificationListModel> getNotifications();

  Future<Either<String, String>> markAllNotificationsAsRead();

  Future<Either<String, String>> markNotificationAsRead(String id);

  Future<ContactUsResponseModel> getSupportSession();

  Future<Either<String, ChatBubbleModel>> sendMessage({
    int? parentId,
    String? message,
    File? attachment,
  });
}

abstract class IDashboardRepository {
  Future<DashboardDataModel<T>> getDashboardData<T>({
    required String path,
    required T Function(Map<String, dynamic>) dataType,
    DashboardFilterModel? filter,
  });
}

abstract class IWithdrawRepository {
  Future<AdminWithdrawMethodModel> getAdminWithdrawMethods();

  Future<UserWithdrawMethodModel> getUserWithdrawMethods();

  Future<Either<String, UserWithdrawMethod>> manageUserWithdrawMethod({
    int? id,
    required UserWithdrawMethod data,
  });

  Future<Either<String, String>> deleteUserWithdrawMethod(int id);

  Future<Either<String, WithdrawDetailsModel>> createUserWithdrawRequest({
    required int methodId,
    required num amount,
  });

  Future<PaginatedListModel<WithdrawDetails>> getWithdrawRequests({
    int page = 1,
    bool noPaging = false,
    String? fromDate,
    String? toDate,
  });

  Future<WithdrawSummaryModel> getWithdrawSummary(int id);
}

abstract class ITenantRepository {
  Future<PaginatedListModel<Tenant>> getTenants({
    int page = 1,
    String? search,
    String? filter,
    bool noPaging = false,
  });

  Future<TenantDetails> getTenant(int id);

  Future<Tenant> manageTenant({
    int? id,
    required Tenant tenant,
  });
}

abstract class ILaborRepository {
  Future<PaginatedListModel<Labor>> getLabors({
    int page = 1,
    bool noPaging = false,
  });

  Future<Labor> getLabor(int id);

  Future<Either<String, Labor>> manageLabor({
    int? id,
    required Labor labor,
  });

  Future<Either<String, String>> deleteLabor(int id);
}
