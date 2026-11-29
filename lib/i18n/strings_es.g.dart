///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsEs with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEs({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.es,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <es>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsEs _root = this; // ignore: unused_field

	@override 
	TranslationsEs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEs(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$es common = _Translations$common$es._(_root);
	@override late final _Translations$exceptions$es exceptions = _Translations$exceptions$es._(_root);
	@override late final _Translations$prompt$es prompt = _Translations$prompt$es._(_root);
	@override late final _Translations$form$es form = _Translations$form$es._(_root);
	@override late final _Translations$action$es action = _Translations$action$es._(_root);
	@override late final _Translations$pages$es pages = _Translations$pages$es._(_root);
	@override late final _Translations$enums$es enums = _Translations$enums$es._(_root);
}

// Path: common
class _Translations$common$es implements Translations$common$en {
	_Translations$common$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get profile => 'Perfil';
	@override String get language => 'Idioma';
	@override String get subscriptionPlan => 'Plan de Suscripción';
	@override String get contactUs => 'Contáctanos';
	@override String get termsAndConditions => 'Términos y Condiciones';
	@override String get aboutUs => 'Acerca de Nosotros';
	@override String get logout => 'Cerrar Sesión';
	@override String get editProfile => 'Editar Perfil';
	@override String get fullName => 'Nombre Completo';
	@override String get email => 'Correo Electrónico';
	@override String get mobileNumber => 'Número de Móvil';
	@override String get address => 'Dirección';
	@override String get postalCode => 'Código Postal';
	@override String get city => 'Ciudad';
	@override String get country => 'País';
	@override String get state => 'Estado/Provincia';
	@override String get password => 'Contraseña';
	@override String get forgotPassword => 'Contraseña olvidada';
	@override String get tenant => 'Inquilino';
	@override String get landlord => 'Propietario';
	@override String get cancelRenting => 'Cancelar Alquiler';
	@override String get startDate => 'Fecha de Inicio';
	@override String get endDate => 'Fecha de Finalización';
	@override String get fromDate => 'Desde la Fecha';
	@override String get toDate => 'Hasta la Fecha';
	@override String get online => 'En Línea';
	@override String get bankList => 'Lista de Bancos';
	@override String get withdrawMethod => 'Método de Retiro';
	@override String get uploadPaymentReceipt => 'Subir Comprobante de Pago';
	@override TextSpan offlinePaymentNote({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [
		const TextSpan(text: 'Nota: '),
		note('El pago requiere aprobación manual por parte del administrador dentro de'),
		const TextSpan(text: ' '),
		duraion('24~48 horas.'),
	]);
	@override String get reviews => 'Reseñas';
	@override String get description => 'Descripción';
	@override String get about => 'Acerca de';
	@override String get propertyTypes => 'Tipos de Propiedad';
	@override String get features => 'Características';
	@override String get floorPlans => 'Planos de Planta';
	@override String get buildingDetails => 'Detalles del Edificio';
	@override String get buildingName => 'Nombre del Edificio';
	@override String get propertyAddress => 'Dirección de la Propiedad';
	@override String get completionYear => 'Año de Finalización';
	@override String get lotNumber => 'Número de Lote';
	@override String get residentialType => 'Tipo Residencial';
	@override String get furnishings => 'Mobiliario';
	@override String get floorRange => 'Rango de Piso';
	@override String get bedrooms => 'Dormitorios';
	@override String get bathrooms => 'Baños';
	@override String get propertySize => 'Tamaño de la Propiedad';
	@override String get rentalPeriod => 'Período de Alquiler';
	@override String get securityDeposit => 'Depósito de Seguridad';
	@override String get utilityBill => 'Factura de Servicios';
	@override String get facilities => 'Instalaciones';
	@override String get amenities => 'Comodidades';
	@override String get expiringReason => 'Motivo de Vencimiento';
	@override String get tenantDetails => 'Detalles del Inquilino';
	@override String get typeOfTenant => 'Tipo de Inquilino';
	@override String get tenantName => 'Nombre del Inquilino';
	@override String get nidPassport => 'NID/Pasaporte';
	@override String get nidPassportId => '${_root.common.nidPassport} ID';
	@override String get tenantId => 'ID del Inquilino';
	@override String get dateOfBirth => 'Fecha de Nacimiento';
	@override String get gender => 'Género';
	@override String get nominee => 'Nominado';
	@override String get name => 'Nombre';
	@override String get optional => 'Opcional';
	@override String get nomineeName => '${_root.common.nominee} ${_root.common.name}';
	@override String get nomineeEmail => '${_root.common.nominee} ${_root.common.email}';
	@override late final _Translations$common$nomineeMobile$es nomineeMobile = _Translations$common$nomineeMobile$es._(_root);
	@override String get emergencyContact => 'Contacto de Emergencia';
	@override String get relation => 'Relación';
	@override String get relationWith => 'Relación Con ${_root.common.relation}';
	@override String get relationWithYou => 'Relación ${_root.common.relation} Con Usted';
	@override String get company => 'Compañía';
	@override String get companyName => '${_root.common.company} ${_root.common.name}';
	@override String get companySSMNo => 'Núm. SSM de ${_root.common.company}';
	@override String get workplace => 'Lugar de Trabajo';
	@override String get officePhoneNo => 'Número de Teléfono de Oficina';
	@override String get officeMobileNo => 'Número de Móvil de ${_root.common.mobileNumber}';
	@override String get vehicle => 'Vehículo';
	@override late final _Translations$common$vehiclesInfo$es vehiclesInfo = _Translations$common$vehiclesInfo$es._(_root);
	@override String get vehiclesType => 'Tipo de ${_root.common.vehicle}';
	@override late final _Translations$common$vehicleRegistrationNo$es vehicleRegistrationNo = _Translations$common$vehicleRegistrationNo$es._(_root);
	@override String get vehicleBrand => 'Marca del ${_root.common.vehicle}';
	@override String get rentProperty => 'Alquilar Propiedad';
	@override String get propertyDetails => 'Detalles de la Propiedad';
	@override String get propertyId => 'ID de la Propiedad';
	@override String get propertyType => 'Tipo de Propiedad';
	@override String get propertyName => 'Nombre de la Propiedad';
	@override String get paymentDetails => 'Detalles del Pago';
	@override String get monthlyRent => 'Alquiler Mensual';
	@override String get thisMonthPayment => 'Pago de Este Mes';
	@override String get totalPaidRent => 'Alquiler Total Pagado';
	@override String get dueRent => 'Alquiler Pendiente';
	@override String get rentStartDate => '${_root.common.startDate} del Alquiler';
	@override String get rentEndDate => '${_root.common.endDate} del Alquiler';
	@override String get status => 'Estado';
	@override String get rentAgreementPdf => 'PDF del Contrato de Alquiler';
	@override String get noFile => 'Sin Archivo';
	@override String get tenantImageOp => 'Imagen del Inquilino ${_root.common.optional}';
	@override String get addNewVechicle => 'Añadir Nuevos Vehículos';
	@override String get uploadNidPassport => 'Subir NID/Pasaporte';
	@override String get nidPassportUploadNote => 'Solo se aceptarán archivos de tipo imagen. Límite de archivo de hasta 2.5 MB.';
	@override String get search => 'Buscar';
	@override String get sortBy => 'Ordenar por';
	@override String get subscription => 'Suscripción';
	@override String get downloading => 'Descargando...';
	@override String get downloadSuccess => '¡Archivo descargado con éxito!';
	@override String get addPropertyBannerTitle => '¿Busca Alquilar su Propiedad?';
	@override String get application => 'Solicitud';
	@override String get tenantHasPaidDeposit => 'El inquilino ha pagado el depósito.';
	@override String get askProcessingRentApplication => '¿Está seguro de procesar esta solicitud de alquiler de propiedad?';
	@override String get dateAndTime => 'Fecha y Hora';
	@override String get applicationDetails => 'Detalles de la Solicitud';
	@override String get depositStatus => 'Estado del Depósito';
	@override String get uploadRentAgreement => 'Subir Contrato de Alquiler';
	@override String get uploadFilePDF => 'Subir Archivo (PDF)';
	@override String get askSelectRentAgreement => 'Por favor, seleccione un archivo de documento de acuerdo.';
	@override String get landlordRentAgreementPDF => 'PDF del Contrato de Alquiler del Propietario';
	@override String get tenantRentAgreementPDF => 'PDF del Contrato de Alquiler del Inquilino';
	@override TextSpan landlordApplicationApproveNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Nota: '),
		note('Solo apruebe la solicitud después de que el inquilino realice un pago de depósito.'),
	]);
	@override String get reasonOfRejection => 'Motivo del Rechazo';
	@override String get youveRejectedThisApplication => 'Usted ha rechazado esta solicitud';
	@override String get landlordDetails => 'Detalles del Propietario';
	@override String get landlordName => 'Nombre del Propietario';
	@override String get downloadRentAgreement => 'Descargar Contrato de Alquiler';
	@override TextSpan acceptTermsConditions({required InlineSpanBuilder toc}) => TextSpan(children: [
		const TextSpan(text: 'Aceptar '),
		toc('Términos y Condiciones'),
	]);
	@override TextSpan tenantAgreementSignNote1({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Nota: '),
		note('Por favor, descargue y lea el acuerdo. Envíe el acuerdo firmado al propietario a través de WhatsApp o correo electrónico.'),
	]);
	@override TextSpan tenantAgreementSignNote2({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Nota: '),
		note('El propietario aprueba la solicitud, cuando el inquilino paga la seguridad, los servicios públicos y el pago anticipado de un mes de alquiler.'),
	]);
	@override TextSpan completeRentAgreementPdf({required InlineSpanBuilder complete}) => TextSpan(children: [
		const TextSpan(text: 'Contrato de Alquiler (PDF) '),
		complete('Acuerdo Completo'),
	]);
	@override TextSpan tenantApplicationDepositNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Nota : '),
		note('El propietario aprueba la solicitud, cuando el inquilino paga la seguridad, los servicios públicos y el pago anticipado de un mes de alquiler.'),
	]);
	@override String get whatsapp => 'Whatsapp';
	@override String get applicationList => 'Lista de Solicitudes';
	@override String get viewDetails => 'Ver Detalles';
	@override String get searchHint => '${_root.common.search}...';
	@override String get home => 'Inicio';
	@override String get dashboard => 'Panel de Control';
	@override String get tenants => 'Inquilinos';
	@override String get maintenance => 'Mantenimiento';
	@override String get maintenanceList => 'Lista de Mantenimiento';
	@override String get maintenanceReport => 'Informe de Mantenimiento';
	@override String get labor => 'Mano de Obra';
	@override String get applications => 'Solicitudes';
	@override String get rentInvitation => 'Invitación de Alquiler';
	@override String get payment => 'Pago';
	@override String get rentPayment => 'Pago de Alquiler';
	@override String get depositUtilityPayment => 'Depósito y Pago de Servicios';
	@override String get refundRequest => 'Solicitud de Reembolso';
	@override String get withdrawRequest => 'Solicitud de Retiro';
	@override String get myProperty => 'Mi Propiedad';
	@override String get myRent => 'Mi Alquiler';
	@override String get wishlist => 'Lista de Deseos';
	@override String get properties => 'Propiedades';
	@override String get allProperties => 'Todas las Propiedades';
	@override String get totalPropery => 'Propiedad Total';
	@override String get occupied => 'Ocupado';
	@override String get vacant => 'Vacante';
	@override String get accounting => 'Contabilidad';
	@override String get totalIncome => 'Ingreso Total';
	@override String get totalExpense => 'Gasto Total';
	@override String get currentBalance => 'Saldo Actual';
	@override String get totalWithdrawal => 'Total (Retiro)';
	@override String get totalProperties => 'Propiedades Totales';
	@override String get totalTenant => 'Inquilinos Totales';
	@override String get totalRentPaid => 'Alquiler Total Pagado';
	@override String get totalRentDue => 'Alquiler Total Pendiente';
	@override String get totalApplication => 'Solicitudes Totales';
	@override String get pendingApplication => 'Solicitud Pendiente';
	@override String get processingApplication => 'Solicitud en Proceso';
	@override String get approveApplication => 'Solicitud Aprobada';
	@override String get rejectApplication => 'Solicitud Rechazada';
	@override String get maintenanceCost => 'Costo de Mantenimiento';
	@override String get transactionSummary => 'Resumen de Transacciones';
	@override String get maintenanceRequest => 'Solicitud de Mantenimiento';
	@override String get notifications => 'Notificaciones';
	@override String get myProperties => 'Mis Propiedades';
	@override String get recommendationProperties => 'Propiedades Recomendadas';
	@override String get laborList => 'Lista de Mano de Obra';
	@override String get addLabor => 'Añadir Mano de Obra';
	@override String get laborDetails => 'Detalles de Mano de Obra';
	@override String get laborSalary => 'Salario de Mano de Obra';
	@override String get editLabor => 'Editar Mano de Obra';
	@override String get addNewLabor => 'Añadir Nueva Mano de Obra';
	@override String get enterAmount => 'Ingresar Cantidad';
	@override String get maintenanceDetails => 'Detalles de Mantenimiento';
	@override String get laborName => 'Nombre de la Mano de Obra';
	@override String get comment => 'Comentario';
	@override String get image => 'Imagen';
	@override String get complete => 'Completado';
	@override String get details => 'Detalles';
	@override String get title => 'Título';
	@override String get date => 'Fecha';
	@override String get reason => 'Motivo';
	@override String get edit => 'Editar';
	@override String get property => 'Propiedad';
	@override String get completeYourProfile => 'Complete su Perfil';
	@override String get profileImage => 'Imagen de Perfil';
	@override String get imagePickHint => 'Solo imagen JPEG y PNG con un tamaño máximo de 120x120 píxeles.';
	@override String get invoiceId => 'ID de Factura';
	@override String get depositAmount => 'Cantidad del Depósito';
	@override String get landlordPhone => 'Teléfono del Propietario';
	@override String get rentalAdvance => 'Alquiler (Anticipo)';
	@override String get totalAmount => 'Cantidad Total';
	@override String get rentAmount => 'Monto del Alquiler';
	@override String get adminCharge => 'Cargo Administrativo';
	@override String get editAccount => 'Editar Cuenta';
	@override String get addNewAccount => 'Añadir Nueva Cuenta';
	@override String get transactionId => 'ID de Transacción';
	@override String get transactionType => 'Tipo de Transacción';
	@override String get requestDate => 'Fecha de Solicitud';
	@override String get amount => 'Cantidad';
	@override String get fee => 'Tarifa';
	@override String get paymentStatus => 'Estado del Pago';
	@override String get generatedTime => 'Hora Generada';
	@override TextSpan systemGeneratedReportHint({required InlineSpan appName}) => TextSpan(children: [
		const TextSpan(text: 'Este es un informe generado por el sistema de '),
		appName,
	]);
	@override String get withdrawHistory => 'Historial de Retiros';
	@override String get history => 'Historial';
	@override String get withdrawAmount => 'Monto a Retirar';
	@override String get availableBalance => 'Saldo Disponible';
	@override String get withdrawCharge => 'Cargo por Retiro';
	@override String get paymentMethod => 'Método de Pago';
	@override String get requestSendSuccess => '¡Solicitud enviada con éxito!';
	@override String get paymentReceiptSubmitSuccess => 'Comprobante de pago enviado con éxito.';
	@override String get refundReason => 'Motivo del Reembolso';
	@override String get note => 'Nota';
	@override String get refundReceiveSuccess => 'Reembolso recibido con éxito.';
	@override String get downloadPaymentReceipt => 'Descargar Comprobante de Pago';
	@override String get invoice => 'Factura';
	@override String get selectPropertyToSeeInvoice => 'Seleccione una propiedad para ver el número de factura...';
	@override String get bankAccName => 'Nombre de la Cuenta Bancaria';
	@override String get bankName => 'Nombre del Banco';
	@override String get bankAccNum => 'Número de Cuenta Bancaria';
	@override String get thankYou => '¡Gracias!';
	@override String get basicInfo => 'Información Básica';
	@override String get descriptionPricing => 'Descripción y Precios';
	@override String get contact => 'Contacto';
	@override String get photos => 'Fotos';
	@override String get successfullySubmitted => '¡Enviado con éxito!';
	@override String get editProperty => 'Editar Propiedad';
	@override String get addNewProperty => 'Añadir Nueva Propiedad';
	@override String get propertyManageRequestSuccess => 'Su anuncio ha sido enviado para revisión.';
	@override String get postAnotherProperty => 'Publicar Otra Propiedad';
	@override String get browseYourProperty => 'Explorar Su Propiedad';
	@override TextSpan stepIndicator({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [
		const TextSpan(text: 'Paso '),
		step,
		const TextSpan(text: ' de '),
		totalSteps,
	]);
	@override String get whatWouldYouLikeToPost => '¿Qué le gustaría Publicar?';
	@override String get category => 'Categoría';
	@override String get invalidCategory => 'Categoría No Válida';
	@override String get unitNumber => 'Número de Unidad';
	@override String get sqft => 'pies cuadrados';
	@override String get propertySizeMustBeGreaterThan0 => 'El tamaño de la propiedad debe ser mayor que cero';
	@override String get whatAreTheFacility => '¿Cuáles son las instalaciones?';
	@override String get whatAreTheAmenity => '¿Cuáles son las comodidades?';
	@override String get parkingLot => 'Estacionamiento';
	@override String get houseType => 'Tipo de Casa';
	@override String get value => 'Valor';
	@override String get unitLotSize => 'Tamaño de Unidad / Lote';
	@override String get landSize => 'Tamaño del Terreno';
	@override String get acres => 'acre(s)';
	@override String get roomSize => 'Tamaño de la Habitación';
	@override String get askTenantPreference => '¿Cuál es su preferencia de inquilino?';
	@override String get couple => 'Pareja';
	@override String describeTheProperty({required String propertyType}) => 'Describa la ${propertyType}';
	@override String get adTitle => 'Título del Anuncio';
	@override String get minimumRentalPeriod => 'Período Mínimo de Alquiler';
	@override String get whatsappNumber => 'Número de ${_root.common.whatsapp}';
	@override String get hideOrDisplayEmail => 'Ocultar o mostrar dirección de correo electrónico';
	@override String thankYouForPostingProperty({required String appName}) => '¡Gracias por publicar en ${appName}!';
	@override String get propertyList => 'Lista de Propiedades';
	@override String get newInviteRent => 'Nueva Invitación de Alquiler';
	@override String get rentAgreement => 'Contrato de Alquiler';
	@override String get rentDetails => 'Detalles del Alquiler';
	@override TextSpan landlordRentInvitationPendingNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Nota: '),
		note('Por favor, espere a que el inquilino acepte la invitación.'),
	]);
	@override String get rent => 'Alquiler';
	@override String get editTenant => 'Editar Inquilino';
	@override String get addNewTenant => 'Añadir Nuevo Inquilino';
	@override String get shareInstallLink => 'Compartir Enlace de Instalación';
	@override String get tenantList => 'Lista de Inquilinos';
	@override String get editMaintenanceRequest => 'Editar Solicitud de Mantenimiento';
	@override String get addNewMaintenance => 'Añadir Nuevo Mantenimiento';
	@override String get landlordId => 'ID del Propietario';
	@override TextSpan tenantAgrementUnderReviewNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Nota '),
		note('Su acuerdo está en revisión. Por favor, espere hasta que el propietario apruebe su alquiler.'),
	]);
	@override String get editReview => 'Editar Reseña';
	@override String get writeAReview => 'Escribir una reseña';
	@override String get selectRating => 'Seleccionar Puntuación';
	@override String get enterYourOpinion => 'Ingrese Su Opinión';
	@override String get askToEnterReviewMsg => 'Por favor, ingrese un mensaje de reseña';
	@override String get pressBackAgainToExit => 'Presione atrás de nuevo para salir.';
	@override String get selectPaymentMethod => 'Seleccionar Método de Pago';
	@override String get filter => 'Filtrar';
	@override String get perMonth => '/1 Mes';
	@override String searchHintWithAppName({required String appName}) => 'Buscar algo en ${appName}...';
	@override String get propertyInfo => 'Información de la Propiedad';
	@override String get units => 'Unidades';
	@override String get depositPeriod => 'Período de Depósito';
	@override String get facilitiesList => 'Lista de Instalaciones';
	@override String get facility => 'Instalación';
	@override String get amenity => 'Comodidad';
	@override String get amenitiesList => 'Lista de Comodidades';
	@override String get addNewFacility => 'Añadir Nueva Instalación';
	@override String get editFacility => 'Editar Instalación';
	@override String get facilityName => 'Nombre de la Instalación';
	@override String get amenityName => 'Nombre de la Comodidad';
	@override String get addNewAmenity => 'Añadir Nueva Comodidad';
	@override String get editAmenity => 'Editar Comodidad';
	@override String get family => 'Familia';
	@override String get lateFee => 'Recargo por Mora';
	@override String get lateFeeAfterDays => '${_root.common.lateFee} Después de (Días)';
	@override String propertyPricing({required String propertyType}) => 'Precios de ${propertyType}';
	@override String get thankYouSoMuchYouHaveJustPublishedYourProperty => 'Muchas gracias, acaba de publicar su propiedad';
	@override String get titleAndDescription => 'Título y Descripción';
	@override String get rentPricing => 'Precios de Alquiler';
	@override String get step => 'Paso';
	@override String get of => 'DE';
	@override String get pricing => 'Precios';
	@override String get sameRentForAllUnit => 'Mismo alquiler para todas las unidades';
	@override String get unit => 'unidad';
	@override String get pleaseSelectAnUnitFirst => 'Por favor, seleccione una unidad primero.';
	@override String get saleAmount => 'Monto de Venta';
	@override String get selectCategory => 'Seleccione una Categoría';
	@override String get pleaseSelectACategory => 'Por favor, seleccione una categoría';
	@override String get pleaseEnterAdTitle => 'Por favor, ingrese el título del anuncio';
	@override String get addCoverPhoto => 'Añadir Foto de Portada';
	@override String get findAProperty => 'Encontrar una propiedad';
	@override String get categories => 'Categorías';
	@override String get recmmendedProperties => 'Propiedades Recomendadas';
	@override String get recentSearch => 'Búsqueda Reciente';
	@override String get pleaseEnterYourAccountNumber => 'Por favor, ingrese su número de cuenta.';
	@override String get pleaseSelectALanguageToContinue => 'Por favor, seleccione un idioma para continuar.';
	@override String get subscribe => 'Suscribirse';
	@override String get noFacilitiesFound => '¡No se encontraron instalaciones!';
	@override String get invalidLaborDetailsPleaseTryAgain => 'Detalles de mano de obra no válidos, por favor, intente de nuevo';
	@override String get maintenanceWork => 'Trabajo de Mantenimiento';
	@override String get selectLabor => 'Seleccionar Mano de Obra';
	@override String get enterMaintenanceCost => 'Ingresar costo de mantenimiento';
	@override String get pleaseEnterMaintenanceCost => 'Por favor, ingrese el costo de mantenimiento';
	@override String get writeComment => 'Escribir comentario';
	@override String get maintenancePending => 'Mantenimiento Pendiente';
	@override String get yourEarnings => 'Sus Ganancias';
	@override String get totalPaid => 'Total Pagado';
	@override String get linkANewBankAccount => 'Vincular una nueva cuenta bancaria';
	@override String get payoutRequest => 'Solicitud de Pago';
}

// Path: exceptions
class _Translations$exceptions$es implements Translations$exceptions$en {
	_Translations$exceptions$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get somethingWentWrong => 'Algo salió mal, por favor, intente de nuevo';
	@override String get noNidPassport => 'No se proporcionó imagen de NID/Pasaporte.';
	@override String get noRentPropertyFound => 'No se encontró propiedad de alquiler para este inquilino.';
	@override String get noPropertyFoundWithKeyWord => '¡No se encontró propiedad!\nPor favor, intente con diferentes palabras clave';
	@override String get noSubscriptionFoundRefreshPage => '¡No se encontró plan de suscripción!\nPor favor, actualice la página e intente de nuevo.';
	@override String invalidApiDataRefreshPage({required String dataType}) => '¡Información ${dataType} no válida! Por favor, actualice la página e intente de nuevo.';
	@override String get invalidDownloadUrl => '¡URL de descarga no válida!';
	@override String failedToSaveFile({required String error}) => '¡Error al guardar el archivo! ${error}';
	@override String errorOpeningFile({required String error}) => '¡Error al abrir el archivo! ${error}';
	@override String get noVehicleInfoProvided => 'No se proporcionó información del vehículo.';
	@override String get yourApplicationRejected => 'Su Solicitud ha sido rechazada';
	@override late final _Translations$exceptions$noApplicationFoundHint$es noApplicationFoundHint = _Translations$exceptions$noApplicationFoundHint$es._(_root);
	@override late final _Translations$exceptions$noPropertyFoundHint$es noPropertyFoundHint = _Translations$exceptions$noPropertyFoundHint$es._(_root);
	@override String get noImageProvided => 'No se Proporcionó Imagen';
	@override late final _Translations$exceptions$noStatusMaintenantFound$es noStatusMaintenantFound = _Translations$exceptions$noStatusMaintenantFound$es._(_root);
	@override String get noDepositFound => '¡No se encontró depósito de seguridad!\nPuede ver los depósitos de seguridad cuando estén disponibles';
	@override String get noRentPaymentFound => '¡No se encontró pago de alquiler!\nPuede ver los pagos de alquiler cuando estén disponibles';
	@override String get transactionSummaryApiException => 'Error al obtener el resumen de transacciones.';
	@override String get noWithdrawRequestFound => '¡No se encontró solicitud!\nPor favor, intente crear una solicitud de retiro para verla aquí.';
	@override String get withdrawRequestNotApproved => '¡Esta solicitud de retiro no ha sido aprobada!.';
	@override String get nonZeroError => 'Por favor, ingrese una cantidad válida mayor que cero.';
	@override String minAmountError({required String minValue}) => 'La cantidad debe ser al menos ${minValue}.';
	@override String maxAmountError({required String maxValue}) => 'La cantidad no debe exceder ${maxValue}.';
	@override String get selectPaymentMethodHint => 'Por favor, seleccione un método de pago primero.';
	@override late final _Translations$exceptions$noStatusRefundReqFound$es noStatusRefundReqFound = _Translations$exceptions$noStatusRefundReqFound$es._(_root);
	@override late final _Translations$exceptions$refundRequestHint$es refundRequestHint = _Translations$exceptions$refundRequestHint$es._(_root);
	@override String oneToTenRequiredField({required String value}) => 'Por favor, seleccione el número de ${value}';
	@override String get invalidDateRange => 'Rango de fechas no válido.';
	@override String valueMustBeGreaterThanZero({required String value}) => '${value} debe ser mayor que cero.';
	@override late final _Translations$exceptions$editProperty$es editProperty = _Translations$exceptions$editProperty$es._(_root);
	@override late final _Translations$exceptions$rentInvitation$es rentInvitation = _Translations$exceptions$rentInvitation$es._(_root);
	@override String get notenantFoundList => '¡No hay inquilinos!\nPor favor, intente añadir un inquilino para verlo aquí.';
	@override String get noFeaturesProvided => 'No se proporcionaron características.';
	@override String get noNotificationFound => 'No hay notificaciones disponibles.\nPuede ver sus notificaciones aquí cuando estén disponibles.';
	@override String get noFacilitiesFound => 'No se encontraron instalaciones.';
	@override String get noAmenitiesFound => '¡No se encontraron comodidades!';
	@override String get noLaborFound => 'No se encontró mano de obra\nPor favor, intente de nuevo más tarde.';
	@override String get areYouSureYouWantToRemoveThisUnit => '¿Está seguro de que desea eliminar esta unidad?';
}

// Path: prompt
class _Translations$prompt$es implements Translations$prompt$en {
	_Translations$prompt$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$logout$es logout = _Translations$prompt$logout$es._(_root);
	@override late final _Translations$prompt$application$es application = _Translations$prompt$application$es._(_root);
	@override late final _Translations$prompt$labor$es labor = _Translations$prompt$labor$es._(_root);
	@override late final _Translations$prompt$maintenanceRequest$es maintenanceRequest = _Translations$prompt$maintenanceRequest$es._(_root);
	@override late final _Translations$prompt$withdrawMethod$es withdrawMethod = _Translations$prompt$withdrawMethod$es._(_root);
	@override late final _Translations$prompt$unsavedChanges$es unsavedChanges = _Translations$prompt$unsavedChanges$es._(_root);
	@override late final _Translations$prompt$property$es property = _Translations$prompt$property$es._(_root);
	@override late final _Translations$prompt$rentInvitation$es rentInvitation = _Translations$prompt$rentInvitation$es._(_root);
	@override late final _Translations$prompt$sessionExpired$es sessionExpired = _Translations$prompt$sessionExpired$es._(_root);
	@override late final _Translations$prompt$noInternet$es noInternet = _Translations$prompt$noInternet$es._(_root);
	@override late final _Translations$prompt$permissionHandler$es permissionHandler = _Translations$prompt$permissionHandler$es._(_root);
	@override late final _Translations$prompt$imagePicker$es imagePicker = _Translations$prompt$imagePicker$es._(_root);
	@override late final _Translations$prompt$verificationDialog$es verificationDialog = _Translations$prompt$verificationDialog$es._(_root);
	@override late final _Translations$prompt$notification$es notification = _Translations$prompt$notification$es._(_root);
	@override late final _Translations$prompt$genericDeletePrompt$es genericDeletePrompt = _Translations$prompt$genericDeletePrompt$es._(_root);
	@override late final _Translations$prompt$subscriptionModal$es subscriptionModal = _Translations$prompt$subscriptionModal$es._(_root);
}

// Path: form
class _Translations$form$es implements Translations$form$en {
	_Translations$form$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$fullName$es fullName = _Translations$form$fullName$es._(_root);
	@override late final _Translations$form$email$es email = _Translations$form$email$es._(_root);
	@override late final _Translations$form$password$es password = _Translations$form$password$es._(_root);
	@override late final _Translations$form$confirmPassword$es confirmPassword = _Translations$form$confirmPassword$es._(_root);
	@override late final _Translations$form$mobileNumber$es mobileNumber = _Translations$form$mobileNumber$es._(_root);
	@override late final _Translations$form$address1$es address1 = _Translations$form$address1$es._(_root);
	@override late final _Translations$form$address2$es address2 = _Translations$form$address2$es._(_root);
	@override late final _Translations$form$postalCode$es postalCode = _Translations$form$postalCode$es._(_root);
	@override late final _Translations$form$city$es city = _Translations$form$city$es._(_root);
	@override late final _Translations$form$state$es state = _Translations$form$state$es._(_root);
	@override late final _Translations$form$country$es country = _Translations$form$country$es._(_root);
	@override late final _Translations$form$otp$es otp = _Translations$form$otp$es._(_root);
	@override late final _Translations$form$title$es title = _Translations$form$title$es._(_root);
	@override late final _Translations$form$date$es date = _Translations$form$date$es._(_root);
	@override late final _Translations$form$reason$es reason = _Translations$form$reason$es._(_root);
	@override late final _Translations$form$withdrawMethod$es withdrawMethod = _Translations$form$withdrawMethod$es._(_root);
	@override late final _Translations$form$fileField$es fileField = _Translations$form$fileField$es._(_root);
	@override late final _Translations$form$note$es note = _Translations$form$note$es._(_root);
	@override late final _Translations$form$gender$es gender = _Translations$form$gender$es._(_root);
	@override late final _Translations$form$anyField$es anyField = _Translations$form$anyField$es._(_root);
	@override late final _Translations$form$anyDropdown$es anyDropdown = _Translations$form$anyDropdown$es._(_root);
}

// Path: action
class _Translations$action$es implements Translations$action$en {
	_Translations$action$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get next => 'Siguiente';
	@override String get getStarted => 'Comenzar';
	@override String get skip => 'Saltar';
	@override String get select => 'Seleccionar';
	@override String get save => 'Guardar';
	@override String get signIn => 'Iniciar Sesión';
	@override String get signUp => 'Registrarse';
	@override String get kContinue => 'Continuar';
	@override String get clearAll => 'Borrar Todo';
	@override String get cancelRenting => _root.common.cancelRenting;
	@override String get send => 'Enviar';
	@override String get pay => 'Pagar';
	@override String get remove => 'Eliminar';
	@override String get goBack => 'Volver';
	@override String get buyNow => 'Comprar Ahora';
	@override String get no => 'No';
	@override String get open => 'Abrir';
	@override String get addProperty => 'Añadir Propiedad';
	@override String get process => 'Procesar';
	@override String get approve => 'Aprobar';
	@override String get reject => 'Rechazar';
	@override String get viewRent => 'Ver Alquiler';
	@override String get openNavigationMenu => 'Abrir menú de navegación';
	@override String get seeAll => 'Ver Todo';
	@override String get update => 'Actualizar';
	@override String get printTransaction => 'Imprimir Transacción';
	@override String get payoutRequest => 'Solicitud de Pago';
	@override String get addNew => '+ Añadir Nuevo';
	@override String get sendRequest => 'Enviar Solicitud';
	@override String get print => 'Imprimir';
	@override String get requestForRefund => 'Solicitar Reembolso';
	@override String get previous => 'Anterior';
	@override String get delete => 'Eliminar';
	@override String get applyProperty => 'Solicitar Propiedad';
	@override String get viewApplication => 'Ver Solicitud';
	@override String get inviteTenant => 'Invitar Inquilino';
	@override String get inviteRent => 'Invitar Alquiler';
	@override String get cancel => 'Cancelar';
	@override String get accept => 'Aceptar';
	@override String get submit => 'Enviar';
	@override String get yes => 'Sí';
	@override String get okay => 'De Acuerdo';
	@override String get confirm => 'Confirmar';
	@override String get apply => 'Aplicar';
	@override String get reset => 'Restablecer';
	@override String get retry => 'Reintentar';
	@override String get viewAll => 'Ver Todos';
	@override String get addMore => 'Añadir Más';
	@override String get done => 'Hecho';
}

// Path: pages
class _Translations$pages$es implements Translations$pages$en {
	_Translations$pages$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$language$es language = _Translations$pages$language$es._(_root);
	@override late final _Translations$pages$onboard$es onboard = _Translations$pages$onboard$es._(_root);
	@override late final _Translations$pages$signIn$es signIn = _Translations$pages$signIn$es._(_root);
	@override late final _Translations$pages$forgotPassword$es forgotPassword = _Translations$pages$forgotPassword$es._(_root);
	@override late final _Translations$pages$otpVerification$es otpVerification = _Translations$pages$otpVerification$es._(_root);
	@override late final _Translations$pages$resetPassword$es resetPassword = _Translations$pages$resetPassword$es._(_root);
	@override late final _Translations$pages$signUp$es signUp = _Translations$pages$signUp$es._(_root);
	@override late final _Translations$pages$welcome$es welcome = _Translations$pages$welcome$es._(_root);
	@override late final _Translations$pages$aboutUs$es aboutUs = _Translations$pages$aboutUs$es._(_root);
	@override late final _Translations$pages$termsAndConditions$es termsAndConditions = _Translations$pages$termsAndConditions$es._(_root);
	@override late final _Translations$pages$notificationList$es notificationList = _Translations$pages$notificationList$es._(_root);
	@override late final _Translations$pages$contactUs$es contactUs = _Translations$pages$contactUs$es._(_root);
	@override late final _Translations$pages$cancelRenting$es cancelRenting = _Translations$pages$cancelRenting$es._(_root);
	@override late final _Translations$pages$invoiceDetails$es invoiceDetails = _Translations$pages$invoiceDetails$es._(_root);
	@override late final _Translations$pages$offlinePayment$es offlinePayment = _Translations$pages$offlinePayment$es._(_root);
	@override late final _Translations$pages$paymentStatus$es paymentStatus = _Translations$pages$paymentStatus$es._(_root);
	@override late final _Translations$pages$propertyDetails$es propertyDetails = _Translations$pages$propertyDetails$es._(_root);
	@override late final _Translations$pages$search$es search = _Translations$pages$search$es._(_root);
	@override late final _Translations$pages$subscriptionPlan$es subscriptionPlan = _Translations$pages$subscriptionPlan$es._(_root);
	@override late final _Translations$pages$landlordMaintenanceReport$es landlordMaintenanceReport = _Translations$pages$landlordMaintenanceReport$es._(_root);
}

// Path: enums
class _Translations$enums$es implements Translations$enums$en {
	_Translations$enums$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$enums$propertyStatus$es propertyStatus = _Translations$enums$propertyStatus$es._(_root);
	@override late final _Translations$enums$propertyType$es propertyType = _Translations$enums$propertyType$es._(_root);
	@override late final _Translations$enums$propertyCategory$es propertyCategory = _Translations$enums$propertyCategory$es._(_root);
	@override late final _Translations$enums$applicationStatus$es applicationStatus = _Translations$enums$applicationStatus$es._(_root);
	@override late final _Translations$enums$myRentStatus$es myRentStatus = _Translations$enums$myRentStatus$es._(_root);
	@override late final _Translations$enums$maintenanceStatus$es maintenanceStatus = _Translations$enums$maintenanceStatus$es._(_root);
	@override late final _Translations$enums$tenantProfileType$es tenantProfileType = _Translations$enums$tenantProfileType$es._(_root);
	@override late final _Translations$enums$tenantType$es tenantType = _Translations$enums$tenantType$es._(_root);
	@override late final _Translations$enums$paymentStatus$es paymentStatus = _Translations$enums$paymentStatus$es._(_root);
	@override late final _Translations$enums$paymentOptions$es paymentOptions = _Translations$enums$paymentOptions$es._(_root);
	@override late final _Translations$enums$paymentType$es paymentType = _Translations$enums$paymentType$es._(_root);
	@override late final _Translations$enums$gender$es gender = _Translations$enums$gender$es._(_root);
	@override late final _Translations$enums$ecRelation$es ecRelation = _Translations$enums$ecRelation$es._(_root);
	@override late final _Translations$enums$vehicleType$es vehicleType = _Translations$enums$vehicleType$es._(_root);
	@override late final _Translations$enums$sortBy$es sortBy = _Translations$enums$sortBy$es._(_root);
	@override late final _Translations$enums$residentialType$es residentialType = _Translations$enums$residentialType$es._(_root);
	@override late final _Translations$enums$floorRange$es floorRange = _Translations$enums$floorRange$es._(_root);
	@override late final _Translations$enums$furnishings$es furnishings = _Translations$enums$furnishings$es._(_root);
	@override late final _Translations$enums$commercialPropertyType$es commercialPropertyType = _Translations$enums$commercialPropertyType$es._(_root);
	@override late final _Translations$enums$landPropertyType$es landPropertyType = _Translations$enums$landPropertyType$es._(_root);
	@override late final _Translations$enums$minimumRentalPeriod$es minimumRentalPeriod = _Translations$enums$minimumRentalPeriod$es._(_root);
	@override late final _Translations$enums$dropdownDateFilter$es dropdownDateFilter = _Translations$enums$dropdownDateFilter$es._(_root);
	@override late final _Translations$enums$bungalowType$es bungalowType = _Translations$enums$bungalowType$es._(_root);
}

// Path: common.nomineeMobile
class _Translations$common$nomineeMobile$es implements Translations$common$nomineeMobile$en {
	_Translations$common$nomineeMobile$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get short => '${_root.common.nominee} Núm. Móvil';
	@override String get full => '${_root.common.nominee} ${_root.common.mobileNumber}';
}

// Path: common.vehiclesInfo
class _Translations$common$vehiclesInfo$es implements Translations$common$vehiclesInfo$en {
	_Translations$common$vehiclesInfo$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get plain => 'Información de Vehículos';
	@override String get optional => 'Información de Vehículos (${_root.common.optional})';
}

// Path: common.vehicleRegistrationNo
class _Translations$common$vehicleRegistrationNo$es implements Translations$common$vehicleRegistrationNo$en {
	_Translations$common$vehicleRegistrationNo$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get normal => 'Núm. de Registro del Vehículo';
	@override String get short => 'Núm. de Registro';
	@override String get alt => 'Núm. de Placa';
}

// Path: exceptions.noApplicationFoundHint
class _Translations$exceptions$noApplicationFoundHint$es implements Translations$exceptions$noApplicationFoundHint$en {
	_Translations$exceptions$noApplicationFoundHint$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String template({required String subject}) => '¡No se encontró ninguna solicitud!\n${subject} se mostrará aquí cuando esté disponible.';
	@override late final _Translations$exceptions$noApplicationFoundHint$subjects$es subjects = _Translations$exceptions$noApplicationFoundHint$subjects$es._(_root);
}

// Path: exceptions.noPropertyFoundHint
class _Translations$exceptions$noPropertyFoundHint$es implements Translations$exceptions$noPropertyFoundHint$en {
	_Translations$exceptions$noPropertyFoundHint$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get landlordHome => '¡No se encontró propiedad!\nPor favor, intente agregar una propiedad para verla aquí.';
	@override String get tenantRecommended => 'No se encontraron Propiedades Recomendadas\nPor favor, intente de nuevo más tarde.';
	@override String get tenantAllProperty => 'Propiedades no disponibles\nPor favor, intente de nuevo más tarde.';
}

// Path: exceptions.noStatusMaintenantFound
class _Translations$exceptions$noStatusMaintenantFound$es implements Translations$exceptions$noStatusMaintenantFound$en {
	_Translations$exceptions$noStatusMaintenantFound$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'No se encontró mantenimiento ${status}.';
	@override String get tenant => '¡No se encontró mantenimiento! Puede crear una solicitud de mantenimiento para verla aquí.';
}

// Path: exceptions.noStatusRefundReqFound
class _Translations$exceptions$noStatusRefundReqFound$es implements Translations$exceptions$noStatusRefundReqFound$en {
	_Translations$exceptions$noStatusRefundReqFound$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => '¡No se encontró solicitud de reembolso ${status}!\nPuede ver la solicitud de reembolso aquí cuando esté disponible.';
	@override String get tenant => '¡No se encontró solicitud de reembolso!\nPuede crear una solicitud de reembolso para verla aquí.';
}

// Path: exceptions.refundRequestHint
class _Translations$exceptions$refundRequestHint$es implements Translations$exceptions$refundRequestHint$en {
	_Translations$exceptions$refundRequestHint$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get inTenantList => 'El inquilino aprobará el reembolso cuando reciba el dinero de vuelta';
	@override String get tenantReqSuccess => 'Revisaremos la solicitud de reembolso y la aprobaremos dentro de las 24 horas.';
}

// Path: exceptions.editProperty
class _Translations$exceptions$editProperty$es implements Translations$exceptions$editProperty$en {
	_Translations$exceptions$editProperty$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get rentalChange => 'La propiedad de alquiler está cambiando. Solo debe ser válida (efectiva) para el pago del alquiler del próximo mes.';
	@override String get deleteOnRent => 'Su propiedad ya está alquilada por un inquilino. No se puede eliminar hasta que se elimine primero al inquilino';
	@override String get alreayRented => 'Esta propiedad ya está alquilada. Por favor, intente de nuevo más tarde.\nO puede contactar al propietario para obtener más información.';
}

// Path: exceptions.rentInvitation
class _Translations$exceptions$rentInvitation$es implements Translations$exceptions$rentInvitation$en {
	_Translations$exceptions$rentInvitation$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get landlordNoRentInvitation => '¡No se encontró invitación de alquiler!\nPor favor, intente crear una invitación de alquiler para verla aquí.';
	@override String get tenantNoRentInvitation => '¡No se encontró invitación de alquiler!\nPuede ver la invitación de alquiler aquí cuando esté disponible.';
}

// Path: prompt.logout
class _Translations$prompt$logout$es implements Translations$prompt$logout$en {
	_Translations$prompt$logout$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => _root.common.logout;
	@override String get message => '¿Está seguro de que quiere cerrar sesión?';
}

// Path: prompt.application
class _Translations$prompt$application$es implements Translations$prompt$application$en {
	_Translations$prompt$application$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => '¿Por qué está rechazando esta solicitud?';
	@override late final _Translations$prompt$application$applicationSent$es applicationSent = _Translations$prompt$application$applicationSent$es._(_root);
}

// Path: prompt.labor
class _Translations$prompt$labor$es implements Translations$prompt$labor$en {
	_Translations$prompt$labor$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$labor$delete$es delete = _Translations$prompt$labor$delete$es._(_root);
}

// Path: prompt.maintenanceRequest
class _Translations$prompt$maintenanceRequest$es implements Translations$prompt$maintenanceRequest$en {
	_Translations$prompt$maintenanceRequest$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => '¿Por qué se está rechazando esta solicitud?';
	@override String get processTitle => '¿Está seguro de procesar esta Solicitud de Mantenimiento?';
	@override String get completeTitle => '¿Trabajo completado?';
}

// Path: prompt.withdrawMethod
class _Translations$prompt$withdrawMethod$es implements Translations$prompt$withdrawMethod$en {
	_Translations$prompt$withdrawMethod$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get deleteTitle => '¿Eliminar Método de Retiro?';
	@override String get deleteDescription => '¿Está seguro de que desea eliminar este método de retiro?';
}

// Path: prompt.unsavedChanges
class _Translations$prompt$unsavedChanges$es implements Translations$prompt$unsavedChanges$en {
	_Translations$prompt$unsavedChanges$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => '¿Está seguro de volver atrás?';
	@override String get message => '¡Los campos que se cambiaron no se guardarán!';
}

// Path: prompt.property
class _Translations$prompt$property$es implements Translations$prompt$property$en {
	_Translations$prompt$property$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$property$delete$es delete = _Translations$prompt$property$delete$es._(_root);
}

// Path: prompt.rentInvitation
class _Translations$prompt$rentInvitation$es implements Translations$prompt$rentInvitation$en {
	_Translations$prompt$rentInvitation$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$rentInvitation$landlordApprove$es landlordApprove = _Translations$prompt$rentInvitation$landlordApprove$es._(_root);
	@override late final _Translations$prompt$rentInvitation$tenantAccept$es tenantAccept = _Translations$prompt$rentInvitation$tenantAccept$es._(_root);
}

// Path: prompt.sessionExpired
class _Translations$prompt$sessionExpired$es implements Translations$prompt$sessionExpired$en {
	_Translations$prompt$sessionExpired$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sesión expirada';
	@override String get message => 'Su sesión ha expirado. Por favor, inicie sesión de nuevo';
	@override String get action => 'Iniciar Sesión';
}

// Path: prompt.noInternet
class _Translations$prompt$noInternet$es implements Translations$prompt$noInternet$en {
	_Translations$prompt$noInternet$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sin Conexión a Internet';
	@override String get message => 'Por favor, revise su conexión Wi-Fi o red móvil e intente de nuevo';
	@override String get action => 'Intentar de Nuevo';
}

// Path: prompt.permissionHandler
class _Translations$prompt$permissionHandler$es implements Translations$prompt$permissionHandler$en {
	_Translations$prompt$permissionHandler$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => '¡Permiso requerido!';
	@override String get message => 'Necesita otorgar permisos en la configuración de la aplicación. ¿Le gustaría abrir la configuración ahora?';
}

// Path: prompt.imagePicker
class _Translations$prompt$imagePicker$es implements Translations$prompt$imagePicker$en {
	_Translations$prompt$imagePicker$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Seleccionar Opción';
	@override String get gallery => 'Galería';
	@override String get camera => 'Cámara';
}

// Path: prompt.verificationDialog
class _Translations$prompt$verificationDialog$es implements Translations$prompt$verificationDialog$en {
	_Translations$prompt$verificationDialog$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Verifique Su Correo Electrónico';
	@override String get message => 'Hemos enviado un código de verificación por correo electrónico';
	@override String messageWithEmail({required String? email}) => '${_root.prompt.verificationDialog.message} a ${email}';
}

// Path: prompt.notification
class _Translations$prompt$notification$es implements Translations$prompt$notification$en {
	_Translations$prompt$notification$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get clearTitle => '¿Borrar notificaciones?';
	@override String get clearMessage => '¿Está seguro de borrar todas las notificaciones?';
}

// Path: prompt.genericDeletePrompt
class _Translations$prompt$genericDeletePrompt$es implements Translations$prompt$genericDeletePrompt$en {
	_Translations$prompt$genericDeletePrompt$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String title({required String item}) => '¿Quiere eliminar este ${item}';
}

// Path: prompt.subscriptionModal
class _Translations$prompt$subscriptionModal$es implements Translations$prompt$subscriptionModal$en {
	_Translations$prompt$subscriptionModal$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => '¡Suscripción Expirada!';
	@override String get message => 'Por favor, suscríbase para continuar.';
}

// Path: form.fullName
class _Translations$form$fullName$es implements Translations$form$fullName$en {
	_Translations$form$fullName$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.fullName;
	@override String get hint => 'Ingrese ${_root.common.fullName}';
	@override late final _Translations$form$fullName$errors$es errors = _Translations$form$fullName$errors$es._(_root);
}

// Path: form.email
class _Translations$form$email$es implements Translations$form$email$en {
	_Translations$form$email$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.email;
	@override String get hint => 'Ingrese su ${_root.common.email}';
	@override late final _Translations$form$email$errors$es errors = _Translations$form$email$errors$es._(_root);
}

// Path: form.password
class _Translations$form$password$es implements Translations$form$password$en {
	_Translations$form$password$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.password;
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$password$errors$es errors = _Translations$form$password$errors$es._(_root);
}

// Path: form.confirmPassword
class _Translations$form$confirmPassword$es implements Translations$form$confirmPassword$en {
	_Translations$form$confirmPassword$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => 'Confirmar ${_root.common.password}';
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$confirmPassword$errors$es errors = _Translations$form$confirmPassword$errors$es._(_root);
}

// Path: form.mobileNumber
class _Translations$form$mobileNumber$es implements Translations$form$mobileNumber$en {
	_Translations$form$mobileNumber$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.mobileNumber;
	@override String get hint => '(+60) 555-0123';
	@override late final _Translations$form$mobileNumber$errors$es errors = _Translations$form$mobileNumber$errors$es._(_root);
}

// Path: form.address1
class _Translations$form$address1$es implements Translations$form$address1$en {
	_Translations$form$address1$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 1';
	@override String get hint => 'Número de casa y nombre de la calle';
	@override late final _Translations$form$address1$errors$es errors = _Translations$form$address1$errors$es._(_root);
}

// Path: form.address2
class _Translations$form$address2$es implements Translations$form$address2$en {
	_Translations$form$address2$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 2';
	@override String get hint => 'Apartamento, suite, unidad, etc.';
	@override late final _Translations$form$address2$errors$es errors = _Translations$form$address2$errors$es._(_root);
}

// Path: form.postalCode
class _Translations$form$postalCode$es implements Translations$form$postalCode$en {
	_Translations$form$postalCode$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.postalCode;
	@override String get hint => 'Ingrese ${_root.common.postalCode}';
	@override late final _Translations$form$postalCode$errors$es errors = _Translations$form$postalCode$errors$es._(_root);
}

// Path: form.city
class _Translations$form$city$es implements Translations$form$city$en {
	_Translations$form$city$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.city;
	@override String get hint => 'Ingrese el nombre de la ${_root.common.city}.';
	@override late final _Translations$form$city$errors$es errors = _Translations$form$city$errors$es._(_root);
}

// Path: form.state
class _Translations$form$state$es implements Translations$form$state$en {
	_Translations$form$state$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.state;
	@override String get hint => 'Ingrese el nombre del ${_root.common.state}.';
	@override late final _Translations$form$state$errors$es errors = _Translations$form$state$errors$es._(_root);
}

// Path: form.country
class _Translations$form$country$es implements Translations$form$country$en {
	_Translations$form$country$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.country;
	@override String get hint => 'Seleccione ${_root.common.country}.';
	@override late final _Translations$form$country$errors$es errors = _Translations$form$country$errors$es._(_root);
}

// Path: form.otp
class _Translations$form$otp$es implements Translations$form$otp$en {
	_Translations$form$otp$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$otp$errors$es errors = _Translations$form$otp$errors$es._(_root);
}

// Path: form.title
class _Translations$form$title$es implements Translations$form$title$en {
	_Translations$form$title$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => 'Título';
	@override String get hint => 'Ingresar título';
	@override late final _Translations$form$title$errors$es errors = _Translations$form$title$errors$es._(_root);
}

// Path: form.date
class _Translations$form$date$es implements Translations$form$date$en {
	_Translations$form$date$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Seleccione ${_root.form.date.label(label: label)}';
	@override late final _Translations$form$date$errors$es errors = _Translations$form$date$errors$es._(_root);
}

// Path: form.reason
class _Translations$form$reason$es implements Translations$form$reason$en {
	_Translations$form$reason$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => 'Motivo';
	@override String get hint => 'Ingresar motivo';
	@override late final _Translations$form$reason$errors$es errors = _Translations$form$reason$errors$es._(_root);
}

// Path: form.withdrawMethod
class _Translations$form$withdrawMethod$es implements Translations$form$withdrawMethod$en {
	_Translations$form$withdrawMethod$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.withdrawMethod;
	@override String get hint => 'Seleccione ${_root.common.withdrawMethod}';
	@override late final _Translations$form$withdrawMethod$errors$es errors = _Translations$form$withdrawMethod$errors$es._(_root);
}

// Path: form.fileField
class _Translations$form$fileField$es implements Translations$form$fileField$en {
	_Translations$form$fileField$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Subir ${label}';
	@override late final _Translations$form$fileField$errors$es errors = _Translations$form$fileField$errors$es._(_root);
}

// Path: form.note
class _Translations$form$note$es implements Translations$form$note$en {
	_Translations$form$note$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String label({required String note}) => '${note}';
	@override String hint({required String note}) => 'Ingrese ${_root.form.note.label(note: note)}';
	@override late final _Translations$form$note$errors$es errors = _Translations$form$note$errors$es._(_root);
}

// Path: form.gender
class _Translations$form$gender$es implements Translations$form$gender$en {
	_Translations$form$gender$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.gender;
	@override String get hint => 'Seleccione ${_root.common.gender}';
	@override late final _Translations$form$gender$errors$es errors = _Translations$form$gender$errors$es._(_root);
}

// Path: form.anyField
class _Translations$form$anyField$es implements Translations$form$anyField$en {
	_Translations$form$anyField$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Ingrese ${_root.form.anyField.label(label: label)}';
	@override late final _Translations$form$anyField$errors$es errors = _Translations$form$anyField$errors$es._(_root);
}

// Path: form.anyDropdown
class _Translations$form$anyDropdown$es implements Translations$form$anyDropdown$en {
	_Translations$form$anyDropdown$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Seleccione ${_root.form.anyDropdown.label(label: label)}';
	@override late final _Translations$form$anyDropdown$errors$es errors = _Translations$form$anyDropdown$errors$es._(_root);
}

// Path: pages.language
class _Translations$pages$language$es implements Translations$pages$language$en {
	_Translations$pages$language$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => '${_root.action.select} ${_root.common.language}';
}

// Path: pages.onboard
class _Translations$pages$onboard$es implements Translations$pages$onboard$en {
	_Translations$pages$onboard$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$es onboardData = _Translations$pages$onboard$onboardData$es._(_root);
}

// Path: pages.signIn
class _Translations$pages$signIn$es implements Translations$pages$signIn$en {
	_Translations$pages$signIn$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bienvenido de Nuevo';
	@override String get subtitle => 'Inicia sesión ahora para comenzar un viaje increíble.';
	@override late final _Translations$pages$signIn$extra$es extra = _Translations$pages$signIn$extra$es._(_root);
}

// Path: pages.forgotPassword
class _Translations$pages$forgotPassword$es implements Translations$pages$forgotPassword$en {
	_Translations$pages$forgotPassword$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Contraseña olvidada';
	@override String get subtitle => 'Introduce tu dirección de correo electrónico para recuperar tu contraseña.';
}

// Path: pages.otpVerification
class _Translations$pages$otpVerification$es implements Translations$pages$otpVerification$en {
	_Translations$pages$otpVerification$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Verificación';
	@override String subtitle({required String email}) => 'Se ha enviado un pin de 6 dígitos a tu dirección de correo electrónico. ${email}';
	@override late final _Translations$pages$otpVerification$extra$es extra = _Translations$pages$otpVerification$extra$es._(_root);
}

// Path: pages.resetPassword
class _Translations$pages$resetPassword$es implements Translations$pages$resetPassword$en {
	_Translations$pages$resetPassword$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Restablecer contraseña';
	@override String get subtitle => 'Restablece tu contraseña para recuperarla e iniciar sesión en tu cuenta';
	@override late final _Translations$pages$resetPassword$extra$es extra = _Translations$pages$resetPassword$extra$es._(_root);
}

// Path: pages.signUp
class _Translations$pages$signUp$es implements Translations$pages$signUp$en {
	_Translations$pages$signUp$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Crear Una Cuenta';
	@override String get subtitle => 'Regístrate ahora para comenzar un viaje increíble';
	@override late final _Translations$pages$signUp$extra$es extra = _Translations$pages$signUp$extra$es._(_root);
}

// Path: pages.welcome
class _Translations$pages$welcome$es implements Translations$pages$welcome$en {
	_Translations$pages$welcome$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => '¿Quién eres?';
	@override String get subtitle => 'Selecciona la opción a continuación.';
	@override late final _Translations$pages$welcome$extra$es extra = _Translations$pages$welcome$extra$es._(_root);
}

// Path: pages.aboutUs
class _Translations$pages$aboutUs$es implements Translations$pages$aboutUs$en {
	_Translations$pages$aboutUs$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.aboutUs;
}

// Path: pages.termsAndConditions
class _Translations$pages$termsAndConditions$es implements Translations$pages$termsAndConditions$en {
	_Translations$pages$termsAndConditions$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.termsAndConditions;
}

// Path: pages.notificationList
class _Translations$pages$notificationList$es implements Translations$pages$notificationList$en {
	_Translations$pages$notificationList$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Notificaciones';
}

// Path: pages.contactUs
class _Translations$pages$contactUs$es implements Translations$pages$contactUs$en {
	_Translations$pages$contactUs$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.contactUs;
	@override late final _Translations$pages$contactUs$extra$es extra = _Translations$pages$contactUs$extra$es._(_root);
}

// Path: pages.cancelRenting
class _Translations$pages$cancelRenting$es implements Translations$pages$cancelRenting$en {
	_Translations$pages$cancelRenting$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.cancelRenting;
	@override String get title => '¿Por qué estás ${_root.common.cancelRenting}?';
	@override late final _Translations$pages$cancelRenting$form$es form = _Translations$pages$cancelRenting$form$es._(_root);
}

// Path: pages.invoiceDetails
class _Translations$pages$invoiceDetails$es implements Translations$pages$invoiceDetails$en {
	_Translations$pages$invoiceDetails$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.viewDetails;
}

// Path: pages.offlinePayment
class _Translations$pages$offlinePayment$es implements Translations$pages$offlinePayment$en {
	_Translations$pages$offlinePayment$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Pago Fuera de Línea';
	@override late final _Translations$pages$offlinePayment$form$es form = _Translations$pages$offlinePayment$form$es._(_root);
	@override late final _Translations$pages$offlinePayment$extra$es extra = _Translations$pages$offlinePayment$extra$es._(_root);
}

// Path: pages.paymentStatus
class _Translations$pages$paymentStatus$es implements Translations$pages$paymentStatus$en {
	_Translations$pages$paymentStatus$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$paymentStatus$success$es success = _Translations$pages$paymentStatus$success$es._(_root);
	@override late final _Translations$pages$paymentStatus$fail$es fail = _Translations$pages$paymentStatus$fail$es._(_root);
}

// Path: pages.propertyDetails
class _Translations$pages$propertyDetails$es implements Translations$pages$propertyDetails$en {
	_Translations$pages$propertyDetails$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$propertyDetails$extra$es extra = _Translations$pages$propertyDetails$extra$es._(_root);
}

// Path: pages.search
class _Translations$pages$search$es implements Translations$pages$search$en {
	_Translations$pages$search$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Buscar';
	@override late final _Translations$pages$search$extra$es extra = _Translations$pages$search$extra$es._(_root);
}

// Path: pages.subscriptionPlan
class _Translations$pages$subscriptionPlan$es implements Translations$pages$subscriptionPlan$en {
	_Translations$pages$subscriptionPlan$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Elige tu Plan';
	@override late final _Translations$pages$subscriptionPlan$extra$es extra = _Translations$pages$subscriptionPlan$extra$es._(_root);
}

// Path: pages.landlordMaintenanceReport
class _Translations$pages$landlordMaintenanceReport$es implements Translations$pages$landlordMaintenanceReport$en {
	_Translations$pages$landlordMaintenanceReport$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override TextSpan totalMaintenanceCost({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Costo Total de Mantenimiento: '),
		amount,
	]);
	@override String get maintenancePending => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}';
	@override String get maintenanceProcessing => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}';
	@override String get maintenanceCompleted => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}';
	@override String get maintenanceRejected => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}';
}

// Path: enums.propertyStatus
class _Translations$enums$propertyStatus$es implements Translations$enums$propertyStatus$en {
	_Translations$enums$propertyStatus$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get allProperty => 'Todas las Propiedades';
	@override String get pending => 'Pendiente';
	@override String get active => 'Activo';
	@override String get inactive => 'Inactivo';
	@override String get rejected => 'Rechazado';
}

// Path: enums.propertyType
class _Translations$enums$propertyType$es implements Translations$enums$propertyType$en {
	_Translations$enums$propertyType$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get rent => 'Alquiler';
	@override String get sale => 'Venta';
}

// Path: enums.propertyCategory
class _Translations$enums$propertyCategory$es implements Translations$enums$propertyCategory$en {
	_Translations$enums$propertyCategory$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get apartment => 'Apartamento';
	@override String get house => 'Casa';
	@override String get commercial => 'Comercial';
	@override String get land => 'Terreno';
	@override String get room => 'Habitación';
	@override String get unitOrFlat => 'Unidad / Piso';
	@override String get bungalow => 'Bungalow';
	@override String get plot => 'Parcela';
}

// Path: enums.applicationStatus
class _Translations$enums$applicationStatus$es implements Translations$enums$applicationStatus$en {
	_Translations$enums$applicationStatus$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get all => 'Todos';
	@override String get pending => 'Pendiente';
	@override String get processing => 'Procesando';
	@override String get approved => 'Aprobado';
	@override String get rejected => 'Rechazado';
}

// Path: enums.myRentStatus
class _Translations$enums$myRentStatus$es implements Translations$enums$myRentStatus$en {
	_Translations$enums$myRentStatus$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get pending => 'Pendiente';
	@override String get processing => 'Procesando';
	@override String get active => 'Activo';
	@override String get expired => 'Expirado';
	@override String get cancelled => 'Cancelado';
}

// Path: enums.maintenanceStatus
class _Translations$enums$maintenanceStatus$es implements Translations$enums$maintenanceStatus$en {
	_Translations$enums$maintenanceStatus$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get pending => 'Pendiente';
	@override String get processing => 'Procesando';
	@override String get rejected => 'Rechazado';
	@override String get completed => 'Completado';
}

// Path: enums.tenantProfileType
class _Translations$enums$tenantProfileType$es implements Translations$enums$tenantProfileType$en {
	_Translations$enums$tenantProfileType$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get privateIndividual => 'Privado (Individual)';
	@override String get company => 'Compañía';
}

// Path: enums.tenantType
class _Translations$enums$tenantType$es implements Translations$enums$tenantType$en {
	_Translations$enums$tenantType$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get newTenant => 'Nuevo Inquilino';
	@override String get activeTenant => 'Inquilino Activo';
	@override String get expiredTenant => 'Inquilino Expirado';
}

// Path: enums.paymentStatus
class _Translations$enums$paymentStatus$es implements Translations$enums$paymentStatus$en {
	_Translations$enums$paymentStatus$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get all => 'Todos';
	@override String get pending => 'Pendiente';
	@override String get paid => 'Pagado';
	@override String get unpaid => 'Impagado';
	@override String get rejected => 'Rechazado';
	@override String get refund => 'Reembolso';
}

// Path: enums.paymentOptions
class _Translations$enums$paymentOptions$es implements Translations$enums$paymentOptions$en {
	_Translations$enums$paymentOptions$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get onlinePayment => 'Pago en Línea';
	@override String get offlinePayment => 'Pago Fuera de Línea';
}

// Path: enums.paymentType
class _Translations$enums$paymentType$es implements Translations$enums$paymentType$en {
	_Translations$enums$paymentType$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get securityDeposit => 'Depósito de Seguridad';
	@override String get rentPayment => 'Pago de Alquiler';
	@override String get subscription => 'Suscripción';
}

// Path: enums.gender
class _Translations$enums$gender$es implements Translations$enums$gender$en {
	_Translations$enums$gender$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get male => 'Masculino';
	@override String get female => 'Femenino';
	@override String get other => 'Otro';
}

// Path: enums.ecRelation
class _Translations$enums$ecRelation$es implements Translations$enums$ecRelation$en {
	_Translations$enums$ecRelation$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get wife => 'Esposa';
	@override String get parent => 'Padre/Madre';
	@override String get friend => 'Amigo';
	@override String get brother => 'Hermano';
	@override String get sister => 'Hermana';
	@override String get child => 'Hijo/a';
}

// Path: enums.vehicleType
class _Translations$enums$vehicleType$es implements Translations$enums$vehicleType$en {
	_Translations$enums$vehicleType$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get car => 'Coche';
	@override String get motorcycles => 'Motocicletas';
	@override String get lorry => 'Camión';
}

// Path: enums.sortBy
class _Translations$enums$sortBy$es implements Translations$enums$sortBy$en {
	_Translations$enums$sortBy$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get lowToHigh => 'De Menor a Mayor';
	@override String get highToLow => 'De Mayor a Menor';
}

// Path: enums.residentialType
class _Translations$enums$residentialType$es implements Translations$enums$residentialType$en {
	_Translations$enums$residentialType$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get flat => 'Piso';
	@override String get apartment => 'Apartamento';
	@override String get condominium => 'Condominio';
	@override String get serviceResidence => 'Residencia de Servicios';
	@override String get studio => 'Estudio';
	@override String get duplex => 'Dúplex';
	@override String get townhouseCondo => 'Casa Adosada/Condominio';
	@override String get condo => 'Condominio / Residencia de Servicios / Ático';
	@override String get house => 'Casas';
	@override String get shoplot => 'Local Comercial';
	@override String get sharing => 'Compartiendo Casa / Piso';
	@override String get others => 'Otros';
}

// Path: enums.floorRange
class _Translations$enums$floorRange$es implements Translations$enums$floorRange$en {
	_Translations$enums$floorRange$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get high => 'Alto';
	@override String get medium => 'Medio';
	@override String get low => 'Bajo';
}

// Path: enums.furnishings
class _Translations$enums$furnishings$es implements Translations$enums$furnishings$en {
	_Translations$enums$furnishings$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get fullyFurnished => 'Totalmente Amueblado';
	@override String get partiallyFurnished => 'Parcialmente Amueblado';
	@override String get notFurnished => 'Sin Amueblar';
}

// Path: enums.commercialPropertyType
class _Translations$enums$commercialPropertyType$es implements Translations$enums$commercialPropertyType$en {
	_Translations$enums$commercialPropertyType$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get officeSpace => 'Espacio de oficina';
	@override String get retailSpace => 'Espacio comercial';
	@override String get shopLot => 'Local comercial';
	@override String get warehouseFactory => 'Almacén / Fábrica';
	@override String get hotelResort => 'Hotel / Resort';
	@override String get sofo => 'Sofo';
	@override String get soho => 'Soho';
	@override String get sovo => 'Sovo';
	@override String get others => 'Otros';
}

// Path: enums.landPropertyType
class _Translations$enums$landPropertyType$es implements Translations$enums$landPropertyType$en {
	_Translations$enums$landPropertyType$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get residential => 'Residencial';
	@override String get industrial => 'Industrial';
	@override String get agricultural => 'Agrícola';
	@override String get commercial => 'Comercial';
	@override String get mixedDevelopment => 'Desarrollo Mixto';
	@override String get others => 'Otros';
}

// Path: enums.minimumRentalPeriod
class _Translations$enums$minimumRentalPeriod$es implements Translations$enums$minimumRentalPeriod$en {
	_Translations$enums$minimumRentalPeriod$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get sixMonths => '6 Meses';
	@override String get oneYear => '1 Año';
	@override String get oneAndHalfYears => '1.5 Años';
	@override String get twoYears => '2 Años';
	@override String get twoAndHalfYears => '2.5 Años';
}

// Path: enums.dropdownDateFilter
class _Translations$enums$dropdownDateFilter$es implements Translations$enums$dropdownDateFilter$en {
	_Translations$enums$dropdownDateFilter$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get daily => 'Diario';
	@override String get weekly => 'Semanal';
	@override String get monthly => 'Mensual';
	@override String get yearly => 'Anual';
	@override String get custom => 'Personalizado';
}

// Path: enums.bungalowType
class _Translations$enums$bungalowType$es implements Translations$enums$bungalowType$en {
	_Translations$enums$bungalowType$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get modern => 'Moderno';
	@override String get cottage => 'Cabaña';
	@override String get luxury => 'Lujo';
	@override String get ecoSmart => 'Eco / Inteligente';
	@override String get beachSide => 'Junto a la playa';
	@override String get others => 'Otros';
}

// Path: exceptions.noApplicationFoundHint.subjects
class _Translations$exceptions$noApplicationFoundHint$subjects$es implements Translations$exceptions$noApplicationFoundHint$subjects$en {
	_Translations$exceptions$noApplicationFoundHint$subjects$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get tenant => 'Su solicitud';
	@override String get landlord => 'Solicitud del inquilino';
}

// Path: prompt.application.applicationSent
class _Translations$prompt$application$applicationSent$es implements Translations$prompt$application$applicationSent$en {
	_Translations$prompt$application$applicationSent$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get successfully => '¡Solicitud enviada con éxito!';
	@override String get sucessDescription => 'Puede ver esta solicitud en su lista de solicitudes';
}

// Path: prompt.labor.delete
class _Translations$prompt$labor$delete$es implements Translations$prompt$labor$delete$en {
	_Translations$prompt$labor$delete$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => '¿Eliminar Mano de Obra?';
	@override String get description => '¿Está seguro de que desea eliminar esta mano de obra?';
}

// Path: prompt.property.delete
class _Translations$prompt$property$delete$es implements Translations$prompt$property$delete$en {
	_Translations$prompt$property$delete$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => '¿Eliminar Propiedad?';
	@override String get message => '¿Está seguro de que desea eliminar esta propiedad?';
}

// Path: prompt.rentInvitation.landlordApprove
class _Translations$prompt$rentInvitation$landlordApprove$es implements Translations$prompt$rentInvitation$landlordApprove$en {
	_Translations$prompt$rentInvitation$landlordApprove$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => '¿Está seguro de aprobar este alquiler?';
	@override String get description => 'Asegúrese de haber revisado el acuerdo firmado por el inquilino.';
}

// Path: prompt.rentInvitation.tenantAccept
class _Translations$prompt$rentInvitation$tenantAccept$es implements Translations$prompt$rentInvitation$tenantAccept$en {
	_Translations$prompt$rentInvitation$tenantAccept$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => '¿Está seguro de aceptar esta invitación?';
	@override String get description => '¡Asegúrese de haber descargado el archivo PDF del acuerdo!';
}

// Path: form.fullName.errors
class _Translations$form$fullName$errors$es implements Translations$form$fullName$errors$en {
	_Translations$form$fullName$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, ingrese su ${_root.common.fullName}';
}

// Path: form.email.errors
class _Translations$form$email$errors$es implements Translations$form$email$errors$en {
	_Translations$form$email$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, ingrese su dirección de ${_root.common.email}';
	@override String get invalid => '⦸ Correo Electrónico No Válido, Por Favor, Intente de Nuevo';
}

// Path: form.password.errors
class _Translations$form$password$errors$es implements Translations$form$password$errors$en {
	_Translations$form$password$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, ingrese su ${_root.common.password}';
	@override String minLength({required Object count}) => '¡La contraseña debe tener al menos ${count} caracteres!';
}

// Path: form.confirmPassword.errors
class _Translations$form$confirmPassword$errors$es implements Translations$form$confirmPassword$errors$en {
	_Translations$form$confirmPassword$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, ingrese su ${_root.common.password}';
	@override String get notMatched => '¡La contraseña de confirmación no coincide!';
}

// Path: form.mobileNumber.errors
class _Translations$form$mobileNumber$errors$es implements Translations$form$mobileNumber$errors$en {
	_Translations$form$mobileNumber$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, ingrese su ${_root.common.mobileNumber}';
}

// Path: form.address1.errors
class _Translations$form$address1$errors$es implements Translations$form$address1$errors$en {
	_Translations$form$address1$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, ingrese su ${_root.form.address1.label}';
}

// Path: form.address2.errors
class _Translations$form$address2$errors$es implements Translations$form$address2$errors$en {
	_Translations$form$address2$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, ingrese su ${_root.form.address2.label}';
}

// Path: form.postalCode.errors
class _Translations$form$postalCode$errors$es implements Translations$form$postalCode$errors$en {
	_Translations$form$postalCode$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, ingrese su ${_root.common.postalCode}';
}

// Path: form.city.errors
class _Translations$form$city$errors$es implements Translations$form$city$errors$en {
	_Translations$form$city$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, ingrese el nombre de su ${_root.common.city}.';
}

// Path: form.state.errors
class _Translations$form$state$errors$es implements Translations$form$state$errors$en {
	_Translations$form$state$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, ingrese el nombre de su ${_root.common.state}.';
}

// Path: form.country.errors
class _Translations$form$country$errors$es implements Translations$form$country$errors$en {
	_Translations$form$country$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, seleccione su ${_root.common.country}';
}

// Path: form.otp.errors
class _Translations$form$otp$errors$es implements Translations$form$otp$errors$en {
	_Translations$form$otp$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, ingrese el OTP.';
	@override String get invalid => 'Por favor, ingrese el OTP correcto.';
}

// Path: form.title.errors
class _Translations$form$title$errors$es implements Translations$form$title$errors$en {
	_Translations$form$title$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, ingrese el título';
}

// Path: form.date.errors
class _Translations$form$date$errors$es implements Translations$form$date$errors$en {
	_Translations$form$date$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Por favor, seleccione ${_root.form.date.label(label: label)}';
}

// Path: form.reason.errors
class _Translations$form$reason$errors$es implements Translations$form$reason$errors$en {
	_Translations$form$reason$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, ingrese el motivo';
}

// Path: form.withdrawMethod.errors
class _Translations$form$withdrawMethod$errors$es implements Translations$form$withdrawMethod$errors$en {
	_Translations$form$withdrawMethod$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, seleccione ${_root.common.withdrawMethod}';
}

// Path: form.fileField.errors
class _Translations$form$fileField$errors$es implements Translations$form$fileField$errors$en {
	_Translations$form$fileField$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Por favor, seleccione ${label}';
}

// Path: form.note.errors
class _Translations$form$note$errors$es implements Translations$form$note$errors$en {
	_Translations$form$note$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String required({required String note}) => 'Por favor, ingrese ${_root.form.note.label(note: note)}';
}

// Path: form.gender.errors
class _Translations$form$gender$errors$es implements Translations$form$gender$errors$en {
	_Translations$form$gender$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, seleccione ${_root.common.gender}';
}

// Path: form.anyField.errors
class _Translations$form$anyField$errors$es implements Translations$form$anyField$errors$en {
	_Translations$form$anyField$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Por favor, ingrese ${_root.form.anyField.label(label: label)}';
	@override String invalid({required String label}) => 'Por favor, ingrese ${_root.form.anyField.label(label: label)} válido';
}

// Path: form.anyDropdown.errors
class _Translations$form$anyDropdown$errors$es implements Translations$form$anyDropdown$errors$en {
	_Translations$form$anyDropdown$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Por favor, seleccione ${_root.form.anyDropdown.label(label: label)}';
	@override String invalid({required String label}) => 'Por favor, seleccione ${_root.form.anyDropdown.label(label: label)} válido';
}

// Path: pages.onboard.onboardData
class _Translations$pages$onboard$onboardData$es implements Translations$pages$onboard$onboardData$en {
	_Translations$pages$onboard$onboardData$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$data1$es data1 = _Translations$pages$onboard$onboardData$data1$es._(_root);
	@override late final _Translations$pages$onboard$onboardData$data2$es data2 = _Translations$pages$onboard$onboardData$data2$es._(_root);
	@override late final _Translations$pages$onboard$onboardData$data3$es data3 = _Translations$pages$onboard$onboardData$data3$es._(_root);
}

// Path: pages.signIn.extra
class _Translations$pages$signIn$extra$es implements Translations$pages$signIn$extra$en {
	_Translations$pages$signIn$extra$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get rememberMe => 'Recuérdame';
	@override TextSpan signUpNavigator({required InlineSpanBuilder getStarted}) => TextSpan(children: [
		const TextSpan(text: '¿No tienes una cuenta? '),
		getStarted(_root.action.getStarted),
	]);
	@override String get forgotPassword => '${_root.common.forgotPassword}?';
}

// Path: pages.otpVerification.extra
class _Translations$pages$otpVerification$extra$es implements Translations$pages$otpVerification$extra$en {
	_Translations$pages$otpVerification$extra$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$otpVerification$extra$codeResend$es codeResend = _Translations$pages$otpVerification$extra$codeResend$es._(_root);
}

// Path: pages.resetPassword.extra
class _Translations$pages$resetPassword$extra$es implements Translations$pages$resetPassword$extra$en {
	_Translations$pages$resetPassword$extra$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$resetPassword$extra$dialog$es dialog = _Translations$pages$resetPassword$extra$dialog$es._(_root);
}

// Path: pages.signUp.extra
class _Translations$pages$signUp$extra$es implements Translations$pages$signUp$extra$en {
	_Translations$pages$signUp$extra$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override TextSpan signInNavigator({required InlineSpanBuilder signIn}) => TextSpan(children: [
		const TextSpan(text: '¿Tienes una cuenta? '),
		signIn(_root.action.signIn),
	]);
}

// Path: pages.welcome.extra
class _Translations$pages$welcome$extra$es implements Translations$pages$welcome$extra$en {
	_Translations$pages$welcome$extra$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get landlordTag => 'Administra tus propias propiedades';
	@override String get tenantTag => 'Inicia sesión en tu cuenta de alquiler';
}

// Path: pages.contactUs.extra
class _Translations$pages$contactUs$extra$es implements Translations$pages$contactUs$extra$en {
	_Translations$pages$contactUs$extra$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get messageHint => 'Mensaje...';
}

// Path: pages.cancelRenting.form
class _Translations$pages$cancelRenting$form$es implements Translations$pages$cancelRenting$form$en {
	_Translations$pages$cancelRenting$form$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$cancelRenting$form$reason$es reason = _Translations$pages$cancelRenting$form$reason$es._(_root);
}

// Path: pages.offlinePayment.form
class _Translations$pages$offlinePayment$form$es implements Translations$pages$offlinePayment$form$en {
	_Translations$pages$offlinePayment$form$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$offlinePayment$form$paymentNote$es paymentNote = _Translations$pages$offlinePayment$form$paymentNote$es._(_root);
}

// Path: pages.offlinePayment.extra
class _Translations$pages$offlinePayment$extra$es implements Translations$pages$offlinePayment$extra$en {
	_Translations$pages$offlinePayment$extra$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override TextSpan payAmount({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Cantidad a Pagar: '),
		amount,
	]);
	@override String get accountHolderName => 'Nombre del Titular de la Cuenta';
	@override String get accountNumber => 'Número de Cuenta';
	@override String get swiftCode => 'Código Swift';
	@override String get branch => 'Sucursal';
	@override TextSpan fileTypeHint({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [
		const TextSpan(text: 'Elige archivos con formato '),
		fileType('JPG, PNG,PDF'),
		const TextSpan(text: ' O '),
		fileType('DOC'),
		const TextSpan(text: ' solamente. Tamaño de archivo '),
		fileSize('2000 KB'),
	]);
}

// Path: pages.paymentStatus.success
class _Translations$pages$paymentStatus$success$es implements Translations$pages$paymentStatus$success$en {
	_Translations$pages$paymentStatus$success$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Ver Factura';
	@override String get title => _root.common.thankYou;
	@override String get description => 'Revisaremos el pago y lo aprobaremos en un plazo de 24 horas.';
}

// Path: pages.paymentStatus.fail
class _Translations$pages$paymentStatus$fail$es implements Translations$pages$paymentStatus$fail$en {
	_Translations$pages$paymentStatus$fail$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Intentar de Nuevo';
	@override String get title => '¡Ups! Pago Fallido';
	@override String get description => 'Tu transacción ha fallado debido a algún error técnico.';
}

// Path: pages.propertyDetails.extra
class _Translations$pages$propertyDetails$extra$es implements Translations$pages$propertyDetails$extra$en {
	_Translations$pages$propertyDetails$extra$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override TextSpan landlord({required InlineSpan landlordName}) => TextSpan(children: [
		TextSpan(text: '${_root.common.landlord}: '),
		landlordName,
	]);
	@override TextSpan ratingReviews({required InlineSpan rating, required InlineSpanBuilder reviews}) => TextSpan(children: [
		rating,
		const TextSpan(text: ' '),
		reviews(_root.common.reviews),
	]);
	@override TextSpan features({required InlineSpanBuilder fa}) => TextSpan(children: [
		const TextSpan(text: 'Características '),
		fa('(Instalaciones y Comodidades)'),
	]);
	@override String get selectRentalPeriod => 'Seleccionar Período de Alquiler';
	@override String get writeAReview => '+ Escribir una reseña';
}

// Path: pages.search.extra
class _Translations$pages$search$extra$es implements Translations$pages$search$extra$en {
	_Translations$pages$search$extra$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Buscar parcelas, pisos, habitaciones...';
	@override String get noRecentSearch => 'No tienes búsquedas recientes.';
}

// Path: pages.subscriptionPlan.extra
class _Translations$pages$subscriptionPlan$extra$es implements Translations$pages$subscriptionPlan$extra$en {
	_Translations$pages$subscriptionPlan$extra$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get subscriptionPaymentSuccess => 'Pago de suscripción realizado con éxito.\nYa puedes acceder a las funciones suscritas.';
}

// Path: pages.onboard.onboardData.data1
class _Translations$pages$onboard$onboardData$data1$es implements Translations$pages$onboard$onboardData$data1$en {
	_Translations$pages$onboard$onboardData$data1$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Encuentra Tu Propiedad';
	@override String get description => 'Hemos hecho que sea muy fácil encontrar un lugar que se ajuste a tu vida, ya sea una habitación, un apartamento o una casa.';
}

// Path: pages.onboard.onboardData.data2
class _Translations$pages$onboard$onboardData$data2$es implements Translations$pages$onboard$onboardData$data2$en {
	_Translations$pages$onboard$onboardData$data2$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Apartamento En La Ciudad';
	@override String get description => 'Te ahorramos tiempo al encontrarte rápidamente la propiedad perfecta antes de que se agote para que puedas disfrutar de tu nuevo hogar o publicar la tuya gratis.';
}

// Path: pages.onboard.onboardData.data3
class _Translations$pages$onboard$onboardData$data3$es implements Translations$pages$onboard$onboardData$data3$en {
	_Translations$pages$onboard$onboardData$data3$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tu Casa Cómoda';
	@override String get description => 'Si estás buscando un lugar para vivir, echa un vistazo a nuestras casas en alquiler. Tenemos una amplia gama de casas para que elijas en todo el país.';
}

// Path: pages.otpVerification.extra.codeResend
class _Translations$pages$otpVerification$extra$codeResend$es implements Translations$pages$otpVerification$extra$codeResend$en {
	_Translations$pages$otpVerification$extra$codeResend$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String codeSendIn({required Object minutes, required Object seconds}) => 'Código enviado en ${minutes}:${seconds}';
	@override TextSpan resendCode({required InlineSpanBuilder resendCode}) => TextSpan(children: [
		const TextSpan(text: ' '),
		resendCode('Reenviar código'),
		const TextSpan(text: ' '),
	]);
}

// Path: pages.resetPassword.extra.dialog
class _Translations$pages$resetPassword$extra$dialog$es implements Translations$pages$resetPassword$extra$dialog$en {
	_Translations$pages$resetPassword$extra$dialog$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => '¡Cambiado con éxito!';
	@override String get subtitle => 'Inicia sesión con tu nueva contraseña.\n Redirigiendo a Iniciar Sesión...';
}

// Path: pages.cancelRenting.form.reason
class _Translations$pages$cancelRenting$form$reason$es implements Translations$pages$cancelRenting$form$reason$en {
	_Translations$pages$cancelRenting$form$reason$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Escribe el motivo';
	@override late final _Translations$pages$cancelRenting$form$reason$errors$es errors = _Translations$pages$cancelRenting$form$reason$errors$es._(_root);
}

// Path: pages.offlinePayment.form.paymentNote
class _Translations$pages$offlinePayment$form$paymentNote$es implements Translations$pages$offlinePayment$form$paymentNote$en {
	_Translations$pages$offlinePayment$form$paymentNote$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get label => 'Nota de Pago (${_root.common.optional})';
	@override String get hint => 'Introduce algún texto...';
}

// Path: pages.cancelRenting.form.reason.errors
class _Translations$pages$cancelRenting$form$reason$errors$es implements Translations$pages$cancelRenting$form$reason$errors$en {
	_Translations$pages$cancelRenting$form$reason$errors$es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, introduce el motivo de la cancelación del alquiler';
}

/// The flat map containing all translations for locale <es>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEs {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.profile' => 'Perfil',
			'common.language' => 'Idioma',
			'common.subscriptionPlan' => 'Plan de Suscripción',
			'common.contactUs' => 'Contáctanos',
			'common.termsAndConditions' => 'Términos y Condiciones',
			'common.aboutUs' => 'Acerca de Nosotros',
			'common.logout' => 'Cerrar Sesión',
			'common.editProfile' => 'Editar Perfil',
			'common.fullName' => 'Nombre Completo',
			'common.email' => 'Correo Electrónico',
			'common.mobileNumber' => 'Número de Móvil',
			'common.address' => 'Dirección',
			'common.postalCode' => 'Código Postal',
			'common.city' => 'Ciudad',
			'common.country' => 'País',
			'common.state' => 'Estado/Provincia',
			'common.password' => 'Contraseña',
			'common.forgotPassword' => 'Contraseña olvidada',
			'common.tenant' => 'Inquilino',
			'common.landlord' => 'Propietario',
			'common.cancelRenting' => 'Cancelar Alquiler',
			'common.startDate' => 'Fecha de Inicio',
			'common.endDate' => 'Fecha de Finalización',
			'common.fromDate' => 'Desde la Fecha',
			'common.toDate' => 'Hasta la Fecha',
			'common.online' => 'En Línea',
			'common.bankList' => 'Lista de Bancos',
			'common.withdrawMethod' => 'Método de Retiro',
			'common.uploadPaymentReceipt' => 'Subir Comprobante de Pago',
			'common.offlinePaymentNote' => ({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [ const TextSpan(text: 'Nota: '), note('El pago requiere aprobación manual por parte del administrador dentro de'), const TextSpan(text: ' '), duraion('24~48 horas.'), ]), 
			'common.reviews' => 'Reseñas',
			'common.description' => 'Descripción',
			'common.about' => 'Acerca de',
			'common.propertyTypes' => 'Tipos de Propiedad',
			'common.features' => 'Características',
			'common.floorPlans' => 'Planos de Planta',
			'common.buildingDetails' => 'Detalles del Edificio',
			'common.buildingName' => 'Nombre del Edificio',
			'common.propertyAddress' => 'Dirección de la Propiedad',
			'common.completionYear' => 'Año de Finalización',
			'common.lotNumber' => 'Número de Lote',
			'common.residentialType' => 'Tipo Residencial',
			'common.furnishings' => 'Mobiliario',
			'common.floorRange' => 'Rango de Piso',
			'common.bedrooms' => 'Dormitorios',
			'common.bathrooms' => 'Baños',
			'common.propertySize' => 'Tamaño de la Propiedad',
			'common.rentalPeriod' => 'Período de Alquiler',
			'common.securityDeposit' => 'Depósito de Seguridad',
			'common.utilityBill' => 'Factura de Servicios',
			'common.facilities' => 'Instalaciones',
			'common.amenities' => 'Comodidades',
			'common.expiringReason' => 'Motivo de Vencimiento',
			'common.tenantDetails' => 'Detalles del Inquilino',
			'common.typeOfTenant' => 'Tipo de Inquilino',
			'common.tenantName' => 'Nombre del Inquilino',
			'common.nidPassport' => 'NID/Pasaporte',
			'common.nidPassportId' => '${_root.common.nidPassport} ID',
			'common.tenantId' => 'ID del Inquilino',
			'common.dateOfBirth' => 'Fecha de Nacimiento',
			'common.gender' => 'Género',
			'common.nominee' => 'Nominado',
			'common.name' => 'Nombre',
			'common.optional' => 'Opcional',
			'common.nomineeName' => '${_root.common.nominee} ${_root.common.name}',
			'common.nomineeEmail' => '${_root.common.nominee} ${_root.common.email}',
			'common.nomineeMobile.short' => '${_root.common.nominee} Núm. Móvil',
			'common.nomineeMobile.full' => '${_root.common.nominee} ${_root.common.mobileNumber}',
			'common.emergencyContact' => 'Contacto de Emergencia',
			'common.relation' => 'Relación',
			'common.relationWith' => 'Relación Con ${_root.common.relation}',
			'common.relationWithYou' => 'Relación ${_root.common.relation} Con Usted',
			'common.company' => 'Compañía',
			'common.companyName' => '${_root.common.company} ${_root.common.name}',
			'common.companySSMNo' => 'Núm. SSM de ${_root.common.company}',
			'common.workplace' => 'Lugar de Trabajo',
			'common.officePhoneNo' => 'Número de Teléfono de Oficina',
			'common.officeMobileNo' => 'Número de Móvil de ${_root.common.mobileNumber}',
			'common.vehicle' => 'Vehículo',
			'common.vehiclesInfo.plain' => 'Información de Vehículos',
			'common.vehiclesInfo.optional' => 'Información de Vehículos (${_root.common.optional})',
			'common.vehiclesType' => 'Tipo de ${_root.common.vehicle}',
			'common.vehicleRegistrationNo.normal' => 'Núm. de Registro del Vehículo',
			'common.vehicleRegistrationNo.short' => 'Núm. de Registro',
			'common.vehicleRegistrationNo.alt' => 'Núm. de Placa',
			'common.vehicleBrand' => 'Marca del ${_root.common.vehicle}',
			'common.rentProperty' => 'Alquilar Propiedad',
			'common.propertyDetails' => 'Detalles de la Propiedad',
			'common.propertyId' => 'ID de la Propiedad',
			'common.propertyType' => 'Tipo de Propiedad',
			'common.propertyName' => 'Nombre de la Propiedad',
			'common.paymentDetails' => 'Detalles del Pago',
			'common.monthlyRent' => 'Alquiler Mensual',
			'common.thisMonthPayment' => 'Pago de Este Mes',
			'common.totalPaidRent' => 'Alquiler Total Pagado',
			'common.dueRent' => 'Alquiler Pendiente',
			'common.rentStartDate' => '${_root.common.startDate} del Alquiler',
			'common.rentEndDate' => '${_root.common.endDate} del Alquiler',
			'common.status' => 'Estado',
			'common.rentAgreementPdf' => 'PDF del Contrato de Alquiler',
			'common.noFile' => 'Sin Archivo',
			'common.tenantImageOp' => 'Imagen del Inquilino ${_root.common.optional}',
			'common.addNewVechicle' => 'Añadir Nuevos Vehículos',
			'common.uploadNidPassport' => 'Subir NID/Pasaporte',
			'common.nidPassportUploadNote' => 'Solo se aceptarán archivos de tipo imagen. Límite de archivo de hasta 2.5 MB.',
			'common.search' => 'Buscar',
			'common.sortBy' => 'Ordenar por',
			'common.subscription' => 'Suscripción',
			'common.downloading' => 'Descargando...',
			'common.downloadSuccess' => '¡Archivo descargado con éxito!',
			'common.addPropertyBannerTitle' => '¿Busca Alquilar su Propiedad?',
			'common.application' => 'Solicitud',
			'common.tenantHasPaidDeposit' => 'El inquilino ha pagado el depósito.',
			'common.askProcessingRentApplication' => '¿Está seguro de procesar esta solicitud de alquiler de propiedad?',
			'common.dateAndTime' => 'Fecha y Hora',
			'common.applicationDetails' => 'Detalles de la Solicitud',
			'common.depositStatus' => 'Estado del Depósito',
			'common.uploadRentAgreement' => 'Subir Contrato de Alquiler',
			'common.uploadFilePDF' => 'Subir Archivo (PDF)',
			'common.askSelectRentAgreement' => 'Por favor, seleccione un archivo de documento de acuerdo.',
			'common.landlordRentAgreementPDF' => 'PDF del Contrato de Alquiler del Propietario',
			'common.tenantRentAgreementPDF' => 'PDF del Contrato de Alquiler del Inquilino',
			'common.landlordApplicationApproveNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Nota: '), note('Solo apruebe la solicitud después de que el inquilino realice un pago de depósito.'), ]), 
			'common.reasonOfRejection' => 'Motivo del Rechazo',
			'common.youveRejectedThisApplication' => 'Usted ha rechazado esta solicitud',
			'common.landlordDetails' => 'Detalles del Propietario',
			'common.landlordName' => 'Nombre del Propietario',
			'common.downloadRentAgreement' => 'Descargar Contrato de Alquiler',
			'common.acceptTermsConditions' => ({required InlineSpanBuilder toc}) => TextSpan(children: [ const TextSpan(text: 'Aceptar '), toc('Términos y Condiciones'), ]), 
			'common.tenantAgreementSignNote1' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Nota: '), note('Por favor, descargue y lea el acuerdo. Envíe el acuerdo firmado al propietario a través de WhatsApp o correo electrónico.'), ]), 
			'common.tenantAgreementSignNote2' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Nota: '), note('El propietario aprueba la solicitud, cuando el inquilino paga la seguridad, los servicios públicos y el pago anticipado de un mes de alquiler.'), ]), 
			'common.completeRentAgreementPdf' => ({required InlineSpanBuilder complete}) => TextSpan(children: [ const TextSpan(text: 'Contrato de Alquiler (PDF) '), complete('Acuerdo Completo'), ]), 
			'common.tenantApplicationDepositNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Nota : '), note('El propietario aprueba la solicitud, cuando el inquilino paga la seguridad, los servicios públicos y el pago anticipado de un mes de alquiler.'), ]), 
			'common.whatsapp' => 'Whatsapp',
			'common.applicationList' => 'Lista de Solicitudes',
			'common.viewDetails' => 'Ver Detalles',
			'common.searchHint' => '${_root.common.search}...',
			'common.home' => 'Inicio',
			'common.dashboard' => 'Panel de Control',
			'common.tenants' => 'Inquilinos',
			'common.maintenance' => 'Mantenimiento',
			'common.maintenanceList' => 'Lista de Mantenimiento',
			'common.maintenanceReport' => 'Informe de Mantenimiento',
			'common.labor' => 'Mano de Obra',
			'common.applications' => 'Solicitudes',
			'common.rentInvitation' => 'Invitación de Alquiler',
			'common.payment' => 'Pago',
			'common.rentPayment' => 'Pago de Alquiler',
			'common.depositUtilityPayment' => 'Depósito y Pago de Servicios',
			'common.refundRequest' => 'Solicitud de Reembolso',
			'common.withdrawRequest' => 'Solicitud de Retiro',
			'common.myProperty' => 'Mi Propiedad',
			'common.myRent' => 'Mi Alquiler',
			'common.wishlist' => 'Lista de Deseos',
			'common.properties' => 'Propiedades',
			'common.allProperties' => 'Todas las Propiedades',
			'common.totalPropery' => 'Propiedad Total',
			'common.occupied' => 'Ocupado',
			'common.vacant' => 'Vacante',
			'common.accounting' => 'Contabilidad',
			'common.totalIncome' => 'Ingreso Total',
			'common.totalExpense' => 'Gasto Total',
			'common.currentBalance' => 'Saldo Actual',
			'common.totalWithdrawal' => 'Total (Retiro)',
			'common.totalProperties' => 'Propiedades Totales',
			'common.totalTenant' => 'Inquilinos Totales',
			'common.totalRentPaid' => 'Alquiler Total Pagado',
			'common.totalRentDue' => 'Alquiler Total Pendiente',
			'common.totalApplication' => 'Solicitudes Totales',
			'common.pendingApplication' => 'Solicitud Pendiente',
			'common.processingApplication' => 'Solicitud en Proceso',
			'common.approveApplication' => 'Solicitud Aprobada',
			'common.rejectApplication' => 'Solicitud Rechazada',
			'common.maintenanceCost' => 'Costo de Mantenimiento',
			'common.transactionSummary' => 'Resumen de Transacciones',
			'common.maintenanceRequest' => 'Solicitud de Mantenimiento',
			'common.notifications' => 'Notificaciones',
			'common.myProperties' => 'Mis Propiedades',
			'common.recommendationProperties' => 'Propiedades Recomendadas',
			'common.laborList' => 'Lista de Mano de Obra',
			'common.addLabor' => 'Añadir Mano de Obra',
			'common.laborDetails' => 'Detalles de Mano de Obra',
			'common.laborSalary' => 'Salario de Mano de Obra',
			'common.editLabor' => 'Editar Mano de Obra',
			'common.addNewLabor' => 'Añadir Nueva Mano de Obra',
			'common.enterAmount' => 'Ingresar Cantidad',
			'common.maintenanceDetails' => 'Detalles de Mantenimiento',
			'common.laborName' => 'Nombre de la Mano de Obra',
			'common.comment' => 'Comentario',
			'common.image' => 'Imagen',
			'common.complete' => 'Completado',
			'common.details' => 'Detalles',
			'common.title' => 'Título',
			'common.date' => 'Fecha',
			'common.reason' => 'Motivo',
			'common.edit' => 'Editar',
			'common.property' => 'Propiedad',
			'common.completeYourProfile' => 'Complete su Perfil',
			'common.profileImage' => 'Imagen de Perfil',
			'common.imagePickHint' => 'Solo imagen JPEG y PNG con un tamaño máximo de 120x120 píxeles.',
			'common.invoiceId' => 'ID de Factura',
			'common.depositAmount' => 'Cantidad del Depósito',
			'common.landlordPhone' => 'Teléfono del Propietario',
			'common.rentalAdvance' => 'Alquiler (Anticipo)',
			'common.totalAmount' => 'Cantidad Total',
			'common.rentAmount' => 'Monto del Alquiler',
			'common.adminCharge' => 'Cargo Administrativo',
			'common.editAccount' => 'Editar Cuenta',
			'common.addNewAccount' => 'Añadir Nueva Cuenta',
			'common.transactionId' => 'ID de Transacción',
			'common.transactionType' => 'Tipo de Transacción',
			'common.requestDate' => 'Fecha de Solicitud',
			'common.amount' => 'Cantidad',
			'common.fee' => 'Tarifa',
			'common.paymentStatus' => 'Estado del Pago',
			'common.generatedTime' => 'Hora Generada',
			'common.systemGeneratedReportHint' => ({required InlineSpan appName}) => TextSpan(children: [ const TextSpan(text: 'Este es un informe generado por el sistema de '), appName, ]), 
			'common.withdrawHistory' => 'Historial de Retiros',
			'common.history' => 'Historial',
			'common.withdrawAmount' => 'Monto a Retirar',
			'common.availableBalance' => 'Saldo Disponible',
			'common.withdrawCharge' => 'Cargo por Retiro',
			'common.paymentMethod' => 'Método de Pago',
			'common.requestSendSuccess' => '¡Solicitud enviada con éxito!',
			'common.paymentReceiptSubmitSuccess' => 'Comprobante de pago enviado con éxito.',
			'common.refundReason' => 'Motivo del Reembolso',
			'common.note' => 'Nota',
			'common.refundReceiveSuccess' => 'Reembolso recibido con éxito.',
			'common.downloadPaymentReceipt' => 'Descargar Comprobante de Pago',
			'common.invoice' => 'Factura',
			'common.selectPropertyToSeeInvoice' => 'Seleccione una propiedad para ver el número de factura...',
			'common.bankAccName' => 'Nombre de la Cuenta Bancaria',
			'common.bankName' => 'Nombre del Banco',
			'common.bankAccNum' => 'Número de Cuenta Bancaria',
			'common.thankYou' => '¡Gracias!',
			'common.basicInfo' => 'Información Básica',
			'common.descriptionPricing' => 'Descripción y Precios',
			'common.contact' => 'Contacto',
			'common.photos' => 'Fotos',
			'common.successfullySubmitted' => '¡Enviado con éxito!',
			'common.editProperty' => 'Editar Propiedad',
			'common.addNewProperty' => 'Añadir Nueva Propiedad',
			'common.propertyManageRequestSuccess' => 'Su anuncio ha sido enviado para revisión.',
			'common.postAnotherProperty' => 'Publicar Otra Propiedad',
			'common.browseYourProperty' => 'Explorar Su Propiedad',
			'common.stepIndicator' => ({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [ const TextSpan(text: 'Paso '), step, const TextSpan(text: ' de '), totalSteps, ]), 
			'common.whatWouldYouLikeToPost' => '¿Qué le gustaría Publicar?',
			'common.category' => 'Categoría',
			'common.invalidCategory' => 'Categoría No Válida',
			'common.unitNumber' => 'Número de Unidad',
			'common.sqft' => 'pies cuadrados',
			'common.propertySizeMustBeGreaterThan0' => 'El tamaño de la propiedad debe ser mayor que cero',
			'common.whatAreTheFacility' => '¿Cuáles son las instalaciones?',
			'common.whatAreTheAmenity' => '¿Cuáles son las comodidades?',
			'common.parkingLot' => 'Estacionamiento',
			'common.houseType' => 'Tipo de Casa',
			'common.value' => 'Valor',
			'common.unitLotSize' => 'Tamaño de Unidad / Lote',
			'common.landSize' => 'Tamaño del Terreno',
			'common.acres' => 'acre(s)',
			'common.roomSize' => 'Tamaño de la Habitación',
			'common.askTenantPreference' => '¿Cuál es su preferencia de inquilino?',
			'common.couple' => 'Pareja',
			'common.describeTheProperty' => ({required String propertyType}) => 'Describa la ${propertyType}',
			'common.adTitle' => 'Título del Anuncio',
			'common.minimumRentalPeriod' => 'Período Mínimo de Alquiler',
			'common.whatsappNumber' => 'Número de ${_root.common.whatsapp}',
			'common.hideOrDisplayEmail' => 'Ocultar o mostrar dirección de correo electrónico',
			'common.thankYouForPostingProperty' => ({required String appName}) => '¡Gracias por publicar en ${appName}!',
			'common.propertyList' => 'Lista de Propiedades',
			'common.newInviteRent' => 'Nueva Invitación de Alquiler',
			'common.rentAgreement' => 'Contrato de Alquiler',
			'common.rentDetails' => 'Detalles del Alquiler',
			'common.landlordRentInvitationPendingNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Nota: '), note('Por favor, espere a que el inquilino acepte la invitación.'), ]), 
			'common.rent' => 'Alquiler',
			'common.editTenant' => 'Editar Inquilino',
			'common.addNewTenant' => 'Añadir Nuevo Inquilino',
			'common.shareInstallLink' => 'Compartir Enlace de Instalación',
			'common.tenantList' => 'Lista de Inquilinos',
			'common.editMaintenanceRequest' => 'Editar Solicitud de Mantenimiento',
			'common.addNewMaintenance' => 'Añadir Nuevo Mantenimiento',
			'common.landlordId' => 'ID del Propietario',
			'common.tenantAgrementUnderReviewNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Nota '), note('Su acuerdo está en revisión. Por favor, espere hasta que el propietario apruebe su alquiler.'), ]), 
			'common.editReview' => 'Editar Reseña',
			'common.writeAReview' => 'Escribir una reseña',
			'common.selectRating' => 'Seleccionar Puntuación',
			'common.enterYourOpinion' => 'Ingrese Su Opinión',
			'common.askToEnterReviewMsg' => 'Por favor, ingrese un mensaje de reseña',
			'common.pressBackAgainToExit' => 'Presione atrás de nuevo para salir.',
			'common.selectPaymentMethod' => 'Seleccionar Método de Pago',
			'common.filter' => 'Filtrar',
			'common.perMonth' => '/1 Mes',
			'common.searchHintWithAppName' => ({required String appName}) => 'Buscar algo en ${appName}...',
			'common.propertyInfo' => 'Información de la Propiedad',
			'common.units' => 'Unidades',
			'common.depositPeriod' => 'Período de Depósito',
			'common.facilitiesList' => 'Lista de Instalaciones',
			'common.facility' => 'Instalación',
			'common.amenity' => 'Comodidad',
			'common.amenitiesList' => 'Lista de Comodidades',
			'common.addNewFacility' => 'Añadir Nueva Instalación',
			'common.editFacility' => 'Editar Instalación',
			'common.facilityName' => 'Nombre de la Instalación',
			'common.amenityName' => 'Nombre de la Comodidad',
			'common.addNewAmenity' => 'Añadir Nueva Comodidad',
			'common.editAmenity' => 'Editar Comodidad',
			'common.family' => 'Familia',
			'common.lateFee' => 'Recargo por Mora',
			'common.lateFeeAfterDays' => '${_root.common.lateFee} Después de (Días)',
			'common.propertyPricing' => ({required String propertyType}) => 'Precios de ${propertyType}',
			'common.thankYouSoMuchYouHaveJustPublishedYourProperty' => 'Muchas gracias, acaba de publicar su propiedad',
			'common.titleAndDescription' => 'Título y Descripción',
			'common.rentPricing' => 'Precios de Alquiler',
			'common.step' => 'Paso',
			'common.of' => 'DE',
			'common.pricing' => 'Precios',
			'common.sameRentForAllUnit' => 'Mismo alquiler para todas las unidades',
			'common.unit' => 'unidad',
			'common.pleaseSelectAnUnitFirst' => 'Por favor, seleccione una unidad primero.',
			'common.saleAmount' => 'Monto de Venta',
			'common.selectCategory' => 'Seleccione una Categoría',
			'common.pleaseSelectACategory' => 'Por favor, seleccione una categoría',
			'common.pleaseEnterAdTitle' => 'Por favor, ingrese el título del anuncio',
			'common.addCoverPhoto' => 'Añadir Foto de Portada',
			'common.findAProperty' => 'Encontrar una propiedad',
			'common.categories' => 'Categorías',
			'common.recmmendedProperties' => 'Propiedades Recomendadas',
			'common.recentSearch' => 'Búsqueda Reciente',
			'common.pleaseEnterYourAccountNumber' => 'Por favor, ingrese su número de cuenta.',
			'common.pleaseSelectALanguageToContinue' => 'Por favor, seleccione un idioma para continuar.',
			'common.subscribe' => 'Suscribirse',
			'common.noFacilitiesFound' => '¡No se encontraron instalaciones!',
			'common.invalidLaborDetailsPleaseTryAgain' => 'Detalles de mano de obra no válidos, por favor, intente de nuevo',
			'common.maintenanceWork' => 'Trabajo de Mantenimiento',
			'common.selectLabor' => 'Seleccionar Mano de Obra',
			'common.enterMaintenanceCost' => 'Ingresar costo de mantenimiento',
			'common.pleaseEnterMaintenanceCost' => 'Por favor, ingrese el costo de mantenimiento',
			'common.writeComment' => 'Escribir comentario',
			'common.maintenancePending' => 'Mantenimiento Pendiente',
			'common.yourEarnings' => 'Sus Ganancias',
			'common.totalPaid' => 'Total Pagado',
			'common.linkANewBankAccount' => 'Vincular una nueva cuenta bancaria',
			'common.payoutRequest' => 'Solicitud de Pago',
			'exceptions.somethingWentWrong' => 'Algo salió mal, por favor, intente de nuevo',
			'exceptions.noNidPassport' => 'No se proporcionó imagen de NID/Pasaporte.',
			'exceptions.noRentPropertyFound' => 'No se encontró propiedad de alquiler para este inquilino.',
			'exceptions.noPropertyFoundWithKeyWord' => '¡No se encontró propiedad!\nPor favor, intente con diferentes palabras clave',
			'exceptions.noSubscriptionFoundRefreshPage' => '¡No se encontró plan de suscripción!\nPor favor, actualice la página e intente de nuevo.',
			'exceptions.invalidApiDataRefreshPage' => ({required String dataType}) => '¡Información ${dataType} no válida! Por favor, actualice la página e intente de nuevo.',
			'exceptions.invalidDownloadUrl' => '¡URL de descarga no válida!',
			'exceptions.failedToSaveFile' => ({required String error}) => '¡Error al guardar el archivo! ${error}',
			'exceptions.errorOpeningFile' => ({required String error}) => '¡Error al abrir el archivo! ${error}',
			'exceptions.noVehicleInfoProvided' => 'No se proporcionó información del vehículo.',
			'exceptions.yourApplicationRejected' => 'Su Solicitud ha sido rechazada',
			'exceptions.noApplicationFoundHint.template' => ({required String subject}) => '¡No se encontró ninguna solicitud!\n${subject} se mostrará aquí cuando esté disponible.',
			'exceptions.noApplicationFoundHint.subjects.tenant' => 'Su solicitud',
			'exceptions.noApplicationFoundHint.subjects.landlord' => 'Solicitud del inquilino',
			'exceptions.noPropertyFoundHint.landlordHome' => '¡No se encontró propiedad!\nPor favor, intente agregar una propiedad para verla aquí.',
			'exceptions.noPropertyFoundHint.tenantRecommended' => 'No se encontraron Propiedades Recomendadas\nPor favor, intente de nuevo más tarde.',
			'exceptions.noPropertyFoundHint.tenantAllProperty' => 'Propiedades no disponibles\nPor favor, intente de nuevo más tarde.',
			'exceptions.noImageProvided' => 'No se Proporcionó Imagen',
			'exceptions.noStatusMaintenantFound.landlord' => ({required Object status}) => 'No se encontró mantenimiento ${status}.',
			'exceptions.noStatusMaintenantFound.tenant' => '¡No se encontró mantenimiento! Puede crear una solicitud de mantenimiento para verla aquí.',
			'exceptions.noDepositFound' => '¡No se encontró depósito de seguridad!\nPuede ver los depósitos de seguridad cuando estén disponibles',
			'exceptions.noRentPaymentFound' => '¡No se encontró pago de alquiler!\nPuede ver los pagos de alquiler cuando estén disponibles',
			'exceptions.transactionSummaryApiException' => 'Error al obtener el resumen de transacciones.',
			'exceptions.noWithdrawRequestFound' => '¡No se encontró solicitud!\nPor favor, intente crear una solicitud de retiro para verla aquí.',
			'exceptions.withdrawRequestNotApproved' => '¡Esta solicitud de retiro no ha sido aprobada!.',
			'exceptions.nonZeroError' => 'Por favor, ingrese una cantidad válida mayor que cero.',
			'exceptions.minAmountError' => ({required String minValue}) => 'La cantidad debe ser al menos ${minValue}.',
			'exceptions.maxAmountError' => ({required String maxValue}) => 'La cantidad no debe exceder ${maxValue}.',
			'exceptions.selectPaymentMethodHint' => 'Por favor, seleccione un método de pago primero.',
			'exceptions.noStatusRefundReqFound.landlord' => ({required Object status}) => '¡No se encontró solicitud de reembolso ${status}!\nPuede ver la solicitud de reembolso aquí cuando esté disponible.',
			'exceptions.noStatusRefundReqFound.tenant' => '¡No se encontró solicitud de reembolso!\nPuede crear una solicitud de reembolso para verla aquí.',
			'exceptions.refundRequestHint.inTenantList' => 'El inquilino aprobará el reembolso cuando reciba el dinero de vuelta',
			'exceptions.refundRequestHint.tenantReqSuccess' => 'Revisaremos la solicitud de reembolso y la aprobaremos dentro de las 24 horas.',
			'exceptions.oneToTenRequiredField' => ({required String value}) => 'Por favor, seleccione el número de ${value}',
			'exceptions.invalidDateRange' => 'Rango de fechas no válido.',
			'exceptions.valueMustBeGreaterThanZero' => ({required String value}) => '${value} debe ser mayor que cero.',
			'exceptions.editProperty.rentalChange' => 'La propiedad de alquiler está cambiando. Solo debe ser válida (efectiva) para el pago del alquiler del próximo mes.',
			'exceptions.editProperty.deleteOnRent' => 'Su propiedad ya está alquilada por un inquilino. No se puede eliminar hasta que se elimine primero al inquilino',
			'exceptions.editProperty.alreayRented' => 'Esta propiedad ya está alquilada. Por favor, intente de nuevo más tarde.\nO puede contactar al propietario para obtener más información.',
			'exceptions.rentInvitation.landlordNoRentInvitation' => '¡No se encontró invitación de alquiler!\nPor favor, intente crear una invitación de alquiler para verla aquí.',
			'exceptions.rentInvitation.tenantNoRentInvitation' => '¡No se encontró invitación de alquiler!\nPuede ver la invitación de alquiler aquí cuando esté disponible.',
			'exceptions.notenantFoundList' => '¡No hay inquilinos!\nPor favor, intente añadir un inquilino para verlo aquí.',
			'exceptions.noFeaturesProvided' => 'No se proporcionaron características.',
			'exceptions.noNotificationFound' => 'No hay notificaciones disponibles.\nPuede ver sus notificaciones aquí cuando estén disponibles.',
			'exceptions.noFacilitiesFound' => 'No se encontraron instalaciones.',
			'exceptions.noAmenitiesFound' => '¡No se encontraron comodidades!',
			'exceptions.noLaborFound' => 'No se encontró mano de obra\nPor favor, intente de nuevo más tarde.',
			'exceptions.areYouSureYouWantToRemoveThisUnit' => '¿Está seguro de que desea eliminar esta unidad?',
			'prompt.logout.title' => _root.common.logout,
			'prompt.logout.message' => '¿Está seguro de que quiere cerrar sesión?',
			'prompt.application.rejectTitle' => '¿Por qué está rechazando esta solicitud?',
			'prompt.application.applicationSent.successfully' => '¡Solicitud enviada con éxito!',
			'prompt.application.applicationSent.sucessDescription' => 'Puede ver esta solicitud en su lista de solicitudes',
			'prompt.labor.delete.title' => '¿Eliminar Mano de Obra?',
			'prompt.labor.delete.description' => '¿Está seguro de que desea eliminar esta mano de obra?',
			'prompt.maintenanceRequest.rejectTitle' => '¿Por qué se está rechazando esta solicitud?',
			'prompt.maintenanceRequest.processTitle' => '¿Está seguro de procesar esta Solicitud de Mantenimiento?',
			'prompt.maintenanceRequest.completeTitle' => '¿Trabajo completado?',
			'prompt.withdrawMethod.deleteTitle' => '¿Eliminar Método de Retiro?',
			'prompt.withdrawMethod.deleteDescription' => '¿Está seguro de que desea eliminar este método de retiro?',
			'prompt.unsavedChanges.title' => '¿Está seguro de volver atrás?',
			'prompt.unsavedChanges.message' => '¡Los campos que se cambiaron no se guardarán!',
			'prompt.property.delete.title' => '¿Eliminar Propiedad?',
			'prompt.property.delete.message' => '¿Está seguro de que desea eliminar esta propiedad?',
			'prompt.rentInvitation.landlordApprove.title' => '¿Está seguro de aprobar este alquiler?',
			'prompt.rentInvitation.landlordApprove.description' => 'Asegúrese de haber revisado el acuerdo firmado por el inquilino.',
			'prompt.rentInvitation.tenantAccept.title' => '¿Está seguro de aceptar esta invitación?',
			'prompt.rentInvitation.tenantAccept.description' => '¡Asegúrese de haber descargado el archivo PDF del acuerdo!',
			'prompt.sessionExpired.title' => 'Sesión expirada',
			'prompt.sessionExpired.message' => 'Su sesión ha expirado. Por favor, inicie sesión de nuevo',
			'prompt.sessionExpired.action' => 'Iniciar Sesión',
			'prompt.noInternet.title' => 'Sin Conexión a Internet',
			'prompt.noInternet.message' => 'Por favor, revise su conexión Wi-Fi o red móvil e intente de nuevo',
			'prompt.noInternet.action' => 'Intentar de Nuevo',
			'prompt.permissionHandler.title' => '¡Permiso requerido!',
			'prompt.permissionHandler.message' => 'Necesita otorgar permisos en la configuración de la aplicación. ¿Le gustaría abrir la configuración ahora?',
			'prompt.imagePicker.title' => 'Seleccionar Opción',
			'prompt.imagePicker.gallery' => 'Galería',
			'prompt.imagePicker.camera' => 'Cámara',
			'prompt.verificationDialog.title' => 'Verifique Su Correo Electrónico',
			'prompt.verificationDialog.message' => 'Hemos enviado un código de verificación por correo electrónico',
			'prompt.verificationDialog.messageWithEmail' => ({required String? email}) => '${_root.prompt.verificationDialog.message} a ${email}',
			'prompt.notification.clearTitle' => '¿Borrar notificaciones?',
			'prompt.notification.clearMessage' => '¿Está seguro de borrar todas las notificaciones?',
			'prompt.genericDeletePrompt.title' => ({required String item}) => '¿Quiere eliminar este ${item}',
			'prompt.subscriptionModal.title' => '¡Suscripción Expirada!',
			'prompt.subscriptionModal.message' => 'Por favor, suscríbase para continuar.',
			'form.fullName.label' => _root.common.fullName,
			'form.fullName.hint' => 'Ingrese ${_root.common.fullName}',
			'form.fullName.errors.required' => 'Por favor, ingrese su ${_root.common.fullName}',
			'form.email.label' => _root.common.email,
			'form.email.hint' => 'Ingrese su ${_root.common.email}',
			'form.email.errors.required' => 'Por favor, ingrese su dirección de ${_root.common.email}',
			'form.email.errors.invalid' => '⦸ Correo Electrónico No Válido, Por Favor, Intente de Nuevo',
			'form.password.label' => _root.common.password,
			'form.password.hint' => '* * * * * * * *',
			'form.password.errors.required' => 'Por favor, ingrese su ${_root.common.password}',
			'form.password.errors.minLength' => ({required Object count}) => '¡La contraseña debe tener al menos ${count} caracteres!',
			'form.confirmPassword.label' => 'Confirmar ${_root.common.password}',
			'form.confirmPassword.hint' => '* * * * * * * *',
			'form.confirmPassword.errors.required' => 'Por favor, ingrese su ${_root.common.password}',
			'form.confirmPassword.errors.notMatched' => '¡La contraseña de confirmación no coincide!',
			'form.mobileNumber.label' => _root.common.mobileNumber,
			'form.mobileNumber.hint' => '(+60) 555-0123',
			'form.mobileNumber.errors.required' => 'Por favor, ingrese su ${_root.common.mobileNumber}',
			'form.address1.label' => '${_root.common.address} 1',
			'form.address1.hint' => 'Número de casa y nombre de la calle',
			'form.address1.errors.required' => 'Por favor, ingrese su ${_root.form.address1.label}',
			'form.address2.label' => '${_root.common.address} 2',
			'form.address2.hint' => 'Apartamento, suite, unidad, etc.',
			'form.address2.errors.required' => 'Por favor, ingrese su ${_root.form.address2.label}',
			'form.postalCode.label' => _root.common.postalCode,
			'form.postalCode.hint' => 'Ingrese ${_root.common.postalCode}',
			'form.postalCode.errors.required' => 'Por favor, ingrese su ${_root.common.postalCode}',
			'form.city.label' => _root.common.city,
			'form.city.hint' => 'Ingrese el nombre de la ${_root.common.city}.',
			'form.city.errors.required' => 'Por favor, ingrese el nombre de su ${_root.common.city}.',
			'form.state.label' => _root.common.state,
			'form.state.hint' => 'Ingrese el nombre del ${_root.common.state}.',
			'form.state.errors.required' => 'Por favor, ingrese el nombre de su ${_root.common.state}.',
			'form.country.label' => _root.common.country,
			'form.country.hint' => 'Seleccione ${_root.common.country}.',
			'form.country.errors.required' => 'Por favor, seleccione su ${_root.common.country}',
			'form.otp.errors.required' => 'Por favor, ingrese el OTP.',
			'form.otp.errors.invalid' => 'Por favor, ingrese el OTP correcto.',
			'form.title.label' => 'Título',
			'form.title.hint' => 'Ingresar título',
			'form.title.errors.required' => 'Por favor, ingrese el título',
			'form.date.label' => ({required String label}) => '${label}',
			'form.date.hint' => ({required String label}) => 'Seleccione ${_root.form.date.label(label: label)}',
			'form.date.errors.required' => ({required String label}) => 'Por favor, seleccione ${_root.form.date.label(label: label)}',
			'form.reason.label' => 'Motivo',
			'form.reason.hint' => 'Ingresar motivo',
			'form.reason.errors.required' => 'Por favor, ingrese el motivo',
			'form.withdrawMethod.label' => _root.common.withdrawMethod,
			'form.withdrawMethod.hint' => 'Seleccione ${_root.common.withdrawMethod}',
			'form.withdrawMethod.errors.required' => 'Por favor, seleccione ${_root.common.withdrawMethod}',
			'form.fileField.label' => ({required String label}) => '${label}',
			'form.fileField.hint' => ({required String label}) => 'Subir ${label}',
			'form.fileField.errors.required' => ({required String label}) => 'Por favor, seleccione ${label}',
			'form.note.label' => ({required String note}) => '${note}',
			'form.note.hint' => ({required String note}) => 'Ingrese ${_root.form.note.label(note: note)}',
			'form.note.errors.required' => ({required String note}) => 'Por favor, ingrese ${_root.form.note.label(note: note)}',
			'form.gender.label' => _root.common.gender,
			'form.gender.hint' => 'Seleccione ${_root.common.gender}',
			'form.gender.errors.required' => 'Por favor, seleccione ${_root.common.gender}',
			'form.anyField.label' => ({required String label}) => '${label}',
			'form.anyField.hint' => ({required String label}) => 'Ingrese ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.required' => ({required String label}) => 'Por favor, ingrese ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.invalid' => ({required String label}) => 'Por favor, ingrese ${_root.form.anyField.label(label: label)} válido',
			'form.anyDropdown.label' => ({required String label}) => '${label}',
			'form.anyDropdown.hint' => ({required String label}) => 'Seleccione ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.required' => ({required String label}) => 'Por favor, seleccione ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.invalid' => ({required String label}) => 'Por favor, seleccione ${_root.form.anyDropdown.label(label: label)} válido',
			'action.next' => 'Siguiente',
			'action.getStarted' => 'Comenzar',
			'action.skip' => 'Saltar',
			'action.select' => 'Seleccionar',
			'action.save' => 'Guardar',
			'action.signIn' => 'Iniciar Sesión',
			'action.signUp' => 'Registrarse',
			'action.kContinue' => 'Continuar',
			'action.clearAll' => 'Borrar Todo',
			'action.cancelRenting' => _root.common.cancelRenting,
			'action.send' => 'Enviar',
			'action.pay' => 'Pagar',
			'action.remove' => 'Eliminar',
			'action.goBack' => 'Volver',
			'action.buyNow' => 'Comprar Ahora',
			_ => null,
		} ?? switch (path) {
			'action.no' => 'No',
			'action.open' => 'Abrir',
			'action.addProperty' => 'Añadir Propiedad',
			'action.process' => 'Procesar',
			'action.approve' => 'Aprobar',
			'action.reject' => 'Rechazar',
			'action.viewRent' => 'Ver Alquiler',
			'action.openNavigationMenu' => 'Abrir menú de navegación',
			'action.seeAll' => 'Ver Todo',
			'action.update' => 'Actualizar',
			'action.printTransaction' => 'Imprimir Transacción',
			'action.payoutRequest' => 'Solicitud de Pago',
			'action.addNew' => '+ Añadir Nuevo',
			'action.sendRequest' => 'Enviar Solicitud',
			'action.print' => 'Imprimir',
			'action.requestForRefund' => 'Solicitar Reembolso',
			'action.previous' => 'Anterior',
			'action.delete' => 'Eliminar',
			'action.applyProperty' => 'Solicitar Propiedad',
			'action.viewApplication' => 'Ver Solicitud',
			'action.inviteTenant' => 'Invitar Inquilino',
			'action.inviteRent' => 'Invitar Alquiler',
			'action.cancel' => 'Cancelar',
			'action.accept' => 'Aceptar',
			'action.submit' => 'Enviar',
			'action.yes' => 'Sí',
			'action.okay' => 'De Acuerdo',
			'action.confirm' => 'Confirmar',
			'action.apply' => 'Aplicar',
			'action.reset' => 'Restablecer',
			'action.retry' => 'Reintentar',
			'action.viewAll' => 'Ver Todos',
			'action.addMore' => 'Añadir Más',
			'action.done' => 'Hecho',
			'pages.language.appbarTitle' => '${_root.action.select} ${_root.common.language}',
			'pages.onboard.onboardData.data1.title' => 'Encuentra Tu Propiedad',
			'pages.onboard.onboardData.data1.description' => 'Hemos hecho que sea muy fácil encontrar un lugar que se ajuste a tu vida, ya sea una habitación, un apartamento o una casa.',
			'pages.onboard.onboardData.data2.title' => 'Apartamento En La Ciudad',
			'pages.onboard.onboardData.data2.description' => 'Te ahorramos tiempo al encontrarte rápidamente la propiedad perfecta antes de que se agote para que puedas disfrutar de tu nuevo hogar o publicar la tuya gratis.',
			'pages.onboard.onboardData.data3.title' => 'Tu Casa Cómoda',
			'pages.onboard.onboardData.data3.description' => 'Si estás buscando un lugar para vivir, echa un vistazo a nuestras casas en alquiler. Tenemos una amplia gama de casas para que elijas en todo el país.',
			'pages.signIn.title' => 'Bienvenido de Nuevo',
			'pages.signIn.subtitle' => 'Inicia sesión ahora para comenzar un viaje increíble.',
			'pages.signIn.extra.rememberMe' => 'Recuérdame',
			'pages.signIn.extra.signUpNavigator' => ({required InlineSpanBuilder getStarted}) => TextSpan(children: [ const TextSpan(text: '¿No tienes una cuenta? '), getStarted(_root.action.getStarted), ]), 
			'pages.signIn.extra.forgotPassword' => '${_root.common.forgotPassword}?',
			'pages.forgotPassword.title' => 'Contraseña olvidada',
			'pages.forgotPassword.subtitle' => 'Introduce tu dirección de correo electrónico para recuperar tu contraseña.',
			'pages.otpVerification.title' => 'Verificación',
			'pages.otpVerification.subtitle' => ({required String email}) => 'Se ha enviado un pin de 6 dígitos a tu dirección de correo electrónico. ${email}',
			'pages.otpVerification.extra.codeResend.codeSendIn' => ({required Object minutes, required Object seconds}) => 'Código enviado en ${minutes}:${seconds}',
			'pages.otpVerification.extra.codeResend.resendCode' => ({required InlineSpanBuilder resendCode}) => TextSpan(children: [ const TextSpan(text: ' '), resendCode('Reenviar código'), const TextSpan(text: ' '), ]), 
			'pages.resetPassword.title' => 'Restablecer contraseña',
			'pages.resetPassword.subtitle' => 'Restablece tu contraseña para recuperarla e iniciar sesión en tu cuenta',
			'pages.resetPassword.extra.dialog.title' => '¡Cambiado con éxito!',
			'pages.resetPassword.extra.dialog.subtitle' => 'Inicia sesión con tu nueva contraseña.\n Redirigiendo a Iniciar Sesión...',
			'pages.signUp.title' => 'Crear Una Cuenta',
			'pages.signUp.subtitle' => 'Regístrate ahora para comenzar un viaje increíble',
			'pages.signUp.extra.signInNavigator' => ({required InlineSpanBuilder signIn}) => TextSpan(children: [ const TextSpan(text: '¿Tienes una cuenta? '), signIn(_root.action.signIn), ]), 
			'pages.welcome.title' => '¿Quién eres?',
			'pages.welcome.subtitle' => 'Selecciona la opción a continuación.',
			'pages.welcome.extra.landlordTag' => 'Administra tus propias propiedades',
			'pages.welcome.extra.tenantTag' => 'Inicia sesión en tu cuenta de alquiler',
			'pages.aboutUs.appbarTitle' => _root.common.aboutUs,
			'pages.termsAndConditions.appbarTitle' => _root.common.termsAndConditions,
			'pages.notificationList.appbarTitle' => 'Notificaciones',
			'pages.contactUs.appbarTitle' => _root.common.contactUs,
			'pages.contactUs.extra.messageHint' => 'Mensaje...',
			'pages.cancelRenting.appbarTitle' => _root.common.cancelRenting,
			'pages.cancelRenting.title' => '¿Por qué estás ${_root.common.cancelRenting}?',
			'pages.cancelRenting.form.reason.hint' => 'Escribe el motivo',
			'pages.cancelRenting.form.reason.errors.required' => 'Por favor, introduce el motivo de la cancelación del alquiler',
			'pages.invoiceDetails.appbarTitle' => _root.common.viewDetails,
			'pages.offlinePayment.appbarTitle' => 'Pago Fuera de Línea',
			'pages.offlinePayment.form.paymentNote.label' => 'Nota de Pago (${_root.common.optional})',
			'pages.offlinePayment.form.paymentNote.hint' => 'Introduce algún texto...',
			'pages.offlinePayment.extra.payAmount' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Cantidad a Pagar: '), amount, ]), 
			'pages.offlinePayment.extra.accountHolderName' => 'Nombre del Titular de la Cuenta',
			'pages.offlinePayment.extra.accountNumber' => 'Número de Cuenta',
			'pages.offlinePayment.extra.swiftCode' => 'Código Swift',
			'pages.offlinePayment.extra.branch' => 'Sucursal',
			'pages.offlinePayment.extra.fileTypeHint' => ({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [ const TextSpan(text: 'Elige archivos con formato '), fileType('JPG, PNG,PDF'), const TextSpan(text: ' O '), fileType('DOC'), const TextSpan(text: ' solamente. Tamaño de archivo '), fileSize('2000 KB'), ]), 
			'pages.paymentStatus.success.actionButton' => 'Ver Factura',
			'pages.paymentStatus.success.title' => _root.common.thankYou,
			'pages.paymentStatus.success.description' => 'Revisaremos el pago y lo aprobaremos en un plazo de 24 horas.',
			'pages.paymentStatus.fail.actionButton' => 'Intentar de Nuevo',
			'pages.paymentStatus.fail.title' => '¡Ups! Pago Fallido',
			'pages.paymentStatus.fail.description' => 'Tu transacción ha fallado debido a algún error técnico.',
			'pages.propertyDetails.extra.landlord' => ({required InlineSpan landlordName}) => TextSpan(children: [ TextSpan(text: '${_root.common.landlord}: '), landlordName, ]), 
			'pages.propertyDetails.extra.ratingReviews' => ({required InlineSpan rating, required InlineSpanBuilder reviews}) => TextSpan(children: [ rating, const TextSpan(text: ' '), reviews(_root.common.reviews), ]), 
			'pages.propertyDetails.extra.features' => ({required InlineSpanBuilder fa}) => TextSpan(children: [ const TextSpan(text: 'Características '), fa('(Instalaciones y Comodidades)'), ]), 
			'pages.propertyDetails.extra.selectRentalPeriod' => 'Seleccionar Período de Alquiler',
			'pages.propertyDetails.extra.writeAReview' => '+ Escribir una reseña',
			'pages.search.appbarTitle' => 'Buscar',
			'pages.search.extra.hint' => 'Buscar parcelas, pisos, habitaciones...',
			'pages.search.extra.noRecentSearch' => 'No tienes búsquedas recientes.',
			'pages.subscriptionPlan.appbarTitle' => 'Elige tu Plan',
			'pages.subscriptionPlan.extra.subscriptionPaymentSuccess' => 'Pago de suscripción realizado con éxito.\nYa puedes acceder a las funciones suscritas.',
			'pages.landlordMaintenanceReport.totalMaintenanceCost' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Costo Total de Mantenimiento: '), amount, ]), 
			'pages.landlordMaintenanceReport.maintenancePending' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}',
			'pages.landlordMaintenanceReport.maintenanceProcessing' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}',
			'pages.landlordMaintenanceReport.maintenanceCompleted' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}',
			'pages.landlordMaintenanceReport.maintenanceRejected' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}',
			'enums.propertyStatus.allProperty' => 'Todas las Propiedades',
			'enums.propertyStatus.pending' => 'Pendiente',
			'enums.propertyStatus.active' => 'Activo',
			'enums.propertyStatus.inactive' => 'Inactivo',
			'enums.propertyStatus.rejected' => 'Rechazado',
			'enums.propertyType.rent' => 'Alquiler',
			'enums.propertyType.sale' => 'Venta',
			'enums.propertyCategory.apartment' => 'Apartamento',
			'enums.propertyCategory.house' => 'Casa',
			'enums.propertyCategory.commercial' => 'Comercial',
			'enums.propertyCategory.land' => 'Terreno',
			'enums.propertyCategory.room' => 'Habitación',
			'enums.propertyCategory.unitOrFlat' => 'Unidad / Piso',
			'enums.propertyCategory.bungalow' => 'Bungalow',
			'enums.propertyCategory.plot' => 'Parcela',
			'enums.applicationStatus.all' => 'Todos',
			'enums.applicationStatus.pending' => 'Pendiente',
			'enums.applicationStatus.processing' => 'Procesando',
			'enums.applicationStatus.approved' => 'Aprobado',
			'enums.applicationStatus.rejected' => 'Rechazado',
			'enums.myRentStatus.pending' => 'Pendiente',
			'enums.myRentStatus.processing' => 'Procesando',
			'enums.myRentStatus.active' => 'Activo',
			'enums.myRentStatus.expired' => 'Expirado',
			'enums.myRentStatus.cancelled' => 'Cancelado',
			'enums.maintenanceStatus.pending' => 'Pendiente',
			'enums.maintenanceStatus.processing' => 'Procesando',
			'enums.maintenanceStatus.rejected' => 'Rechazado',
			'enums.maintenanceStatus.completed' => 'Completado',
			'enums.tenantProfileType.privateIndividual' => 'Privado (Individual)',
			'enums.tenantProfileType.company' => 'Compañía',
			'enums.tenantType.newTenant' => 'Nuevo Inquilino',
			'enums.tenantType.activeTenant' => 'Inquilino Activo',
			'enums.tenantType.expiredTenant' => 'Inquilino Expirado',
			'enums.paymentStatus.all' => 'Todos',
			'enums.paymentStatus.pending' => 'Pendiente',
			'enums.paymentStatus.paid' => 'Pagado',
			'enums.paymentStatus.unpaid' => 'Impagado',
			'enums.paymentStatus.rejected' => 'Rechazado',
			'enums.paymentStatus.refund' => 'Reembolso',
			'enums.paymentOptions.onlinePayment' => 'Pago en Línea',
			'enums.paymentOptions.offlinePayment' => 'Pago Fuera de Línea',
			'enums.paymentType.securityDeposit' => 'Depósito de Seguridad',
			'enums.paymentType.rentPayment' => 'Pago de Alquiler',
			'enums.paymentType.subscription' => 'Suscripción',
			'enums.gender.male' => 'Masculino',
			'enums.gender.female' => 'Femenino',
			'enums.gender.other' => 'Otro',
			'enums.ecRelation.wife' => 'Esposa',
			'enums.ecRelation.parent' => 'Padre/Madre',
			'enums.ecRelation.friend' => 'Amigo',
			'enums.ecRelation.brother' => 'Hermano',
			'enums.ecRelation.sister' => 'Hermana',
			'enums.ecRelation.child' => 'Hijo/a',
			'enums.vehicleType.car' => 'Coche',
			'enums.vehicleType.motorcycles' => 'Motocicletas',
			'enums.vehicleType.lorry' => 'Camión',
			'enums.sortBy.lowToHigh' => 'De Menor a Mayor',
			'enums.sortBy.highToLow' => 'De Mayor a Menor',
			'enums.residentialType.flat' => 'Piso',
			'enums.residentialType.apartment' => 'Apartamento',
			'enums.residentialType.condominium' => 'Condominio',
			'enums.residentialType.serviceResidence' => 'Residencia de Servicios',
			'enums.residentialType.studio' => 'Estudio',
			'enums.residentialType.duplex' => 'Dúplex',
			'enums.residentialType.townhouseCondo' => 'Casa Adosada/Condominio',
			'enums.residentialType.condo' => 'Condominio / Residencia de Servicios / Ático',
			'enums.residentialType.house' => 'Casas',
			'enums.residentialType.shoplot' => 'Local Comercial',
			'enums.residentialType.sharing' => 'Compartiendo Casa / Piso',
			'enums.residentialType.others' => 'Otros',
			'enums.floorRange.high' => 'Alto',
			'enums.floorRange.medium' => 'Medio',
			'enums.floorRange.low' => 'Bajo',
			'enums.furnishings.fullyFurnished' => 'Totalmente Amueblado',
			'enums.furnishings.partiallyFurnished' => 'Parcialmente Amueblado',
			'enums.furnishings.notFurnished' => 'Sin Amueblar',
			'enums.commercialPropertyType.officeSpace' => 'Espacio de oficina',
			'enums.commercialPropertyType.retailSpace' => 'Espacio comercial',
			'enums.commercialPropertyType.shopLot' => 'Local comercial',
			'enums.commercialPropertyType.warehouseFactory' => 'Almacén / Fábrica',
			'enums.commercialPropertyType.hotelResort' => 'Hotel / Resort',
			'enums.commercialPropertyType.sofo' => 'Sofo',
			'enums.commercialPropertyType.soho' => 'Soho',
			'enums.commercialPropertyType.sovo' => 'Sovo',
			'enums.commercialPropertyType.others' => 'Otros',
			'enums.landPropertyType.residential' => 'Residencial',
			'enums.landPropertyType.industrial' => 'Industrial',
			'enums.landPropertyType.agricultural' => 'Agrícola',
			'enums.landPropertyType.commercial' => 'Comercial',
			'enums.landPropertyType.mixedDevelopment' => 'Desarrollo Mixto',
			'enums.landPropertyType.others' => 'Otros',
			'enums.minimumRentalPeriod.sixMonths' => '6 Meses',
			'enums.minimumRentalPeriod.oneYear' => '1 Año',
			'enums.minimumRentalPeriod.oneAndHalfYears' => '1.5 Años',
			'enums.minimumRentalPeriod.twoYears' => '2 Años',
			'enums.minimumRentalPeriod.twoAndHalfYears' => '2.5 Años',
			'enums.dropdownDateFilter.daily' => 'Diario',
			'enums.dropdownDateFilter.weekly' => 'Semanal',
			'enums.dropdownDateFilter.monthly' => 'Mensual',
			'enums.dropdownDateFilter.yearly' => 'Anual',
			'enums.dropdownDateFilter.custom' => 'Personalizado',
			'enums.bungalowType.modern' => 'Moderno',
			'enums.bungalowType.cottage' => 'Cabaña',
			'enums.bungalowType.luxury' => 'Lujo',
			'enums.bungalowType.ecoSmart' => 'Eco / Inteligente',
			'enums.bungalowType.beachSide' => 'Junto a la playa',
			'enums.bungalowType.others' => 'Otros',
			_ => null,
		};
	}
}
