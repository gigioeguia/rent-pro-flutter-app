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
class TranslationsRo with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsRo({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ro,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ro>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsRo _root = this; // ignore: unused_field

	@override 
	TranslationsRo $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsRo(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$ro common = _Translations$common$ro._(_root);
	@override late final _Translations$exceptions$ro exceptions = _Translations$exceptions$ro._(_root);
	@override late final _Translations$prompt$ro prompt = _Translations$prompt$ro._(_root);
	@override late final _Translations$form$ro form = _Translations$form$ro._(_root);
	@override late final _Translations$action$ro action = _Translations$action$ro._(_root);
	@override late final _Translations$pages$ro pages = _Translations$pages$ro._(_root);
	@override late final _Translations$enums$ro enums = _Translations$enums$ro._(_root);
}

// Path: common
class _Translations$common$ro implements Translations$common$en {
	_Translations$common$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get profile => 'Profil';
	@override String get language => 'Limbă';
	@override String get subscriptionPlan => 'Plan de Abonament';
	@override String get contactUs => 'Contactați-ne';
	@override String get termsAndConditions => 'Termeni și Condiții';
	@override String get aboutUs => 'Despre Noi';
	@override String get logout => 'Deconectare';
	@override String get editProfile => 'Editați Profilul';
	@override String get fullName => 'Numele Complet';
	@override String get email => 'E-mail';
	@override String get mobileNumber => 'Număr de Telefon Mobil';
	@override String get address => 'Adresă';
	@override String get postalCode => 'Cod Poștal';
	@override String get city => 'Oraș';
	@override String get country => 'Țară';
	@override String get state => 'Județ/Stat';
	@override String get password => 'Parolă';
	@override String get forgotPassword => 'Ați uitat parola';
	@override String get tenant => 'Chiriaș';
	@override String get landlord => 'Proprietar';
	@override String get cancelRenting => 'Anulați Închirierea';
	@override String get startDate => 'Data de Început';
	@override String get endDate => 'Data de Sfârșit';
	@override String get fromDate => 'De la Data';
	@override String get toDate => 'Până la Data';
	@override String get online => 'Online';
	@override String get bankList => 'Listă Bănci';
	@override String get withdrawMethod => 'Metodă de Retragere';
	@override String get uploadPaymentReceipt => 'Încărcați Chitanța de Plată';
	@override TextSpan offlinePaymentNote({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [
		const TextSpan(text: 'Notă: '),
		note('Plata necesită aprobare manuală de către administrator în decurs de'),
		const TextSpan(text: ' '),
		duraion('24~48 de ore.'),
	]);
	@override String get reviews => 'Recenzii';
	@override String get description => 'Descriere';
	@override String get about => 'Despre';
	@override String get propertyTypes => 'Tipuri de Proprietăți';
	@override String get features => 'Caracteristici';
	@override String get floorPlans => 'Planuri de Etaj';
	@override String get buildingDetails => 'Detalii Clădire';
	@override String get buildingName => 'Numele Clădirii';
	@override String get propertyAddress => 'Adresa Proprietății';
	@override String get completionYear => 'Anul Finalizării';
	@override String get lotNumber => 'Număr Lot';
	@override String get residentialType => 'Tip Rezidențial';
	@override String get furnishings => 'Mobilier';
	@override String get floorRange => 'Interval Etaj';
	@override String get bedrooms => 'Dormitoare';
	@override String get bathrooms => 'Băi';
	@override String get propertySize => 'Dimensiunea Proprietății';
	@override String get rentalPeriod => 'Perioada de Închiriere';
	@override String get securityDeposit => 'Garanție';
	@override String get utilityBill => 'Factură Utilități';
	@override String get facilities => 'Facilități';
	@override String get amenities => 'Dotări';
	@override String get expiringReason => 'Motivul Expirării';
	@override String get tenantDetails => 'Detalii Chiriaș';
	@override String get typeOfTenant => 'Tip de Chiriaș';
	@override String get tenantName => 'Numele Chiriașului';
	@override String get nidPassport => 'CI/Pașaport';
	@override String get nidPassportId => '${_root.common.nidPassport} ID';
	@override String get tenantId => 'ID Chiriaș';
	@override String get dateOfBirth => 'Data Nașterii';
	@override String get gender => 'Gen';
	@override String get nominee => 'Candidat';
	@override String get name => 'Nume';
	@override String get optional => 'Opțional';
	@override String get nomineeName => '${_root.common.nominee} ${_root.common.name}';
	@override String get nomineeEmail => '${_root.common.nominee} ${_root.common.email}';
	@override late final _Translations$common$nomineeMobile$ro nomineeMobile = _Translations$common$nomineeMobile$ro._(_root);
	@override String get emergencyContact => 'Contact de Urgență';
	@override String get relation => 'Relație';
	@override String get relationWith => '${_root.common.relation} Cu';
	@override String get relationWithYou => '${_root.common.relationWith} Dvs.';
	@override String get company => 'Companie';
	@override String get companyName => '${_root.common.company} ${_root.common.name}';
	@override String get companySSMNo => '${_root.common.company} Nr. SSM';
	@override String get workplace => 'Loc de Muncă';
	@override String get officePhoneNo => 'Număr de Telefon Birou';
	@override String get officeMobileNo => 'Birou ${_root.common.mobileNumber}';
	@override String get vehicle => 'Vehicul';
	@override late final _Translations$common$vehiclesInfo$ro vehiclesInfo = _Translations$common$vehiclesInfo$ro._(_root);
	@override String get vehiclesType => '${_root.common.vehicle} Tip';
	@override late final _Translations$common$vehicleRegistrationNo$ro vehicleRegistrationNo = _Translations$common$vehicleRegistrationNo$ro._(_root);
	@override String get vehicleBrand => '${_root.common.vehicle} Marcă';
	@override String get rentProperty => 'Închiriați Proprietatea';
	@override String get propertyDetails => 'Detalii Proprietate';
	@override String get propertyId => 'ID Proprietate';
	@override String get propertyType => 'Tip Proprietate';
	@override String get propertyName => 'Numele Proprietății';
	@override String get paymentDetails => 'Detalii Plată';
	@override String get monthlyRent => 'Chirie Lunară';
	@override String get thisMonthPayment => 'Plata din Această Lună';
	@override String get totalPaidRent => 'Chirie Totală Plătită';
	@override String get dueRent => 'Chirie Restantă';
	@override String get rentStartDate => 'Închiriere ${_root.common.startDate}';
	@override String get rentEndDate => 'Închiriere ${_root.common.endDate}';
	@override String get status => 'Stare';
	@override String get rentAgreementPdf => 'Contract de Închiriere PDF';
	@override String get noFile => 'Niciun Fișier';
	@override String get tenantImageOp => 'Imagine Chiriaș ${_root.common.optional}';
	@override String get addNewVechicle => 'Adăugați Vehicule Noi';
	@override String get uploadNidPassport => 'Încărcați CI/Pașaport';
	@override String get nidPassportUploadNote => 'Se vor accepta doar imagini. Limită de fișier de până la 2,5 MB.';
	@override String get search => 'Căutare';
	@override String get sortBy => 'Sortare După';
	@override String get subscription => 'Abonament';
	@override String get downloading => 'Se descarcă...';
	@override String get downloadSuccess => 'Fișier descărcat cu succes!';
	@override String get addPropertyBannerTitle => 'Doriți Să Vă Închiriați Proprietatea?';
	@override String get application => 'Cerere';
	@override String get tenantHasPaidDeposit => 'Chiriașul a plătit garanția.';
	@override String get askProcessingRentApplication => 'Sunteți sigur că procesați această cerere de închiriere a proprietății?';
	@override String get dateAndTime => 'Data și Ora';
	@override String get applicationDetails => 'Detalii Cerere';
	@override String get depositStatus => 'Stare Garanție';
	@override String get uploadRentAgreement => 'Încărcați Contractul de Închiriere';
	@override String get uploadFilePDF => 'Încărcați Fișier (PDF)';
	@override String get askSelectRentAgreement => 'Vă rugăm să selectați un fișier document de acord.';
	@override String get landlordRentAgreementPDF => 'Contract de Închiriere Proprietar PDF';
	@override String get tenantRentAgreementPDF => 'Contract de Închiriere Chiriaș PDF';
	@override TextSpan landlordApplicationApproveNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Notă: '),
		note('Aprobați cererea numai după ce chiriașul efectuează plata garanției.'),
	]);
	@override String get reasonOfRejection => 'Motivul Respingurii';
	@override String get youveRejectedThisApplication => 'Ați respins această cerere';
	@override String get landlordDetails => 'Detalii Proprietar';
	@override String get landlordName => 'Numele Proprietarului';
	@override String get downloadRentAgreement => 'Descărcați Contractul de Închiriere';
	@override TextSpan acceptTermsConditions({required InlineSpanBuilder toc}) => TextSpan(children: [
		const TextSpan(text: 'Acceptați '),
		toc('Termenii și Condițiile'),
	]);
	@override TextSpan tenantAgreementSignNote1({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Notă: '),
		note('Vă rugăm să descărcați și să citiți acordul. Vă rugăm să trimiteți acordul semnat proprietarului prin WhatsApp sau e-mail.'),
	]);
	@override TextSpan tenantAgreementSignNote2({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Notă: '),
		note('Proprietarul aprobă cererea, atunci când chiriașul plătește garanția, utilitățile și plata chiriei în avans pentru o lună.'),
	]);
	@override TextSpan completeRentAgreementPdf({required InlineSpanBuilder complete}) => TextSpan(children: [
		const TextSpan(text: 'Contract de Închiriere (PDF) '),
		complete('Acord Complet'),
	]);
	@override TextSpan tenantApplicationDepositNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Notă : '),
		note('Proprietarul aprobă cererea, atunci când chiriașul plătește garanția, utilitățile și plata chiriei în avans pentru o lună.'),
	]);
	@override String get whatsapp => 'Whatsapp';
	@override String get applicationList => 'Listă Cereri';
	@override String get viewDetails => 'Vizualizați Detaliile';
	@override String get searchHint => '${_root.common.search}...';
	@override String get home => 'Acasă';
	@override String get dashboard => 'Tablou de Bord';
	@override String get tenants => 'Chiriași';
	@override String get maintenance => 'Mentenanță';
	@override String get maintenanceList => 'Listă Mentenanță';
	@override String get maintenanceReport => 'Raport Mentenanță';
	@override String get labor => 'Muncitor';
	@override String get applications => 'Cereri';
	@override String get rentInvitation => 'Invitație de Închiriere';
	@override String get payment => 'Plată';
	@override String get rentPayment => 'Plată Chirie';
	@override String get depositUtilityPayment => 'Plată Garanție și Utilități';
	@override String get refundRequest => 'Cerere de Rambursare';
	@override String get withdrawRequest => 'Cerere de Retragere';
	@override String get myProperty => 'Proprietatea Mea';
	@override String get myRent => 'Închirierea Mea';
	@override String get wishlist => 'Listă de Dorințe';
	@override String get properties => 'Proprietăți';
	@override String get allProperties => 'Toate Proprietățile';
	@override String get totalPropery => 'Total Proprietăți';
	@override String get occupied => 'Ocupat';
	@override String get vacant => 'Liber';
	@override String get accounting => 'Contabilitate';
	@override String get totalIncome => 'Venit Total';
	@override String get totalExpense => 'Cheltuială Totală';
	@override String get currentBalance => 'Sold Curent';
	@override String get totalWithdrawal => 'Total (Retrageri)';
	@override String get totalProperties => 'Total Proprietăți';
	@override String get totalTenant => 'Total Chiriași';
	@override String get totalRentPaid => 'Total Chirie Plătită';
	@override String get totalRentDue => 'Total Chirie Restantă';
	@override String get totalApplication => 'Total Cereri';
	@override String get pendingApplication => 'Cereri în Așteptare';
	@override String get processingApplication => 'Cereri în Procesare';
	@override String get approveApplication => 'Cereri Aprobate';
	@override String get rejectApplication => 'Cereri Respinse';
	@override String get maintenanceCost => 'Cost Mentenanță';
	@override String get transactionSummary => 'Rezumat Tranzacție';
	@override String get maintenanceRequest => 'Cerere de Mentenanță';
	@override String get notifications => 'Notificări';
	@override String get myProperties => 'Proprietățile Mele';
	@override String get recommendationProperties => 'Proprietăți Recomandate';
	@override String get laborList => 'Listă Muncitori';
	@override String get addLabor => 'Adăugați Muncitor';
	@override String get laborDetails => 'Detalii Muncitor';
	@override String get laborSalary => 'Salariu Muncitor';
	@override String get editLabor => 'Editați Muncitor';
	@override String get addNewLabor => 'Adăugați Muncitor Nou';
	@override String get enterAmount => 'Introduceți Suma';
	@override String get maintenanceDetails => 'Detalii Mentenanță';
	@override String get laborName => 'Nume Muncitor';
	@override String get comment => 'Comentariu';
	@override String get image => 'Imagine';
	@override String get complete => 'Finalizare';
	@override String get details => 'Detalii';
	@override String get title => 'Titlu';
	@override String get date => 'Data';
	@override String get reason => 'Motiv';
	@override String get edit => 'Editați';
	@override String get property => 'Proprietate';
	@override String get completeYourProfile => 'Completați Profilul Dvs.';
	@override String get profileImage => 'Imagine de Profil';
	@override String get imagePickHint => 'Doar imagine JPEG & PNG cu dimensiunea max. de 120x120 pixeli.';
	@override String get invoiceId => 'ID Factură';
	@override String get depositAmount => 'Valoare Garanție';
	@override String get landlordPhone => 'Telefon Proprietar';
	@override String get rentalAdvance => 'Chirie (Avans)';
	@override String get totalAmount => 'Suma Totală';
	@override String get rentAmount => 'Valoarea Chiriei';
	@override String get adminCharge => 'Taxă Administrativă';
	@override String get editAccount => 'Editați Contul';
	@override String get addNewAccount => 'Adăugați Cont Nou';
	@override String get transactionId => 'ID Tranzacție';
	@override String get transactionType => 'Tip Tranzacție';
	@override String get requestDate => 'Data Cererii';
	@override String get amount => 'Sumă';
	@override String get fee => 'Taxă';
	@override String get paymentStatus => 'Stare Plată';
	@override String get generatedTime => 'Ora Generării';
	@override TextSpan systemGeneratedReportHint({required InlineSpan appName}) => TextSpan(children: [
		const TextSpan(text: 'Acesta este un raport generat de sistem al '),
		appName,
	]);
	@override String get withdrawHistory => 'Istoric Retrageri';
	@override String get history => 'Istoric';
	@override String get withdrawAmount => 'Sumă Retrasă';
	@override String get availableBalance => 'Sold Disponibil';
	@override String get withdrawCharge => 'Taxă de Retragere';
	@override String get paymentMethod => 'Metodă de Plată';
	@override String get requestSendSuccess => 'Cerere trimisă cu succes!';
	@override String get paymentReceiptSubmitSuccess => 'Chitanța de plată a fost trimisă cu succes.';
	@override String get refundReason => 'Motivul Rambursării';
	@override String get note => 'Notă';
	@override String get refundReceiveSuccess => 'Rambursare primită cu succes.';
	@override String get downloadPaymentReceipt => 'Descărcați Chitanța de Plată';
	@override String get invoice => 'Factură';
	@override String get selectPropertyToSeeInvoice => 'Selectați proprietatea pentru a vedea numărul facturii...';
	@override String get bankAccName => 'Numele Contului Bancar';
	@override String get bankName => 'Numele Băncii';
	@override String get bankAccNum => 'Numărul Contului Bancar';
	@override String get thankYou => 'Vă Mulțumim!';
	@override String get basicInfo => 'Informații de Bază';
	@override String get descriptionPricing => 'Descriere și Prețuri';
	@override String get contact => 'Contact';
	@override String get photos => 'Fotografii';
	@override String get successfullySubmitted => 'Trimis cu succes!';
	@override String get editProperty => 'Editați Proprietatea';
	@override String get addNewProperty => 'Adăugați Proprietate Nouă';
	@override String get propertyManageRequestSuccess => 'Anunțul dvs. a fost trimis pentru revizuire.';
	@override String get postAnotherProperty => 'Postați O Altă Proprietate';
	@override String get browseYourProperty => 'Vizualizați Proprietatea Dvs.';
	@override TextSpan stepIndicator({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [
		const TextSpan(text: 'Pasul '),
		step,
		const TextSpan(text: ' din '),
		totalSteps,
	]);
	@override String get whatWouldYouLikeToPost => 'Ce Ați Dori Să Postați?';
	@override String get category => 'Categorie';
	@override String get invalidCategory => 'Categorie Invalidă';
	@override String get unitNumber => 'Număr Unitate';
	@override String get sqft => 'mp';
	@override String get propertySizeMustBeGreaterThan0 => 'Dimensiunea proprietății trebuie să fie mai mare decât zero';
	@override String get whatAreTheFacility => 'Care sunt facilitățile?';
	@override String get whatAreTheAmenity => 'Care sunt dotările?';
	@override String get parkingLot => 'Loc de Parcare';
	@override String get houseType => 'Tip de casă';
	@override String get value => 'Valoare';
	@override String get unitLotSize => 'Dimensiunea Unității / Lotului';
	@override String get landSize => 'Dimensiunea Terenului';
	@override String get acres => 'acri';
	@override String get roomSize => 'Dimensiunea camerei';
	@override String get askTenantPreference => 'Care este preferința dvs. de chiriaș?';
	@override String get couple => 'Cuplu';
	@override String describeTheProperty({required String propertyType}) => 'Descrieți ${propertyType}';
	@override String get adTitle => 'Titlul Anunțului';
	@override String get minimumRentalPeriod => 'Perioada Minimă de Închiriere';
	@override String get whatsappNumber => '${_root.common.whatsapp} Număr';
	@override String get hideOrDisplayEmail => 'Ascundeți sau afișați adresa de e-mail';
	@override String thankYouForPostingProperty({required String appName}) => 'Vă mulțumim că ați postat pe ${appName}!';
	@override String get propertyList => 'Listă Proprietăți';
	@override String get newInviteRent => 'Invitație Nouă de Închiriere';
	@override String get rentAgreement => 'Contract de Închiriere';
	@override String get rentDetails => 'Detalii Închiriere';
	@override TextSpan landlordRentInvitationPendingNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Notă: '),
		note('Vă rugăm să așteptați ca chiriașul să accepte invitația.'),
	]);
	@override String get rent => 'Chirie';
	@override String get editTenant => 'Editați Chiriașul';
	@override String get addNewTenant => 'Adăugați Chiriaș Nou';
	@override String get shareInstallLink => 'Distribuiți linkul de instalare';
	@override String get tenantList => 'Listă Chiriași';
	@override String get editMaintenanceRequest => 'Editați Cererea de Mentenanță';
	@override String get addNewMaintenance => 'Adăugați Mentenanță Nouă';
	@override String get landlordId => 'ID Proprietar';
	@override TextSpan tenantAgrementUnderReviewNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Notă '),
		note('Acordul dvs. este în curs de revizuire. Vă rugăm să așteptați până când proprietarul vă aprobă închirierea.'),
	]);
	@override String get editReview => 'Editați Recenzia';
	@override String get writeAReview => 'Scrieți o recenzie';
	@override String get selectRating => 'Selectați Evaluarea';
	@override String get enterYourOpinion => 'Introduceți Opinia Dvs.';
	@override String get askToEnterReviewMsg => 'Vă rugăm să introduceți un mesaj de recenzie';
	@override String get pressBackAgainToExit => 'Apăsați din nou înapoi pentru a ieși.';
	@override String get selectPaymentMethod => 'Selectați Metoda de Plată';
	@override String get filter => 'Filtru';
	@override String get perMonth => '/1 Lună';
	@override String searchHintWithAppName({required String appName}) => 'Căutați orice în ${appName}...';
	@override String get propertyInfo => 'Informații Proprietate';
	@override String get units => 'Unități';
	@override String get depositPeriod => 'Perioada de Garanție';
	@override String get facilitiesList => 'Listă Facilități';
	@override String get facility => 'Facilitate';
	@override String get amenity => 'Dotare';
	@override String get amenitiesList => 'Listă Dotări';
	@override String get addNewFacility => 'Adăugați Facilitate Nouă';
	@override String get editFacility => 'Editați Facilitatea';
	@override String get facilityName => 'Numele Facilității';
	@override String get amenityName => 'Numele Dotării';
	@override String get addNewAmenity => 'Adăugați Dotare Nouă';
	@override String get editAmenity => 'Editați Dotarea';
	@override String get family => 'Familie';
	@override String get lateFee => 'Taxă de Întârziere';
	@override String get lateFeeAfterDays => '${_root.common.lateFee} După (Zile)';
	@override String propertyPricing({required String propertyType}) => 'Prețuri ${propertyType}';
	@override String get thankYouSoMuchYouHaveJustPublishedYourProperty => 'Vă mulțumim mult, tocmai ați publicat proprietatea dvs.';
	@override String get titleAndDescription => 'Titlu și Descriere';
	@override String get rentPricing => 'Prețuri Chirie';
	@override String get step => 'Pas';
	@override String get of => 'DIN';
	@override String get pricing => 'Prețuri';
	@override String get sameRentForAllUnit => 'Aceeași chirie pentru toată unitatea';
	@override String get unit => 'unitate';
	@override String get pleaseSelectAnUnitFirst => 'Vă rugăm să selectați o unitate mai întâi.';
	@override String get saleAmount => 'Suma Vânzării';
	@override String get selectCategory => 'Selectați o Categorie';
	@override String get pleaseSelectACategory => 'Vă rugăm să selectați o categorie';
	@override String get pleaseEnterAdTitle => 'Vă rugăm să introduceți titlul anunțului';
	@override String get addCoverPhoto => 'Adăugați Fotografie de Copertă';
	@override String get findAProperty => 'Găsiți o proprietate';
	@override String get categories => 'Categorii';
	@override String get recmmendedProperties => 'Proprietăți Recomandate';
	@override String get recentSearch => 'Căutări Recente';
	@override String get pleaseEnterYourAccountNumber => 'Vă rugăm să introduceți numărul contului dvs.';
	@override String get pleaseSelectALanguageToContinue => 'Vă rugăm să selectați o limbă pentru a continua.';
	@override String get subscribe => 'Abonați-vă';
	@override String get noFacilitiesFound => 'Nu s-au găsit facilități!';
	@override String get invalidLaborDetailsPleaseTryAgain => 'Detalii muncitor invalide, vă rugăm să încercați din nou';
	@override String get maintenanceWork => 'Lucrare de mentenanță';
	@override String get selectLabor => 'Selectați Muncitorul';
	@override String get enterMaintenanceCost => 'Introduceți costul de mentenanță';
	@override String get pleaseEnterMaintenanceCost => 'Vă rugăm să introduceți costul de mentenanță';
	@override String get writeComment => 'Scrieți un comentariu';
	@override String get maintenancePending => 'Mentenanță în Așteptare';
	@override String get yourEarnings => 'Câștigurile Dvs.';
	@override String get totalPaid => 'Total Plătit';
	@override String get linkANewBankAccount => 'Asociați un cont bancar nou';
	@override String get payoutRequest => 'Cerere de Plată';
}

// Path: exceptions
class _Translations$exceptions$ro implements Translations$exceptions$en {
	_Translations$exceptions$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get somethingWentWrong => 'Ceva nu a mers bine, vă rugăm să încercați din nou';
	@override String get noNidPassport => 'Nu a fost furnizată nicio imagine CI/Pașaport.';
	@override String get noRentPropertyFound => 'Nu a fost găsită nicio proprietate de închiriat pentru acest chiriaș.';
	@override String get noPropertyFoundWithKeyWord => 'Nicio proprietate găsită!\nVă rugăm să încercați cu alte cuvinte cheie';
	@override String get noSubscriptionFoundRefreshPage => 'Nu a fost găsit niciun plan de abonament!\nVă rugăm să reîmprospătați pagina și să încercați din nou.';
	@override String invalidApiDataRefreshPage({required String dataType}) => 'Informații ${dataType} invalide! Vă rugăm să reîmprospătați pagina și să încercați din nou.';
	@override String get invalidDownloadUrl => 'URL de descărcare invalid!';
	@override String failedToSaveFile({required String error}) => 'Salvarea fișierului a eșuat! ${error}';
	@override String errorOpeningFile({required String error}) => 'Eroare la deschiderea fișierului! ${error}';
	@override String get noVehicleInfoProvided => 'Nu au fost furnizate informații despre vehicul.';
	@override String get yourApplicationRejected => 'Cererea Dvs. a fost respinsă';
	@override late final _Translations$exceptions$noApplicationFoundHint$ro noApplicationFoundHint = _Translations$exceptions$noApplicationFoundHint$ro._(_root);
	@override late final _Translations$exceptions$noPropertyFoundHint$ro noPropertyFoundHint = _Translations$exceptions$noPropertyFoundHint$ro._(_root);
	@override String get noImageProvided => 'Nicio Imagine Furnizată';
	@override late final _Translations$exceptions$noStatusMaintenantFound$ro noStatusMaintenantFound = _Translations$exceptions$noStatusMaintenantFound$ro._(_root);
	@override String get noDepositFound => 'Nicio garanție găsită!\nVă rugăm să puteți vedea garanțiile când sunt disponibile';
	@override String get noRentPaymentFound => 'Nicio plată de chirie găsită!\nVă rugăm să puteți vedea plățile de chirie când sunt disponibile';
	@override String get transactionSummaryApiException => 'Obținerea rezumatului tranzacției a eșuat.';
	@override String get noWithdrawRequestFound => 'Nicio cerere găsită!\nVă rugăm să încercați să creați o cerere de retragere pentru a o vedea aici.';
	@override String get withdrawRequestNotApproved => 'Această cerere de retragere nu a fost aprobată!.';
	@override String get nonZeroError => 'Vă rugăm să introduceți o sumă validă mai mare decât zero.';
	@override String minAmountError({required String minValue}) => 'Suma trebuie să fie de cel puțin ${minValue}.';
	@override String maxAmountError({required String maxValue}) => 'Suma nu trebuie să depășească ${maxValue}.';
	@override String get selectPaymentMethodHint => 'Vă rugăm să selectați mai întâi o metodă de plată.';
	@override late final _Translations$exceptions$noStatusRefundReqFound$ro noStatusRefundReqFound = _Translations$exceptions$noStatusRefundReqFound$ro._(_root);
	@override late final _Translations$exceptions$refundRequestHint$ro refundRequestHint = _Translations$exceptions$refundRequestHint$ro._(_root);
	@override String oneToTenRequiredField({required String value}) => 'Vă rugăm să selectați numărul de ${value}';
	@override String get invalidDateRange => 'Interval de date invalid.';
	@override String valueMustBeGreaterThanZero({required String value}) => '${value} trebuie să fie mai mare decât zero.';
	@override late final _Translations$exceptions$editProperty$ro editProperty = _Translations$exceptions$editProperty$ro._(_root);
	@override late final _Translations$exceptions$rentInvitation$ro rentInvitation = _Translations$exceptions$rentInvitation$ro._(_root);
	@override String get notenantFoundList => 'Niciun chiriaș!\nVă rugăm să încercați să adăugați un chiriaș pentru a-l vedea aici.';
	@override String get noFeaturesProvided => 'Nu au fost furnizate caracteristici.';
	@override String get noNotificationFound => 'Nicio notificare disponibilă.\nPuteți vedea notificarea Dvs. aici când este disponibilă.';
	@override String get noFacilitiesFound => 'Nu au fost găsite facilități.';
	@override String get noAmenitiesFound => 'Nu au fost găsite dotări!';
	@override String get noLaborFound => 'Nu a fost găsit niciun muncitor\nVă rugăm să încercați din nou mai târziu.';
	@override String get areYouSureYouWantToRemoveThisUnit => 'Sunteți sigur că doriți să eliminați această unitate?';
}

// Path: prompt
class _Translations$prompt$ro implements Translations$prompt$en {
	_Translations$prompt$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$logout$ro logout = _Translations$prompt$logout$ro._(_root);
	@override late final _Translations$prompt$application$ro application = _Translations$prompt$application$ro._(_root);
	@override late final _Translations$prompt$labor$ro labor = _Translations$prompt$labor$ro._(_root);
	@override late final _Translations$prompt$maintenanceRequest$ro maintenanceRequest = _Translations$prompt$maintenanceRequest$ro._(_root);
	@override late final _Translations$prompt$withdrawMethod$ro withdrawMethod = _Translations$prompt$withdrawMethod$ro._(_root);
	@override late final _Translations$prompt$unsavedChanges$ro unsavedChanges = _Translations$prompt$unsavedChanges$ro._(_root);
	@override late final _Translations$prompt$property$ro property = _Translations$prompt$property$ro._(_root);
	@override late final _Translations$prompt$rentInvitation$ro rentInvitation = _Translations$prompt$rentInvitation$ro._(_root);
	@override late final _Translations$prompt$sessionExpired$ro sessionExpired = _Translations$prompt$sessionExpired$ro._(_root);
	@override late final _Translations$prompt$noInternet$ro noInternet = _Translations$prompt$noInternet$ro._(_root);
	@override late final _Translations$prompt$permissionHandler$ro permissionHandler = _Translations$prompt$permissionHandler$ro._(_root);
	@override late final _Translations$prompt$imagePicker$ro imagePicker = _Translations$prompt$imagePicker$ro._(_root);
	@override late final _Translations$prompt$verificationDialog$ro verificationDialog = _Translations$prompt$verificationDialog$ro._(_root);
	@override late final _Translations$prompt$notification$ro notification = _Translations$prompt$notification$ro._(_root);
	@override late final _Translations$prompt$genericDeletePrompt$ro genericDeletePrompt = _Translations$prompt$genericDeletePrompt$ro._(_root);
	@override late final _Translations$prompt$subscriptionModal$ro subscriptionModal = _Translations$prompt$subscriptionModal$ro._(_root);
}

// Path: form
class _Translations$form$ro implements Translations$form$en {
	_Translations$form$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$fullName$ro fullName = _Translations$form$fullName$ro._(_root);
	@override late final _Translations$form$email$ro email = _Translations$form$email$ro._(_root);
	@override late final _Translations$form$password$ro password = _Translations$form$password$ro._(_root);
	@override late final _Translations$form$confirmPassword$ro confirmPassword = _Translations$form$confirmPassword$ro._(_root);
	@override late final _Translations$form$mobileNumber$ro mobileNumber = _Translations$form$mobileNumber$ro._(_root);
	@override late final _Translations$form$address1$ro address1 = _Translations$form$address1$ro._(_root);
	@override late final _Translations$form$address2$ro address2 = _Translations$form$address2$ro._(_root);
	@override late final _Translations$form$postalCode$ro postalCode = _Translations$form$postalCode$ro._(_root);
	@override late final _Translations$form$city$ro city = _Translations$form$city$ro._(_root);
	@override late final _Translations$form$state$ro state = _Translations$form$state$ro._(_root);
	@override late final _Translations$form$country$ro country = _Translations$form$country$ro._(_root);
	@override late final _Translations$form$otp$ro otp = _Translations$form$otp$ro._(_root);
	@override late final _Translations$form$title$ro title = _Translations$form$title$ro._(_root);
	@override late final _Translations$form$date$ro date = _Translations$form$date$ro._(_root);
	@override late final _Translations$form$reason$ro reason = _Translations$form$reason$ro._(_root);
	@override late final _Translations$form$withdrawMethod$ro withdrawMethod = _Translations$form$withdrawMethod$ro._(_root);
	@override late final _Translations$form$fileField$ro fileField = _Translations$form$fileField$ro._(_root);
	@override late final _Translations$form$note$ro note = _Translations$form$note$ro._(_root);
	@override late final _Translations$form$gender$ro gender = _Translations$form$gender$ro._(_root);
	@override late final _Translations$form$anyField$ro anyField = _Translations$form$anyField$ro._(_root);
	@override late final _Translations$form$anyDropdown$ro anyDropdown = _Translations$form$anyDropdown$ro._(_root);
}

// Path: action
class _Translations$action$ro implements Translations$action$en {
	_Translations$action$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get next => 'Următorul';
	@override String get getStarted => 'Începeți';
	@override String get skip => 'Omiteți';
	@override String get select => 'Selectați';
	@override String get save => 'Salvați';
	@override String get signIn => 'Conectați-vă';
	@override String get signUp => 'Înregistrați-vă';
	@override String get kContinue => 'Continuați';
	@override String get clearAll => 'Ștergeți Tot';
	@override String get cancelRenting => _root.common.cancelRenting;
	@override String get send => 'Trimiteți';
	@override String get pay => 'Plătiți';
	@override String get remove => 'Eliminați';
	@override String get goBack => 'Înapoi';
	@override String get buyNow => 'Cumpărați Acum';
	@override String get no => 'Nu';
	@override String get open => 'Deschideți';
	@override String get addProperty => 'Adăugați Proprietate';
	@override String get process => 'Procesați';
	@override String get approve => 'Aprobați';
	@override String get reject => 'Respingeți';
	@override String get viewRent => 'Vizualizați Închirierea';
	@override String get openNavigationMenu => 'Deschideți meniul de navigare';
	@override String get seeAll => 'Vedeți Tot';
	@override String get update => 'Actualizați';
	@override String get printTransaction => 'Imprimați Tranzacția';
	@override String get payoutRequest => 'Cerere de Plată';
	@override String get addNew => '+ Adăugați Nou';
	@override String get sendRequest => 'Trimiteți Cererea';
	@override String get print => 'Imprimați';
	@override String get requestForRefund => 'Cerere de Rambursare';
	@override String get previous => 'Anteriorul';
	@override String get delete => 'Ștergeți';
	@override String get applyProperty => 'Aplicați pentru Proprietate';
	@override String get viewApplication => 'Vizualizați Cererea';
	@override String get inviteTenant => 'Invitați Chiriaș';
	@override String get inviteRent => 'Invitați la Închiriere';
	@override String get cancel => 'Anulați';
	@override String get accept => 'Acceptați';
	@override String get submit => 'Trimiteți';
	@override String get yes => 'Da';
	@override String get okay => 'OK';
	@override String get confirm => 'Confirmați';
	@override String get apply => 'Aplicați';
	@override String get reset => 'Resetați';
	@override String get retry => 'Încercați Din Nou';
	@override String get viewAll => 'Vizualizați Tot';
	@override String get addMore => 'Adăugați Mai Mult';
	@override String get done => 'Gata';
}

// Path: pages
class _Translations$pages$ro implements Translations$pages$en {
	_Translations$pages$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$language$ro language = _Translations$pages$language$ro._(_root);
	@override late final _Translations$pages$onboard$ro onboard = _Translations$pages$onboard$ro._(_root);
	@override late final _Translations$pages$signIn$ro signIn = _Translations$pages$signIn$ro._(_root);
	@override late final _Translations$pages$forgotPassword$ro forgotPassword = _Translations$pages$forgotPassword$ro._(_root);
	@override late final _Translations$pages$otpVerification$ro otpVerification = _Translations$pages$otpVerification$ro._(_root);
	@override late final _Translations$pages$resetPassword$ro resetPassword = _Translations$pages$resetPassword$ro._(_root);
	@override late final _Translations$pages$signUp$ro signUp = _Translations$pages$signUp$ro._(_root);
	@override late final _Translations$pages$welcome$ro welcome = _Translations$pages$welcome$ro._(_root);
	@override late final _Translations$pages$aboutUs$ro aboutUs = _Translations$pages$aboutUs$ro._(_root);
	@override late final _Translations$pages$termsAndConditions$ro termsAndConditions = _Translations$pages$termsAndConditions$ro._(_root);
	@override late final _Translations$pages$notificationList$ro notificationList = _Translations$pages$notificationList$ro._(_root);
	@override late final _Translations$pages$contactUs$ro contactUs = _Translations$pages$contactUs$ro._(_root);
	@override late final _Translations$pages$cancelRenting$ro cancelRenting = _Translations$pages$cancelRenting$ro._(_root);
	@override late final _Translations$pages$invoiceDetails$ro invoiceDetails = _Translations$pages$invoiceDetails$ro._(_root);
	@override late final _Translations$pages$offlinePayment$ro offlinePayment = _Translations$pages$offlinePayment$ro._(_root);
	@override late final _Translations$pages$paymentStatus$ro paymentStatus = _Translations$pages$paymentStatus$ro._(_root);
	@override late final _Translations$pages$propertyDetails$ro propertyDetails = _Translations$pages$propertyDetails$ro._(_root);
	@override late final _Translations$pages$search$ro search = _Translations$pages$search$ro._(_root);
	@override late final _Translations$pages$subscriptionPlan$ro subscriptionPlan = _Translations$pages$subscriptionPlan$ro._(_root);
	@override late final _Translations$pages$landlordMaintenanceReport$ro landlordMaintenanceReport = _Translations$pages$landlordMaintenanceReport$ro._(_root);
}

// Path: enums
class _Translations$enums$ro implements Translations$enums$en {
	_Translations$enums$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _Translations$enums$propertyStatus$ro propertyStatus = _Translations$enums$propertyStatus$ro._(_root);
	@override late final _Translations$enums$propertyType$ro propertyType = _Translations$enums$propertyType$ro._(_root);
	@override late final _Translations$enums$propertyCategory$ro propertyCategory = _Translations$enums$propertyCategory$ro._(_root);
	@override late final _Translations$enums$applicationStatus$ro applicationStatus = _Translations$enums$applicationStatus$ro._(_root);
	@override late final _Translations$enums$myRentStatus$ro myRentStatus = _Translations$enums$myRentStatus$ro._(_root);
	@override late final _Translations$enums$maintenanceStatus$ro maintenanceStatus = _Translations$enums$maintenanceStatus$ro._(_root);
	@override late final _Translations$enums$tenantProfileType$ro tenantProfileType = _Translations$enums$tenantProfileType$ro._(_root);
	@override late final _Translations$enums$tenantType$ro tenantType = _Translations$enums$tenantType$ro._(_root);
	@override late final _Translations$enums$paymentStatus$ro paymentStatus = _Translations$enums$paymentStatus$ro._(_root);
	@override late final _Translations$enums$paymentOptions$ro paymentOptions = _Translations$enums$paymentOptions$ro._(_root);
	@override late final _Translations$enums$paymentType$ro paymentType = _Translations$enums$paymentType$ro._(_root);
	@override late final _Translations$enums$gender$ro gender = _Translations$enums$gender$ro._(_root);
	@override late final _Translations$enums$ecRelation$ro ecRelation = _Translations$enums$ecRelation$ro._(_root);
	@override late final _Translations$enums$vehicleType$ro vehicleType = _Translations$enums$vehicleType$ro._(_root);
	@override late final _Translations$enums$sortBy$ro sortBy = _Translations$enums$sortBy$ro._(_root);
	@override late final _Translations$enums$residentialType$ro residentialType = _Translations$enums$residentialType$ro._(_root);
	@override late final _Translations$enums$floorRange$ro floorRange = _Translations$enums$floorRange$ro._(_root);
	@override late final _Translations$enums$furnishings$ro furnishings = _Translations$enums$furnishings$ro._(_root);
	@override late final _Translations$enums$commercialPropertyType$ro commercialPropertyType = _Translations$enums$commercialPropertyType$ro._(_root);
	@override late final _Translations$enums$landPropertyType$ro landPropertyType = _Translations$enums$landPropertyType$ro._(_root);
	@override late final _Translations$enums$minimumRentalPeriod$ro minimumRentalPeriod = _Translations$enums$minimumRentalPeriod$ro._(_root);
	@override late final _Translations$enums$dropdownDateFilter$ro dropdownDateFilter = _Translations$enums$dropdownDateFilter$ro._(_root);
	@override late final _Translations$enums$bungalowType$ro bungalowType = _Translations$enums$bungalowType$ro._(_root);
}

// Path: common.nomineeMobile
class _Translations$common$nomineeMobile$ro implements Translations$common$nomineeMobile$en {
	_Translations$common$nomineeMobile$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get short => '${_root.common.nominee} Nr. Tel. Mobil';
	@override String get full => '${_root.common.nominee} ${_root.common.mobileNumber}';
}

// Path: common.vehiclesInfo
class _Translations$common$vehiclesInfo$ro implements Translations$common$vehiclesInfo$en {
	_Translations$common$vehiclesInfo$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get plain => 'Informații Vehicule';
	@override String get optional => 'Informații Vehicule (${_root.common.optional})';
}

// Path: common.vehicleRegistrationNo
class _Translations$common$vehicleRegistrationNo$ro implements Translations$common$vehicleRegistrationNo$en {
	_Translations$common$vehicleRegistrationNo$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get normal => 'Nr. de Înmatriculare a Vehiculului';
	@override String get short => 'Nr. de Înmatriculare';
	@override String get alt => 'Nr. Plăcuță';
}

// Path: exceptions.noApplicationFoundHint
class _Translations$exceptions$noApplicationFoundHint$ro implements Translations$exceptions$noApplicationFoundHint$en {
	_Translations$exceptions$noApplicationFoundHint$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String template({required String subject}) => 'Nicio cerere găsită!\n${subject} va fi afișată aici când va fi disponibilă.';
	@override late final _Translations$exceptions$noApplicationFoundHint$subjects$ro subjects = _Translations$exceptions$noApplicationFoundHint$subjects$ro._(_root);
}

// Path: exceptions.noPropertyFoundHint
class _Translations$exceptions$noPropertyFoundHint$ro implements Translations$exceptions$noPropertyFoundHint$en {
	_Translations$exceptions$noPropertyFoundHint$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get landlordHome => 'Nicio proprietate găsită!\nVă rugăm să încercați să adăugați o proprietate pentru a o vedea aici.';
	@override String get tenantRecommended => 'Nu au fost găsite Proprietăți Recomandate\nVă rugăm să încercați din nou mai târziu.';
	@override String get tenantAllProperty => 'Proprietățile nu sunt disponibile\nVă rugăm să încercați din nou mai târziu.';
}

// Path: exceptions.noStatusMaintenantFound
class _Translations$exceptions$noStatusMaintenantFound$ro implements Translations$exceptions$noStatusMaintenantFound$en {
	_Translations$exceptions$noStatusMaintenantFound$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Nu a fost găsită nicio mentenanță cu starea ${status}.';
	@override String get tenant => 'Nicio mentenanță găsită! Puteți crea o cerere de mentenanță pentru a o vedea aici.';
}

// Path: exceptions.noStatusRefundReqFound
class _Translations$exceptions$noStatusRefundReqFound$ro implements Translations$exceptions$noStatusRefundReqFound$en {
	_Translations$exceptions$noStatusRefundReqFound$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Nicio cerere de rambursare cu starea ${status} găsită!\nPuteți vedea cererea de rambursare aici când este disponibilă.';
	@override String get tenant => 'Nicio cerere de rambursare găsită! Puteți crea o cerere de rambursare pentru a o vedea aici.';
}

// Path: exceptions.refundRequestHint
class _Translations$exceptions$refundRequestHint$ro implements Translations$exceptions$refundRequestHint$en {
	_Translations$exceptions$refundRequestHint$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get inTenantList => 'Chiriașul va aproba rambursarea când va primi banii înapoi';
	@override String get tenantReqSuccess => 'Vom revizui cererea de Rambursare și o vom aproba în decurs de 24 de ore.';
}

// Path: exceptions.editProperty
class _Translations$exceptions$editProperty$ro implements Translations$exceptions$editProperty$en {
	_Translations$exceptions$editProperty$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get rentalChange => 'Proprietatea de închiriere se schimbă. Trebuie să fie valabilă (efectivă) doar pentru plata chiriei lunii următoare.';
	@override String get deleteOnRent => 'Proprietatea Dvs. este deja închiriată de chiriaș. Nu o puteți șterge până nu eliminați chiriașul mai întâi';
	@override String get alreayRented => 'Această proprietate este deja închiriată. Vă rugăm să încercați din nou mai târziu.\nSau puteți contacta proprietarul pentru mai multe informații.';
}

// Path: exceptions.rentInvitation
class _Translations$exceptions$rentInvitation$ro implements Translations$exceptions$rentInvitation$en {
	_Translations$exceptions$rentInvitation$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get landlordNoRentInvitation => 'Nicio invitație de închiriere găsită!\nVă rugăm să încercați să creați o invitație de închiriere pentru a o vedea aici.';
	@override String get tenantNoRentInvitation => 'Nicio invitație de închiriere găsită!\nPuteți vedea invitația de închiriere aici când este disponibilă.';
}

// Path: prompt.logout
class _Translations$prompt$logout$ro implements Translations$prompt$logout$en {
	_Translations$prompt$logout$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => _root.common.logout;
	@override String get message => 'Sunteți sigur că doriți să vă deconectați?';
}

// Path: prompt.application
class _Translations$prompt$application$ro implements Translations$prompt$application$en {
	_Translations$prompt$application$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'De ce respingeți această cerere?';
	@override late final _Translations$prompt$application$applicationSent$ro applicationSent = _Translations$prompt$application$applicationSent$ro._(_root);
}

// Path: prompt.labor
class _Translations$prompt$labor$ro implements Translations$prompt$labor$en {
	_Translations$prompt$labor$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$labor$delete$ro delete = _Translations$prompt$labor$delete$ro._(_root);
}

// Path: prompt.maintenanceRequest
class _Translations$prompt$maintenanceRequest$ro implements Translations$prompt$maintenanceRequest$en {
	_Translations$prompt$maintenanceRequest$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'De ce este respinsă această cerere?';
	@override String get processTitle => 'Sunteți sigur că doriți să Procesati această cerere de Mentenanță?';
	@override String get completeTitle => 'Lucrare finalizată?';
}

// Path: prompt.withdrawMethod
class _Translations$prompt$withdrawMethod$ro implements Translations$prompt$withdrawMethod$en {
	_Translations$prompt$withdrawMethod$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get deleteTitle => 'Ștergeți Metoda de Retragere?';
	@override String get deleteDescription => 'Sunteți sigur că doriți să ștergeți această metodă de retragere?';
}

// Path: prompt.unsavedChanges
class _Translations$prompt$unsavedChanges$ro implements Translations$prompt$unsavedChanges$en {
	_Translations$prompt$unsavedChanges$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sunteți sigur că doriți să reveniți?';
	@override String get message => 'Câmpurile care au fost modificate nu vor fi salvate!';
}

// Path: prompt.property
class _Translations$prompt$property$ro implements Translations$prompt$property$en {
	_Translations$prompt$property$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$property$delete$ro delete = _Translations$prompt$property$delete$ro._(_root);
}

// Path: prompt.rentInvitation
class _Translations$prompt$rentInvitation$ro implements Translations$prompt$rentInvitation$en {
	_Translations$prompt$rentInvitation$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$rentInvitation$landlordApprove$ro landlordApprove = _Translations$prompt$rentInvitation$landlordApprove$ro._(_root);
	@override late final _Translations$prompt$rentInvitation$tenantAccept$ro tenantAccept = _Translations$prompt$rentInvitation$tenantAccept$ro._(_root);
}

// Path: prompt.sessionExpired
class _Translations$prompt$sessionExpired$ro implements Translations$prompt$sessionExpired$en {
	_Translations$prompt$sessionExpired$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sesiune expirată';
	@override String get message => 'Sesiunea dvs. a expirat. Vă rugăm să vă conectați din nou';
	@override String get action => 'Conectați-vă';
}

// Path: prompt.noInternet
class _Translations$prompt$noInternet$ro implements Translations$prompt$noInternet$en {
	_Translations$prompt$noInternet$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Fără Conexiune la Internet';
	@override String get message => 'Vă rugăm să verificați conexiunea la rețeaua mobilă Wi-Fi și să încercați din nou';
	@override String get action => 'Încercați Din Nou';
}

// Path: prompt.permissionHandler
class _Translations$prompt$permissionHandler$ro implements Translations$prompt$permissionHandler$en {
	_Translations$prompt$permissionHandler$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Permisiune necesară!';
	@override String get message => 'Trebuie să acordați permisiuni în setările aplicației. Doriți să deschideți setările acum?';
}

// Path: prompt.imagePicker
class _Translations$prompt$imagePicker$ro implements Translations$prompt$imagePicker$en {
	_Translations$prompt$imagePicker$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Selectați Opțiunea';
	@override String get gallery => 'Galerie';
	@override String get camera => 'Cameră';
}

// Path: prompt.verificationDialog
class _Translations$prompt$verificationDialog$ro implements Translations$prompt$verificationDialog$en {
	_Translations$prompt$verificationDialog$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Verificați E-mailul Dvs.';
	@override String get message => 'Am trimis un e-mail cu codul de verificare';
	@override String messageWithEmail({required String? email}) => '${_root.prompt.verificationDialog.message} la ${email}';
}

// Path: prompt.notification
class _Translations$prompt$notification$ro implements Translations$prompt$notification$en {
	_Translations$prompt$notification$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get clearTitle => 'Ștergeți notificările?';
	@override String get clearMessage => 'Sunteți sigur că doriți să ștergeți toate notificările?';
}

// Path: prompt.genericDeletePrompt
class _Translations$prompt$genericDeletePrompt$ro implements Translations$prompt$genericDeletePrompt$en {
	_Translations$prompt$genericDeletePrompt$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String title({required String item}) => 'Doriți să ștergeți acest ${item}';
}

// Path: prompt.subscriptionModal
class _Translations$prompt$subscriptionModal$ro implements Translations$prompt$subscriptionModal$en {
	_Translations$prompt$subscriptionModal$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Abonament Expirat!';
	@override String get message => 'Vă rugăm să vă abonați pentru a continua.';
}

// Path: form.fullName
class _Translations$form$fullName$ro implements Translations$form$fullName$en {
	_Translations$form$fullName$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.fullName;
	@override String get hint => 'Introduceți ${_root.common.fullName}';
	@override late final _Translations$form$fullName$errors$ro errors = _Translations$form$fullName$errors$ro._(_root);
}

// Path: form.email
class _Translations$form$email$ro implements Translations$form$email$en {
	_Translations$form$email$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.email;
	@override String get hint => 'Introduceți ${_root.common.email}';
	@override late final _Translations$form$email$errors$ro errors = _Translations$form$email$errors$ro._(_root);
}

// Path: form.password
class _Translations$form$password$ro implements Translations$form$password$en {
	_Translations$form$password$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.password;
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$password$errors$ro errors = _Translations$form$password$errors$ro._(_root);
}

// Path: form.confirmPassword
class _Translations$form$confirmPassword$ro implements Translations$form$confirmPassword$en {
	_Translations$form$confirmPassword$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => 'Confirmați ${_root.common.password}';
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$confirmPassword$errors$ro errors = _Translations$form$confirmPassword$errors$ro._(_root);
}

// Path: form.mobileNumber
class _Translations$form$mobileNumber$ro implements Translations$form$mobileNumber$en {
	_Translations$form$mobileNumber$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.mobileNumber;
	@override String get hint => '(+60) 555-0123';
	@override late final _Translations$form$mobileNumber$errors$ro errors = _Translations$form$mobileNumber$errors$ro._(_root);
}

// Path: form.address1
class _Translations$form$address1$ro implements Translations$form$address1$en {
	_Translations$form$address1$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 1';
	@override String get hint => 'Numărul casei și numele străzii';
	@override late final _Translations$form$address1$errors$ro errors = _Translations$form$address1$errors$ro._(_root);
}

// Path: form.address2
class _Translations$form$address2$ro implements Translations$form$address2$en {
	_Translations$form$address2$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 2';
	@override String get hint => 'Apartament, suită, unitate, etc.';
	@override late final _Translations$form$address2$errors$ro errors = _Translations$form$address2$errors$ro._(_root);
}

// Path: form.postalCode
class _Translations$form$postalCode$ro implements Translations$form$postalCode$en {
	_Translations$form$postalCode$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.postalCode;
	@override String get hint => 'Introduceți ${_root.common.postalCode}';
	@override late final _Translations$form$postalCode$errors$ro errors = _Translations$form$postalCode$errors$ro._(_root);
}

// Path: form.city
class _Translations$form$city$ro implements Translations$form$city$en {
	_Translations$form$city$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.city;
	@override String get hint => 'Introduceți numele ${_root.common.city}.';
	@override late final _Translations$form$city$errors$ro errors = _Translations$form$city$errors$ro._(_root);
}

// Path: form.state
class _Translations$form$state$ro implements Translations$form$state$en {
	_Translations$form$state$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.state;
	@override String get hint => 'Introduceți numele ${_root.common.state}.';
	@override late final _Translations$form$state$errors$ro errors = _Translations$form$state$errors$ro._(_root);
}

// Path: form.country
class _Translations$form$country$ro implements Translations$form$country$en {
	_Translations$form$country$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.country;
	@override String get hint => 'Selectați ${_root.common.country}.';
	@override late final _Translations$form$country$errors$ro errors = _Translations$form$country$errors$ro._(_root);
}

// Path: form.otp
class _Translations$form$otp$ro implements Translations$form$otp$en {
	_Translations$form$otp$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$otp$errors$ro errors = _Translations$form$otp$errors$ro._(_root);
}

// Path: form.title
class _Translations$form$title$ro implements Translations$form$title$en {
	_Translations$form$title$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => 'Titlu';
	@override String get hint => 'Introduceți titlul';
	@override late final _Translations$form$title$errors$ro errors = _Translations$form$title$errors$ro._(_root);
}

// Path: form.date
class _Translations$form$date$ro implements Translations$form$date$en {
	_Translations$form$date$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Selectați ${_root.form.date.label(label: label)}';
	@override late final _Translations$form$date$errors$ro errors = _Translations$form$date$errors$ro._(_root);
}

// Path: form.reason
class _Translations$form$reason$ro implements Translations$form$reason$en {
	_Translations$form$reason$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => 'Motiv';
	@override String get hint => 'Introduceți motivul';
	@override late final _Translations$form$reason$errors$ro errors = _Translations$form$reason$errors$ro._(_root);
}

// Path: form.withdrawMethod
class _Translations$form$withdrawMethod$ro implements Translations$form$withdrawMethod$en {
	_Translations$form$withdrawMethod$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.withdrawMethod;
	@override String get hint => 'Selectați ${_root.common.withdrawMethod}';
	@override late final _Translations$form$withdrawMethod$errors$ro errors = _Translations$form$withdrawMethod$errors$ro._(_root);
}

// Path: form.fileField
class _Translations$form$fileField$ro implements Translations$form$fileField$en {
	_Translations$form$fileField$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Încărcați ${label}';
	@override late final _Translations$form$fileField$errors$ro errors = _Translations$form$fileField$errors$ro._(_root);
}

// Path: form.note
class _Translations$form$note$ro implements Translations$form$note$en {
	_Translations$form$note$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String label({required String note}) => '${note}';
	@override String hint({required String note}) => 'Introduceți ${_root.form.note.label(note: note)}';
	@override late final _Translations$form$note$errors$ro errors = _Translations$form$note$errors$ro._(_root);
}

// Path: form.gender
class _Translations$form$gender$ro implements Translations$form$gender$en {
	_Translations$form$gender$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.gender;
	@override String get hint => 'Selectați ${_root.common.gender}';
	@override late final _Translations$form$gender$errors$ro errors = _Translations$form$gender$errors$ro._(_root);
}

// Path: form.anyField
class _Translations$form$anyField$ro implements Translations$form$anyField$en {
	_Translations$form$anyField$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Introduceți ${_root.form.anyField.label(label: label)}';
	@override late final _Translations$form$anyField$errors$ro errors = _Translations$form$anyField$errors$ro._(_root);
}

// Path: form.anyDropdown
class _Translations$form$anyDropdown$ro implements Translations$form$anyDropdown$en {
	_Translations$form$anyDropdown$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Selectați ${_root.form.anyDropdown.label(label: label)}';
	@override late final _Translations$form$anyDropdown$errors$ro errors = _Translations$form$anyDropdown$errors$ro._(_root);
}

// Path: pages.language
class _Translations$pages$language$ro implements Translations$pages$language$en {
	_Translations$pages$language$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => '${_root.action.select} ${_root.common.language}';
}

// Path: pages.onboard
class _Translations$pages$onboard$ro implements Translations$pages$onboard$en {
	_Translations$pages$onboard$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$ro onboardData = _Translations$pages$onboard$onboardData$ro._(_root);
}

// Path: pages.signIn
class _Translations$pages$signIn$ro implements Translations$pages$signIn$en {
	_Translations$pages$signIn$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bun Venit Înapoi';
	@override String get subtitle => 'Conectați-vă acum pentru a începe o călătorie uimitoare.';
	@override late final _Translations$pages$signIn$extra$ro extra = _Translations$pages$signIn$extra$ro._(_root);
}

// Path: pages.forgotPassword
class _Translations$pages$forgotPassword$ro implements Translations$pages$forgotPassword$en {
	_Translations$pages$forgotPassword$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ați uitat parola';
	@override String get subtitle => 'Introduceți adresa dvs. de e-mail pentru a vă recupera parola.';
}

// Path: pages.otpVerification
class _Translations$pages$otpVerification$ro implements Translations$pages$otpVerification$en {
	_Translations$pages$otpVerification$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Verificare';
	@override String subtitle({required String email}) => 'Un pin de 6 cifre a fost trimis la adresa dvs. de e-mail. ${email}';
	@override late final _Translations$pages$otpVerification$extra$ro extra = _Translations$pages$otpVerification$extra$ro._(_root);
}

// Path: pages.resetPassword
class _Translations$pages$resetPassword$ro implements Translations$pages$resetPassword$en {
	_Translations$pages$resetPassword$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Resetați parola';
	@override String get subtitle => 'Resetați parola pentru recuperare și conectați-vă la contul dvs.';
	@override late final _Translations$pages$resetPassword$extra$ro extra = _Translations$pages$resetPassword$extra$ro._(_root);
}

// Path: pages.signUp
class _Translations$pages$signUp$ro implements Translations$pages$signUp$en {
	_Translations$pages$signUp$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Creați Un Cont';
	@override String get subtitle => 'Înregistrați-vă acum pentru a începe o călătorie uimitoare';
	@override late final _Translations$pages$signUp$extra$ro extra = _Translations$pages$signUp$extra$ro._(_root);
}

// Path: pages.welcome
class _Translations$pages$welcome$ro implements Translations$pages$welcome$en {
	_Translations$pages$welcome$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cine sunteți?';
	@override String get subtitle => 'Vă rugăm să selectați opțiunea de mai jos.';
	@override late final _Translations$pages$welcome$extra$ro extra = _Translations$pages$welcome$extra$ro._(_root);
}

// Path: pages.aboutUs
class _Translations$pages$aboutUs$ro implements Translations$pages$aboutUs$en {
	_Translations$pages$aboutUs$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.aboutUs;
}

// Path: pages.termsAndConditions
class _Translations$pages$termsAndConditions$ro implements Translations$pages$termsAndConditions$en {
	_Translations$pages$termsAndConditions$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.termsAndConditions;
}

// Path: pages.notificationList
class _Translations$pages$notificationList$ro implements Translations$pages$notificationList$en {
	_Translations$pages$notificationList$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Notificări';
}

// Path: pages.contactUs
class _Translations$pages$contactUs$ro implements Translations$pages$contactUs$en {
	_Translations$pages$contactUs$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.contactUs;
	@override late final _Translations$pages$contactUs$extra$ro extra = _Translations$pages$contactUs$extra$ro._(_root);
}

// Path: pages.cancelRenting
class _Translations$pages$cancelRenting$ro implements Translations$pages$cancelRenting$en {
	_Translations$pages$cancelRenting$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.cancelRenting;
	@override String get title => 'De ce ${_root.common.cancelRenting}?';
	@override late final _Translations$pages$cancelRenting$form$ro form = _Translations$pages$cancelRenting$form$ro._(_root);
}

// Path: pages.invoiceDetails
class _Translations$pages$invoiceDetails$ro implements Translations$pages$invoiceDetails$en {
	_Translations$pages$invoiceDetails$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.viewDetails;
}

// Path: pages.offlinePayment
class _Translations$pages$offlinePayment$ro implements Translations$pages$offlinePayment$en {
	_Translations$pages$offlinePayment$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Plată Offline';
	@override late final _Translations$pages$offlinePayment$form$ro form = _Translations$pages$offlinePayment$form$ro._(_root);
	@override late final _Translations$pages$offlinePayment$extra$ro extra = _Translations$pages$offlinePayment$extra$ro._(_root);
}

// Path: pages.paymentStatus
class _Translations$pages$paymentStatus$ro implements Translations$pages$paymentStatus$en {
	_Translations$pages$paymentStatus$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$paymentStatus$success$ro success = _Translations$pages$paymentStatus$success$ro._(_root);
	@override late final _Translations$pages$paymentStatus$fail$ro fail = _Translations$pages$paymentStatus$fail$ro._(_root);
}

// Path: pages.propertyDetails
class _Translations$pages$propertyDetails$ro implements Translations$pages$propertyDetails$en {
	_Translations$pages$propertyDetails$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$propertyDetails$extra$ro extra = _Translations$pages$propertyDetails$extra$ro._(_root);
}

// Path: pages.search
class _Translations$pages$search$ro implements Translations$pages$search$en {
	_Translations$pages$search$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Căutare';
	@override late final _Translations$pages$search$extra$ro extra = _Translations$pages$search$extra$ro._(_root);
}

// Path: pages.subscriptionPlan
class _Translations$pages$subscriptionPlan$ro implements Translations$pages$subscriptionPlan$en {
	_Translations$pages$subscriptionPlan$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Alegeți Planul Dvs.';
	@override late final _Translations$pages$subscriptionPlan$extra$ro extra = _Translations$pages$subscriptionPlan$extra$ro._(_root);
}

// Path: pages.landlordMaintenanceReport
class _Translations$pages$landlordMaintenanceReport$ro implements Translations$pages$landlordMaintenanceReport$en {
	_Translations$pages$landlordMaintenanceReport$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override TextSpan totalMaintenanceCost({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Cost Total de Mentenanță: '),
		amount,
	]);
	@override String get maintenancePending => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}';
	@override String get maintenanceProcessing => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}';
	@override String get maintenanceCompleted => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}';
	@override String get maintenanceRejected => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}';
}

// Path: enums.propertyStatus
class _Translations$enums$propertyStatus$ro implements Translations$enums$propertyStatus$en {
	_Translations$enums$propertyStatus$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get allProperty => 'Toate Proprietățile';
	@override String get pending => 'În Așteptare';
	@override String get active => 'Activă';
	@override String get inactive => 'Inactivă';
	@override String get rejected => 'Respinsă';
}

// Path: enums.propertyType
class _Translations$enums$propertyType$ro implements Translations$enums$propertyType$en {
	_Translations$enums$propertyType$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get rent => 'De Închiriat';
	@override String get sale => 'De Vânzare';
}

// Path: enums.propertyCategory
class _Translations$enums$propertyCategory$ro implements Translations$enums$propertyCategory$en {
	_Translations$enums$propertyCategory$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get apartment => 'Apartament';
	@override String get house => 'Casă';
	@override String get commercial => 'Comercial';
	@override String get land => 'Teren';
	@override String get room => 'Cameră';
	@override String get unitOrFlat => 'Unitate / Apartament';
	@override String get bungalow => 'Bungalou';
	@override String get plot => 'Lot';
}

// Path: enums.applicationStatus
class _Translations$enums$applicationStatus$ro implements Translations$enums$applicationStatus$en {
	_Translations$enums$applicationStatus$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get all => 'Toate';
	@override String get pending => 'În Așteptare';
	@override String get processing => 'În Procesare';
	@override String get approved => 'Aprobată';
	@override String get rejected => 'Respinsă';
}

// Path: enums.myRentStatus
class _Translations$enums$myRentStatus$ro implements Translations$enums$myRentStatus$en {
	_Translations$enums$myRentStatus$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get pending => 'În Așteptare';
	@override String get processing => 'În Procesare';
	@override String get active => 'Activ';
	@override String get expired => 'Expirat';
	@override String get cancelled => 'Anulat';
}

// Path: enums.maintenanceStatus
class _Translations$enums$maintenanceStatus$ro implements Translations$enums$maintenanceStatus$en {
	_Translations$enums$maintenanceStatus$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get pending => 'În Așteptare';
	@override String get processing => 'În Procesare';
	@override String get rejected => 'Respinsă';
	@override String get completed => 'Finalizată';
}

// Path: enums.tenantProfileType
class _Translations$enums$tenantProfileType$ro implements Translations$enums$tenantProfileType$en {
	_Translations$enums$tenantProfileType$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get privateIndividual => 'Persoană Fizică';
	@override String get company => 'Companie';
}

// Path: enums.tenantType
class _Translations$enums$tenantType$ro implements Translations$enums$tenantType$en {
	_Translations$enums$tenantType$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get newTenant => 'Chiriaș Nou';
	@override String get activeTenant => 'Chiriaș Activ';
	@override String get expiredTenant => 'Chiriaș Expirat';
}

// Path: enums.paymentStatus
class _Translations$enums$paymentStatus$ro implements Translations$enums$paymentStatus$en {
	_Translations$enums$paymentStatus$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get all => 'Toate';
	@override String get pending => 'În Așteptare';
	@override String get paid => 'Plătită';
	@override String get unpaid => 'Neplătită';
	@override String get rejected => 'Respinsă';
	@override String get refund => 'Rambursare';
}

// Path: enums.paymentOptions
class _Translations$enums$paymentOptions$ro implements Translations$enums$paymentOptions$en {
	_Translations$enums$paymentOptions$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get onlinePayment => 'Plată Online';
	@override String get offlinePayment => 'Plată Offline';
}

// Path: enums.paymentType
class _Translations$enums$paymentType$ro implements Translations$enums$paymentType$en {
	_Translations$enums$paymentType$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get securityDeposit => 'Garanție';
	@override String get rentPayment => 'Plată Chirie';
	@override String get subscription => 'Abonament';
}

// Path: enums.gender
class _Translations$enums$gender$ro implements Translations$enums$gender$en {
	_Translations$enums$gender$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get male => 'Masculin';
	@override String get female => 'Feminin';
	@override String get other => 'Altele';
}

// Path: enums.ecRelation
class _Translations$enums$ecRelation$ro implements Translations$enums$ecRelation$en {
	_Translations$enums$ecRelation$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get wife => 'Soție';
	@override String get parent => 'Părinte';
	@override String get friend => 'Prieten';
	@override String get brother => 'Frate';
	@override String get sister => 'Soră';
	@override String get child => 'Copil';
}

// Path: enums.vehicleType
class _Translations$enums$vehicleType$ro implements Translations$enums$vehicleType$en {
	_Translations$enums$vehicleType$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get car => 'Mașină';
	@override String get motorcycles => 'Motociclete';
	@override String get lorry => 'Camion';
}

// Path: enums.sortBy
class _Translations$enums$sortBy$ro implements Translations$enums$sortBy$en {
	_Translations$enums$sortBy$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get lowToHigh => 'De la Mic la Mare';
	@override String get highToLow => 'De la Mare la Mic';
}

// Path: enums.residentialType
class _Translations$enums$residentialType$ro implements Translations$enums$residentialType$en {
	_Translations$enums$residentialType$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get flat => 'Apartament';
	@override String get apartment => 'Apartament';
	@override String get condominium => 'Condominiu';
	@override String get serviceResidence => 'Reședință cu Servicii';
	@override String get studio => 'Garsonieră';
	@override String get duplex => 'Duplex';
	@override String get townhouseCondo => 'Casă înșiruită/Condominiu';
	@override String get condo => 'Condominiu / Reședință cu Servicii / Penthouse';
	@override String get house => 'Case';
	@override String get shoplot => 'Spațiu Comercial';
	@override String get sharing => 'Cameră/Apartament la Comun';
	@override String get others => 'Altele';
}

// Path: enums.floorRange
class _Translations$enums$floorRange$ro implements Translations$enums$floorRange$en {
	_Translations$enums$floorRange$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get high => 'Superior';
	@override String get medium => 'Mediu';
	@override String get low => 'Inferior';
}

// Path: enums.furnishings
class _Translations$enums$furnishings$ro implements Translations$enums$furnishings$en {
	_Translations$enums$furnishings$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get fullyFurnished => 'Complet Mobilat';
	@override String get partiallyFurnished => 'Parțial Mobilat';
	@override String get notFurnished => 'Nemobilat';
}

// Path: enums.commercialPropertyType
class _Translations$enums$commercialPropertyType$ro implements Translations$enums$commercialPropertyType$en {
	_Translations$enums$commercialPropertyType$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get officeSpace => 'Spațiu de Birouri';
	@override String get retailSpace => 'Spațiu de Vânzare cu Amănuntul';
	@override String get shopLot => 'Spațiu Comercial';
	@override String get warehouseFactory => 'Depozit / Fabrică';
	@override String get hotelResort => 'Hotel / Complex Turistic';
	@override String get sofo => 'Sofo';
	@override String get soho => 'Soho';
	@override String get sovo => 'Sovo';
	@override String get others => 'Altele';
}

// Path: enums.landPropertyType
class _Translations$enums$landPropertyType$ro implements Translations$enums$landPropertyType$en {
	_Translations$enums$landPropertyType$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get residential => 'Rezidențial';
	@override String get industrial => 'Industrial';
	@override String get agricultural => 'Agricol';
	@override String get commercial => 'Comercial';
	@override String get mixedDevelopment => 'Dezvoltare Mixtă';
	@override String get others => 'Altele';
}

// Path: enums.minimumRentalPeriod
class _Translations$enums$minimumRentalPeriod$ro implements Translations$enums$minimumRentalPeriod$en {
	_Translations$enums$minimumRentalPeriod$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get sixMonths => '6 Luni';
	@override String get oneYear => '1 An';
	@override String get oneAndHalfYears => '1.5 Ani';
	@override String get twoYears => '2 Ani';
	@override String get twoAndHalfYears => '2.5 Ani';
}

// Path: enums.dropdownDateFilter
class _Translations$enums$dropdownDateFilter$ro implements Translations$enums$dropdownDateFilter$en {
	_Translations$enums$dropdownDateFilter$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get daily => 'Zilnic';
	@override String get weekly => 'Săptămânal';
	@override String get monthly => 'Lunar';
	@override String get yearly => 'Anual';
	@override String get custom => 'Personalizat';
}

// Path: enums.bungalowType
class _Translations$enums$bungalowType$ro implements Translations$enums$bungalowType$en {
	_Translations$enums$bungalowType$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get modern => 'Modern';
	@override String get cottage => 'Vila';
	@override String get luxury => 'De Lux';
	@override String get ecoSmart => 'Eco / Inteligent';
	@override String get beachSide => 'Lângă Plajă';
	@override String get others => 'Altele';
}

// Path: exceptions.noApplicationFoundHint.subjects
class _Translations$exceptions$noApplicationFoundHint$subjects$ro implements Translations$exceptions$noApplicationFoundHint$subjects$en {
	_Translations$exceptions$noApplicationFoundHint$subjects$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get tenant => 'Cererea Dvs.';
	@override String get landlord => 'Cererea Chiriașului';
}

// Path: prompt.application.applicationSent
class _Translations$prompt$application$applicationSent$ro implements Translations$prompt$application$applicationSent$en {
	_Translations$prompt$application$applicationSent$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get successfully => 'Cerere trimisă cu succes!';
	@override String get sucessDescription => 'Puteți vedea această cerere în lista dvs. de cereri';
}

// Path: prompt.labor.delete
class _Translations$prompt$labor$delete$ro implements Translations$prompt$labor$delete$en {
	_Translations$prompt$labor$delete$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ștergeți Muncitorul?';
	@override String get description => 'Sunteți sigur că doriți să ștergeți acest muncitor?';
}

// Path: prompt.property.delete
class _Translations$prompt$property$delete$ro implements Translations$prompt$property$delete$en {
	_Translations$prompt$property$delete$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ștergeți Proprietatea?';
	@override String get message => 'Sunteți sigur că doriți să ștergeți această proprietate?';
}

// Path: prompt.rentInvitation.landlordApprove
class _Translations$prompt$rentInvitation$landlordApprove$ro implements Translations$prompt$rentInvitation$landlordApprove$en {
	_Translations$prompt$rentInvitation$landlordApprove$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sunteți sigur că doriți să aprobați această închiriere?';
	@override String get description => 'Asigurați-vă că ați revizuit acordul semnat de chiriaș.';
}

// Path: prompt.rentInvitation.tenantAccept
class _Translations$prompt$rentInvitation$tenantAccept$ro implements Translations$prompt$rentInvitation$tenantAccept$en {
	_Translations$prompt$rentInvitation$tenantAccept$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sunteți sigur că doriți să acceptați această invitație?';
	@override String get description => 'Asigurați-vă că ați descărcat fișierul PDF al acordului!';
}

// Path: form.fullName.errors
class _Translations$form$fullName$errors$ro implements Translations$form$fullName$errors$en {
	_Translations$form$fullName$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vă rugăm să introduceți ${_root.common.fullName}';
}

// Path: form.email.errors
class _Translations$form$email$errors$ro implements Translations$form$email$errors$en {
	_Translations$form$email$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vă rugăm să introduceți adresa dvs. de ${_root.common.email}';
	@override String get invalid => '⦸ E-mail Invalid, Vă rugăm să Încercați Din Nou';
}

// Path: form.password.errors
class _Translations$form$password$errors$ro implements Translations$form$password$errors$en {
	_Translations$form$password$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vă rugăm să introduceți ${_root.common.password}';
	@override String minLength({required Object count}) => 'Parola trebuie să aibă cel puțin ${count} caractere!';
}

// Path: form.confirmPassword.errors
class _Translations$form$confirmPassword$errors$ro implements Translations$form$confirmPassword$errors$en {
	_Translations$form$confirmPassword$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vă rugăm să introduceți ${_root.common.password}';
	@override String get notMatched => 'Parola de confirmare nu se potrivește!';
}

// Path: form.mobileNumber.errors
class _Translations$form$mobileNumber$errors$ro implements Translations$form$mobileNumber$errors$en {
	_Translations$form$mobileNumber$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vă rugăm să introduceți ${_root.common.mobileNumber}';
}

// Path: form.address1.errors
class _Translations$form$address1$errors$ro implements Translations$form$address1$errors$en {
	_Translations$form$address1$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vă rugăm să introduceți ${_root.form.address1.label}';
}

// Path: form.address2.errors
class _Translations$form$address2$errors$ro implements Translations$form$address2$errors$en {
	_Translations$form$address2$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vă rugăm să introduceți ${_root.form.address2.label}';
}

// Path: form.postalCode.errors
class _Translations$form$postalCode$errors$ro implements Translations$form$postalCode$errors$en {
	_Translations$form$postalCode$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vă rugăm să introduceți ${_root.common.postalCode}';
}

// Path: form.city.errors
class _Translations$form$city$errors$ro implements Translations$form$city$errors$en {
	_Translations$form$city$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vă rugăm să introduceți numele ${_root.common.city}.';
}

// Path: form.state.errors
class _Translations$form$state$errors$ro implements Translations$form$state$errors$en {
	_Translations$form$state$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vă rugăm să introduceți numele ${_root.common.state}.';
}

// Path: form.country.errors
class _Translations$form$country$errors$ro implements Translations$form$country$errors$en {
	_Translations$form$country$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vă rugăm să selectați ${_root.common.country}';
}

// Path: form.otp.errors
class _Translations$form$otp$errors$ro implements Translations$form$otp$errors$en {
	_Translations$form$otp$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vă rugăm să introduceți OTP-ul.';
	@override String get invalid => 'Vă rugăm să introduceți OTP-ul corect.';
}

// Path: form.title.errors
class _Translations$form$title$errors$ro implements Translations$form$title$errors$en {
	_Translations$form$title$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vă rugăm să introduceți titlul';
}

// Path: form.date.errors
class _Translations$form$date$errors$ro implements Translations$form$date$errors$en {
	_Translations$form$date$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Vă rugăm să selectați ${_root.form.date.label(label: label)}';
}

// Path: form.reason.errors
class _Translations$form$reason$errors$ro implements Translations$form$reason$errors$en {
	_Translations$form$reason$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vă rugăm să introduceți motivul';
}

// Path: form.withdrawMethod.errors
class _Translations$form$withdrawMethod$errors$ro implements Translations$form$withdrawMethod$errors$en {
	_Translations$form$withdrawMethod$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vă rugăm să selectați ${_root.common.withdrawMethod}';
}

// Path: form.fileField.errors
class _Translations$form$fileField$errors$ro implements Translations$form$fileField$errors$en {
	_Translations$form$fileField$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Vă rugăm să selectați ${label}';
}

// Path: form.note.errors
class _Translations$form$note$errors$ro implements Translations$form$note$errors$en {
	_Translations$form$note$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String required({required String note}) => 'Vă rugăm să introduceți ${_root.form.note.label(note: note)}';
}

// Path: form.gender.errors
class _Translations$form$gender$errors$ro implements Translations$form$gender$errors$en {
	_Translations$form$gender$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vă rugăm să selectați ${_root.common.gender}';
}

// Path: form.anyField.errors
class _Translations$form$anyField$errors$ro implements Translations$form$anyField$errors$en {
	_Translations$form$anyField$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Vă rugăm să introduceți ${_root.form.anyField.label(label: label)}';
	@override String invalid({required String label}) => 'Vă rugăm să introduceți ${_root.form.anyField.label(label: label)} valid';
}

// Path: form.anyDropdown.errors
class _Translations$form$anyDropdown$errors$ro implements Translations$form$anyDropdown$errors$en {
	_Translations$form$anyDropdown$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Vă rugăm să selectați ${_root.form.anyDropdown.label(label: label)}';
	@override String invalid({required String label}) => 'Vă rugăm să selectați ${_root.form.anyDropdown.label(label: label)} valid';
}

// Path: pages.onboard.onboardData
class _Translations$pages$onboard$onboardData$ro implements Translations$pages$onboard$onboardData$en {
	_Translations$pages$onboard$onboardData$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$data1$ro data1 = _Translations$pages$onboard$onboardData$data1$ro._(_root);
	@override late final _Translations$pages$onboard$onboardData$data2$ro data2 = _Translations$pages$onboard$onboardData$data2$ro._(_root);
	@override late final _Translations$pages$onboard$onboardData$data3$ro data3 = _Translations$pages$onboard$onboardData$data3$ro._(_root);
}

// Path: pages.signIn.extra
class _Translations$pages$signIn$extra$ro implements Translations$pages$signIn$extra$en {
	_Translations$pages$signIn$extra$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get rememberMe => 'Reține-mă';
	@override TextSpan signUpNavigator({required InlineSpanBuilder getStarted}) => TextSpan(children: [
		const TextSpan(text: 'Nu aveți cont? '),
		getStarted(_root.action.getStarted),
	]);
	@override String get forgotPassword => '${_root.common.forgotPassword}?';
}

// Path: pages.otpVerification.extra
class _Translations$pages$otpVerification$extra$ro implements Translations$pages$otpVerification$extra$en {
	_Translations$pages$otpVerification$extra$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$otpVerification$extra$codeResend$ro codeResend = _Translations$pages$otpVerification$extra$codeResend$ro._(_root);
}

// Path: pages.resetPassword.extra
class _Translations$pages$resetPassword$extra$ro implements Translations$pages$resetPassword$extra$en {
	_Translations$pages$resetPassword$extra$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$resetPassword$extra$dialog$ro dialog = _Translations$pages$resetPassword$extra$dialog$ro._(_root);
}

// Path: pages.signUp.extra
class _Translations$pages$signUp$extra$ro implements Translations$pages$signUp$extra$en {
	_Translations$pages$signUp$extra$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override TextSpan signInNavigator({required InlineSpanBuilder signIn}) => TextSpan(children: [
		const TextSpan(text: 'Aveți un cont? '),
		signIn(_root.action.signIn),
	]);
}

// Path: pages.welcome.extra
class _Translations$pages$welcome$extra$ro implements Translations$pages$welcome$extra$en {
	_Translations$pages$welcome$extra$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get landlordTag => 'Gestionați-vă propriile proprietăți';
	@override String get tenantTag => 'Conectați-vă la contul dvs. de închiriere';
}

// Path: pages.contactUs.extra
class _Translations$pages$contactUs$extra$ro implements Translations$pages$contactUs$extra$en {
	_Translations$pages$contactUs$extra$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get messageHint => 'Mesaj...';
}

// Path: pages.cancelRenting.form
class _Translations$pages$cancelRenting$form$ro implements Translations$pages$cancelRenting$form$en {
	_Translations$pages$cancelRenting$form$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$cancelRenting$form$reason$ro reason = _Translations$pages$cancelRenting$form$reason$ro._(_root);
}

// Path: pages.offlinePayment.form
class _Translations$pages$offlinePayment$form$ro implements Translations$pages$offlinePayment$form$en {
	_Translations$pages$offlinePayment$form$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$offlinePayment$form$paymentNote$ro paymentNote = _Translations$pages$offlinePayment$form$paymentNote$ro._(_root);
}

// Path: pages.offlinePayment.extra
class _Translations$pages$offlinePayment$extra$ro implements Translations$pages$offlinePayment$extra$en {
	_Translations$pages$offlinePayment$extra$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override TextSpan payAmount({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Suma de Plată: '),
		amount,
	]);
	@override String get accountHolderName => 'Numele Titularului de Cont';
	@override String get accountNumber => 'Numărul de Cont';
	@override String get swiftCode => 'Cod SWIFT';
	@override String get branch => 'Sucursală';
	@override TextSpan fileTypeHint({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [
		const TextSpan(text: 'Alegeți doar fișiere în format '),
		fileType('JPG, PNG,PDF'),
		const TextSpan(text: ' sau '),
		fileType('DOC'),
		const TextSpan(text: '. Dimensiunea fișierului '),
		fileSize('2000 KB'),
	]);
}

// Path: pages.paymentStatus.success
class _Translations$pages$paymentStatus$success$ro implements Translations$pages$paymentStatus$success$en {
	_Translations$pages$paymentStatus$success$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Vizualizați Factura';
	@override String get title => _root.common.thankYou;
	@override String get description => 'Vom revizui plata și o vom aproba în decurs de 24 de ore.';
}

// Path: pages.paymentStatus.fail
class _Translations$pages$paymentStatus$fail$ro implements Translations$pages$paymentStatus$fail$en {
	_Translations$pages$paymentStatus$fail$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Încercați Din Nou';
	@override String get title => 'Ups! Plata a Eșuat';
	@override String get description => 'Tranzacția dvs. a eșuat din cauza unei erori tehnice.';
}

// Path: pages.propertyDetails.extra
class _Translations$pages$propertyDetails$extra$ro implements Translations$pages$propertyDetails$extra$en {
	_Translations$pages$propertyDetails$extra$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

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
		const TextSpan(text: 'Caracteristici '),
		fa('(Facilități și Dotări)'),
	]);
	@override String get selectRentalPeriod => 'Selectați Perioada de Închiriere';
	@override String get writeAReview => '+ Scrieți o recenzie';
}

// Path: pages.search.extra
class _Translations$pages$search$extra$ro implements Translations$pages$search$extra$en {
	_Translations$pages$search$extra$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Căutați loturi, apartamente, camere...';
	@override String get noRecentSearch => 'Nu aveți căutări recente.';
}

// Path: pages.subscriptionPlan.extra
class _Translations$pages$subscriptionPlan$extra$ro implements Translations$pages$subscriptionPlan$extra$en {
	_Translations$pages$subscriptionPlan$extra$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get subscriptionPaymentSuccess => 'Plata abonamentului a fost efectuată cu succes.\nPuteți accesa acum funcțiile la care sunteți abonat.';
}

// Path: pages.onboard.onboardData.data1
class _Translations$pages$onboard$onboardData$data1$ro implements Translations$pages$onboard$onboardData$data1$en {
	_Translations$pages$onboard$onboardData$data1$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Găsiți Proprietatea Dvs.';
	@override String get description => 'Am făcut ca găsirea unui loc care se potrivește vieții dvs. să fie foarte ușoară — fie că este o cameră, un apartament sau o casă.';
}

// Path: pages.onboard.onboardData.data2
class _Translations$pages$onboard$onboardData$data2$ro implements Translations$pages$onboard$onboardData$data2$en {
	_Translations$pages$onboard$onboardData$data2$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Apartament în Oraș';
	@override String get description => 'Vă economisim timp, potrivindu-vă rapid cu proprietatea perfectă înainte ca aceasta să dispară, astfel încât să vă puteți bucura de noua dvs. casă, sau listați-o pe a dvs. gratuit.';
}

// Path: pages.onboard.onboardData.data3
class _Translations$pages$onboard$onboardData$data3$ro implements Translations$pages$onboard$onboardData$data3$en {
	_Translations$pages$onboard$onboardData$data3$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Casa Dvs. Confortabilă';
	@override String get description => 'Dacă sunteți în căutarea unui loc de locuit, aruncați o privire la casele noastre de închiriat. Avem o gamă largă de case din care să alegeți, din toată țara.';
}

// Path: pages.otpVerification.extra.codeResend
class _Translations$pages$otpVerification$extra$codeResend$ro implements Translations$pages$otpVerification$extra$codeResend$en {
	_Translations$pages$otpVerification$extra$codeResend$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String codeSendIn({required Object minutes, required Object seconds}) => 'Cod trimis în ${minutes}:${seconds}';
	@override TextSpan resendCode({required InlineSpanBuilder resendCode}) => TextSpan(children: [
		const TextSpan(text: ' '),
		resendCode('Retrimiteți codul'),
		const TextSpan(text: ' '),
	]);
}

// Path: pages.resetPassword.extra.dialog
class _Translations$pages$resetPassword$extra$dialog$ro implements Translations$pages$resetPassword$extra$dialog$en {
	_Translations$pages$resetPassword$extra$dialog$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Schimbat cu succes!';
	@override String get subtitle => 'Conectați-vă cu noua dvs. parolă.\n Vă redirecționăm către Conectare...';
}

// Path: pages.cancelRenting.form.reason
class _Translations$pages$cancelRenting$form$reason$ro implements Translations$pages$cancelRenting$form$reason$en {
	_Translations$pages$cancelRenting$form$reason$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Scrieți motivul';
	@override late final _Translations$pages$cancelRenting$form$reason$errors$ro errors = _Translations$pages$cancelRenting$form$reason$errors$ro._(_root);
}

// Path: pages.offlinePayment.form.paymentNote
class _Translations$pages$offlinePayment$form$paymentNote$ro implements Translations$pages$offlinePayment$form$paymentNote$en {
	_Translations$pages$offlinePayment$form$paymentNote$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get label => 'Notă de Plată (${_root.common.optional})';
	@override String get hint => 'Introduceți un text...';
}

// Path: pages.cancelRenting.form.reason.errors
class _Translations$pages$cancelRenting$form$reason$errors$ro implements Translations$pages$cancelRenting$form$reason$errors$en {
	_Translations$pages$cancelRenting$form$reason$errors$ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vă rugăm să introduceți motivul anulării închirierii';
}

/// The flat map containing all translations for locale <ro>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsRo {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.profile' => 'Profil',
			'common.language' => 'Limbă',
			'common.subscriptionPlan' => 'Plan de Abonament',
			'common.contactUs' => 'Contactați-ne',
			'common.termsAndConditions' => 'Termeni și Condiții',
			'common.aboutUs' => 'Despre Noi',
			'common.logout' => 'Deconectare',
			'common.editProfile' => 'Editați Profilul',
			'common.fullName' => 'Numele Complet',
			'common.email' => 'E-mail',
			'common.mobileNumber' => 'Număr de Telefon Mobil',
			'common.address' => 'Adresă',
			'common.postalCode' => 'Cod Poștal',
			'common.city' => 'Oraș',
			'common.country' => 'Țară',
			'common.state' => 'Județ/Stat',
			'common.password' => 'Parolă',
			'common.forgotPassword' => 'Ați uitat parola',
			'common.tenant' => 'Chiriaș',
			'common.landlord' => 'Proprietar',
			'common.cancelRenting' => 'Anulați Închirierea',
			'common.startDate' => 'Data de Început',
			'common.endDate' => 'Data de Sfârșit',
			'common.fromDate' => 'De la Data',
			'common.toDate' => 'Până la Data',
			'common.online' => 'Online',
			'common.bankList' => 'Listă Bănci',
			'common.withdrawMethod' => 'Metodă de Retragere',
			'common.uploadPaymentReceipt' => 'Încărcați Chitanța de Plată',
			'common.offlinePaymentNote' => ({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [ const TextSpan(text: 'Notă: '), note('Plata necesită aprobare manuală de către administrator în decurs de'), const TextSpan(text: ' '), duraion('24~48 de ore.'), ]), 
			'common.reviews' => 'Recenzii',
			'common.description' => 'Descriere',
			'common.about' => 'Despre',
			'common.propertyTypes' => 'Tipuri de Proprietăți',
			'common.features' => 'Caracteristici',
			'common.floorPlans' => 'Planuri de Etaj',
			'common.buildingDetails' => 'Detalii Clădire',
			'common.buildingName' => 'Numele Clădirii',
			'common.propertyAddress' => 'Adresa Proprietății',
			'common.completionYear' => 'Anul Finalizării',
			'common.lotNumber' => 'Număr Lot',
			'common.residentialType' => 'Tip Rezidențial',
			'common.furnishings' => 'Mobilier',
			'common.floorRange' => 'Interval Etaj',
			'common.bedrooms' => 'Dormitoare',
			'common.bathrooms' => 'Băi',
			'common.propertySize' => 'Dimensiunea Proprietății',
			'common.rentalPeriod' => 'Perioada de Închiriere',
			'common.securityDeposit' => 'Garanție',
			'common.utilityBill' => 'Factură Utilități',
			'common.facilities' => 'Facilități',
			'common.amenities' => 'Dotări',
			'common.expiringReason' => 'Motivul Expirării',
			'common.tenantDetails' => 'Detalii Chiriaș',
			'common.typeOfTenant' => 'Tip de Chiriaș',
			'common.tenantName' => 'Numele Chiriașului',
			'common.nidPassport' => 'CI/Pașaport',
			'common.nidPassportId' => '${_root.common.nidPassport} ID',
			'common.tenantId' => 'ID Chiriaș',
			'common.dateOfBirth' => 'Data Nașterii',
			'common.gender' => 'Gen',
			'common.nominee' => 'Candidat',
			'common.name' => 'Nume',
			'common.optional' => 'Opțional',
			'common.nomineeName' => '${_root.common.nominee} ${_root.common.name}',
			'common.nomineeEmail' => '${_root.common.nominee} ${_root.common.email}',
			'common.nomineeMobile.short' => '${_root.common.nominee} Nr. Tel. Mobil',
			'common.nomineeMobile.full' => '${_root.common.nominee} ${_root.common.mobileNumber}',
			'common.emergencyContact' => 'Contact de Urgență',
			'common.relation' => 'Relație',
			'common.relationWith' => '${_root.common.relation} Cu',
			'common.relationWithYou' => '${_root.common.relationWith} Dvs.',
			'common.company' => 'Companie',
			'common.companyName' => '${_root.common.company} ${_root.common.name}',
			'common.companySSMNo' => '${_root.common.company} Nr. SSM',
			'common.workplace' => 'Loc de Muncă',
			'common.officePhoneNo' => 'Număr de Telefon Birou',
			'common.officeMobileNo' => 'Birou ${_root.common.mobileNumber}',
			'common.vehicle' => 'Vehicul',
			'common.vehiclesInfo.plain' => 'Informații Vehicule',
			'common.vehiclesInfo.optional' => 'Informații Vehicule (${_root.common.optional})',
			'common.vehiclesType' => '${_root.common.vehicle} Tip',
			'common.vehicleRegistrationNo.normal' => 'Nr. de Înmatriculare a Vehiculului',
			'common.vehicleRegistrationNo.short' => 'Nr. de Înmatriculare',
			'common.vehicleRegistrationNo.alt' => 'Nr. Plăcuță',
			'common.vehicleBrand' => '${_root.common.vehicle} Marcă',
			'common.rentProperty' => 'Închiriați Proprietatea',
			'common.propertyDetails' => 'Detalii Proprietate',
			'common.propertyId' => 'ID Proprietate',
			'common.propertyType' => 'Tip Proprietate',
			'common.propertyName' => 'Numele Proprietății',
			'common.paymentDetails' => 'Detalii Plată',
			'common.monthlyRent' => 'Chirie Lunară',
			'common.thisMonthPayment' => 'Plata din Această Lună',
			'common.totalPaidRent' => 'Chirie Totală Plătită',
			'common.dueRent' => 'Chirie Restantă',
			'common.rentStartDate' => 'Închiriere ${_root.common.startDate}',
			'common.rentEndDate' => 'Închiriere ${_root.common.endDate}',
			'common.status' => 'Stare',
			'common.rentAgreementPdf' => 'Contract de Închiriere PDF',
			'common.noFile' => 'Niciun Fișier',
			'common.tenantImageOp' => 'Imagine Chiriaș ${_root.common.optional}',
			'common.addNewVechicle' => 'Adăugați Vehicule Noi',
			'common.uploadNidPassport' => 'Încărcați CI/Pașaport',
			'common.nidPassportUploadNote' => 'Se vor accepta doar imagini. Limită de fișier de până la 2,5 MB.',
			'common.search' => 'Căutare',
			'common.sortBy' => 'Sortare După',
			'common.subscription' => 'Abonament',
			'common.downloading' => 'Se descarcă...',
			'common.downloadSuccess' => 'Fișier descărcat cu succes!',
			'common.addPropertyBannerTitle' => 'Doriți Să Vă Închiriați Proprietatea?',
			'common.application' => 'Cerere',
			'common.tenantHasPaidDeposit' => 'Chiriașul a plătit garanția.',
			'common.askProcessingRentApplication' => 'Sunteți sigur că procesați această cerere de închiriere a proprietății?',
			'common.dateAndTime' => 'Data și Ora',
			'common.applicationDetails' => 'Detalii Cerere',
			'common.depositStatus' => 'Stare Garanție',
			'common.uploadRentAgreement' => 'Încărcați Contractul de Închiriere',
			'common.uploadFilePDF' => 'Încărcați Fișier (PDF)',
			'common.askSelectRentAgreement' => 'Vă rugăm să selectați un fișier document de acord.',
			'common.landlordRentAgreementPDF' => 'Contract de Închiriere Proprietar PDF',
			'common.tenantRentAgreementPDF' => 'Contract de Închiriere Chiriaș PDF',
			'common.landlordApplicationApproveNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Notă: '), note('Aprobați cererea numai după ce chiriașul efectuează plata garanției.'), ]), 
			'common.reasonOfRejection' => 'Motivul Respingurii',
			'common.youveRejectedThisApplication' => 'Ați respins această cerere',
			'common.landlordDetails' => 'Detalii Proprietar',
			'common.landlordName' => 'Numele Proprietarului',
			'common.downloadRentAgreement' => 'Descărcați Contractul de Închiriere',
			'common.acceptTermsConditions' => ({required InlineSpanBuilder toc}) => TextSpan(children: [ const TextSpan(text: 'Acceptați '), toc('Termenii și Condițiile'), ]), 
			'common.tenantAgreementSignNote1' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Notă: '), note('Vă rugăm să descărcați și să citiți acordul. Vă rugăm să trimiteți acordul semnat proprietarului prin WhatsApp sau e-mail.'), ]), 
			'common.tenantAgreementSignNote2' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Notă: '), note('Proprietarul aprobă cererea, atunci când chiriașul plătește garanția, utilitățile și plata chiriei în avans pentru o lună.'), ]), 
			'common.completeRentAgreementPdf' => ({required InlineSpanBuilder complete}) => TextSpan(children: [ const TextSpan(text: 'Contract de Închiriere (PDF) '), complete('Acord Complet'), ]), 
			'common.tenantApplicationDepositNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Notă : '), note('Proprietarul aprobă cererea, atunci când chiriașul plătește garanția, utilitățile și plata chiriei în avans pentru o lună.'), ]), 
			'common.whatsapp' => 'Whatsapp',
			'common.applicationList' => 'Listă Cereri',
			'common.viewDetails' => 'Vizualizați Detaliile',
			'common.searchHint' => '${_root.common.search}...',
			'common.home' => 'Acasă',
			'common.dashboard' => 'Tablou de Bord',
			'common.tenants' => 'Chiriași',
			'common.maintenance' => 'Mentenanță',
			'common.maintenanceList' => 'Listă Mentenanță',
			'common.maintenanceReport' => 'Raport Mentenanță',
			'common.labor' => 'Muncitor',
			'common.applications' => 'Cereri',
			'common.rentInvitation' => 'Invitație de Închiriere',
			'common.payment' => 'Plată',
			'common.rentPayment' => 'Plată Chirie',
			'common.depositUtilityPayment' => 'Plată Garanție și Utilități',
			'common.refundRequest' => 'Cerere de Rambursare',
			'common.withdrawRequest' => 'Cerere de Retragere',
			'common.myProperty' => 'Proprietatea Mea',
			'common.myRent' => 'Închirierea Mea',
			'common.wishlist' => 'Listă de Dorințe',
			'common.properties' => 'Proprietăți',
			'common.allProperties' => 'Toate Proprietățile',
			'common.totalPropery' => 'Total Proprietăți',
			'common.occupied' => 'Ocupat',
			'common.vacant' => 'Liber',
			'common.accounting' => 'Contabilitate',
			'common.totalIncome' => 'Venit Total',
			'common.totalExpense' => 'Cheltuială Totală',
			'common.currentBalance' => 'Sold Curent',
			'common.totalWithdrawal' => 'Total (Retrageri)',
			'common.totalProperties' => 'Total Proprietăți',
			'common.totalTenant' => 'Total Chiriași',
			'common.totalRentPaid' => 'Total Chirie Plătită',
			'common.totalRentDue' => 'Total Chirie Restantă',
			'common.totalApplication' => 'Total Cereri',
			'common.pendingApplication' => 'Cereri în Așteptare',
			'common.processingApplication' => 'Cereri în Procesare',
			'common.approveApplication' => 'Cereri Aprobate',
			'common.rejectApplication' => 'Cereri Respinse',
			'common.maintenanceCost' => 'Cost Mentenanță',
			'common.transactionSummary' => 'Rezumat Tranzacție',
			'common.maintenanceRequest' => 'Cerere de Mentenanță',
			'common.notifications' => 'Notificări',
			'common.myProperties' => 'Proprietățile Mele',
			'common.recommendationProperties' => 'Proprietăți Recomandate',
			'common.laborList' => 'Listă Muncitori',
			'common.addLabor' => 'Adăugați Muncitor',
			'common.laborDetails' => 'Detalii Muncitor',
			'common.laborSalary' => 'Salariu Muncitor',
			'common.editLabor' => 'Editați Muncitor',
			'common.addNewLabor' => 'Adăugați Muncitor Nou',
			'common.enterAmount' => 'Introduceți Suma',
			'common.maintenanceDetails' => 'Detalii Mentenanță',
			'common.laborName' => 'Nume Muncitor',
			'common.comment' => 'Comentariu',
			'common.image' => 'Imagine',
			'common.complete' => 'Finalizare',
			'common.details' => 'Detalii',
			'common.title' => 'Titlu',
			'common.date' => 'Data',
			'common.reason' => 'Motiv',
			'common.edit' => 'Editați',
			'common.property' => 'Proprietate',
			'common.completeYourProfile' => 'Completați Profilul Dvs.',
			'common.profileImage' => 'Imagine de Profil',
			'common.imagePickHint' => 'Doar imagine JPEG & PNG cu dimensiunea max. de 120x120 pixeli.',
			'common.invoiceId' => 'ID Factură',
			'common.depositAmount' => 'Valoare Garanție',
			'common.landlordPhone' => 'Telefon Proprietar',
			'common.rentalAdvance' => 'Chirie (Avans)',
			'common.totalAmount' => 'Suma Totală',
			'common.rentAmount' => 'Valoarea Chiriei',
			'common.adminCharge' => 'Taxă Administrativă',
			'common.editAccount' => 'Editați Contul',
			'common.addNewAccount' => 'Adăugați Cont Nou',
			'common.transactionId' => 'ID Tranzacție',
			'common.transactionType' => 'Tip Tranzacție',
			'common.requestDate' => 'Data Cererii',
			'common.amount' => 'Sumă',
			'common.fee' => 'Taxă',
			'common.paymentStatus' => 'Stare Plată',
			'common.generatedTime' => 'Ora Generării',
			'common.systemGeneratedReportHint' => ({required InlineSpan appName}) => TextSpan(children: [ const TextSpan(text: 'Acesta este un raport generat de sistem al '), appName, ]), 
			'common.withdrawHistory' => 'Istoric Retrageri',
			'common.history' => 'Istoric',
			'common.withdrawAmount' => 'Sumă Retrasă',
			'common.availableBalance' => 'Sold Disponibil',
			'common.withdrawCharge' => 'Taxă de Retragere',
			'common.paymentMethod' => 'Metodă de Plată',
			'common.requestSendSuccess' => 'Cerere trimisă cu succes!',
			'common.paymentReceiptSubmitSuccess' => 'Chitanța de plată a fost trimisă cu succes.',
			'common.refundReason' => 'Motivul Rambursării',
			'common.note' => 'Notă',
			'common.refundReceiveSuccess' => 'Rambursare primită cu succes.',
			'common.downloadPaymentReceipt' => 'Descărcați Chitanța de Plată',
			'common.invoice' => 'Factură',
			'common.selectPropertyToSeeInvoice' => 'Selectați proprietatea pentru a vedea numărul facturii...',
			'common.bankAccName' => 'Numele Contului Bancar',
			'common.bankName' => 'Numele Băncii',
			'common.bankAccNum' => 'Numărul Contului Bancar',
			'common.thankYou' => 'Vă Mulțumim!',
			'common.basicInfo' => 'Informații de Bază',
			'common.descriptionPricing' => 'Descriere și Prețuri',
			'common.contact' => 'Contact',
			'common.photos' => 'Fotografii',
			'common.successfullySubmitted' => 'Trimis cu succes!',
			'common.editProperty' => 'Editați Proprietatea',
			'common.addNewProperty' => 'Adăugați Proprietate Nouă',
			'common.propertyManageRequestSuccess' => 'Anunțul dvs. a fost trimis pentru revizuire.',
			'common.postAnotherProperty' => 'Postați O Altă Proprietate',
			'common.browseYourProperty' => 'Vizualizați Proprietatea Dvs.',
			'common.stepIndicator' => ({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [ const TextSpan(text: 'Pasul '), step, const TextSpan(text: ' din '), totalSteps, ]), 
			'common.whatWouldYouLikeToPost' => 'Ce Ați Dori Să Postați?',
			'common.category' => 'Categorie',
			'common.invalidCategory' => 'Categorie Invalidă',
			'common.unitNumber' => 'Număr Unitate',
			'common.sqft' => 'mp',
			'common.propertySizeMustBeGreaterThan0' => 'Dimensiunea proprietății trebuie să fie mai mare decât zero',
			'common.whatAreTheFacility' => 'Care sunt facilitățile?',
			'common.whatAreTheAmenity' => 'Care sunt dotările?',
			'common.parkingLot' => 'Loc de Parcare',
			'common.houseType' => 'Tip de casă',
			'common.value' => 'Valoare',
			'common.unitLotSize' => 'Dimensiunea Unității / Lotului',
			'common.landSize' => 'Dimensiunea Terenului',
			'common.acres' => 'acri',
			'common.roomSize' => 'Dimensiunea camerei',
			'common.askTenantPreference' => 'Care este preferința dvs. de chiriaș?',
			'common.couple' => 'Cuplu',
			'common.describeTheProperty' => ({required String propertyType}) => 'Descrieți ${propertyType}',
			'common.adTitle' => 'Titlul Anunțului',
			'common.minimumRentalPeriod' => 'Perioada Minimă de Închiriere',
			'common.whatsappNumber' => '${_root.common.whatsapp} Număr',
			'common.hideOrDisplayEmail' => 'Ascundeți sau afișați adresa de e-mail',
			'common.thankYouForPostingProperty' => ({required String appName}) => 'Vă mulțumim că ați postat pe ${appName}!',
			'common.propertyList' => 'Listă Proprietăți',
			'common.newInviteRent' => 'Invitație Nouă de Închiriere',
			'common.rentAgreement' => 'Contract de Închiriere',
			'common.rentDetails' => 'Detalii Închiriere',
			'common.landlordRentInvitationPendingNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Notă: '), note('Vă rugăm să așteptați ca chiriașul să accepte invitația.'), ]), 
			'common.rent' => 'Chirie',
			'common.editTenant' => 'Editați Chiriașul',
			'common.addNewTenant' => 'Adăugați Chiriaș Nou',
			'common.shareInstallLink' => 'Distribuiți linkul de instalare',
			'common.tenantList' => 'Listă Chiriași',
			'common.editMaintenanceRequest' => 'Editați Cererea de Mentenanță',
			'common.addNewMaintenance' => 'Adăugați Mentenanță Nouă',
			'common.landlordId' => 'ID Proprietar',
			'common.tenantAgrementUnderReviewNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Notă '), note('Acordul dvs. este în curs de revizuire. Vă rugăm să așteptați până când proprietarul vă aprobă închirierea.'), ]), 
			'common.editReview' => 'Editați Recenzia',
			'common.writeAReview' => 'Scrieți o recenzie',
			'common.selectRating' => 'Selectați Evaluarea',
			'common.enterYourOpinion' => 'Introduceți Opinia Dvs.',
			'common.askToEnterReviewMsg' => 'Vă rugăm să introduceți un mesaj de recenzie',
			'common.pressBackAgainToExit' => 'Apăsați din nou înapoi pentru a ieși.',
			'common.selectPaymentMethod' => 'Selectați Metoda de Plată',
			'common.filter' => 'Filtru',
			'common.perMonth' => '/1 Lună',
			'common.searchHintWithAppName' => ({required String appName}) => 'Căutați orice în ${appName}...',
			'common.propertyInfo' => 'Informații Proprietate',
			'common.units' => 'Unități',
			'common.depositPeriod' => 'Perioada de Garanție',
			'common.facilitiesList' => 'Listă Facilități',
			'common.facility' => 'Facilitate',
			'common.amenity' => 'Dotare',
			'common.amenitiesList' => 'Listă Dotări',
			'common.addNewFacility' => 'Adăugați Facilitate Nouă',
			'common.editFacility' => 'Editați Facilitatea',
			'common.facilityName' => 'Numele Facilității',
			'common.amenityName' => 'Numele Dotării',
			'common.addNewAmenity' => 'Adăugați Dotare Nouă',
			'common.editAmenity' => 'Editați Dotarea',
			'common.family' => 'Familie',
			'common.lateFee' => 'Taxă de Întârziere',
			'common.lateFeeAfterDays' => '${_root.common.lateFee} După (Zile)',
			'common.propertyPricing' => ({required String propertyType}) => 'Prețuri ${propertyType}',
			'common.thankYouSoMuchYouHaveJustPublishedYourProperty' => 'Vă mulțumim mult, tocmai ați publicat proprietatea dvs.',
			'common.titleAndDescription' => 'Titlu și Descriere',
			'common.rentPricing' => 'Prețuri Chirie',
			'common.step' => 'Pas',
			'common.of' => 'DIN',
			'common.pricing' => 'Prețuri',
			'common.sameRentForAllUnit' => 'Aceeași chirie pentru toată unitatea',
			'common.unit' => 'unitate',
			'common.pleaseSelectAnUnitFirst' => 'Vă rugăm să selectați o unitate mai întâi.',
			'common.saleAmount' => 'Suma Vânzării',
			'common.selectCategory' => 'Selectați o Categorie',
			'common.pleaseSelectACategory' => 'Vă rugăm să selectați o categorie',
			'common.pleaseEnterAdTitle' => 'Vă rugăm să introduceți titlul anunțului',
			'common.addCoverPhoto' => 'Adăugați Fotografie de Copertă',
			'common.findAProperty' => 'Găsiți o proprietate',
			'common.categories' => 'Categorii',
			'common.recmmendedProperties' => 'Proprietăți Recomandate',
			'common.recentSearch' => 'Căutări Recente',
			'common.pleaseEnterYourAccountNumber' => 'Vă rugăm să introduceți numărul contului dvs.',
			'common.pleaseSelectALanguageToContinue' => 'Vă rugăm să selectați o limbă pentru a continua.',
			'common.subscribe' => 'Abonați-vă',
			'common.noFacilitiesFound' => 'Nu s-au găsit facilități!',
			'common.invalidLaborDetailsPleaseTryAgain' => 'Detalii muncitor invalide, vă rugăm să încercați din nou',
			'common.maintenanceWork' => 'Lucrare de mentenanță',
			'common.selectLabor' => 'Selectați Muncitorul',
			'common.enterMaintenanceCost' => 'Introduceți costul de mentenanță',
			'common.pleaseEnterMaintenanceCost' => 'Vă rugăm să introduceți costul de mentenanță',
			'common.writeComment' => 'Scrieți un comentariu',
			'common.maintenancePending' => 'Mentenanță în Așteptare',
			'common.yourEarnings' => 'Câștigurile Dvs.',
			'common.totalPaid' => 'Total Plătit',
			'common.linkANewBankAccount' => 'Asociați un cont bancar nou',
			'common.payoutRequest' => 'Cerere de Plată',
			'exceptions.somethingWentWrong' => 'Ceva nu a mers bine, vă rugăm să încercați din nou',
			'exceptions.noNidPassport' => 'Nu a fost furnizată nicio imagine CI/Pașaport.',
			'exceptions.noRentPropertyFound' => 'Nu a fost găsită nicio proprietate de închiriat pentru acest chiriaș.',
			'exceptions.noPropertyFoundWithKeyWord' => 'Nicio proprietate găsită!\nVă rugăm să încercați cu alte cuvinte cheie',
			'exceptions.noSubscriptionFoundRefreshPage' => 'Nu a fost găsit niciun plan de abonament!\nVă rugăm să reîmprospătați pagina și să încercați din nou.',
			'exceptions.invalidApiDataRefreshPage' => ({required String dataType}) => 'Informații ${dataType} invalide! Vă rugăm să reîmprospătați pagina și să încercați din nou.',
			'exceptions.invalidDownloadUrl' => 'URL de descărcare invalid!',
			'exceptions.failedToSaveFile' => ({required String error}) => 'Salvarea fișierului a eșuat! ${error}',
			'exceptions.errorOpeningFile' => ({required String error}) => 'Eroare la deschiderea fișierului! ${error}',
			'exceptions.noVehicleInfoProvided' => 'Nu au fost furnizate informații despre vehicul.',
			'exceptions.yourApplicationRejected' => 'Cererea Dvs. a fost respinsă',
			'exceptions.noApplicationFoundHint.template' => ({required String subject}) => 'Nicio cerere găsită!\n${subject} va fi afișată aici când va fi disponibilă.',
			'exceptions.noApplicationFoundHint.subjects.tenant' => 'Cererea Dvs.',
			'exceptions.noApplicationFoundHint.subjects.landlord' => 'Cererea Chiriașului',
			'exceptions.noPropertyFoundHint.landlordHome' => 'Nicio proprietate găsită!\nVă rugăm să încercați să adăugați o proprietate pentru a o vedea aici.',
			'exceptions.noPropertyFoundHint.tenantRecommended' => 'Nu au fost găsite Proprietăți Recomandate\nVă rugăm să încercați din nou mai târziu.',
			'exceptions.noPropertyFoundHint.tenantAllProperty' => 'Proprietățile nu sunt disponibile\nVă rugăm să încercați din nou mai târziu.',
			'exceptions.noImageProvided' => 'Nicio Imagine Furnizată',
			'exceptions.noStatusMaintenantFound.landlord' => ({required Object status}) => 'Nu a fost găsită nicio mentenanță cu starea ${status}.',
			'exceptions.noStatusMaintenantFound.tenant' => 'Nicio mentenanță găsită! Puteți crea o cerere de mentenanță pentru a o vedea aici.',
			'exceptions.noDepositFound' => 'Nicio garanție găsită!\nVă rugăm să puteți vedea garanțiile când sunt disponibile',
			'exceptions.noRentPaymentFound' => 'Nicio plată de chirie găsită!\nVă rugăm să puteți vedea plățile de chirie când sunt disponibile',
			'exceptions.transactionSummaryApiException' => 'Obținerea rezumatului tranzacției a eșuat.',
			'exceptions.noWithdrawRequestFound' => 'Nicio cerere găsită!\nVă rugăm să încercați să creați o cerere de retragere pentru a o vedea aici.',
			'exceptions.withdrawRequestNotApproved' => 'Această cerere de retragere nu a fost aprobată!.',
			'exceptions.nonZeroError' => 'Vă rugăm să introduceți o sumă validă mai mare decât zero.',
			'exceptions.minAmountError' => ({required String minValue}) => 'Suma trebuie să fie de cel puțin ${minValue}.',
			'exceptions.maxAmountError' => ({required String maxValue}) => 'Suma nu trebuie să depășească ${maxValue}.',
			'exceptions.selectPaymentMethodHint' => 'Vă rugăm să selectați mai întâi o metodă de plată.',
			'exceptions.noStatusRefundReqFound.landlord' => ({required Object status}) => 'Nicio cerere de rambursare cu starea ${status} găsită!\nPuteți vedea cererea de rambursare aici când este disponibilă.',
			'exceptions.noStatusRefundReqFound.tenant' => 'Nicio cerere de rambursare găsită! Puteți crea o cerere de rambursare pentru a o vedea aici.',
			'exceptions.refundRequestHint.inTenantList' => 'Chiriașul va aproba rambursarea când va primi banii înapoi',
			'exceptions.refundRequestHint.tenantReqSuccess' => 'Vom revizui cererea de Rambursare și o vom aproba în decurs de 24 de ore.',
			'exceptions.oneToTenRequiredField' => ({required String value}) => 'Vă rugăm să selectați numărul de ${value}',
			'exceptions.invalidDateRange' => 'Interval de date invalid.',
			'exceptions.valueMustBeGreaterThanZero' => ({required String value}) => '${value} trebuie să fie mai mare decât zero.',
			'exceptions.editProperty.rentalChange' => 'Proprietatea de închiriere se schimbă. Trebuie să fie valabilă (efectivă) doar pentru plata chiriei lunii următoare.',
			'exceptions.editProperty.deleteOnRent' => 'Proprietatea Dvs. este deja închiriată de chiriaș. Nu o puteți șterge până nu eliminați chiriașul mai întâi',
			'exceptions.editProperty.alreayRented' => 'Această proprietate este deja închiriată. Vă rugăm să încercați din nou mai târziu.\nSau puteți contacta proprietarul pentru mai multe informații.',
			'exceptions.rentInvitation.landlordNoRentInvitation' => 'Nicio invitație de închiriere găsită!\nVă rugăm să încercați să creați o invitație de închiriere pentru a o vedea aici.',
			'exceptions.rentInvitation.tenantNoRentInvitation' => 'Nicio invitație de închiriere găsită!\nPuteți vedea invitația de închiriere aici când este disponibilă.',
			'exceptions.notenantFoundList' => 'Niciun chiriaș!\nVă rugăm să încercați să adăugați un chiriaș pentru a-l vedea aici.',
			'exceptions.noFeaturesProvided' => 'Nu au fost furnizate caracteristici.',
			'exceptions.noNotificationFound' => 'Nicio notificare disponibilă.\nPuteți vedea notificarea Dvs. aici când este disponibilă.',
			'exceptions.noFacilitiesFound' => 'Nu au fost găsite facilități.',
			'exceptions.noAmenitiesFound' => 'Nu au fost găsite dotări!',
			'exceptions.noLaborFound' => 'Nu a fost găsit niciun muncitor\nVă rugăm să încercați din nou mai târziu.',
			'exceptions.areYouSureYouWantToRemoveThisUnit' => 'Sunteți sigur că doriți să eliminați această unitate?',
			'prompt.logout.title' => _root.common.logout,
			'prompt.logout.message' => 'Sunteți sigur că doriți să vă deconectați?',
			'prompt.application.rejectTitle' => 'De ce respingeți această cerere?',
			'prompt.application.applicationSent.successfully' => 'Cerere trimisă cu succes!',
			'prompt.application.applicationSent.sucessDescription' => 'Puteți vedea această cerere în lista dvs. de cereri',
			'prompt.labor.delete.title' => 'Ștergeți Muncitorul?',
			'prompt.labor.delete.description' => 'Sunteți sigur că doriți să ștergeți acest muncitor?',
			'prompt.maintenanceRequest.rejectTitle' => 'De ce este respinsă această cerere?',
			'prompt.maintenanceRequest.processTitle' => 'Sunteți sigur că doriți să Procesati această cerere de Mentenanță?',
			'prompt.maintenanceRequest.completeTitle' => 'Lucrare finalizată?',
			'prompt.withdrawMethod.deleteTitle' => 'Ștergeți Metoda de Retragere?',
			'prompt.withdrawMethod.deleteDescription' => 'Sunteți sigur că doriți să ștergeți această metodă de retragere?',
			'prompt.unsavedChanges.title' => 'Sunteți sigur că doriți să reveniți?',
			'prompt.unsavedChanges.message' => 'Câmpurile care au fost modificate nu vor fi salvate!',
			'prompt.property.delete.title' => 'Ștergeți Proprietatea?',
			'prompt.property.delete.message' => 'Sunteți sigur că doriți să ștergeți această proprietate?',
			'prompt.rentInvitation.landlordApprove.title' => 'Sunteți sigur că doriți să aprobați această închiriere?',
			'prompt.rentInvitation.landlordApprove.description' => 'Asigurați-vă că ați revizuit acordul semnat de chiriaș.',
			'prompt.rentInvitation.tenantAccept.title' => 'Sunteți sigur că doriți să acceptați această invitație?',
			'prompt.rentInvitation.tenantAccept.description' => 'Asigurați-vă că ați descărcat fișierul PDF al acordului!',
			'prompt.sessionExpired.title' => 'Sesiune expirată',
			'prompt.sessionExpired.message' => 'Sesiunea dvs. a expirat. Vă rugăm să vă conectați din nou',
			'prompt.sessionExpired.action' => 'Conectați-vă',
			'prompt.noInternet.title' => 'Fără Conexiune la Internet',
			'prompt.noInternet.message' => 'Vă rugăm să verificați conexiunea la rețeaua mobilă Wi-Fi și să încercați din nou',
			'prompt.noInternet.action' => 'Încercați Din Nou',
			'prompt.permissionHandler.title' => 'Permisiune necesară!',
			'prompt.permissionHandler.message' => 'Trebuie să acordați permisiuni în setările aplicației. Doriți să deschideți setările acum?',
			'prompt.imagePicker.title' => 'Selectați Opțiunea',
			'prompt.imagePicker.gallery' => 'Galerie',
			'prompt.imagePicker.camera' => 'Cameră',
			'prompt.verificationDialog.title' => 'Verificați E-mailul Dvs.',
			'prompt.verificationDialog.message' => 'Am trimis un e-mail cu codul de verificare',
			'prompt.verificationDialog.messageWithEmail' => ({required String? email}) => '${_root.prompt.verificationDialog.message} la ${email}',
			'prompt.notification.clearTitle' => 'Ștergeți notificările?',
			'prompt.notification.clearMessage' => 'Sunteți sigur că doriți să ștergeți toate notificările?',
			'prompt.genericDeletePrompt.title' => ({required String item}) => 'Doriți să ștergeți acest ${item}',
			'prompt.subscriptionModal.title' => 'Abonament Expirat!',
			'prompt.subscriptionModal.message' => 'Vă rugăm să vă abonați pentru a continua.',
			'form.fullName.label' => _root.common.fullName,
			'form.fullName.hint' => 'Introduceți ${_root.common.fullName}',
			'form.fullName.errors.required' => 'Vă rugăm să introduceți ${_root.common.fullName}',
			'form.email.label' => _root.common.email,
			'form.email.hint' => 'Introduceți ${_root.common.email}',
			'form.email.errors.required' => 'Vă rugăm să introduceți adresa dvs. de ${_root.common.email}',
			'form.email.errors.invalid' => '⦸ E-mail Invalid, Vă rugăm să Încercați Din Nou',
			'form.password.label' => _root.common.password,
			'form.password.hint' => '* * * * * * * *',
			'form.password.errors.required' => 'Vă rugăm să introduceți ${_root.common.password}',
			'form.password.errors.minLength' => ({required Object count}) => 'Parola trebuie să aibă cel puțin ${count} caractere!',
			'form.confirmPassword.label' => 'Confirmați ${_root.common.password}',
			'form.confirmPassword.hint' => '* * * * * * * *',
			'form.confirmPassword.errors.required' => 'Vă rugăm să introduceți ${_root.common.password}',
			'form.confirmPassword.errors.notMatched' => 'Parola de confirmare nu se potrivește!',
			'form.mobileNumber.label' => _root.common.mobileNumber,
			'form.mobileNumber.hint' => '(+60) 555-0123',
			'form.mobileNumber.errors.required' => 'Vă rugăm să introduceți ${_root.common.mobileNumber}',
			'form.address1.label' => '${_root.common.address} 1',
			'form.address1.hint' => 'Numărul casei și numele străzii',
			'form.address1.errors.required' => 'Vă rugăm să introduceți ${_root.form.address1.label}',
			'form.address2.label' => '${_root.common.address} 2',
			'form.address2.hint' => 'Apartament, suită, unitate, etc.',
			'form.address2.errors.required' => 'Vă rugăm să introduceți ${_root.form.address2.label}',
			'form.postalCode.label' => _root.common.postalCode,
			'form.postalCode.hint' => 'Introduceți ${_root.common.postalCode}',
			'form.postalCode.errors.required' => 'Vă rugăm să introduceți ${_root.common.postalCode}',
			'form.city.label' => _root.common.city,
			'form.city.hint' => 'Introduceți numele ${_root.common.city}.',
			'form.city.errors.required' => 'Vă rugăm să introduceți numele ${_root.common.city}.',
			'form.state.label' => _root.common.state,
			'form.state.hint' => 'Introduceți numele ${_root.common.state}.',
			'form.state.errors.required' => 'Vă rugăm să introduceți numele ${_root.common.state}.',
			'form.country.label' => _root.common.country,
			'form.country.hint' => 'Selectați ${_root.common.country}.',
			'form.country.errors.required' => 'Vă rugăm să selectați ${_root.common.country}',
			'form.otp.errors.required' => 'Vă rugăm să introduceți OTP-ul.',
			'form.otp.errors.invalid' => 'Vă rugăm să introduceți OTP-ul corect.',
			'form.title.label' => 'Titlu',
			'form.title.hint' => 'Introduceți titlul',
			'form.title.errors.required' => 'Vă rugăm să introduceți titlul',
			'form.date.label' => ({required String label}) => '${label}',
			'form.date.hint' => ({required String label}) => 'Selectați ${_root.form.date.label(label: label)}',
			'form.date.errors.required' => ({required String label}) => 'Vă rugăm să selectați ${_root.form.date.label(label: label)}',
			'form.reason.label' => 'Motiv',
			'form.reason.hint' => 'Introduceți motivul',
			'form.reason.errors.required' => 'Vă rugăm să introduceți motivul',
			'form.withdrawMethod.label' => _root.common.withdrawMethod,
			'form.withdrawMethod.hint' => 'Selectați ${_root.common.withdrawMethod}',
			'form.withdrawMethod.errors.required' => 'Vă rugăm să selectați ${_root.common.withdrawMethod}',
			'form.fileField.label' => ({required String label}) => '${label}',
			'form.fileField.hint' => ({required String label}) => 'Încărcați ${label}',
			'form.fileField.errors.required' => ({required String label}) => 'Vă rugăm să selectați ${label}',
			'form.note.label' => ({required String note}) => '${note}',
			'form.note.hint' => ({required String note}) => 'Introduceți ${_root.form.note.label(note: note)}',
			'form.note.errors.required' => ({required String note}) => 'Vă rugăm să introduceți ${_root.form.note.label(note: note)}',
			'form.gender.label' => _root.common.gender,
			'form.gender.hint' => 'Selectați ${_root.common.gender}',
			'form.gender.errors.required' => 'Vă rugăm să selectați ${_root.common.gender}',
			'form.anyField.label' => ({required String label}) => '${label}',
			'form.anyField.hint' => ({required String label}) => 'Introduceți ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.required' => ({required String label}) => 'Vă rugăm să introduceți ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.invalid' => ({required String label}) => 'Vă rugăm să introduceți ${_root.form.anyField.label(label: label)} valid',
			'form.anyDropdown.label' => ({required String label}) => '${label}',
			'form.anyDropdown.hint' => ({required String label}) => 'Selectați ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.required' => ({required String label}) => 'Vă rugăm să selectați ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.invalid' => ({required String label}) => 'Vă rugăm să selectați ${_root.form.anyDropdown.label(label: label)} valid',
			'action.next' => 'Următorul',
			'action.getStarted' => 'Începeți',
			'action.skip' => 'Omiteți',
			'action.select' => 'Selectați',
			'action.save' => 'Salvați',
			'action.signIn' => 'Conectați-vă',
			'action.signUp' => 'Înregistrați-vă',
			'action.kContinue' => 'Continuați',
			'action.clearAll' => 'Ștergeți Tot',
			'action.cancelRenting' => _root.common.cancelRenting,
			'action.send' => 'Trimiteți',
			'action.pay' => 'Plătiți',
			'action.remove' => 'Eliminați',
			'action.goBack' => 'Înapoi',
			'action.buyNow' => 'Cumpărați Acum',
			_ => null,
		} ?? switch (path) {
			'action.no' => 'Nu',
			'action.open' => 'Deschideți',
			'action.addProperty' => 'Adăugați Proprietate',
			'action.process' => 'Procesați',
			'action.approve' => 'Aprobați',
			'action.reject' => 'Respingeți',
			'action.viewRent' => 'Vizualizați Închirierea',
			'action.openNavigationMenu' => 'Deschideți meniul de navigare',
			'action.seeAll' => 'Vedeți Tot',
			'action.update' => 'Actualizați',
			'action.printTransaction' => 'Imprimați Tranzacția',
			'action.payoutRequest' => 'Cerere de Plată',
			'action.addNew' => '+ Adăugați Nou',
			'action.sendRequest' => 'Trimiteți Cererea',
			'action.print' => 'Imprimați',
			'action.requestForRefund' => 'Cerere de Rambursare',
			'action.previous' => 'Anteriorul',
			'action.delete' => 'Ștergeți',
			'action.applyProperty' => 'Aplicați pentru Proprietate',
			'action.viewApplication' => 'Vizualizați Cererea',
			'action.inviteTenant' => 'Invitați Chiriaș',
			'action.inviteRent' => 'Invitați la Închiriere',
			'action.cancel' => 'Anulați',
			'action.accept' => 'Acceptați',
			'action.submit' => 'Trimiteți',
			'action.yes' => 'Da',
			'action.okay' => 'OK',
			'action.confirm' => 'Confirmați',
			'action.apply' => 'Aplicați',
			'action.reset' => 'Resetați',
			'action.retry' => 'Încercați Din Nou',
			'action.viewAll' => 'Vizualizați Tot',
			'action.addMore' => 'Adăugați Mai Mult',
			'action.done' => 'Gata',
			'pages.language.appbarTitle' => '${_root.action.select} ${_root.common.language}',
			'pages.onboard.onboardData.data1.title' => 'Găsiți Proprietatea Dvs.',
			'pages.onboard.onboardData.data1.description' => 'Am făcut ca găsirea unui loc care se potrivește vieții dvs. să fie foarte ușoară — fie că este o cameră, un apartament sau o casă.',
			'pages.onboard.onboardData.data2.title' => 'Apartament în Oraș',
			'pages.onboard.onboardData.data2.description' => 'Vă economisim timp, potrivindu-vă rapid cu proprietatea perfectă înainte ca aceasta să dispară, astfel încât să vă puteți bucura de noua dvs. casă, sau listați-o pe a dvs. gratuit.',
			'pages.onboard.onboardData.data3.title' => 'Casa Dvs. Confortabilă',
			'pages.onboard.onboardData.data3.description' => 'Dacă sunteți în căutarea unui loc de locuit, aruncați o privire la casele noastre de închiriat. Avem o gamă largă de case din care să alegeți, din toată țara.',
			'pages.signIn.title' => 'Bun Venit Înapoi',
			'pages.signIn.subtitle' => 'Conectați-vă acum pentru a începe o călătorie uimitoare.',
			'pages.signIn.extra.rememberMe' => 'Reține-mă',
			'pages.signIn.extra.signUpNavigator' => ({required InlineSpanBuilder getStarted}) => TextSpan(children: [ const TextSpan(text: 'Nu aveți cont? '), getStarted(_root.action.getStarted), ]), 
			'pages.signIn.extra.forgotPassword' => '${_root.common.forgotPassword}?',
			'pages.forgotPassword.title' => 'Ați uitat parola',
			'pages.forgotPassword.subtitle' => 'Introduceți adresa dvs. de e-mail pentru a vă recupera parola.',
			'pages.otpVerification.title' => 'Verificare',
			'pages.otpVerification.subtitle' => ({required String email}) => 'Un pin de 6 cifre a fost trimis la adresa dvs. de e-mail. ${email}',
			'pages.otpVerification.extra.codeResend.codeSendIn' => ({required Object minutes, required Object seconds}) => 'Cod trimis în ${minutes}:${seconds}',
			'pages.otpVerification.extra.codeResend.resendCode' => ({required InlineSpanBuilder resendCode}) => TextSpan(children: [ const TextSpan(text: ' '), resendCode('Retrimiteți codul'), const TextSpan(text: ' '), ]), 
			'pages.resetPassword.title' => 'Resetați parola',
			'pages.resetPassword.subtitle' => 'Resetați parola pentru recuperare și conectați-vă la contul dvs.',
			'pages.resetPassword.extra.dialog.title' => 'Schimbat cu succes!',
			'pages.resetPassword.extra.dialog.subtitle' => 'Conectați-vă cu noua dvs. parolă.\n Vă redirecționăm către Conectare...',
			'pages.signUp.title' => 'Creați Un Cont',
			'pages.signUp.subtitle' => 'Înregistrați-vă acum pentru a începe o călătorie uimitoare',
			'pages.signUp.extra.signInNavigator' => ({required InlineSpanBuilder signIn}) => TextSpan(children: [ const TextSpan(text: 'Aveți un cont? '), signIn(_root.action.signIn), ]), 
			'pages.welcome.title' => 'Cine sunteți?',
			'pages.welcome.subtitle' => 'Vă rugăm să selectați opțiunea de mai jos.',
			'pages.welcome.extra.landlordTag' => 'Gestionați-vă propriile proprietăți',
			'pages.welcome.extra.tenantTag' => 'Conectați-vă la contul dvs. de închiriere',
			'pages.aboutUs.appbarTitle' => _root.common.aboutUs,
			'pages.termsAndConditions.appbarTitle' => _root.common.termsAndConditions,
			'pages.notificationList.appbarTitle' => 'Notificări',
			'pages.contactUs.appbarTitle' => _root.common.contactUs,
			'pages.contactUs.extra.messageHint' => 'Mesaj...',
			'pages.cancelRenting.appbarTitle' => _root.common.cancelRenting,
			'pages.cancelRenting.title' => 'De ce ${_root.common.cancelRenting}?',
			'pages.cancelRenting.form.reason.hint' => 'Scrieți motivul',
			'pages.cancelRenting.form.reason.errors.required' => 'Vă rugăm să introduceți motivul anulării închirierii',
			'pages.invoiceDetails.appbarTitle' => _root.common.viewDetails,
			'pages.offlinePayment.appbarTitle' => 'Plată Offline',
			'pages.offlinePayment.form.paymentNote.label' => 'Notă de Plată (${_root.common.optional})',
			'pages.offlinePayment.form.paymentNote.hint' => 'Introduceți un text...',
			'pages.offlinePayment.extra.payAmount' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Suma de Plată: '), amount, ]), 
			'pages.offlinePayment.extra.accountHolderName' => 'Numele Titularului de Cont',
			'pages.offlinePayment.extra.accountNumber' => 'Numărul de Cont',
			'pages.offlinePayment.extra.swiftCode' => 'Cod SWIFT',
			'pages.offlinePayment.extra.branch' => 'Sucursală',
			'pages.offlinePayment.extra.fileTypeHint' => ({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [ const TextSpan(text: 'Alegeți doar fișiere în format '), fileType('JPG, PNG,PDF'), const TextSpan(text: ' sau '), fileType('DOC'), const TextSpan(text: '. Dimensiunea fișierului '), fileSize('2000 KB'), ]), 
			'pages.paymentStatus.success.actionButton' => 'Vizualizați Factura',
			'pages.paymentStatus.success.title' => _root.common.thankYou,
			'pages.paymentStatus.success.description' => 'Vom revizui plata și o vom aproba în decurs de 24 de ore.',
			'pages.paymentStatus.fail.actionButton' => 'Încercați Din Nou',
			'pages.paymentStatus.fail.title' => 'Ups! Plata a Eșuat',
			'pages.paymentStatus.fail.description' => 'Tranzacția dvs. a eșuat din cauza unei erori tehnice.',
			'pages.propertyDetails.extra.landlord' => ({required InlineSpan landlordName}) => TextSpan(children: [ TextSpan(text: '${_root.common.landlord}: '), landlordName, ]), 
			'pages.propertyDetails.extra.ratingReviews' => ({required InlineSpan rating, required InlineSpanBuilder reviews}) => TextSpan(children: [ rating, const TextSpan(text: ' '), reviews(_root.common.reviews), ]), 
			'pages.propertyDetails.extra.features' => ({required InlineSpanBuilder fa}) => TextSpan(children: [ const TextSpan(text: 'Caracteristici '), fa('(Facilități și Dotări)'), ]), 
			'pages.propertyDetails.extra.selectRentalPeriod' => 'Selectați Perioada de Închiriere',
			'pages.propertyDetails.extra.writeAReview' => '+ Scrieți o recenzie',
			'pages.search.appbarTitle' => 'Căutare',
			'pages.search.extra.hint' => 'Căutați loturi, apartamente, camere...',
			'pages.search.extra.noRecentSearch' => 'Nu aveți căutări recente.',
			'pages.subscriptionPlan.appbarTitle' => 'Alegeți Planul Dvs.',
			'pages.subscriptionPlan.extra.subscriptionPaymentSuccess' => 'Plata abonamentului a fost efectuată cu succes.\nPuteți accesa acum funcțiile la care sunteți abonat.',
			'pages.landlordMaintenanceReport.totalMaintenanceCost' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Cost Total de Mentenanță: '), amount, ]), 
			'pages.landlordMaintenanceReport.maintenancePending' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}',
			'pages.landlordMaintenanceReport.maintenanceProcessing' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}',
			'pages.landlordMaintenanceReport.maintenanceCompleted' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}',
			'pages.landlordMaintenanceReport.maintenanceRejected' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}',
			'enums.propertyStatus.allProperty' => 'Toate Proprietățile',
			'enums.propertyStatus.pending' => 'În Așteptare',
			'enums.propertyStatus.active' => 'Activă',
			'enums.propertyStatus.inactive' => 'Inactivă',
			'enums.propertyStatus.rejected' => 'Respinsă',
			'enums.propertyType.rent' => 'De Închiriat',
			'enums.propertyType.sale' => 'De Vânzare',
			'enums.propertyCategory.apartment' => 'Apartament',
			'enums.propertyCategory.house' => 'Casă',
			'enums.propertyCategory.commercial' => 'Comercial',
			'enums.propertyCategory.land' => 'Teren',
			'enums.propertyCategory.room' => 'Cameră',
			'enums.propertyCategory.unitOrFlat' => 'Unitate / Apartament',
			'enums.propertyCategory.bungalow' => 'Bungalou',
			'enums.propertyCategory.plot' => 'Lot',
			'enums.applicationStatus.all' => 'Toate',
			'enums.applicationStatus.pending' => 'În Așteptare',
			'enums.applicationStatus.processing' => 'În Procesare',
			'enums.applicationStatus.approved' => 'Aprobată',
			'enums.applicationStatus.rejected' => 'Respinsă',
			'enums.myRentStatus.pending' => 'În Așteptare',
			'enums.myRentStatus.processing' => 'În Procesare',
			'enums.myRentStatus.active' => 'Activ',
			'enums.myRentStatus.expired' => 'Expirat',
			'enums.myRentStatus.cancelled' => 'Anulat',
			'enums.maintenanceStatus.pending' => 'În Așteptare',
			'enums.maintenanceStatus.processing' => 'În Procesare',
			'enums.maintenanceStatus.rejected' => 'Respinsă',
			'enums.maintenanceStatus.completed' => 'Finalizată',
			'enums.tenantProfileType.privateIndividual' => 'Persoană Fizică',
			'enums.tenantProfileType.company' => 'Companie',
			'enums.tenantType.newTenant' => 'Chiriaș Nou',
			'enums.tenantType.activeTenant' => 'Chiriaș Activ',
			'enums.tenantType.expiredTenant' => 'Chiriaș Expirat',
			'enums.paymentStatus.all' => 'Toate',
			'enums.paymentStatus.pending' => 'În Așteptare',
			'enums.paymentStatus.paid' => 'Plătită',
			'enums.paymentStatus.unpaid' => 'Neplătită',
			'enums.paymentStatus.rejected' => 'Respinsă',
			'enums.paymentStatus.refund' => 'Rambursare',
			'enums.paymentOptions.onlinePayment' => 'Plată Online',
			'enums.paymentOptions.offlinePayment' => 'Plată Offline',
			'enums.paymentType.securityDeposit' => 'Garanție',
			'enums.paymentType.rentPayment' => 'Plată Chirie',
			'enums.paymentType.subscription' => 'Abonament',
			'enums.gender.male' => 'Masculin',
			'enums.gender.female' => 'Feminin',
			'enums.gender.other' => 'Altele',
			'enums.ecRelation.wife' => 'Soție',
			'enums.ecRelation.parent' => 'Părinte',
			'enums.ecRelation.friend' => 'Prieten',
			'enums.ecRelation.brother' => 'Frate',
			'enums.ecRelation.sister' => 'Soră',
			'enums.ecRelation.child' => 'Copil',
			'enums.vehicleType.car' => 'Mașină',
			'enums.vehicleType.motorcycles' => 'Motociclete',
			'enums.vehicleType.lorry' => 'Camion',
			'enums.sortBy.lowToHigh' => 'De la Mic la Mare',
			'enums.sortBy.highToLow' => 'De la Mare la Mic',
			'enums.residentialType.flat' => 'Apartament',
			'enums.residentialType.apartment' => 'Apartament',
			'enums.residentialType.condominium' => 'Condominiu',
			'enums.residentialType.serviceResidence' => 'Reședință cu Servicii',
			'enums.residentialType.studio' => 'Garsonieră',
			'enums.residentialType.duplex' => 'Duplex',
			'enums.residentialType.townhouseCondo' => 'Casă înșiruită/Condominiu',
			'enums.residentialType.condo' => 'Condominiu / Reședință cu Servicii / Penthouse',
			'enums.residentialType.house' => 'Case',
			'enums.residentialType.shoplot' => 'Spațiu Comercial',
			'enums.residentialType.sharing' => 'Cameră/Apartament la Comun',
			'enums.residentialType.others' => 'Altele',
			'enums.floorRange.high' => 'Superior',
			'enums.floorRange.medium' => 'Mediu',
			'enums.floorRange.low' => 'Inferior',
			'enums.furnishings.fullyFurnished' => 'Complet Mobilat',
			'enums.furnishings.partiallyFurnished' => 'Parțial Mobilat',
			'enums.furnishings.notFurnished' => 'Nemobilat',
			'enums.commercialPropertyType.officeSpace' => 'Spațiu de Birouri',
			'enums.commercialPropertyType.retailSpace' => 'Spațiu de Vânzare cu Amănuntul',
			'enums.commercialPropertyType.shopLot' => 'Spațiu Comercial',
			'enums.commercialPropertyType.warehouseFactory' => 'Depozit / Fabrică',
			'enums.commercialPropertyType.hotelResort' => 'Hotel / Complex Turistic',
			'enums.commercialPropertyType.sofo' => 'Sofo',
			'enums.commercialPropertyType.soho' => 'Soho',
			'enums.commercialPropertyType.sovo' => 'Sovo',
			'enums.commercialPropertyType.others' => 'Altele',
			'enums.landPropertyType.residential' => 'Rezidențial',
			'enums.landPropertyType.industrial' => 'Industrial',
			'enums.landPropertyType.agricultural' => 'Agricol',
			'enums.landPropertyType.commercial' => 'Comercial',
			'enums.landPropertyType.mixedDevelopment' => 'Dezvoltare Mixtă',
			'enums.landPropertyType.others' => 'Altele',
			'enums.minimumRentalPeriod.sixMonths' => '6 Luni',
			'enums.minimumRentalPeriod.oneYear' => '1 An',
			'enums.minimumRentalPeriod.oneAndHalfYears' => '1.5 Ani',
			'enums.minimumRentalPeriod.twoYears' => '2 Ani',
			'enums.minimumRentalPeriod.twoAndHalfYears' => '2.5 Ani',
			'enums.dropdownDateFilter.daily' => 'Zilnic',
			'enums.dropdownDateFilter.weekly' => 'Săptămânal',
			'enums.dropdownDateFilter.monthly' => 'Lunar',
			'enums.dropdownDateFilter.yearly' => 'Anual',
			'enums.dropdownDateFilter.custom' => 'Personalizat',
			'enums.bungalowType.modern' => 'Modern',
			'enums.bungalowType.cottage' => 'Vila',
			'enums.bungalowType.luxury' => 'De Lux',
			'enums.bungalowType.ecoSmart' => 'Eco / Inteligent',
			'enums.bungalowType.beachSide' => 'Lângă Plajă',
			'enums.bungalowType.others' => 'Altele',
			_ => null,
		};
	}
}
