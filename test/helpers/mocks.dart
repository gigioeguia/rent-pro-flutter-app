import 'package:mocktail/mocktail.dart';
import 'package:rent_pro_own/app/data/repositories/repositories.dart';

class MockPaymentsRepository extends Mock implements IPaymentsRepository {}

class MockPropertyRepository extends Mock implements IPropertyRepository {}

class MockMyRentRepository extends Mock implements IMyRentRepository {}

class MockMaintenanceRepository extends Mock implements IMaintenanceRepository {}

class MockApplicationRepository extends Mock implements IApplicationRepository {}

class MockCommonRepository extends Mock implements ICommonRepository {}

class MockDashboardRepository extends Mock implements IDashboardRepository {}

class MockWithdrawRepository extends Mock implements IWithdrawRepository {}

class MockTenantRepository extends Mock implements ITenantRepository {}

class MockLaborRepository extends Mock implements ILaborRepository {}