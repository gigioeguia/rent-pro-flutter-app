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
class TranslationsDa with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsDa({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.da,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <da>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsDa _root = this; // ignore: unused_field

	@override 
	TranslationsDa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsDa(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$da common = _Translations$common$da._(_root);
	@override late final _Translations$exceptions$da exceptions = _Translations$exceptions$da._(_root);
	@override late final _Translations$prompt$da prompt = _Translations$prompt$da._(_root);
	@override late final _Translations$form$da form = _Translations$form$da._(_root);
	@override late final _Translations$action$da action = _Translations$action$da._(_root);
	@override late final _Translations$pages$da pages = _Translations$pages$da._(_root);
	@override late final _Translations$enums$da enums = _Translations$enums$da._(_root);
}

// Path: common
class _Translations$common$da implements Translations$common$en {
	_Translations$common$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get profile => 'Profil';
	@override String get language => 'Sprog';
	@override String get subscriptionPlan => 'Abonnementsplan';
	@override String get contactUs => 'Kontakt os';
	@override String get termsAndConditions => 'Vilkår og betingelser';
	@override String get aboutUs => 'Om os';
	@override String get logout => 'Log ud';
	@override String get editProfile => 'Rediger profil';
	@override String get fullName => 'Fulde navn';
	@override String get email => 'E-mail';
	@override String get mobileNumber => 'Mobilnummer';
	@override String get address => 'Adresse';
	@override String get postalCode => 'Postnummer';
	@override String get city => 'By';
	@override String get country => 'Land';
	@override String get state => 'Stat/Region';
	@override String get password => 'Adgangskode';
	@override String get forgotPassword => 'Glemt adgangskode';
	@override String get tenant => 'Lejer';
	@override String get landlord => 'Udlejer';
	@override String get cancelRenting => 'Annuller lejemål';
	@override String get startDate => 'Startdato';
	@override String get endDate => 'Slutdato';
	@override String get fromDate => 'Fra dato';
	@override String get toDate => 'Til dato';
	@override String get online => 'Online';
	@override String get bankList => 'Bankliste';
	@override String get withdrawMethod => 'Udbetalingsmetode';
	@override String get uploadPaymentReceipt => 'Upload betalingskvittering';
	@override TextSpan offlinePaymentNote({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [
		const TextSpan(text: 'Bemærk: '),
		note('Betalingen kræver manuel godkendelse af administratoren inden for'),
		const TextSpan(text: ' '),
		duraion('24~48 timer.'),
	]);
	@override String get reviews => 'Anmeldelser';
	@override String get description => 'Beskrivelse';
	@override String get about => 'Om';
	@override String get propertyTypes => 'Ejendomstyper';
	@override String get features => 'Funktioner';
	@override String get floorPlans => 'Plantegninger';
	@override String get buildingDetails => 'Bygningsdetaljer';
	@override String get buildingName => 'Bygningsnavn';
	@override String get propertyAddress => 'Ejendomsadresse';
	@override String get completionYear => 'Færdiggørelsesår';
	@override String get lotNumber => 'Grundnummer';
	@override String get residentialType => 'Boligtype';
	@override String get furnishings => 'Møblering';
	@override String get floorRange => 'Etageområde';
	@override String get bedrooms => 'Soveværelser';
	@override String get bathrooms => 'Badeværelser';
	@override String get propertySize => 'Ejendomsstørrelse';
	@override String get rentalPeriod => 'Lejeperiode';
	@override String get securityDeposit => 'Depositum';
	@override String get utilityBill => 'Forbrugsregning';
	@override String get facilities => 'Faciliteter';
	@override String get amenities => 'Bekvemmeligheder';
	@override String get expiringReason => 'Udløbsårsag';
	@override String get tenantDetails => 'Lejerdetaljer';
	@override String get typeOfTenant => 'Type lejer';
	@override String get tenantName => 'Lejers navn';
	@override String get nidPassport => 'NID/Pas';
	@override String get nidPassportId => '${_root.common.nidPassport} ID';
	@override String get tenantId => 'Lejer ID';
	@override String get dateOfBirth => 'Fødselsdato';
	@override String get gender => 'Køn';
	@override String get nominee => 'Fuldmægtig';
	@override String get name => 'Navn';
	@override String get optional => 'Valgfrit';
	@override String get nomineeName => '${_root.common.nominee} ${_root.common.name}';
	@override String get nomineeEmail => '${_root.common.nominee} ${_root.common.email}';
	@override late final _Translations$common$nomineeMobile$da nomineeMobile = _Translations$common$nomineeMobile$da._(_root);
	@override String get emergencyContact => 'Nødkontakt';
	@override String get relation => 'Forhold';
	@override String get relationWith => '${_root.common.relation} med';
	@override String get relationWithYou => '${_root.common.relationWith} dig';
	@override String get company => 'Firma';
	@override String get companyName => '${_root.common.company} ${_root.common.name}';
	@override String get companySSMNo => '${_root.common.company} CVR-nr.';
	@override String get workplace => 'Arbejdsplads';
	@override String get officePhoneNo => 'Kontortelefonnummer';
	@override String get officeMobileNo => 'Kontor ${_root.common.mobileNumber}';
	@override String get vehicle => 'Køretøj';
	@override late final _Translations$common$vehiclesInfo$da vehiclesInfo = _Translations$common$vehiclesInfo$da._(_root);
	@override String get vehiclesType => '${_root.common.vehicle} Type';
	@override late final _Translations$common$vehicleRegistrationNo$da vehicleRegistrationNo = _Translations$common$vehicleRegistrationNo$da._(_root);
	@override String get vehicleBrand => '${_root.common.vehicle} Mærke';
	@override String get rentProperty => 'Udlej ejendom';
	@override String get propertyDetails => 'Ejendomsdetaljer';
	@override String get propertyId => 'Ejendoms ID';
	@override String get propertyType => 'Ejendomstype';
	@override String get propertyName => 'Ejendomsnavn';
	@override String get paymentDetails => 'Betalingsdetaljer';
	@override String get monthlyRent => 'Månedlig husleje';
	@override String get thisMonthPayment => 'Denne måneds betaling';
	@override String get totalPaidRent => 'Samlet betalt husleje';
	@override String get dueRent => 'Skyldig husleje';
	@override String get rentStartDate => 'Leje ${_root.common.startDate}';
	@override String get rentEndDate => 'Leje ${_root.common.endDate}';
	@override String get status => 'Status';
	@override String get rentAgreementPdf => 'Lejekontrakt PDF';
	@override String get noFile => 'Ingen fil';
	@override String get tenantImageOp => 'Lejerbillede ${_root.common.optional}';
	@override String get addNewVechicle => 'Tilføj nyt køretøj';
	@override String get uploadNidPassport => 'Upload NID/Pas';
	@override String get nidPassportUploadNote => 'Kun billedfiler accepteres. Filgrænse op til 2.5 MB.';
	@override String get search => 'Søg';
	@override String get sortBy => 'Sorter efter';
	@override String get subscription => 'Abonnement';
	@override String get downloading => 'Downloader...';
	@override String get downloadSuccess => 'Filen er downloadet!';
	@override String get addPropertyBannerTitle => 'Ønsker du at leje din ejendom ud?';
	@override String get application => 'Ansøgning';
	@override String get tenantHasPaidDeposit => 'Lejer har betalt depositum.';
	@override String get askProcessingRentApplication => 'Er du sikker på, at du vil behandle denne anmodning om udlejning af ejendom?';
	@override String get dateAndTime => 'Dato og tid';
	@override String get applicationDetails => 'Ansøgningsdetaljer';
	@override String get depositStatus => 'Depositionsstatus';
	@override String get uploadRentAgreement => 'Upload lejekontrakt';
	@override String get uploadFilePDF => 'Upload fil (PDF)';
	@override String get askSelectRentAgreement => 'Vælg venligst en aftaledokumentfil.';
	@override String get landlordRentAgreementPDF => 'Udlejers lejekontrakt PDF';
	@override String get tenantRentAgreementPDF => 'Lejers lejekontrakt PDF';
	@override TextSpan landlordApplicationApproveNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Bemærk: '),
		note('Godkend kun ansøgningen efter at lejeren har foretaget en depositumsbetaling.'),
	]);
	@override String get reasonOfRejection => 'Årsag til afvisning';
	@override String get youveRejectedThisApplication => 'Du har afvist denne ansøgning';
	@override String get landlordDetails => 'Udlejerdetaljer';
	@override String get landlordName => 'Udlejers navn';
	@override String get downloadRentAgreement => 'Download lejekontrakt';
	@override TextSpan acceptTermsConditions({required InlineSpanBuilder toc}) => TextSpan(children: [
		const TextSpan(text: 'Accepter '),
		toc('Vilkår og betingelser'),
	]);
	@override TextSpan tenantAgreementSignNote1({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Bemærk: '),
		note('Download og læs venligst aftalen. Send den underskrevne aftale til udlejeren via WhatsApp eller e-mail.'),
	]);
	@override TextSpan tenantAgreementSignNote2({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Bemærk: '),
		note('Udlejeren godkender ansøgningen, når lejeren har betalt depositum, forbrugsregning og en måneds forudbetalt husleje.'),
	]);
	@override TextSpan completeRentAgreementPdf({required InlineSpanBuilder complete}) => TextSpan(children: [
		const TextSpan(text: 'Lejekontrakt (PDF) '),
		complete('Fuldstændig aftale'),
	]);
	@override TextSpan tenantApplicationDepositNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Bemærk : '),
		note('Udlejeren godkender ansøgningen, når lejeren har betalt depositum, forbrugsregning og en måneds forudbetalt husleje.'),
	]);
	@override String get whatsapp => 'Whatsapp';
	@override String get applicationList => 'Ansøgningsliste';
	@override String get viewDetails => 'Se detaljer';
	@override String get searchHint => '${_root.common.search}...';
	@override String get home => 'Hjem';
	@override String get dashboard => 'Dashboard';
	@override String get tenants => 'Lejere';
	@override String get maintenance => 'Vedligeholdelse';
	@override String get maintenanceList => 'Vedligeholdelsesliste';
	@override String get maintenanceReport => 'Vedligeholdelsesrapport';
	@override String get labor => 'Arbejdskraft';
	@override String get applications => 'Ansøgninger';
	@override String get rentInvitation => 'Lejeinvitation';
	@override String get payment => 'Betaling';
	@override String get rentPayment => 'Huslejebetaling';
	@override String get depositUtilityPayment => 'Depositum & Forbrugsbetaling';
	@override String get refundRequest => 'Anmodning om tilbagebetaling';
	@override String get withdrawRequest => 'Anmodning om udbetaling';
	@override String get myProperty => 'Min ejendom';
	@override String get myRent => 'Mit lejemål';
	@override String get wishlist => 'Ønskeliste';
	@override String get properties => 'Ejendomme';
	@override String get allProperties => 'Alle ejendomme';
	@override String get totalPropery => 'Samlet antal ejendomme';
	@override String get occupied => 'Beboet';
	@override String get vacant => 'Ledig';
	@override String get accounting => 'Regnskab';
	@override String get totalIncome => 'Samlet indkomst';
	@override String get totalExpense => 'Samlet udgift';
	@override String get currentBalance => 'Nuværende saldo';
	@override String get totalWithdrawal => 'Samlet (udbetaling)';
	@override String get totalProperties => 'Samlet antal ejendomme';
	@override String get totalTenant => 'Samlet antal lejere';
	@override String get totalRentPaid => 'Samlet betalt husleje';
	@override String get totalRentDue => 'Samlet skyldig husleje';
	@override String get totalApplication => 'Samlet antal ansøgninger';
	@override String get pendingApplication => 'Afventende ansøgning';
	@override String get processingApplication => 'Behandler ansøgning';
	@override String get approveApplication => 'Godkend ansøgning';
	@override String get rejectApplication => 'Afvis ansøgning';
	@override String get maintenanceCost => 'Vedligeholdelsesomkostninger';
	@override String get transactionSummary => 'Transaktionsoversigt';
	@override String get maintenanceRequest => 'Vedligeholdelsesanmodning';
	@override String get notifications => 'Notifikationer';
	@override String get myProperties => 'Mine ejendomme';
	@override String get recommendationProperties => 'Anbefalede ejendomme';
	@override String get laborList => 'Arbejdskraftsliste';
	@override String get addLabor => 'Tilføj arbejdskraft';
	@override String get laborDetails => 'Arbejdskraftdetaljer';
	@override String get laborSalary => 'Arbejdsløn';
	@override String get editLabor => 'Rediger arbejdskraft';
	@override String get addNewLabor => 'Tilføj ny arbejdskraft';
	@override String get enterAmount => 'Indtast beløb';
	@override String get maintenanceDetails => 'Vedligeholdelsesdetaljer';
	@override String get laborName => 'Arbejdskrafts navn';
	@override String get comment => 'Kommentar';
	@override String get image => 'Billede';
	@override String get complete => 'Fuldfør';
	@override String get details => 'Detaljer';
	@override String get title => 'Titel';
	@override String get date => 'Dato';
	@override String get reason => 'Årsag';
	@override String get edit => 'Rediger';
	@override String get property => 'Ejendom';
	@override String get completeYourProfile => 'Fuldfør din profil';
	@override String get profileImage => 'Profilbillede';
	@override String get imagePickHint => 'Kun JPEG & PNG billede med maks. størrelse på 120x120 pixels.';
	@override String get invoiceId => 'Faktura ID';
	@override String get depositAmount => 'Depositumsbeløb';
	@override String get landlordPhone => 'Udlejers telefon';
	@override String get rentalAdvance => 'Leje (forudbetaling)';
	@override String get totalAmount => 'Totalbeløb';
	@override String get rentAmount => 'Huslejebeløb';
	@override String get adminCharge => 'Administrationsgebyr';
	@override String get editAccount => 'Rediger konto';
	@override String get addNewAccount => 'Tilføj ny konto';
	@override String get transactionId => 'Transaktions ID';
	@override String get transactionType => 'Transaktionstype';
	@override String get requestDate => 'Anmodningsdato';
	@override String get amount => 'Beløb';
	@override String get fee => 'Gebyr';
	@override String get paymentStatus => 'Betalingsstatus';
	@override String get generatedTime => 'Genereret tid';
	@override TextSpan systemGeneratedReportHint({required InlineSpan appName}) => TextSpan(children: [
		const TextSpan(text: 'Dette er en systemgenereret rapport fra '),
		appName,
	]);
	@override String get withdrawHistory => 'Udbetalingshistorik';
	@override String get history => 'Historik';
	@override String get withdrawAmount => 'Udbetalingsbeløb';
	@override String get availableBalance => 'Tilgængelig saldo';
	@override String get withdrawCharge => 'Udbetalingsgebyr';
	@override String get paymentMethod => 'Betalingsmetode';
	@override String get requestSendSuccess => 'Anmodning sendt!';
	@override String get paymentReceiptSubmitSuccess => 'Betalingskvittering indsendt.';
	@override String get refundReason => 'Årsag til tilbagebetaling';
	@override String get note => 'Bemærkning';
	@override String get refundReceiveSuccess => 'Tilbagebetaling modtaget.';
	@override String get downloadPaymentReceipt => 'Download betalingskvittering';
	@override String get invoice => 'Faktura';
	@override String get selectPropertyToSeeInvoice => 'Vælg ejendom for at se fakturanummeret...';
	@override String get bankAccName => 'Bankkontonavn';
	@override String get bankName => 'Banknavn';
	@override String get bankAccNum => 'Bankkontonummer';
	@override String get thankYou => 'Tak!';
	@override String get basicInfo => 'Grundlæggende information';
	@override String get descriptionPricing => 'Beskrivelse og prissætning';
	@override String get contact => 'Kontakt';
	@override String get photos => 'Billeder';
	@override String get successfullySubmitted => 'Indsendt!';
	@override String get editProperty => 'Rediger ejendom';
	@override String get addNewProperty => 'Tilføj ny ejendom';
	@override String get propertyManageRequestSuccess => 'Din annonce er indsendt til gennemgang.';
	@override String get postAnotherProperty => 'Slå endnu en ejendom op';
	@override String get browseYourProperty => 'Gennemse din ejendom';
	@override TextSpan stepIndicator({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [
		const TextSpan(text: 'Trin '),
		step,
		const TextSpan(text: ' af '),
		totalSteps,
	]);
	@override String get whatWouldYouLikeToPost => 'Hvad vil du gerne slå op?';
	@override String get category => 'Kategori';
	@override String get invalidCategory => 'Ugyldig kategori';
	@override String get unitNumber => 'Enhedsnummer';
	@override String get sqft => 'kvm.';
	@override String get propertySizeMustBeGreaterThan0 => 'Ejendomsstørrelsen skal være større end nul';
	@override String get whatAreTheFacility => 'Hvad er faciliteterne?';
	@override String get whatAreTheAmenity => 'Hvad er bekvemmelighederne?';
	@override String get parkingLot => 'Parkeringsplads';
	@override String get houseType => 'Hustype';
	@override String get value => 'Værdi';
	@override String get unitLotSize => 'Enheds- / Grundstørrelse';
	@override String get landSize => 'Grundstørrelse';
	@override String get acres => 'acre(s)';
	@override String get roomSize => 'Værelsesstørrelse';
	@override String get askTenantPreference => 'Hvad er din lejerpræference?';
	@override String get couple => 'Par';
	@override String describeTheProperty({required String propertyType}) => 'Beskriv ${propertyType}';
	@override String get adTitle => 'Annoncetitel';
	@override String get minimumRentalPeriod => 'Minimum lejeperiode';
	@override String get whatsappNumber => '${_root.common.whatsapp} Nummer';
	@override String get hideOrDisplayEmail => 'Skjul eller vis e-mailadresse';
	@override String thankYouForPostingProperty({required String appName}) => 'Tak for dit opslag på ${appName}!';
	@override String get propertyList => 'Ejendomsliste';
	@override String get newInviteRent => 'Ny lejeinvitation';
	@override String get rentAgreement => 'Lejekontrakt';
	@override String get rentDetails => 'Lejedetaljer';
	@override TextSpan landlordRentInvitationPendingNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Bemærk: '),
		note('Vent venligst på at lejeren accepterer invitationen.'),
	]);
	@override String get rent => 'Leje';
	@override String get editTenant => 'Rediger lejer';
	@override String get addNewTenant => 'Tilføj ny lejer';
	@override String get shareInstallLink => 'Del installationslink';
	@override String get tenantList => 'Lejerliste';
	@override String get editMaintenanceRequest => 'Rediger vedligeholdelsesanmodning';
	@override String get addNewMaintenance => 'Tilføj ny vedligeholdelse';
	@override String get landlordId => 'Udlejer ID';
	@override TextSpan tenantAgrementUnderReviewNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Bemærk '),
		note('Din aftale er under gennemgang. Vent venligst, indtil udlejeren godkender din leje.'),
	]);
	@override String get editReview => 'Rediger anmeldelse';
	@override String get writeAReview => 'Skriv en anmeldelse';
	@override String get selectRating => 'Vælg bedømmelse';
	@override String get enterYourOpinion => 'Indtast din mening';
	@override String get askToEnterReviewMsg => 'Indtast venligst en anmeldelsesbesked';
	@override String get pressBackAgainToExit => 'Tryk tilbage igen for at afslutte.';
	@override String get selectPaymentMethod => 'Vælg betalingsmetode';
	@override String get filter => 'Filter';
	@override String get perMonth => '/1 måned';
	@override String searchHintWithAppName({required String appName}) => 'Søg efter alt i ${appName}...';
	@override String get propertyInfo => 'Ejendomsinfo';
	@override String get units => 'Enheder';
	@override String get depositPeriod => 'Depositumsperiode';
	@override String get facilitiesList => 'Facilitetsliste';
	@override String get facility => 'Facilitet';
	@override String get amenity => 'Bekvemmelighed';
	@override String get amenitiesList => 'Bekvemmeligheder Liste';
	@override String get addNewFacility => 'Tilføj ny facilitet';
	@override String get editFacility => 'Rediger facilitet';
	@override String get facilityName => 'Facilitetsnavn';
	@override String get amenityName => 'Bekvemmelighedsnavn';
	@override String get addNewAmenity => 'Tilføj ny bekvemmelighed';
	@override String get editAmenity => 'Rediger bekvemmelighed';
	@override String get family => 'Familie';
	@override String get lateFee => 'Rykkergebyr';
	@override String get lateFeeAfterDays => '${_root.common.lateFee} efter (dage)';
	@override String propertyPricing({required String propertyType}) => '${propertyType} Prissætning';
	@override String get thankYouSoMuchYouHaveJustPublishedYourProperty => 'Tusind tak, du har netop offentliggjort din ejendom';
	@override String get titleAndDescription => 'Titel og beskrivelse';
	@override String get rentPricing => 'Lejepris';
	@override String get step => 'Trin';
	@override String get of => 'AF';
	@override String get pricing => 'Prissætning';
	@override String get sameRentForAllUnit => 'Samme leje for alle enheder';
	@override String get unit => 'enhed';
	@override String get pleaseSelectAnUnitFirst => 'Vælg venligst en enhed først.';
	@override String get saleAmount => 'Salgsbeløb';
	@override String get selectCategory => 'Vælg en kategori';
	@override String get pleaseSelectACategory => 'Vælg venligst en kategori';
	@override String get pleaseEnterAdTitle => 'Indtast venligst annoncetitel';
	@override String get addCoverPhoto => 'Tilføj forsidebillede';
	@override String get findAProperty => 'Find en ejendom';
	@override String get categories => 'Kategorier';
	@override String get recmmendedProperties => 'Anbefalede ejendomme';
	@override String get recentSearch => 'Seneste søgning';
	@override String get pleaseEnterYourAccountNumber => 'Indtast venligst dit kontonummer.';
	@override String get pleaseSelectALanguageToContinue => 'Vælg venligst et sprog for at fortsætte.';
	@override String get subscribe => 'Abonnér';
	@override String get noFacilitiesFound => 'Ingen faciliteter fundet!';
	@override String get invalidLaborDetailsPleaseTryAgain => 'Ugyldige arbejdsdetaljer, prøv venligst igen';
	@override String get maintenanceWork => 'Vedligeholdelsesarbejde';
	@override String get selectLabor => 'Vælg arbejdskraft';
	@override String get enterMaintenanceCost => 'Indtast vedligeholdelsesomkostninger';
	@override String get pleaseEnterMaintenanceCost => 'Indtast venligst vedligeholdelsesomkostninger';
	@override String get writeComment => 'Skriv kommentar';
	@override String get maintenancePending => 'Vedligeholdelse afventer';
	@override String get yourEarnings => 'Din indtjening';
	@override String get totalPaid => 'Samlet betalt';
	@override String get linkANewBankAccount => 'Opret forbindelse til en ny bankkonto';
	@override String get payoutRequest => 'Anmodning om udbetaling';
}

// Path: exceptions
class _Translations$exceptions$da implements Translations$exceptions$en {
	_Translations$exceptions$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get somethingWentWrong => 'Noget gik galt, prøv venligst igen';
	@override String get noNidPassport => 'Intet NID/Pas billede angivet.';
	@override String get noRentPropertyFound => 'Ingen lejeejendom fundet for denne lejer.';
	@override String get noPropertyFoundWithKeyWord => 'Ingen ejendom fundet!\nPrøv venligst med forskellige søgeord';
	@override String get noSubscriptionFoundRefreshPage => 'Ingen abonnementsplan fundet!\nOpdater siden og prøv igen.';
	@override String invalidApiDataRefreshPage({required String dataType}) => 'Ugyldig ${dataType} info! Opdater siden og prøv igen.';
	@override String get invalidDownloadUrl => 'Ugyldig download-url!';
	@override String failedToSaveFile({required String error}) => 'Kunne ikke gemme filen! ${error}';
	@override String errorOpeningFile({required String error}) => 'Fejl ved åbning af filen! ${error}';
	@override String get noVehicleInfoProvided => 'Ingen køretøjsinformation angivet.';
	@override String get yourApplicationRejected => 'Din ansøgning er blevet afvist';
	@override late final _Translations$exceptions$noApplicationFoundHint$da noApplicationFoundHint = _Translations$exceptions$noApplicationFoundHint$da._(_root);
	@override late final _Translations$exceptions$noPropertyFoundHint$da noPropertyFoundHint = _Translations$exceptions$noPropertyFoundHint$da._(_root);
	@override String get noImageProvided => 'Intet billede angivet';
	@override late final _Translations$exceptions$noStatusMaintenantFound$da noStatusMaintenantFound = _Translations$exceptions$noStatusMaintenantFound$da._(_root);
	@override String get noDepositFound => 'Intet depositum fundet!\nDu kan se depositummerne, når de er tilgængelige';
	@override String get noRentPaymentFound => 'Ingen huslejebetaling fundet!\nDu kan se huslejebetalingerne, når de er tilgængelige';
	@override String get transactionSummaryApiException => 'Kunne ikke hente transaktionsoversigt.';
	@override String get noWithdrawRequestFound => 'Ingen anmodning fundet!\nPrøv venligst at oprette en udbetalingsanmodning for at se den her.';
	@override String get withdrawRequestNotApproved => 'Denne udbetalingsanmodning er ikke blevet godkendt!.';
	@override String get nonZeroError => 'Indtast venligst et gyldigt beløb større end nul.';
	@override String minAmountError({required String minValue}) => 'Beløbet skal være mindst ${minValue}.';
	@override String maxAmountError({required String maxValue}) => 'Beløbet må ikke overstige ${maxValue}.';
	@override String get selectPaymentMethodHint => 'Vælg venligst en betalingsmetode først.';
	@override late final _Translations$exceptions$noStatusRefundReqFound$da noStatusRefundReqFound = _Translations$exceptions$noStatusRefundReqFound$da._(_root);
	@override late final _Translations$exceptions$refundRequestHint$da refundRequestHint = _Translations$exceptions$refundRequestHint$da._(_root);
	@override String oneToTenRequiredField({required String value}) => 'Vælg venligst antallet af ${value}';
	@override String get invalidDateRange => 'Ugyldig datointerval.';
	@override String valueMustBeGreaterThanZero({required String value}) => '${value} skal være større end nul.';
	@override late final _Translations$exceptions$editProperty$da editProperty = _Translations$exceptions$editProperty$da._(_root);
	@override late final _Translations$exceptions$rentInvitation$da rentInvitation = _Translations$exceptions$rentInvitation$da._(_root);
	@override String get notenantFoundList => 'Ingen lejere!\nPrøv venligst at tilføje en lejer for at se den her.';
	@override String get noFeaturesProvided => 'Ingen funktioner angivet.';
	@override String get noNotificationFound => 'Ingen notifikationer tilgængelige.\nDu kan se dine notifikationer her, når de er tilgængelige.';
	@override String get noFacilitiesFound => 'Ingen faciliteter fundet.';
	@override String get noAmenitiesFound => 'Ingen bekvemmeligheder fundet!';
	@override String get noLaborFound => 'Ingen arbejdskraft fundet\nPrøv venligst igen senere.';
	@override String get areYouSureYouWantToRemoveThisUnit => 'Er du sikker på, at du vil fjerne denne enhed?';
}

// Path: prompt
class _Translations$prompt$da implements Translations$prompt$en {
	_Translations$prompt$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$logout$da logout = _Translations$prompt$logout$da._(_root);
	@override late final _Translations$prompt$application$da application = _Translations$prompt$application$da._(_root);
	@override late final _Translations$prompt$labor$da labor = _Translations$prompt$labor$da._(_root);
	@override late final _Translations$prompt$maintenanceRequest$da maintenanceRequest = _Translations$prompt$maintenanceRequest$da._(_root);
	@override late final _Translations$prompt$withdrawMethod$da withdrawMethod = _Translations$prompt$withdrawMethod$da._(_root);
	@override late final _Translations$prompt$unsavedChanges$da unsavedChanges = _Translations$prompt$unsavedChanges$da._(_root);
	@override late final _Translations$prompt$property$da property = _Translations$prompt$property$da._(_root);
	@override late final _Translations$prompt$rentInvitation$da rentInvitation = _Translations$prompt$rentInvitation$da._(_root);
	@override late final _Translations$prompt$sessionExpired$da sessionExpired = _Translations$prompt$sessionExpired$da._(_root);
	@override late final _Translations$prompt$noInternet$da noInternet = _Translations$prompt$noInternet$da._(_root);
	@override late final _Translations$prompt$permissionHandler$da permissionHandler = _Translations$prompt$permissionHandler$da._(_root);
	@override late final _Translations$prompt$imagePicker$da imagePicker = _Translations$prompt$imagePicker$da._(_root);
	@override late final _Translations$prompt$verificationDialog$da verificationDialog = _Translations$prompt$verificationDialog$da._(_root);
	@override late final _Translations$prompt$notification$da notification = _Translations$prompt$notification$da._(_root);
	@override late final _Translations$prompt$genericDeletePrompt$da genericDeletePrompt = _Translations$prompt$genericDeletePrompt$da._(_root);
	@override late final _Translations$prompt$subscriptionModal$da subscriptionModal = _Translations$prompt$subscriptionModal$da._(_root);
}

// Path: form
class _Translations$form$da implements Translations$form$en {
	_Translations$form$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$fullName$da fullName = _Translations$form$fullName$da._(_root);
	@override late final _Translations$form$email$da email = _Translations$form$email$da._(_root);
	@override late final _Translations$form$password$da password = _Translations$form$password$da._(_root);
	@override late final _Translations$form$confirmPassword$da confirmPassword = _Translations$form$confirmPassword$da._(_root);
	@override late final _Translations$form$mobileNumber$da mobileNumber = _Translations$form$mobileNumber$da._(_root);
	@override late final _Translations$form$address1$da address1 = _Translations$form$address1$da._(_root);
	@override late final _Translations$form$address2$da address2 = _Translations$form$address2$da._(_root);
	@override late final _Translations$form$postalCode$da postalCode = _Translations$form$postalCode$da._(_root);
	@override late final _Translations$form$city$da city = _Translations$form$city$da._(_root);
	@override late final _Translations$form$state$da state = _Translations$form$state$da._(_root);
	@override late final _Translations$form$country$da country = _Translations$form$country$da._(_root);
	@override late final _Translations$form$otp$da otp = _Translations$form$otp$da._(_root);
	@override late final _Translations$form$title$da title = _Translations$form$title$da._(_root);
	@override late final _Translations$form$date$da date = _Translations$form$date$da._(_root);
	@override late final _Translations$form$reason$da reason = _Translations$form$reason$da._(_root);
	@override late final _Translations$form$withdrawMethod$da withdrawMethod = _Translations$form$withdrawMethod$da._(_root);
	@override late final _Translations$form$fileField$da fileField = _Translations$form$fileField$da._(_root);
	@override late final _Translations$form$note$da note = _Translations$form$note$da._(_root);
	@override late final _Translations$form$gender$da gender = _Translations$form$gender$da._(_root);
	@override late final _Translations$form$anyField$da anyField = _Translations$form$anyField$da._(_root);
	@override late final _Translations$form$anyDropdown$da anyDropdown = _Translations$form$anyDropdown$da._(_root);
}

// Path: action
class _Translations$action$da implements Translations$action$en {
	_Translations$action$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get next => 'Næste';
	@override String get getStarted => 'Kom i gang';
	@override String get skip => 'Spring over';
	@override String get select => 'Vælg';
	@override String get save => 'Gem';
	@override String get signIn => 'Log ind';
	@override String get signUp => 'Tilmeld';
	@override String get kContinue => 'Fortsæt';
	@override String get clearAll => 'Ryd alt';
	@override String get cancelRenting => _root.common.cancelRenting;
	@override String get send => 'Send';
	@override String get pay => 'Betal';
	@override String get remove => 'Fjern';
	@override String get goBack => 'Gå tilbage';
	@override String get buyNow => 'Køb nu';
	@override String get no => 'Nej';
	@override String get open => 'Åbn';
	@override String get addProperty => 'Tilføj ejendom';
	@override String get process => 'Behandl';
	@override String get approve => 'Godkend';
	@override String get reject => 'Afvis';
	@override String get viewRent => 'Se lejemål';
	@override String get openNavigationMenu => 'Åbn navigationsmenu';
	@override String get seeAll => 'Se alle';
	@override String get update => 'Opdater';
	@override String get printTransaction => 'Udskriv transaktion';
	@override String get payoutRequest => 'Anmodning om udbetaling';
	@override String get addNew => '+ Tilføj ny';
	@override String get sendRequest => 'Send anmodning';
	@override String get print => 'Udskriv';
	@override String get requestForRefund => 'Anmod om tilbagebetaling';
	@override String get previous => 'Forrige';
	@override String get delete => 'Slet';
	@override String get applyProperty => 'Ansøg om ejendom';
	@override String get viewApplication => 'Se ansøgning';
	@override String get inviteTenant => 'Inviter lejer';
	@override String get inviteRent => 'Inviter til leje';
	@override String get cancel => 'Annuller';
	@override String get accept => 'Accepter';
	@override String get submit => 'Indsend';
	@override String get yes => 'Ja';
	@override String get okay => 'Okay';
	@override String get confirm => 'Bekræft';
	@override String get apply => 'Anvend';
	@override String get reset => 'Nulstil';
	@override String get retry => 'Prøv igen';
	@override String get viewAll => 'Se alle';
	@override String get addMore => 'Tilføj mere';
	@override String get done => 'Færdig';
}

// Path: pages
class _Translations$pages$da implements Translations$pages$en {
	_Translations$pages$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$language$da language = _Translations$pages$language$da._(_root);
	@override late final _Translations$pages$onboard$da onboard = _Translations$pages$onboard$da._(_root);
	@override late final _Translations$pages$signIn$da signIn = _Translations$pages$signIn$da._(_root);
	@override late final _Translations$pages$forgotPassword$da forgotPassword = _Translations$pages$forgotPassword$da._(_root);
	@override late final _Translations$pages$otpVerification$da otpVerification = _Translations$pages$otpVerification$da._(_root);
	@override late final _Translations$pages$resetPassword$da resetPassword = _Translations$pages$resetPassword$da._(_root);
	@override late final _Translations$pages$signUp$da signUp = _Translations$pages$signUp$da._(_root);
	@override late final _Translations$pages$welcome$da welcome = _Translations$pages$welcome$da._(_root);
	@override late final _Translations$pages$aboutUs$da aboutUs = _Translations$pages$aboutUs$da._(_root);
	@override late final _Translations$pages$termsAndConditions$da termsAndConditions = _Translations$pages$termsAndConditions$da._(_root);
	@override late final _Translations$pages$notificationList$da notificationList = _Translations$pages$notificationList$da._(_root);
	@override late final _Translations$pages$contactUs$da contactUs = _Translations$pages$contactUs$da._(_root);
	@override late final _Translations$pages$cancelRenting$da cancelRenting = _Translations$pages$cancelRenting$da._(_root);
	@override late final _Translations$pages$invoiceDetails$da invoiceDetails = _Translations$pages$invoiceDetails$da._(_root);
	@override late final _Translations$pages$offlinePayment$da offlinePayment = _Translations$pages$offlinePayment$da._(_root);
	@override late final _Translations$pages$paymentStatus$da paymentStatus = _Translations$pages$paymentStatus$da._(_root);
	@override late final _Translations$pages$propertyDetails$da propertyDetails = _Translations$pages$propertyDetails$da._(_root);
	@override late final _Translations$pages$search$da search = _Translations$pages$search$da._(_root);
	@override late final _Translations$pages$subscriptionPlan$da subscriptionPlan = _Translations$pages$subscriptionPlan$da._(_root);
	@override late final _Translations$pages$landlordMaintenanceReport$da landlordMaintenanceReport = _Translations$pages$landlordMaintenanceReport$da._(_root);
}

// Path: enums
class _Translations$enums$da implements Translations$enums$en {
	_Translations$enums$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$enums$propertyStatus$da propertyStatus = _Translations$enums$propertyStatus$da._(_root);
	@override late final _Translations$enums$propertyType$da propertyType = _Translations$enums$propertyType$da._(_root);
	@override late final _Translations$enums$propertyCategory$da propertyCategory = _Translations$enums$propertyCategory$da._(_root);
	@override late final _Translations$enums$applicationStatus$da applicationStatus = _Translations$enums$applicationStatus$da._(_root);
	@override late final _Translations$enums$myRentStatus$da myRentStatus = _Translations$enums$myRentStatus$da._(_root);
	@override late final _Translations$enums$maintenanceStatus$da maintenanceStatus = _Translations$enums$maintenanceStatus$da._(_root);
	@override late final _Translations$enums$tenantProfileType$da tenantProfileType = _Translations$enums$tenantProfileType$da._(_root);
	@override late final _Translations$enums$tenantType$da tenantType = _Translations$enums$tenantType$da._(_root);
	@override late final _Translations$enums$paymentStatus$da paymentStatus = _Translations$enums$paymentStatus$da._(_root);
	@override late final _Translations$enums$paymentOptions$da paymentOptions = _Translations$enums$paymentOptions$da._(_root);
	@override late final _Translations$enums$paymentType$da paymentType = _Translations$enums$paymentType$da._(_root);
	@override late final _Translations$enums$gender$da gender = _Translations$enums$gender$da._(_root);
	@override late final _Translations$enums$ecRelation$da ecRelation = _Translations$enums$ecRelation$da._(_root);
	@override late final _Translations$enums$vehicleType$da vehicleType = _Translations$enums$vehicleType$da._(_root);
	@override late final _Translations$enums$sortBy$da sortBy = _Translations$enums$sortBy$da._(_root);
	@override late final _Translations$enums$residentialType$da residentialType = _Translations$enums$residentialType$da._(_root);
	@override late final _Translations$enums$floorRange$da floorRange = _Translations$enums$floorRange$da._(_root);
	@override late final _Translations$enums$furnishings$da furnishings = _Translations$enums$furnishings$da._(_root);
	@override late final _Translations$enums$commercialPropertyType$da commercialPropertyType = _Translations$enums$commercialPropertyType$da._(_root);
	@override late final _Translations$enums$landPropertyType$da landPropertyType = _Translations$enums$landPropertyType$da._(_root);
	@override late final _Translations$enums$minimumRentalPeriod$da minimumRentalPeriod = _Translations$enums$minimumRentalPeriod$da._(_root);
	@override late final _Translations$enums$dropdownDateFilter$da dropdownDateFilter = _Translations$enums$dropdownDateFilter$da._(_root);
	@override late final _Translations$enums$bungalowType$da bungalowType = _Translations$enums$bungalowType$da._(_root);
}

// Path: common.nomineeMobile
class _Translations$common$nomineeMobile$da implements Translations$common$nomineeMobile$en {
	_Translations$common$nomineeMobile$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get short => '${_root.common.nominee} Mob. Nr.';
	@override String get full => '${_root.common.nominee} ${_root.common.mobileNumber}';
}

// Path: common.vehiclesInfo
class _Translations$common$vehiclesInfo$da implements Translations$common$vehiclesInfo$en {
	_Translations$common$vehiclesInfo$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get plain => 'Køretøjsinformation';
	@override String get optional => 'Køretøjsinformation (${_root.common.optional})';
}

// Path: common.vehicleRegistrationNo
class _Translations$common$vehicleRegistrationNo$da implements Translations$common$vehicleRegistrationNo$en {
	_Translations$common$vehicleRegistrationNo$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get normal => 'Køretøjets registreringsnummer';
	@override String get short => 'Registreringsnr.';
	@override String get alt => 'Nummerplade nr.';
}

// Path: exceptions.noApplicationFoundHint
class _Translations$exceptions$noApplicationFoundHint$da implements Translations$exceptions$noApplicationFoundHint$en {
	_Translations$exceptions$noApplicationFoundHint$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String template({required String subject}) => 'Ingen ansøgning fundet!\n${subject} vises her, når den er tilgængelig.';
	@override late final _Translations$exceptions$noApplicationFoundHint$subjects$da subjects = _Translations$exceptions$noApplicationFoundHint$subjects$da._(_root);
}

// Path: exceptions.noPropertyFoundHint
class _Translations$exceptions$noPropertyFoundHint$da implements Translations$exceptions$noPropertyFoundHint$en {
	_Translations$exceptions$noPropertyFoundHint$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get landlordHome => 'Ingen ejendom fundet!\nPrøv venligst at tilføje en ejendom for at se den her.';
	@override String get tenantRecommended => 'Ingen anbefalede ejendomme fundet\nPrøv venligst igen senere.';
	@override String get tenantAllProperty => 'Ejendomme er ikke tilgængelige\nPrøv venligst igen senere.';
}

// Path: exceptions.noStatusMaintenantFound
class _Translations$exceptions$noStatusMaintenantFound$da implements Translations$exceptions$noStatusMaintenantFound$en {
	_Translations$exceptions$noStatusMaintenantFound$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Ingen ${status} vedligeholdelse fundet.';
	@override String get tenant => 'Ingen vedligeholdelse fundet! Du kan oprette en vedligeholdelsesanmodning for at se den her.';
}

// Path: exceptions.noStatusRefundReqFound
class _Translations$exceptions$noStatusRefundReqFound$da implements Translations$exceptions$noStatusRefundReqFound$en {
	_Translations$exceptions$noStatusRefundReqFound$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Ingen ${status} anmodning om tilbagebetaling fundet!\nDu kan se anmodninger om tilbagebetaling her, når de er tilgængelige.';
	@override String get tenant => 'Ingen anmodning om tilbagebetaling fundet!\nDu kan oprette en anmodning om tilbagebetaling for at se den her.';
}

// Path: exceptions.refundRequestHint
class _Translations$exceptions$refundRequestHint$da implements Translations$exceptions$refundRequestHint$en {
	_Translations$exceptions$refundRequestHint$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get inTenantList => 'Lejer godkender tilbagebetalingen, når han har fået pengene tilbage';
	@override String get tenantReqSuccess => 'Vi vil gennemgå anmodningen om tilbagebetaling og godkende den inden for 24 timer.';
}

// Path: exceptions.editProperty
class _Translations$exceptions$editProperty$da implements Translations$exceptions$editProperty$en {
	_Translations$exceptions$editProperty$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get rentalChange => 'Lejeejendommen ændres. Det må kun være gyldigt (effektivt) for næste måneds huslejebetaling.';
	@override String get deleteOnRent => 'Din ejendom er allerede lejet ud. Kan ikke slette den, før lejeren fjernes først';
	@override String get alreayRented => 'Denne ejendom er allerede udlejet. Prøv venligst igen senere.\nEller du kan kontakte udlejeren for mere information.';
}

// Path: exceptions.rentInvitation
class _Translations$exceptions$rentInvitation$da implements Translations$exceptions$rentInvitation$en {
	_Translations$exceptions$rentInvitation$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get landlordNoRentInvitation => 'Ingen lejeinvitation fundet!\nPrøv venligst at oprette en lejeinvitation for at se den her.';
	@override String get tenantNoRentInvitation => 'Ingen lejeinvitation fundet!\nDu kan se lejeinvitationer her, når de er tilgængelige.';
}

// Path: prompt.logout
class _Translations$prompt$logout$da implements Translations$prompt$logout$en {
	_Translations$prompt$logout$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => _root.common.logout;
	@override String get message => 'Er du sikker på, at du vil logge ud?';
}

// Path: prompt.application
class _Translations$prompt$application$da implements Translations$prompt$application$en {
	_Translations$prompt$application$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Hvorfor afviser du denne ansøgning?';
	@override late final _Translations$prompt$application$applicationSent$da applicationSent = _Translations$prompt$application$applicationSent$da._(_root);
}

// Path: prompt.labor
class _Translations$prompt$labor$da implements Translations$prompt$labor$en {
	_Translations$prompt$labor$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$labor$delete$da delete = _Translations$prompt$labor$delete$da._(_root);
}

// Path: prompt.maintenanceRequest
class _Translations$prompt$maintenanceRequest$da implements Translations$prompt$maintenanceRequest$en {
	_Translations$prompt$maintenanceRequest$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Hvorfor afvises denne anmodning?';
	@override String get processTitle => 'Er du sikker på, at du vil behandle denne vedligeholdelsesanmodning?';
	@override String get completeTitle => 'Arbejde fuldført?';
}

// Path: prompt.withdrawMethod
class _Translations$prompt$withdrawMethod$da implements Translations$prompt$withdrawMethod$en {
	_Translations$prompt$withdrawMethod$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get deleteTitle => 'Slet udbetalingsmetode?';
	@override String get deleteDescription => 'Er du sikker på, at du vil slette denne udbetalingsmetode?';
}

// Path: prompt.unsavedChanges
class _Translations$prompt$unsavedChanges$da implements Translations$prompt$unsavedChanges$en {
	_Translations$prompt$unsavedChanges$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Er du sikker på, at du vil gå tilbage?';
	@override String get message => 'Felter, der er ændret, gemmes ikke!';
}

// Path: prompt.property
class _Translations$prompt$property$da implements Translations$prompt$property$en {
	_Translations$prompt$property$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$property$delete$da delete = _Translations$prompt$property$delete$da._(_root);
}

// Path: prompt.rentInvitation
class _Translations$prompt$rentInvitation$da implements Translations$prompt$rentInvitation$en {
	_Translations$prompt$rentInvitation$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$rentInvitation$landlordApprove$da landlordApprove = _Translations$prompt$rentInvitation$landlordApprove$da._(_root);
	@override late final _Translations$prompt$rentInvitation$tenantAccept$da tenantAccept = _Translations$prompt$rentInvitation$tenantAccept$da._(_root);
}

// Path: prompt.sessionExpired
class _Translations$prompt$sessionExpired$da implements Translations$prompt$sessionExpired$en {
	_Translations$prompt$sessionExpired$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Session udløbet';
	@override String get message => 'Din session er udløbet. Log venligst ind igen';
	@override String get action => 'Log ind';
}

// Path: prompt.noInternet
class _Translations$prompt$noInternet$da implements Translations$prompt$noInternet$en {
	_Translations$prompt$noInternet$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ingen internetforbindelse';
	@override String get message => 'Tjek venligst din Wi-Fi eller mobilnetværksforbindelse og prøv igen';
	@override String get action => 'Prøv igen';
}

// Path: prompt.permissionHandler
class _Translations$prompt$permissionHandler$da implements Translations$prompt$permissionHandler$en {
	_Translations$prompt$permissionHandler$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tilladelse påkrævet!';
	@override String get message => 'Du skal give tilladelser i appindstillingerne. Vil du åbne indstillingerne nu?';
}

// Path: prompt.imagePicker
class _Translations$prompt$imagePicker$da implements Translations$prompt$imagePicker$en {
	_Translations$prompt$imagePicker$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vælg mulighed';
	@override String get gallery => 'Galleri';
	@override String get camera => 'Kamera';
}

// Path: prompt.verificationDialog
class _Translations$prompt$verificationDialog$da implements Translations$prompt$verificationDialog$en {
	_Translations$prompt$verificationDialog$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bekræft din e-mail';
	@override String get message => 'Vi har sendt en bekræftelseskode-e-mail';
	@override String messageWithEmail({required String? email}) => '${_root.prompt.verificationDialog.message} til ${email}';
}

// Path: prompt.notification
class _Translations$prompt$notification$da implements Translations$prompt$notification$en {
	_Translations$prompt$notification$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get clearTitle => 'Ryd notifikationer?';
	@override String get clearMessage => 'Er du sikker på, at du vil rydde alle notifikationer?';
}

// Path: prompt.genericDeletePrompt
class _Translations$prompt$genericDeletePrompt$da implements Translations$prompt$genericDeletePrompt$en {
	_Translations$prompt$genericDeletePrompt$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String title({required String item}) => 'Vil du slette denne ${item}';
}

// Path: prompt.subscriptionModal
class _Translations$prompt$subscriptionModal$da implements Translations$prompt$subscriptionModal$en {
	_Translations$prompt$subscriptionModal$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Abonnement udløbet!';
	@override String get message => 'Abonnér venligst for at fortsætte.';
}

// Path: form.fullName
class _Translations$form$fullName$da implements Translations$form$fullName$en {
	_Translations$form$fullName$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.fullName;
	@override String get hint => 'Indtast ${_root.common.fullName}';
	@override late final _Translations$form$fullName$errors$da errors = _Translations$form$fullName$errors$da._(_root);
}

// Path: form.email
class _Translations$form$email$da implements Translations$form$email$en {
	_Translations$form$email$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.email;
	@override String get hint => 'Indtast din ${_root.common.email}';
	@override late final _Translations$form$email$errors$da errors = _Translations$form$email$errors$da._(_root);
}

// Path: form.password
class _Translations$form$password$da implements Translations$form$password$en {
	_Translations$form$password$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.password;
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$password$errors$da errors = _Translations$form$password$errors$da._(_root);
}

// Path: form.confirmPassword
class _Translations$form$confirmPassword$da implements Translations$form$confirmPassword$en {
	_Translations$form$confirmPassword$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get label => 'Bekræft ${_root.common.password}';
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$confirmPassword$errors$da errors = _Translations$form$confirmPassword$errors$da._(_root);
}

// Path: form.mobileNumber
class _Translations$form$mobileNumber$da implements Translations$form$mobileNumber$en {
	_Translations$form$mobileNumber$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.mobileNumber;
	@override String get hint => '(+60) 555-0123';
	@override late final _Translations$form$mobileNumber$errors$da errors = _Translations$form$mobileNumber$errors$da._(_root);
}

// Path: form.address1
class _Translations$form$address1$da implements Translations$form$address1$en {
	_Translations$form$address1$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 1';
	@override String get hint => 'Husnummer og gadenavn';
	@override late final _Translations$form$address1$errors$da errors = _Translations$form$address1$errors$da._(_root);
}

// Path: form.address2
class _Translations$form$address2$da implements Translations$form$address2$en {
	_Translations$form$address2$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 2';
	@override String get hint => 'Lejlighed, suite, enhed osv.';
	@override late final _Translations$form$address2$errors$da errors = _Translations$form$address2$errors$da._(_root);
}

// Path: form.postalCode
class _Translations$form$postalCode$da implements Translations$form$postalCode$en {
	_Translations$form$postalCode$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.postalCode;
	@override String get hint => 'Indtast ${_root.common.postalCode}';
	@override late final _Translations$form$postalCode$errors$da errors = _Translations$form$postalCode$errors$da._(_root);
}

// Path: form.city
class _Translations$form$city$da implements Translations$form$city$en {
	_Translations$form$city$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.city;
	@override String get hint => 'Indtast ${_root.common.city} navn.';
	@override late final _Translations$form$city$errors$da errors = _Translations$form$city$errors$da._(_root);
}

// Path: form.state
class _Translations$form$state$da implements Translations$form$state$en {
	_Translations$form$state$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.state;
	@override String get hint => 'Indtast ${_root.common.state} navn.';
	@override late final _Translations$form$state$errors$da errors = _Translations$form$state$errors$da._(_root);
}

// Path: form.country
class _Translations$form$country$da implements Translations$form$country$en {
	_Translations$form$country$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.country;
	@override String get hint => 'Vælg ${_root.common.country}.';
	@override late final _Translations$form$country$errors$da errors = _Translations$form$country$errors$da._(_root);
}

// Path: form.otp
class _Translations$form$otp$da implements Translations$form$otp$en {
	_Translations$form$otp$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$otp$errors$da errors = _Translations$form$otp$errors$da._(_root);
}

// Path: form.title
class _Translations$form$title$da implements Translations$form$title$en {
	_Translations$form$title$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get label => 'Titel';
	@override String get hint => 'Indtast titel';
	@override late final _Translations$form$title$errors$da errors = _Translations$form$title$errors$da._(_root);
}

// Path: form.date
class _Translations$form$date$da implements Translations$form$date$en {
	_Translations$form$date$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Vælg ${_root.form.date.label(label: label)}';
	@override late final _Translations$form$date$errors$da errors = _Translations$form$date$errors$da._(_root);
}

// Path: form.reason
class _Translations$form$reason$da implements Translations$form$reason$en {
	_Translations$form$reason$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get label => 'Årsag';
	@override String get hint => 'Indtast årsag';
	@override late final _Translations$form$reason$errors$da errors = _Translations$form$reason$errors$da._(_root);
}

// Path: form.withdrawMethod
class _Translations$form$withdrawMethod$da implements Translations$form$withdrawMethod$en {
	_Translations$form$withdrawMethod$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.withdrawMethod;
	@override String get hint => 'Vælg ${_root.common.withdrawMethod}';
	@override late final _Translations$form$withdrawMethod$errors$da errors = _Translations$form$withdrawMethod$errors$da._(_root);
}

// Path: form.fileField
class _Translations$form$fileField$da implements Translations$form$fileField$en {
	_Translations$form$fileField$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Upload ${label}';
	@override late final _Translations$form$fileField$errors$da errors = _Translations$form$fileField$errors$da._(_root);
}

// Path: form.note
class _Translations$form$note$da implements Translations$form$note$en {
	_Translations$form$note$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String label({required String note}) => '${note}';
	@override String hint({required String note}) => 'Indtast ${_root.form.note.label(note: note)}';
	@override late final _Translations$form$note$errors$da errors = _Translations$form$note$errors$da._(_root);
}

// Path: form.gender
class _Translations$form$gender$da implements Translations$form$gender$en {
	_Translations$form$gender$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.gender;
	@override String get hint => 'Vælg ${_root.common.gender}';
	@override late final _Translations$form$gender$errors$da errors = _Translations$form$gender$errors$da._(_root);
}

// Path: form.anyField
class _Translations$form$anyField$da implements Translations$form$anyField$en {
	_Translations$form$anyField$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Indtast ${_root.form.anyField.label(label: label)}';
	@override late final _Translations$form$anyField$errors$da errors = _Translations$form$anyField$errors$da._(_root);
}

// Path: form.anyDropdown
class _Translations$form$anyDropdown$da implements Translations$form$anyDropdown$en {
	_Translations$form$anyDropdown$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Vælg ${_root.form.anyDropdown.label(label: label)}';
	@override late final _Translations$form$anyDropdown$errors$da errors = _Translations$form$anyDropdown$errors$da._(_root);
}

// Path: pages.language
class _Translations$pages$language$da implements Translations$pages$language$en {
	_Translations$pages$language$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => '${_root.action.select} ${_root.common.language}';
}

// Path: pages.onboard
class _Translations$pages$onboard$da implements Translations$pages$onboard$en {
	_Translations$pages$onboard$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$da onboardData = _Translations$pages$onboard$onboardData$da._(_root);
}

// Path: pages.signIn
class _Translations$pages$signIn$da implements Translations$pages$signIn$en {
	_Translations$pages$signIn$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Velkommen tilbage';
	@override String get subtitle => 'Log ind nu for at begynde en fantastisk rejse.';
	@override late final _Translations$pages$signIn$extra$da extra = _Translations$pages$signIn$extra$da._(_root);
}

// Path: pages.forgotPassword
class _Translations$pages$forgotPassword$da implements Translations$pages$forgotPassword$en {
	_Translations$pages$forgotPassword$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Glemt adgangskode';
	@override String get subtitle => 'Indtast din e-mailadresse for at gendanne din adgangskode.';
}

// Path: pages.otpVerification
class _Translations$pages$otpVerification$da implements Translations$pages$otpVerification$en {
	_Translations$pages$otpVerification$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Verifikation';
	@override String subtitle({required String email}) => '6-cifret pinkode er sendt til din e-mailadresse. ${email}';
	@override late final _Translations$pages$otpVerification$extra$da extra = _Translations$pages$otpVerification$extra$da._(_root);
}

// Path: pages.resetPassword
class _Translations$pages$resetPassword$da implements Translations$pages$resetPassword$en {
	_Translations$pages$resetPassword$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nulstil adgangskode';
	@override String get subtitle => 'Nulstil din adgangskode for at gendanne og logge ind på din konto';
	@override late final _Translations$pages$resetPassword$extra$da extra = _Translations$pages$resetPassword$extra$da._(_root);
}

// Path: pages.signUp
class _Translations$pages$signUp$da implements Translations$pages$signUp$en {
	_Translations$pages$signUp$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Opret en konto';
	@override String get subtitle => 'Tilmeld dig nu for at begynde en fantastisk rejse';
	@override late final _Translations$pages$signUp$extra$da extra = _Translations$pages$signUp$extra$da._(_root);
}

// Path: pages.welcome
class _Translations$pages$welcome$da implements Translations$pages$welcome$en {
	_Translations$pages$welcome$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hvem er du?';
	@override String get subtitle => 'Vælg venligst muligheden nedenfor.';
	@override late final _Translations$pages$welcome$extra$da extra = _Translations$pages$welcome$extra$da._(_root);
}

// Path: pages.aboutUs
class _Translations$pages$aboutUs$da implements Translations$pages$aboutUs$en {
	_Translations$pages$aboutUs$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.aboutUs;
}

// Path: pages.termsAndConditions
class _Translations$pages$termsAndConditions$da implements Translations$pages$termsAndConditions$en {
	_Translations$pages$termsAndConditions$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.termsAndConditions;
}

// Path: pages.notificationList
class _Translations$pages$notificationList$da implements Translations$pages$notificationList$en {
	_Translations$pages$notificationList$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Notifikationer';
}

// Path: pages.contactUs
class _Translations$pages$contactUs$da implements Translations$pages$contactUs$en {
	_Translations$pages$contactUs$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.contactUs;
	@override late final _Translations$pages$contactUs$extra$da extra = _Translations$pages$contactUs$extra$da._(_root);
}

// Path: pages.cancelRenting
class _Translations$pages$cancelRenting$da implements Translations$pages$cancelRenting$en {
	_Translations$pages$cancelRenting$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.cancelRenting;
	@override String get title => 'Hvorfor ${_root.common.cancelRenting}?';
	@override late final _Translations$pages$cancelRenting$form$da form = _Translations$pages$cancelRenting$form$da._(_root);
}

// Path: pages.invoiceDetails
class _Translations$pages$invoiceDetails$da implements Translations$pages$invoiceDetails$en {
	_Translations$pages$invoiceDetails$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.viewDetails;
}

// Path: pages.offlinePayment
class _Translations$pages$offlinePayment$da implements Translations$pages$offlinePayment$en {
	_Translations$pages$offlinePayment$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Offline betaling';
	@override late final _Translations$pages$offlinePayment$form$da form = _Translations$pages$offlinePayment$form$da._(_root);
	@override late final _Translations$pages$offlinePayment$extra$da extra = _Translations$pages$offlinePayment$extra$da._(_root);
}

// Path: pages.paymentStatus
class _Translations$pages$paymentStatus$da implements Translations$pages$paymentStatus$en {
	_Translations$pages$paymentStatus$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$paymentStatus$success$da success = _Translations$pages$paymentStatus$success$da._(_root);
	@override late final _Translations$pages$paymentStatus$fail$da fail = _Translations$pages$paymentStatus$fail$da._(_root);
}

// Path: pages.propertyDetails
class _Translations$pages$propertyDetails$da implements Translations$pages$propertyDetails$en {
	_Translations$pages$propertyDetails$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$propertyDetails$extra$da extra = _Translations$pages$propertyDetails$extra$da._(_root);
}

// Path: pages.search
class _Translations$pages$search$da implements Translations$pages$search$en {
	_Translations$pages$search$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Søg';
	@override late final _Translations$pages$search$extra$da extra = _Translations$pages$search$extra$da._(_root);
}

// Path: pages.subscriptionPlan
class _Translations$pages$subscriptionPlan$da implements Translations$pages$subscriptionPlan$en {
	_Translations$pages$subscriptionPlan$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Vælg din plan';
	@override late final _Translations$pages$subscriptionPlan$extra$da extra = _Translations$pages$subscriptionPlan$extra$da._(_root);
}

// Path: pages.landlordMaintenanceReport
class _Translations$pages$landlordMaintenanceReport$da implements Translations$pages$landlordMaintenanceReport$en {
	_Translations$pages$landlordMaintenanceReport$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override TextSpan totalMaintenanceCost({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Samlede vedligeholdelsesomkostninger: '),
		amount,
	]);
	@override String get maintenancePending => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}';
	@override String get maintenanceProcessing => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}';
	@override String get maintenanceCompleted => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}';
	@override String get maintenanceRejected => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}';
}

// Path: enums.propertyStatus
class _Translations$enums$propertyStatus$da implements Translations$enums$propertyStatus$en {
	_Translations$enums$propertyStatus$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get allProperty => 'Alle ejendomme';
	@override String get pending => 'Afventer';
	@override String get active => 'Aktiv';
	@override String get inactive => 'Inaktiv';
	@override String get rejected => 'Afvist';
}

// Path: enums.propertyType
class _Translations$enums$propertyType$da implements Translations$enums$propertyType$en {
	_Translations$enums$propertyType$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get rent => 'Leje';
	@override String get sale => 'Salg';
}

// Path: enums.propertyCategory
class _Translations$enums$propertyCategory$da implements Translations$enums$propertyCategory$en {
	_Translations$enums$propertyCategory$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get apartment => 'Lejlighed';
	@override String get house => 'Hus';
	@override String get commercial => 'Erhverv';
	@override String get land => 'Grund';
	@override String get room => 'Værelse';
	@override String get unitOrFlat => 'Enhed / Lejlighed';
	@override String get bungalow => 'Bungalow';
	@override String get plot => 'Parcel';
}

// Path: enums.applicationStatus
class _Translations$enums$applicationStatus$da implements Translations$enums$applicationStatus$en {
	_Translations$enums$applicationStatus$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get all => 'Alle';
	@override String get pending => 'Afventer';
	@override String get processing => 'Behandles';
	@override String get approved => 'Godkendt';
	@override String get rejected => 'Afvist';
}

// Path: enums.myRentStatus
class _Translations$enums$myRentStatus$da implements Translations$enums$myRentStatus$en {
	_Translations$enums$myRentStatus$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get pending => 'Afventer';
	@override String get processing => 'Behandles';
	@override String get active => 'Aktiv';
	@override String get expired => 'Udløbet';
	@override String get cancelled => 'Annulleret';
}

// Path: enums.maintenanceStatus
class _Translations$enums$maintenanceStatus$da implements Translations$enums$maintenanceStatus$en {
	_Translations$enums$maintenanceStatus$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get pending => 'Afventer';
	@override String get processing => 'Behandles';
	@override String get rejected => 'Afvist';
	@override String get completed => 'Fuldført';
}

// Path: enums.tenantProfileType
class _Translations$enums$tenantProfileType$da implements Translations$enums$tenantProfileType$en {
	_Translations$enums$tenantProfileType$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get privateIndividual => 'Privat (Individuel)';
	@override String get company => 'Firma';
}

// Path: enums.tenantType
class _Translations$enums$tenantType$da implements Translations$enums$tenantType$en {
	_Translations$enums$tenantType$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get newTenant => 'Ny lejer';
	@override String get activeTenant => 'Aktiv lejer';
	@override String get expiredTenant => 'Udløbet lejer';
}

// Path: enums.paymentStatus
class _Translations$enums$paymentStatus$da implements Translations$enums$paymentStatus$en {
	_Translations$enums$paymentStatus$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get all => 'Alle';
	@override String get pending => 'Afventer';
	@override String get paid => 'Betalt';
	@override String get unpaid => 'Ubetalt';
	@override String get rejected => 'Afvist';
	@override String get refund => 'Tilbagebetaling';
}

// Path: enums.paymentOptions
class _Translations$enums$paymentOptions$da implements Translations$enums$paymentOptions$en {
	_Translations$enums$paymentOptions$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get onlinePayment => 'Online betaling';
	@override String get offlinePayment => 'Offline betaling';
}

// Path: enums.paymentType
class _Translations$enums$paymentType$da implements Translations$enums$paymentType$en {
	_Translations$enums$paymentType$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get securityDeposit => 'Depositum';
	@override String get rentPayment => 'Huslejebetaling';
	@override String get subscription => 'Abonnement';
}

// Path: enums.gender
class _Translations$enums$gender$da implements Translations$enums$gender$en {
	_Translations$enums$gender$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get male => 'Mand';
	@override String get female => 'Kvinde';
	@override String get other => 'Andet';
}

// Path: enums.ecRelation
class _Translations$enums$ecRelation$da implements Translations$enums$ecRelation$en {
	_Translations$enums$ecRelation$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get wife => 'Kone';
	@override String get parent => 'Forælder';
	@override String get friend => 'Ven';
	@override String get brother => 'Bror';
	@override String get sister => 'Søster';
	@override String get child => 'Barn';
}

// Path: enums.vehicleType
class _Translations$enums$vehicleType$da implements Translations$enums$vehicleType$en {
	_Translations$enums$vehicleType$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get car => 'Bil';
	@override String get motorcycles => 'Motorcykler';
	@override String get lorry => 'Lastbil';
}

// Path: enums.sortBy
class _Translations$enums$sortBy$da implements Translations$enums$sortBy$en {
	_Translations$enums$sortBy$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get lowToHigh => 'Lav til høj';
	@override String get highToLow => 'Høj til lav';
}

// Path: enums.residentialType
class _Translations$enums$residentialType$da implements Translations$enums$residentialType$en {
	_Translations$enums$residentialType$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get flat => 'Lejlighed';
	@override String get apartment => 'Ejerlejlighed';
	@override String get condominium => 'Ejerlejlighed';
	@override String get serviceResidence => 'Servicebolig';
	@override String get studio => 'Studiolejlighed';
	@override String get duplex => 'Dobbelthus';
	@override String get townhouseCondo => 'Rækkehus Ejerlejlighed';
	@override String get condo => 'Ejerlejlighed / Servicebolig / Penthouse';
	@override String get house => 'Huse';
	@override String get shoplot => 'Butikslokale';
	@override String get sharing => 'Deling af hus / lejlighed';
	@override String get others => 'Andre';
}

// Path: enums.floorRange
class _Translations$enums$floorRange$da implements Translations$enums$floorRange$en {
	_Translations$enums$floorRange$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get high => 'Høj';
	@override String get medium => 'Medium';
	@override String get low => 'Lav';
}

// Path: enums.furnishings
class _Translations$enums$furnishings$da implements Translations$enums$furnishings$en {
	_Translations$enums$furnishings$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get fullyFurnished => 'Fuldt møbleret';
	@override String get partiallyFurnished => 'Delvist møbleret';
	@override String get notFurnished => 'Ikke møbleret';
}

// Path: enums.commercialPropertyType
class _Translations$enums$commercialPropertyType$da implements Translations$enums$commercialPropertyType$en {
	_Translations$enums$commercialPropertyType$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get officeSpace => 'Kontorlokale';
	@override String get retailSpace => 'Detailhandelslokale';
	@override String get shopLot => 'Butikslokale';
	@override String get warehouseFactory => 'Lager / Fabrik';
	@override String get hotelResort => 'Hotel / Resort';
	@override String get sofo => 'Sofo';
	@override String get soho => 'Soho';
	@override String get sovo => 'Sovo';
	@override String get others => 'Andre';
}

// Path: enums.landPropertyType
class _Translations$enums$landPropertyType$da implements Translations$enums$landPropertyType$en {
	_Translations$enums$landPropertyType$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get residential => 'Beboelse';
	@override String get industrial => 'Industriel';
	@override String get agricultural => 'Landbrugs';
	@override String get commercial => 'Erhverv';
	@override String get mixedDevelopment => 'Blandet udvikling';
	@override String get others => 'Andre';
}

// Path: enums.minimumRentalPeriod
class _Translations$enums$minimumRentalPeriod$da implements Translations$enums$minimumRentalPeriod$en {
	_Translations$enums$minimumRentalPeriod$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get sixMonths => '6 Måneder';
	@override String get oneYear => '1 År';
	@override String get oneAndHalfYears => '1,5 År';
	@override String get twoYears => '2 År';
	@override String get twoAndHalfYears => '2,5 År';
}

// Path: enums.dropdownDateFilter
class _Translations$enums$dropdownDateFilter$da implements Translations$enums$dropdownDateFilter$en {
	_Translations$enums$dropdownDateFilter$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get daily => 'Dagligt';
	@override String get weekly => 'Ugentligt';
	@override String get monthly => 'Månedligt';
	@override String get yearly => 'Årligt';
	@override String get custom => 'Brugerdefineret';
}

// Path: enums.bungalowType
class _Translations$enums$bungalowType$da implements Translations$enums$bungalowType$en {
	_Translations$enums$bungalowType$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get modern => 'Moderne';
	@override String get cottage => 'Sommerhus';
	@override String get luxury => 'Luksus';
	@override String get ecoSmart => 'Øko / Smart';
	@override String get beachSide => 'Ved stranden';
	@override String get others => 'Andre';
}

// Path: exceptions.noApplicationFoundHint.subjects
class _Translations$exceptions$noApplicationFoundHint$subjects$da implements Translations$exceptions$noApplicationFoundHint$subjects$en {
	_Translations$exceptions$noApplicationFoundHint$subjects$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get tenant => 'Din ansøgning';
	@override String get landlord => 'Lejers ansøgning';
}

// Path: prompt.application.applicationSent
class _Translations$prompt$application$applicationSent$da implements Translations$prompt$application$applicationSent$en {
	_Translations$prompt$application$applicationSent$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get successfully => 'Ansøgning sendt!';
	@override String get sucessDescription => 'Du kan se denne ansøgning på din ansøgningsliste';
}

// Path: prompt.labor.delete
class _Translations$prompt$labor$delete$da implements Translations$prompt$labor$delete$en {
	_Translations$prompt$labor$delete$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Slet arbejdskraft?';
	@override String get description => 'Er du sikker på, at du vil slette denne arbejdskraft?';
}

// Path: prompt.property.delete
class _Translations$prompt$property$delete$da implements Translations$prompt$property$delete$en {
	_Translations$prompt$property$delete$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Slet ejendom?';
	@override String get message => 'Er du sikker på, at du vil slette denne ejendom?';
}

// Path: prompt.rentInvitation.landlordApprove
class _Translations$prompt$rentInvitation$landlordApprove$da implements Translations$prompt$rentInvitation$landlordApprove$en {
	_Translations$prompt$rentInvitation$landlordApprove$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Er du sikker på, at du vil godkende dette lejemål?';
	@override String get description => 'Sørg for, at du har gennemgået aftalen underskrevet af lejeren.';
}

// Path: prompt.rentInvitation.tenantAccept
class _Translations$prompt$rentInvitation$tenantAccept$da implements Translations$prompt$rentInvitation$tenantAccept$en {
	_Translations$prompt$rentInvitation$tenantAccept$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Er du sikker på, at du vil acceptere denne invitation?';
	@override String get description => 'Sørg for, at du har downloadet aftalens PDF-fil!';
}

// Path: form.fullName.errors
class _Translations$form$fullName$errors$da implements Translations$form$fullName$errors$en {
	_Translations$form$fullName$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get required => 'Indtast venligst dit ${_root.common.fullName}';
}

// Path: form.email.errors
class _Translations$form$email$errors$da implements Translations$form$email$errors$en {
	_Translations$form$email$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get required => 'Indtast venligst din ${_root.common.email} adresse';
	@override String get invalid => '⦸ Ugyldig e-mail, prøv venligst igen';
}

// Path: form.password.errors
class _Translations$form$password$errors$da implements Translations$form$password$errors$en {
	_Translations$form$password$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get required => 'Indtast venligst din ${_root.common.password}';
	@override String minLength({required Object count}) => 'Adgangskoden skal være mindst ${count} tegn!';
}

// Path: form.confirmPassword.errors
class _Translations$form$confirmPassword$errors$da implements Translations$form$confirmPassword$errors$en {
	_Translations$form$confirmPassword$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get required => 'Indtast venligst din ${_root.common.password}';
	@override String get notMatched => 'Bekræftelsesadgangskoden stemmer ikke overens!';
}

// Path: form.mobileNumber.errors
class _Translations$form$mobileNumber$errors$da implements Translations$form$mobileNumber$errors$en {
	_Translations$form$mobileNumber$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get required => 'Indtast venligst dit ${_root.common.mobileNumber}';
}

// Path: form.address1.errors
class _Translations$form$address1$errors$da implements Translations$form$address1$errors$en {
	_Translations$form$address1$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get required => 'Indtast venligst din ${_root.form.address1.label}';
}

// Path: form.address2.errors
class _Translations$form$address2$errors$da implements Translations$form$address2$errors$en {
	_Translations$form$address2$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get required => 'Indtast venligst din ${_root.form.address2.label}';
}

// Path: form.postalCode.errors
class _Translations$form$postalCode$errors$da implements Translations$form$postalCode$errors$en {
	_Translations$form$postalCode$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get required => 'Indtast venligst dit ${_root.common.postalCode}';
}

// Path: form.city.errors
class _Translations$form$city$errors$da implements Translations$form$city$errors$en {
	_Translations$form$city$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get required => 'Indtast venligst dit ${_root.common.city} navn.';
}

// Path: form.state.errors
class _Translations$form$state$errors$da implements Translations$form$state$errors$en {
	_Translations$form$state$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get required => 'Indtast venligst dit ${_root.common.state} navn.';
}

// Path: form.country.errors
class _Translations$form$country$errors$da implements Translations$form$country$errors$en {
	_Translations$form$country$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vælg venligst dit ${_root.common.country}';
}

// Path: form.otp.errors
class _Translations$form$otp$errors$da implements Translations$form$otp$errors$en {
	_Translations$form$otp$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get required => 'Indtast venligst engangskode (OTP).';
	@override String get invalid => 'Indtast venligst korrekt engangskode (OTP).';
}

// Path: form.title.errors
class _Translations$form$title$errors$da implements Translations$form$title$errors$en {
	_Translations$form$title$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get required => 'Indtast venligst titel';
}

// Path: form.date.errors
class _Translations$form$date$errors$da implements Translations$form$date$errors$en {
	_Translations$form$date$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Vælg venligst ${_root.form.date.label(label: label)}';
}

// Path: form.reason.errors
class _Translations$form$reason$errors$da implements Translations$form$reason$errors$en {
	_Translations$form$reason$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get required => 'Indtast venligst årsag';
}

// Path: form.withdrawMethod.errors
class _Translations$form$withdrawMethod$errors$da implements Translations$form$withdrawMethod$errors$en {
	_Translations$form$withdrawMethod$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vælg venligst ${_root.common.withdrawMethod}';
}

// Path: form.fileField.errors
class _Translations$form$fileField$errors$da implements Translations$form$fileField$errors$en {
	_Translations$form$fileField$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Vælg venligst ${label}';
}

// Path: form.note.errors
class _Translations$form$note$errors$da implements Translations$form$note$errors$en {
	_Translations$form$note$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String required({required String note}) => 'Indtast venligst ${_root.form.note.label(note: note)}';
}

// Path: form.gender.errors
class _Translations$form$gender$errors$da implements Translations$form$gender$errors$en {
	_Translations$form$gender$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get required => 'Vælg venligst ${_root.common.gender}';
}

// Path: form.anyField.errors
class _Translations$form$anyField$errors$da implements Translations$form$anyField$errors$en {
	_Translations$form$anyField$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Indtast venligst ${_root.form.anyField.label(label: label)}';
	@override String invalid({required String label}) => 'Indtast venligst gyldig ${_root.form.anyField.label(label: label)}';
}

// Path: form.anyDropdown.errors
class _Translations$form$anyDropdown$errors$da implements Translations$form$anyDropdown$errors$en {
	_Translations$form$anyDropdown$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Vælg venligst ${_root.form.anyDropdown.label(label: label)}';
	@override String invalid({required String label}) => 'Vælg venligst gyldig ${_root.form.anyDropdown.label(label: label)}';
}

// Path: pages.onboard.onboardData
class _Translations$pages$onboard$onboardData$da implements Translations$pages$onboard$onboardData$en {
	_Translations$pages$onboard$onboardData$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$data1$da data1 = _Translations$pages$onboard$onboardData$data1$da._(_root);
	@override late final _Translations$pages$onboard$onboardData$data2$da data2 = _Translations$pages$onboard$onboardData$data2$da._(_root);
	@override late final _Translations$pages$onboard$onboardData$data3$da data3 = _Translations$pages$onboard$onboardData$data3$da._(_root);
}

// Path: pages.signIn.extra
class _Translations$pages$signIn$extra$da implements Translations$pages$signIn$extra$en {
	_Translations$pages$signIn$extra$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get rememberMe => 'Husk mig';
	@override TextSpan signUpNavigator({required InlineSpanBuilder getStarted}) => TextSpan(children: [
		const TextSpan(text: 'Har du ikke en konto? '),
		getStarted(_root.action.getStarted),
	]);
	@override String get forgotPassword => '${_root.common.forgotPassword}?';
}

// Path: pages.otpVerification.extra
class _Translations$pages$otpVerification$extra$da implements Translations$pages$otpVerification$extra$en {
	_Translations$pages$otpVerification$extra$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$otpVerification$extra$codeResend$da codeResend = _Translations$pages$otpVerification$extra$codeResend$da._(_root);
}

// Path: pages.resetPassword.extra
class _Translations$pages$resetPassword$extra$da implements Translations$pages$resetPassword$extra$en {
	_Translations$pages$resetPassword$extra$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$resetPassword$extra$dialog$da dialog = _Translations$pages$resetPassword$extra$dialog$da._(_root);
}

// Path: pages.signUp.extra
class _Translations$pages$signUp$extra$da implements Translations$pages$signUp$extra$en {
	_Translations$pages$signUp$extra$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override TextSpan signInNavigator({required InlineSpanBuilder signIn}) => TextSpan(children: [
		const TextSpan(text: 'Har du en konto? '),
		signIn(_root.action.signIn),
	]);
}

// Path: pages.welcome.extra
class _Translations$pages$welcome$extra$da implements Translations$pages$welcome$extra$en {
	_Translations$pages$welcome$extra$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get landlordTag => 'Administrer dine egne ejendomme';
	@override String get tenantTag => 'Log ind på din lejerkonto';
}

// Path: pages.contactUs.extra
class _Translations$pages$contactUs$extra$da implements Translations$pages$contactUs$extra$en {
	_Translations$pages$contactUs$extra$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get messageHint => 'Besked...';
}

// Path: pages.cancelRenting.form
class _Translations$pages$cancelRenting$form$da implements Translations$pages$cancelRenting$form$en {
	_Translations$pages$cancelRenting$form$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$cancelRenting$form$reason$da reason = _Translations$pages$cancelRenting$form$reason$da._(_root);
}

// Path: pages.offlinePayment.form
class _Translations$pages$offlinePayment$form$da implements Translations$pages$offlinePayment$form$en {
	_Translations$pages$offlinePayment$form$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$offlinePayment$form$paymentNote$da paymentNote = _Translations$pages$offlinePayment$form$paymentNote$da._(_root);
}

// Path: pages.offlinePayment.extra
class _Translations$pages$offlinePayment$extra$da implements Translations$pages$offlinePayment$extra$en {
	_Translations$pages$offlinePayment$extra$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override TextSpan payAmount({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Betalingsbeløb: '),
		amount,
	]);
	@override String get accountHolderName => 'Kontohavers navn';
	@override String get accountNumber => 'Kontonummer';
	@override String get swiftCode => 'Swift kode';
	@override String get branch => 'Filial';
	@override TextSpan fileTypeHint({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [
		const TextSpan(text: 'Vælg kun filer i formatet '),
		fileType('JPG, PNG,PDF'),
		const TextSpan(text: ' Eller '),
		fileType('DOC'),
		const TextSpan(text: '. Filstørrelse '),
		fileSize('2000 KB'),
	]);
}

// Path: pages.paymentStatus.success
class _Translations$pages$paymentStatus$success$da implements Translations$pages$paymentStatus$success$en {
	_Translations$pages$paymentStatus$success$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Se faktura';
	@override String get title => _root.common.thankYou;
	@override String get description => 'Vi gennemgår betalingen og godkender den inden for 24 timer.';
}

// Path: pages.paymentStatus.fail
class _Translations$pages$paymentStatus$fail$da implements Translations$pages$paymentStatus$fail$en {
	_Translations$pages$paymentStatus$fail$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Prøv igen';
	@override String get title => 'Ups! Betaling mislykkedes';
	@override String get description => 'Din transaktion er mislykkedes på grund af en teknisk fejl.';
}

// Path: pages.propertyDetails.extra
class _Translations$pages$propertyDetails$extra$da implements Translations$pages$propertyDetails$extra$en {
	_Translations$pages$propertyDetails$extra$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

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
		const TextSpan(text: 'Funktioner '),
		fa('(Faciliteter & Bekvemmeligheder)'),
	]);
	@override String get selectRentalPeriod => 'Vælg lejeperiode';
	@override String get writeAReview => '+ Skriv en anmeldelse';
}

// Path: pages.search.extra
class _Translations$pages$search$extra$da implements Translations$pages$search$extra$en {
	_Translations$pages$search$extra$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Søg efter grunde, lejligheder, værelser...';
	@override String get noRecentSearch => 'Du har ingen seneste søgninger.';
}

// Path: pages.subscriptionPlan.extra
class _Translations$pages$subscriptionPlan$extra$da implements Translations$pages$subscriptionPlan$extra$en {
	_Translations$pages$subscriptionPlan$extra$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get subscriptionPaymentSuccess => 'Betaling af abonnement lykkedes.\nDu kan nu få adgang til de abonnerede funktioner.';
}

// Path: pages.onboard.onboardData.data1
class _Translations$pages$onboard$onboardData$data1$da implements Translations$pages$onboard$onboardData$data1$en {
	_Translations$pages$onboard$onboardData$data1$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Find din ejendom';
	@override String get description => 'Vi har gjort det nemt at finde et sted, der passer til dit liv — uanset om det er et værelse, en lejlighed eller et hus.';
}

// Path: pages.onboard.onboardData.data2
class _Translations$pages$onboard$onboardData$data2$da implements Translations$pages$onboard$onboardData$data2$en {
	_Translations$pages$onboard$onboardData$data2$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Lejlighed i byen';
	@override String get description => 'Vi sparer dig tid ved hurtigt at matche dig med den perfekte ejendom, før den er væk, så du kan nyde dit nye hjem, eller list din egen gratis.';
}

// Path: pages.onboard.onboardData.data3
class _Translations$pages$onboard$onboardData$data3$da implements Translations$pages$onboard$onboardData$data3$en {
	_Translations$pages$onboard$onboardData$data3$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dit komfortable hus';
	@override String get description => 'Hvis du leder efter et sted at bo, så tag et kig på vores huse til leje. Vi har et bredt udvalg af huse, du kan vælge imellem i hele landet.';
}

// Path: pages.otpVerification.extra.codeResend
class _Translations$pages$otpVerification$extra$codeResend$da implements Translations$pages$otpVerification$extra$codeResend$en {
	_Translations$pages$otpVerification$extra$codeResend$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String codeSendIn({required Object minutes, required Object seconds}) => 'Kode sendt om ${minutes}:${seconds}';
	@override TextSpan resendCode({required InlineSpanBuilder resendCode}) => TextSpan(children: [
		const TextSpan(text: ' '),
		resendCode('Send kode igen'),
		const TextSpan(text: ' '),
	]);
}

// Path: pages.resetPassword.extra.dialog
class _Translations$pages$resetPassword$extra$dialog$da implements Translations$pages$resetPassword$extra$dialog$en {
	_Translations$pages$resetPassword$extra$dialog$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ændret!';
	@override String get subtitle => 'Log ind med din nye adgangskode.\n Omdirigerer dig til log ind...';
}

// Path: pages.cancelRenting.form.reason
class _Translations$pages$cancelRenting$form$reason$da implements Translations$pages$cancelRenting$form$reason$en {
	_Translations$pages$cancelRenting$form$reason$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Skriv årsag';
	@override late final _Translations$pages$cancelRenting$form$reason$errors$da errors = _Translations$pages$cancelRenting$form$reason$errors$da._(_root);
}

// Path: pages.offlinePayment.form.paymentNote
class _Translations$pages$offlinePayment$form$paymentNote$da implements Translations$pages$offlinePayment$form$paymentNote$en {
	_Translations$pages$offlinePayment$form$paymentNote$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get label => 'Betalingsnote (${_root.common.optional})';
	@override String get hint => 'Indtast noget tekst...';
}

// Path: pages.cancelRenting.form.reason.errors
class _Translations$pages$cancelRenting$form$reason$errors$da implements Translations$pages$cancelRenting$form$reason$errors$en {
	_Translations$pages$cancelRenting$form$reason$errors$da._(this._root);

	final TranslationsDa _root; // ignore: unused_field

	// Translations
	@override String get required => 'Indtast venligst årsagen til annullering af lejemålet';
}

/// The flat map containing all translations for locale <da>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsDa {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.profile' => 'Profil',
			'common.language' => 'Sprog',
			'common.subscriptionPlan' => 'Abonnementsplan',
			'common.contactUs' => 'Kontakt os',
			'common.termsAndConditions' => 'Vilkår og betingelser',
			'common.aboutUs' => 'Om os',
			'common.logout' => 'Log ud',
			'common.editProfile' => 'Rediger profil',
			'common.fullName' => 'Fulde navn',
			'common.email' => 'E-mail',
			'common.mobileNumber' => 'Mobilnummer',
			'common.address' => 'Adresse',
			'common.postalCode' => 'Postnummer',
			'common.city' => 'By',
			'common.country' => 'Land',
			'common.state' => 'Stat/Region',
			'common.password' => 'Adgangskode',
			'common.forgotPassword' => 'Glemt adgangskode',
			'common.tenant' => 'Lejer',
			'common.landlord' => 'Udlejer',
			'common.cancelRenting' => 'Annuller lejemål',
			'common.startDate' => 'Startdato',
			'common.endDate' => 'Slutdato',
			'common.fromDate' => 'Fra dato',
			'common.toDate' => 'Til dato',
			'common.online' => 'Online',
			'common.bankList' => 'Bankliste',
			'common.withdrawMethod' => 'Udbetalingsmetode',
			'common.uploadPaymentReceipt' => 'Upload betalingskvittering',
			'common.offlinePaymentNote' => ({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [ const TextSpan(text: 'Bemærk: '), note('Betalingen kræver manuel godkendelse af administratoren inden for'), const TextSpan(text: ' '), duraion('24~48 timer.'), ]), 
			'common.reviews' => 'Anmeldelser',
			'common.description' => 'Beskrivelse',
			'common.about' => 'Om',
			'common.propertyTypes' => 'Ejendomstyper',
			'common.features' => 'Funktioner',
			'common.floorPlans' => 'Plantegninger',
			'common.buildingDetails' => 'Bygningsdetaljer',
			'common.buildingName' => 'Bygningsnavn',
			'common.propertyAddress' => 'Ejendomsadresse',
			'common.completionYear' => 'Færdiggørelsesår',
			'common.lotNumber' => 'Grundnummer',
			'common.residentialType' => 'Boligtype',
			'common.furnishings' => 'Møblering',
			'common.floorRange' => 'Etageområde',
			'common.bedrooms' => 'Soveværelser',
			'common.bathrooms' => 'Badeværelser',
			'common.propertySize' => 'Ejendomsstørrelse',
			'common.rentalPeriod' => 'Lejeperiode',
			'common.securityDeposit' => 'Depositum',
			'common.utilityBill' => 'Forbrugsregning',
			'common.facilities' => 'Faciliteter',
			'common.amenities' => 'Bekvemmeligheder',
			'common.expiringReason' => 'Udløbsårsag',
			'common.tenantDetails' => 'Lejerdetaljer',
			'common.typeOfTenant' => 'Type lejer',
			'common.tenantName' => 'Lejers navn',
			'common.nidPassport' => 'NID/Pas',
			'common.nidPassportId' => '${_root.common.nidPassport} ID',
			'common.tenantId' => 'Lejer ID',
			'common.dateOfBirth' => 'Fødselsdato',
			'common.gender' => 'Køn',
			'common.nominee' => 'Fuldmægtig',
			'common.name' => 'Navn',
			'common.optional' => 'Valgfrit',
			'common.nomineeName' => '${_root.common.nominee} ${_root.common.name}',
			'common.nomineeEmail' => '${_root.common.nominee} ${_root.common.email}',
			'common.nomineeMobile.short' => '${_root.common.nominee} Mob. Nr.',
			'common.nomineeMobile.full' => '${_root.common.nominee} ${_root.common.mobileNumber}',
			'common.emergencyContact' => 'Nødkontakt',
			'common.relation' => 'Forhold',
			'common.relationWith' => '${_root.common.relation} med',
			'common.relationWithYou' => '${_root.common.relationWith} dig',
			'common.company' => 'Firma',
			'common.companyName' => '${_root.common.company} ${_root.common.name}',
			'common.companySSMNo' => '${_root.common.company} CVR-nr.',
			'common.workplace' => 'Arbejdsplads',
			'common.officePhoneNo' => 'Kontortelefonnummer',
			'common.officeMobileNo' => 'Kontor ${_root.common.mobileNumber}',
			'common.vehicle' => 'Køretøj',
			'common.vehiclesInfo.plain' => 'Køretøjsinformation',
			'common.vehiclesInfo.optional' => 'Køretøjsinformation (${_root.common.optional})',
			'common.vehiclesType' => '${_root.common.vehicle} Type',
			'common.vehicleRegistrationNo.normal' => 'Køretøjets registreringsnummer',
			'common.vehicleRegistrationNo.short' => 'Registreringsnr.',
			'common.vehicleRegistrationNo.alt' => 'Nummerplade nr.',
			'common.vehicleBrand' => '${_root.common.vehicle} Mærke',
			'common.rentProperty' => 'Udlej ejendom',
			'common.propertyDetails' => 'Ejendomsdetaljer',
			'common.propertyId' => 'Ejendoms ID',
			'common.propertyType' => 'Ejendomstype',
			'common.propertyName' => 'Ejendomsnavn',
			'common.paymentDetails' => 'Betalingsdetaljer',
			'common.monthlyRent' => 'Månedlig husleje',
			'common.thisMonthPayment' => 'Denne måneds betaling',
			'common.totalPaidRent' => 'Samlet betalt husleje',
			'common.dueRent' => 'Skyldig husleje',
			'common.rentStartDate' => 'Leje ${_root.common.startDate}',
			'common.rentEndDate' => 'Leje ${_root.common.endDate}',
			'common.status' => 'Status',
			'common.rentAgreementPdf' => 'Lejekontrakt PDF',
			'common.noFile' => 'Ingen fil',
			'common.tenantImageOp' => 'Lejerbillede ${_root.common.optional}',
			'common.addNewVechicle' => 'Tilføj nyt køretøj',
			'common.uploadNidPassport' => 'Upload NID/Pas',
			'common.nidPassportUploadNote' => 'Kun billedfiler accepteres. Filgrænse op til 2.5 MB.',
			'common.search' => 'Søg',
			'common.sortBy' => 'Sorter efter',
			'common.subscription' => 'Abonnement',
			'common.downloading' => 'Downloader...',
			'common.downloadSuccess' => 'Filen er downloadet!',
			'common.addPropertyBannerTitle' => 'Ønsker du at leje din ejendom ud?',
			'common.application' => 'Ansøgning',
			'common.tenantHasPaidDeposit' => 'Lejer har betalt depositum.',
			'common.askProcessingRentApplication' => 'Er du sikker på, at du vil behandle denne anmodning om udlejning af ejendom?',
			'common.dateAndTime' => 'Dato og tid',
			'common.applicationDetails' => 'Ansøgningsdetaljer',
			'common.depositStatus' => 'Depositionsstatus',
			'common.uploadRentAgreement' => 'Upload lejekontrakt',
			'common.uploadFilePDF' => 'Upload fil (PDF)',
			'common.askSelectRentAgreement' => 'Vælg venligst en aftaledokumentfil.',
			'common.landlordRentAgreementPDF' => 'Udlejers lejekontrakt PDF',
			'common.tenantRentAgreementPDF' => 'Lejers lejekontrakt PDF',
			'common.landlordApplicationApproveNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Bemærk: '), note('Godkend kun ansøgningen efter at lejeren har foretaget en depositumsbetaling.'), ]), 
			'common.reasonOfRejection' => 'Årsag til afvisning',
			'common.youveRejectedThisApplication' => 'Du har afvist denne ansøgning',
			'common.landlordDetails' => 'Udlejerdetaljer',
			'common.landlordName' => 'Udlejers navn',
			'common.downloadRentAgreement' => 'Download lejekontrakt',
			'common.acceptTermsConditions' => ({required InlineSpanBuilder toc}) => TextSpan(children: [ const TextSpan(text: 'Accepter '), toc('Vilkår og betingelser'), ]), 
			'common.tenantAgreementSignNote1' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Bemærk: '), note('Download og læs venligst aftalen. Send den underskrevne aftale til udlejeren via WhatsApp eller e-mail.'), ]), 
			'common.tenantAgreementSignNote2' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Bemærk: '), note('Udlejeren godkender ansøgningen, når lejeren har betalt depositum, forbrugsregning og en måneds forudbetalt husleje.'), ]), 
			'common.completeRentAgreementPdf' => ({required InlineSpanBuilder complete}) => TextSpan(children: [ const TextSpan(text: 'Lejekontrakt (PDF) '), complete('Fuldstændig aftale'), ]), 
			'common.tenantApplicationDepositNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Bemærk : '), note('Udlejeren godkender ansøgningen, når lejeren har betalt depositum, forbrugsregning og en måneds forudbetalt husleje.'), ]), 
			'common.whatsapp' => 'Whatsapp',
			'common.applicationList' => 'Ansøgningsliste',
			'common.viewDetails' => 'Se detaljer',
			'common.searchHint' => '${_root.common.search}...',
			'common.home' => 'Hjem',
			'common.dashboard' => 'Dashboard',
			'common.tenants' => 'Lejere',
			'common.maintenance' => 'Vedligeholdelse',
			'common.maintenanceList' => 'Vedligeholdelsesliste',
			'common.maintenanceReport' => 'Vedligeholdelsesrapport',
			'common.labor' => 'Arbejdskraft',
			'common.applications' => 'Ansøgninger',
			'common.rentInvitation' => 'Lejeinvitation',
			'common.payment' => 'Betaling',
			'common.rentPayment' => 'Huslejebetaling',
			'common.depositUtilityPayment' => 'Depositum & Forbrugsbetaling',
			'common.refundRequest' => 'Anmodning om tilbagebetaling',
			'common.withdrawRequest' => 'Anmodning om udbetaling',
			'common.myProperty' => 'Min ejendom',
			'common.myRent' => 'Mit lejemål',
			'common.wishlist' => 'Ønskeliste',
			'common.properties' => 'Ejendomme',
			'common.allProperties' => 'Alle ejendomme',
			'common.totalPropery' => 'Samlet antal ejendomme',
			'common.occupied' => 'Beboet',
			'common.vacant' => 'Ledig',
			'common.accounting' => 'Regnskab',
			'common.totalIncome' => 'Samlet indkomst',
			'common.totalExpense' => 'Samlet udgift',
			'common.currentBalance' => 'Nuværende saldo',
			'common.totalWithdrawal' => 'Samlet (udbetaling)',
			'common.totalProperties' => 'Samlet antal ejendomme',
			'common.totalTenant' => 'Samlet antal lejere',
			'common.totalRentPaid' => 'Samlet betalt husleje',
			'common.totalRentDue' => 'Samlet skyldig husleje',
			'common.totalApplication' => 'Samlet antal ansøgninger',
			'common.pendingApplication' => 'Afventende ansøgning',
			'common.processingApplication' => 'Behandler ansøgning',
			'common.approveApplication' => 'Godkend ansøgning',
			'common.rejectApplication' => 'Afvis ansøgning',
			'common.maintenanceCost' => 'Vedligeholdelsesomkostninger',
			'common.transactionSummary' => 'Transaktionsoversigt',
			'common.maintenanceRequest' => 'Vedligeholdelsesanmodning',
			'common.notifications' => 'Notifikationer',
			'common.myProperties' => 'Mine ejendomme',
			'common.recommendationProperties' => 'Anbefalede ejendomme',
			'common.laborList' => 'Arbejdskraftsliste',
			'common.addLabor' => 'Tilføj arbejdskraft',
			'common.laborDetails' => 'Arbejdskraftdetaljer',
			'common.laborSalary' => 'Arbejdsløn',
			'common.editLabor' => 'Rediger arbejdskraft',
			'common.addNewLabor' => 'Tilføj ny arbejdskraft',
			'common.enterAmount' => 'Indtast beløb',
			'common.maintenanceDetails' => 'Vedligeholdelsesdetaljer',
			'common.laborName' => 'Arbejdskrafts navn',
			'common.comment' => 'Kommentar',
			'common.image' => 'Billede',
			'common.complete' => 'Fuldfør',
			'common.details' => 'Detaljer',
			'common.title' => 'Titel',
			'common.date' => 'Dato',
			'common.reason' => 'Årsag',
			'common.edit' => 'Rediger',
			'common.property' => 'Ejendom',
			'common.completeYourProfile' => 'Fuldfør din profil',
			'common.profileImage' => 'Profilbillede',
			'common.imagePickHint' => 'Kun JPEG & PNG billede med maks. størrelse på 120x120 pixels.',
			'common.invoiceId' => 'Faktura ID',
			'common.depositAmount' => 'Depositumsbeløb',
			'common.landlordPhone' => 'Udlejers telefon',
			'common.rentalAdvance' => 'Leje (forudbetaling)',
			'common.totalAmount' => 'Totalbeløb',
			'common.rentAmount' => 'Huslejebeløb',
			'common.adminCharge' => 'Administrationsgebyr',
			'common.editAccount' => 'Rediger konto',
			'common.addNewAccount' => 'Tilføj ny konto',
			'common.transactionId' => 'Transaktions ID',
			'common.transactionType' => 'Transaktionstype',
			'common.requestDate' => 'Anmodningsdato',
			'common.amount' => 'Beløb',
			'common.fee' => 'Gebyr',
			'common.paymentStatus' => 'Betalingsstatus',
			'common.generatedTime' => 'Genereret tid',
			'common.systemGeneratedReportHint' => ({required InlineSpan appName}) => TextSpan(children: [ const TextSpan(text: 'Dette er en systemgenereret rapport fra '), appName, ]), 
			'common.withdrawHistory' => 'Udbetalingshistorik',
			'common.history' => 'Historik',
			'common.withdrawAmount' => 'Udbetalingsbeløb',
			'common.availableBalance' => 'Tilgængelig saldo',
			'common.withdrawCharge' => 'Udbetalingsgebyr',
			'common.paymentMethod' => 'Betalingsmetode',
			'common.requestSendSuccess' => 'Anmodning sendt!',
			'common.paymentReceiptSubmitSuccess' => 'Betalingskvittering indsendt.',
			'common.refundReason' => 'Årsag til tilbagebetaling',
			'common.note' => 'Bemærkning',
			'common.refundReceiveSuccess' => 'Tilbagebetaling modtaget.',
			'common.downloadPaymentReceipt' => 'Download betalingskvittering',
			'common.invoice' => 'Faktura',
			'common.selectPropertyToSeeInvoice' => 'Vælg ejendom for at se fakturanummeret...',
			'common.bankAccName' => 'Bankkontonavn',
			'common.bankName' => 'Banknavn',
			'common.bankAccNum' => 'Bankkontonummer',
			'common.thankYou' => 'Tak!',
			'common.basicInfo' => 'Grundlæggende information',
			'common.descriptionPricing' => 'Beskrivelse og prissætning',
			'common.contact' => 'Kontakt',
			'common.photos' => 'Billeder',
			'common.successfullySubmitted' => 'Indsendt!',
			'common.editProperty' => 'Rediger ejendom',
			'common.addNewProperty' => 'Tilføj ny ejendom',
			'common.propertyManageRequestSuccess' => 'Din annonce er indsendt til gennemgang.',
			'common.postAnotherProperty' => 'Slå endnu en ejendom op',
			'common.browseYourProperty' => 'Gennemse din ejendom',
			'common.stepIndicator' => ({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [ const TextSpan(text: 'Trin '), step, const TextSpan(text: ' af '), totalSteps, ]), 
			'common.whatWouldYouLikeToPost' => 'Hvad vil du gerne slå op?',
			'common.category' => 'Kategori',
			'common.invalidCategory' => 'Ugyldig kategori',
			'common.unitNumber' => 'Enhedsnummer',
			'common.sqft' => 'kvm.',
			'common.propertySizeMustBeGreaterThan0' => 'Ejendomsstørrelsen skal være større end nul',
			'common.whatAreTheFacility' => 'Hvad er faciliteterne?',
			'common.whatAreTheAmenity' => 'Hvad er bekvemmelighederne?',
			'common.parkingLot' => 'Parkeringsplads',
			'common.houseType' => 'Hustype',
			'common.value' => 'Værdi',
			'common.unitLotSize' => 'Enheds- / Grundstørrelse',
			'common.landSize' => 'Grundstørrelse',
			'common.acres' => 'acre(s)',
			'common.roomSize' => 'Værelsesstørrelse',
			'common.askTenantPreference' => 'Hvad er din lejerpræference?',
			'common.couple' => 'Par',
			'common.describeTheProperty' => ({required String propertyType}) => 'Beskriv ${propertyType}',
			'common.adTitle' => 'Annoncetitel',
			'common.minimumRentalPeriod' => 'Minimum lejeperiode',
			'common.whatsappNumber' => '${_root.common.whatsapp} Nummer',
			'common.hideOrDisplayEmail' => 'Skjul eller vis e-mailadresse',
			'common.thankYouForPostingProperty' => ({required String appName}) => 'Tak for dit opslag på ${appName}!',
			'common.propertyList' => 'Ejendomsliste',
			'common.newInviteRent' => 'Ny lejeinvitation',
			'common.rentAgreement' => 'Lejekontrakt',
			'common.rentDetails' => 'Lejedetaljer',
			'common.landlordRentInvitationPendingNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Bemærk: '), note('Vent venligst på at lejeren accepterer invitationen.'), ]), 
			'common.rent' => 'Leje',
			'common.editTenant' => 'Rediger lejer',
			'common.addNewTenant' => 'Tilføj ny lejer',
			'common.shareInstallLink' => 'Del installationslink',
			'common.tenantList' => 'Lejerliste',
			'common.editMaintenanceRequest' => 'Rediger vedligeholdelsesanmodning',
			'common.addNewMaintenance' => 'Tilføj ny vedligeholdelse',
			'common.landlordId' => 'Udlejer ID',
			'common.tenantAgrementUnderReviewNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Bemærk '), note('Din aftale er under gennemgang. Vent venligst, indtil udlejeren godkender din leje.'), ]), 
			'common.editReview' => 'Rediger anmeldelse',
			'common.writeAReview' => 'Skriv en anmeldelse',
			'common.selectRating' => 'Vælg bedømmelse',
			'common.enterYourOpinion' => 'Indtast din mening',
			'common.askToEnterReviewMsg' => 'Indtast venligst en anmeldelsesbesked',
			'common.pressBackAgainToExit' => 'Tryk tilbage igen for at afslutte.',
			'common.selectPaymentMethod' => 'Vælg betalingsmetode',
			'common.filter' => 'Filter',
			'common.perMonth' => '/1 måned',
			'common.searchHintWithAppName' => ({required String appName}) => 'Søg efter alt i ${appName}...',
			'common.propertyInfo' => 'Ejendomsinfo',
			'common.units' => 'Enheder',
			'common.depositPeriod' => 'Depositumsperiode',
			'common.facilitiesList' => 'Facilitetsliste',
			'common.facility' => 'Facilitet',
			'common.amenity' => 'Bekvemmelighed',
			'common.amenitiesList' => 'Bekvemmeligheder Liste',
			'common.addNewFacility' => 'Tilføj ny facilitet',
			'common.editFacility' => 'Rediger facilitet',
			'common.facilityName' => 'Facilitetsnavn',
			'common.amenityName' => 'Bekvemmelighedsnavn',
			'common.addNewAmenity' => 'Tilføj ny bekvemmelighed',
			'common.editAmenity' => 'Rediger bekvemmelighed',
			'common.family' => 'Familie',
			'common.lateFee' => 'Rykkergebyr',
			'common.lateFeeAfterDays' => '${_root.common.lateFee} efter (dage)',
			'common.propertyPricing' => ({required String propertyType}) => '${propertyType} Prissætning',
			'common.thankYouSoMuchYouHaveJustPublishedYourProperty' => 'Tusind tak, du har netop offentliggjort din ejendom',
			'common.titleAndDescription' => 'Titel og beskrivelse',
			'common.rentPricing' => 'Lejepris',
			'common.step' => 'Trin',
			'common.of' => 'AF',
			'common.pricing' => 'Prissætning',
			'common.sameRentForAllUnit' => 'Samme leje for alle enheder',
			'common.unit' => 'enhed',
			'common.pleaseSelectAnUnitFirst' => 'Vælg venligst en enhed først.',
			'common.saleAmount' => 'Salgsbeløb',
			'common.selectCategory' => 'Vælg en kategori',
			'common.pleaseSelectACategory' => 'Vælg venligst en kategori',
			'common.pleaseEnterAdTitle' => 'Indtast venligst annoncetitel',
			'common.addCoverPhoto' => 'Tilføj forsidebillede',
			'common.findAProperty' => 'Find en ejendom',
			'common.categories' => 'Kategorier',
			'common.recmmendedProperties' => 'Anbefalede ejendomme',
			'common.recentSearch' => 'Seneste søgning',
			'common.pleaseEnterYourAccountNumber' => 'Indtast venligst dit kontonummer.',
			'common.pleaseSelectALanguageToContinue' => 'Vælg venligst et sprog for at fortsætte.',
			'common.subscribe' => 'Abonnér',
			'common.noFacilitiesFound' => 'Ingen faciliteter fundet!',
			'common.invalidLaborDetailsPleaseTryAgain' => 'Ugyldige arbejdsdetaljer, prøv venligst igen',
			'common.maintenanceWork' => 'Vedligeholdelsesarbejde',
			'common.selectLabor' => 'Vælg arbejdskraft',
			'common.enterMaintenanceCost' => 'Indtast vedligeholdelsesomkostninger',
			'common.pleaseEnterMaintenanceCost' => 'Indtast venligst vedligeholdelsesomkostninger',
			'common.writeComment' => 'Skriv kommentar',
			'common.maintenancePending' => 'Vedligeholdelse afventer',
			'common.yourEarnings' => 'Din indtjening',
			'common.totalPaid' => 'Samlet betalt',
			'common.linkANewBankAccount' => 'Opret forbindelse til en ny bankkonto',
			'common.payoutRequest' => 'Anmodning om udbetaling',
			'exceptions.somethingWentWrong' => 'Noget gik galt, prøv venligst igen',
			'exceptions.noNidPassport' => 'Intet NID/Pas billede angivet.',
			'exceptions.noRentPropertyFound' => 'Ingen lejeejendom fundet for denne lejer.',
			'exceptions.noPropertyFoundWithKeyWord' => 'Ingen ejendom fundet!\nPrøv venligst med forskellige søgeord',
			'exceptions.noSubscriptionFoundRefreshPage' => 'Ingen abonnementsplan fundet!\nOpdater siden og prøv igen.',
			'exceptions.invalidApiDataRefreshPage' => ({required String dataType}) => 'Ugyldig ${dataType} info! Opdater siden og prøv igen.',
			'exceptions.invalidDownloadUrl' => 'Ugyldig download-url!',
			'exceptions.failedToSaveFile' => ({required String error}) => 'Kunne ikke gemme filen! ${error}',
			'exceptions.errorOpeningFile' => ({required String error}) => 'Fejl ved åbning af filen! ${error}',
			'exceptions.noVehicleInfoProvided' => 'Ingen køretøjsinformation angivet.',
			'exceptions.yourApplicationRejected' => 'Din ansøgning er blevet afvist',
			'exceptions.noApplicationFoundHint.template' => ({required String subject}) => 'Ingen ansøgning fundet!\n${subject} vises her, når den er tilgængelig.',
			'exceptions.noApplicationFoundHint.subjects.tenant' => 'Din ansøgning',
			'exceptions.noApplicationFoundHint.subjects.landlord' => 'Lejers ansøgning',
			'exceptions.noPropertyFoundHint.landlordHome' => 'Ingen ejendom fundet!\nPrøv venligst at tilføje en ejendom for at se den her.',
			'exceptions.noPropertyFoundHint.tenantRecommended' => 'Ingen anbefalede ejendomme fundet\nPrøv venligst igen senere.',
			'exceptions.noPropertyFoundHint.tenantAllProperty' => 'Ejendomme er ikke tilgængelige\nPrøv venligst igen senere.',
			'exceptions.noImageProvided' => 'Intet billede angivet',
			'exceptions.noStatusMaintenantFound.landlord' => ({required Object status}) => 'Ingen ${status} vedligeholdelse fundet.',
			'exceptions.noStatusMaintenantFound.tenant' => 'Ingen vedligeholdelse fundet! Du kan oprette en vedligeholdelsesanmodning for at se den her.',
			'exceptions.noDepositFound' => 'Intet depositum fundet!\nDu kan se depositummerne, når de er tilgængelige',
			'exceptions.noRentPaymentFound' => 'Ingen huslejebetaling fundet!\nDu kan se huslejebetalingerne, når de er tilgængelige',
			'exceptions.transactionSummaryApiException' => 'Kunne ikke hente transaktionsoversigt.',
			'exceptions.noWithdrawRequestFound' => 'Ingen anmodning fundet!\nPrøv venligst at oprette en udbetalingsanmodning for at se den her.',
			'exceptions.withdrawRequestNotApproved' => 'Denne udbetalingsanmodning er ikke blevet godkendt!.',
			'exceptions.nonZeroError' => 'Indtast venligst et gyldigt beløb større end nul.',
			'exceptions.minAmountError' => ({required String minValue}) => 'Beløbet skal være mindst ${minValue}.',
			'exceptions.maxAmountError' => ({required String maxValue}) => 'Beløbet må ikke overstige ${maxValue}.',
			'exceptions.selectPaymentMethodHint' => 'Vælg venligst en betalingsmetode først.',
			'exceptions.noStatusRefundReqFound.landlord' => ({required Object status}) => 'Ingen ${status} anmodning om tilbagebetaling fundet!\nDu kan se anmodninger om tilbagebetaling her, når de er tilgængelige.',
			'exceptions.noStatusRefundReqFound.tenant' => 'Ingen anmodning om tilbagebetaling fundet!\nDu kan oprette en anmodning om tilbagebetaling for at se den her.',
			'exceptions.refundRequestHint.inTenantList' => 'Lejer godkender tilbagebetalingen, når han har fået pengene tilbage',
			'exceptions.refundRequestHint.tenantReqSuccess' => 'Vi vil gennemgå anmodningen om tilbagebetaling og godkende den inden for 24 timer.',
			'exceptions.oneToTenRequiredField' => ({required String value}) => 'Vælg venligst antallet af ${value}',
			'exceptions.invalidDateRange' => 'Ugyldig datointerval.',
			'exceptions.valueMustBeGreaterThanZero' => ({required String value}) => '${value} skal være større end nul.',
			'exceptions.editProperty.rentalChange' => 'Lejeejendommen ændres. Det må kun være gyldigt (effektivt) for næste måneds huslejebetaling.',
			'exceptions.editProperty.deleteOnRent' => 'Din ejendom er allerede lejet ud. Kan ikke slette den, før lejeren fjernes først',
			'exceptions.editProperty.alreayRented' => 'Denne ejendom er allerede udlejet. Prøv venligst igen senere.\nEller du kan kontakte udlejeren for mere information.',
			'exceptions.rentInvitation.landlordNoRentInvitation' => 'Ingen lejeinvitation fundet!\nPrøv venligst at oprette en lejeinvitation for at se den her.',
			'exceptions.rentInvitation.tenantNoRentInvitation' => 'Ingen lejeinvitation fundet!\nDu kan se lejeinvitationer her, når de er tilgængelige.',
			'exceptions.notenantFoundList' => 'Ingen lejere!\nPrøv venligst at tilføje en lejer for at se den her.',
			'exceptions.noFeaturesProvided' => 'Ingen funktioner angivet.',
			'exceptions.noNotificationFound' => 'Ingen notifikationer tilgængelige.\nDu kan se dine notifikationer her, når de er tilgængelige.',
			'exceptions.noFacilitiesFound' => 'Ingen faciliteter fundet.',
			'exceptions.noAmenitiesFound' => 'Ingen bekvemmeligheder fundet!',
			'exceptions.noLaborFound' => 'Ingen arbejdskraft fundet\nPrøv venligst igen senere.',
			'exceptions.areYouSureYouWantToRemoveThisUnit' => 'Er du sikker på, at du vil fjerne denne enhed?',
			'prompt.logout.title' => _root.common.logout,
			'prompt.logout.message' => 'Er du sikker på, at du vil logge ud?',
			'prompt.application.rejectTitle' => 'Hvorfor afviser du denne ansøgning?',
			'prompt.application.applicationSent.successfully' => 'Ansøgning sendt!',
			'prompt.application.applicationSent.sucessDescription' => 'Du kan se denne ansøgning på din ansøgningsliste',
			'prompt.labor.delete.title' => 'Slet arbejdskraft?',
			'prompt.labor.delete.description' => 'Er du sikker på, at du vil slette denne arbejdskraft?',
			'prompt.maintenanceRequest.rejectTitle' => 'Hvorfor afvises denne anmodning?',
			'prompt.maintenanceRequest.processTitle' => 'Er du sikker på, at du vil behandle denne vedligeholdelsesanmodning?',
			'prompt.maintenanceRequest.completeTitle' => 'Arbejde fuldført?',
			'prompt.withdrawMethod.deleteTitle' => 'Slet udbetalingsmetode?',
			'prompt.withdrawMethod.deleteDescription' => 'Er du sikker på, at du vil slette denne udbetalingsmetode?',
			'prompt.unsavedChanges.title' => 'Er du sikker på, at du vil gå tilbage?',
			'prompt.unsavedChanges.message' => 'Felter, der er ændret, gemmes ikke!',
			'prompt.property.delete.title' => 'Slet ejendom?',
			'prompt.property.delete.message' => 'Er du sikker på, at du vil slette denne ejendom?',
			'prompt.rentInvitation.landlordApprove.title' => 'Er du sikker på, at du vil godkende dette lejemål?',
			'prompt.rentInvitation.landlordApprove.description' => 'Sørg for, at du har gennemgået aftalen underskrevet af lejeren.',
			'prompt.rentInvitation.tenantAccept.title' => 'Er du sikker på, at du vil acceptere denne invitation?',
			'prompt.rentInvitation.tenantAccept.description' => 'Sørg for, at du har downloadet aftalens PDF-fil!',
			'prompt.sessionExpired.title' => 'Session udløbet',
			'prompt.sessionExpired.message' => 'Din session er udløbet. Log venligst ind igen',
			'prompt.sessionExpired.action' => 'Log ind',
			'prompt.noInternet.title' => 'Ingen internetforbindelse',
			'prompt.noInternet.message' => 'Tjek venligst din Wi-Fi eller mobilnetværksforbindelse og prøv igen',
			'prompt.noInternet.action' => 'Prøv igen',
			'prompt.permissionHandler.title' => 'Tilladelse påkrævet!',
			'prompt.permissionHandler.message' => 'Du skal give tilladelser i appindstillingerne. Vil du åbne indstillingerne nu?',
			'prompt.imagePicker.title' => 'Vælg mulighed',
			'prompt.imagePicker.gallery' => 'Galleri',
			'prompt.imagePicker.camera' => 'Kamera',
			'prompt.verificationDialog.title' => 'Bekræft din e-mail',
			'prompt.verificationDialog.message' => 'Vi har sendt en bekræftelseskode-e-mail',
			'prompt.verificationDialog.messageWithEmail' => ({required String? email}) => '${_root.prompt.verificationDialog.message} til ${email}',
			'prompt.notification.clearTitle' => 'Ryd notifikationer?',
			'prompt.notification.clearMessage' => 'Er du sikker på, at du vil rydde alle notifikationer?',
			'prompt.genericDeletePrompt.title' => ({required String item}) => 'Vil du slette denne ${item}',
			'prompt.subscriptionModal.title' => 'Abonnement udløbet!',
			'prompt.subscriptionModal.message' => 'Abonnér venligst for at fortsætte.',
			'form.fullName.label' => _root.common.fullName,
			'form.fullName.hint' => 'Indtast ${_root.common.fullName}',
			'form.fullName.errors.required' => 'Indtast venligst dit ${_root.common.fullName}',
			'form.email.label' => _root.common.email,
			'form.email.hint' => 'Indtast din ${_root.common.email}',
			'form.email.errors.required' => 'Indtast venligst din ${_root.common.email} adresse',
			'form.email.errors.invalid' => '⦸ Ugyldig e-mail, prøv venligst igen',
			'form.password.label' => _root.common.password,
			'form.password.hint' => '* * * * * * * *',
			'form.password.errors.required' => 'Indtast venligst din ${_root.common.password}',
			'form.password.errors.minLength' => ({required Object count}) => 'Adgangskoden skal være mindst ${count} tegn!',
			'form.confirmPassword.label' => 'Bekræft ${_root.common.password}',
			'form.confirmPassword.hint' => '* * * * * * * *',
			'form.confirmPassword.errors.required' => 'Indtast venligst din ${_root.common.password}',
			'form.confirmPassword.errors.notMatched' => 'Bekræftelsesadgangskoden stemmer ikke overens!',
			'form.mobileNumber.label' => _root.common.mobileNumber,
			'form.mobileNumber.hint' => '(+60) 555-0123',
			'form.mobileNumber.errors.required' => 'Indtast venligst dit ${_root.common.mobileNumber}',
			'form.address1.label' => '${_root.common.address} 1',
			'form.address1.hint' => 'Husnummer og gadenavn',
			'form.address1.errors.required' => 'Indtast venligst din ${_root.form.address1.label}',
			'form.address2.label' => '${_root.common.address} 2',
			'form.address2.hint' => 'Lejlighed, suite, enhed osv.',
			'form.address2.errors.required' => 'Indtast venligst din ${_root.form.address2.label}',
			'form.postalCode.label' => _root.common.postalCode,
			'form.postalCode.hint' => 'Indtast ${_root.common.postalCode}',
			'form.postalCode.errors.required' => 'Indtast venligst dit ${_root.common.postalCode}',
			'form.city.label' => _root.common.city,
			'form.city.hint' => 'Indtast ${_root.common.city} navn.',
			'form.city.errors.required' => 'Indtast venligst dit ${_root.common.city} navn.',
			'form.state.label' => _root.common.state,
			'form.state.hint' => 'Indtast ${_root.common.state} navn.',
			'form.state.errors.required' => 'Indtast venligst dit ${_root.common.state} navn.',
			'form.country.label' => _root.common.country,
			'form.country.hint' => 'Vælg ${_root.common.country}.',
			'form.country.errors.required' => 'Vælg venligst dit ${_root.common.country}',
			'form.otp.errors.required' => 'Indtast venligst engangskode (OTP).',
			'form.otp.errors.invalid' => 'Indtast venligst korrekt engangskode (OTP).',
			'form.title.label' => 'Titel',
			'form.title.hint' => 'Indtast titel',
			'form.title.errors.required' => 'Indtast venligst titel',
			'form.date.label' => ({required String label}) => '${label}',
			'form.date.hint' => ({required String label}) => 'Vælg ${_root.form.date.label(label: label)}',
			'form.date.errors.required' => ({required String label}) => 'Vælg venligst ${_root.form.date.label(label: label)}',
			'form.reason.label' => 'Årsag',
			'form.reason.hint' => 'Indtast årsag',
			'form.reason.errors.required' => 'Indtast venligst årsag',
			'form.withdrawMethod.label' => _root.common.withdrawMethod,
			'form.withdrawMethod.hint' => 'Vælg ${_root.common.withdrawMethod}',
			'form.withdrawMethod.errors.required' => 'Vælg venligst ${_root.common.withdrawMethod}',
			'form.fileField.label' => ({required String label}) => '${label}',
			'form.fileField.hint' => ({required String label}) => 'Upload ${label}',
			'form.fileField.errors.required' => ({required String label}) => 'Vælg venligst ${label}',
			'form.note.label' => ({required String note}) => '${note}',
			'form.note.hint' => ({required String note}) => 'Indtast ${_root.form.note.label(note: note)}',
			'form.note.errors.required' => ({required String note}) => 'Indtast venligst ${_root.form.note.label(note: note)}',
			'form.gender.label' => _root.common.gender,
			'form.gender.hint' => 'Vælg ${_root.common.gender}',
			'form.gender.errors.required' => 'Vælg venligst ${_root.common.gender}',
			'form.anyField.label' => ({required String label}) => '${label}',
			'form.anyField.hint' => ({required String label}) => 'Indtast ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.required' => ({required String label}) => 'Indtast venligst ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.invalid' => ({required String label}) => 'Indtast venligst gyldig ${_root.form.anyField.label(label: label)}',
			'form.anyDropdown.label' => ({required String label}) => '${label}',
			'form.anyDropdown.hint' => ({required String label}) => 'Vælg ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.required' => ({required String label}) => 'Vælg venligst ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.invalid' => ({required String label}) => 'Vælg venligst gyldig ${_root.form.anyDropdown.label(label: label)}',
			'action.next' => 'Næste',
			'action.getStarted' => 'Kom i gang',
			'action.skip' => 'Spring over',
			'action.select' => 'Vælg',
			'action.save' => 'Gem',
			'action.signIn' => 'Log ind',
			'action.signUp' => 'Tilmeld',
			'action.kContinue' => 'Fortsæt',
			'action.clearAll' => 'Ryd alt',
			'action.cancelRenting' => _root.common.cancelRenting,
			'action.send' => 'Send',
			'action.pay' => 'Betal',
			'action.remove' => 'Fjern',
			'action.goBack' => 'Gå tilbage',
			'action.buyNow' => 'Køb nu',
			_ => null,
		} ?? switch (path) {
			'action.no' => 'Nej',
			'action.open' => 'Åbn',
			'action.addProperty' => 'Tilføj ejendom',
			'action.process' => 'Behandl',
			'action.approve' => 'Godkend',
			'action.reject' => 'Afvis',
			'action.viewRent' => 'Se lejemål',
			'action.openNavigationMenu' => 'Åbn navigationsmenu',
			'action.seeAll' => 'Se alle',
			'action.update' => 'Opdater',
			'action.printTransaction' => 'Udskriv transaktion',
			'action.payoutRequest' => 'Anmodning om udbetaling',
			'action.addNew' => '+ Tilføj ny',
			'action.sendRequest' => 'Send anmodning',
			'action.print' => 'Udskriv',
			'action.requestForRefund' => 'Anmod om tilbagebetaling',
			'action.previous' => 'Forrige',
			'action.delete' => 'Slet',
			'action.applyProperty' => 'Ansøg om ejendom',
			'action.viewApplication' => 'Se ansøgning',
			'action.inviteTenant' => 'Inviter lejer',
			'action.inviteRent' => 'Inviter til leje',
			'action.cancel' => 'Annuller',
			'action.accept' => 'Accepter',
			'action.submit' => 'Indsend',
			'action.yes' => 'Ja',
			'action.okay' => 'Okay',
			'action.confirm' => 'Bekræft',
			'action.apply' => 'Anvend',
			'action.reset' => 'Nulstil',
			'action.retry' => 'Prøv igen',
			'action.viewAll' => 'Se alle',
			'action.addMore' => 'Tilføj mere',
			'action.done' => 'Færdig',
			'pages.language.appbarTitle' => '${_root.action.select} ${_root.common.language}',
			'pages.onboard.onboardData.data1.title' => 'Find din ejendom',
			'pages.onboard.onboardData.data1.description' => 'Vi har gjort det nemt at finde et sted, der passer til dit liv — uanset om det er et værelse, en lejlighed eller et hus.',
			'pages.onboard.onboardData.data2.title' => 'Lejlighed i byen',
			'pages.onboard.onboardData.data2.description' => 'Vi sparer dig tid ved hurtigt at matche dig med den perfekte ejendom, før den er væk, så du kan nyde dit nye hjem, eller list din egen gratis.',
			'pages.onboard.onboardData.data3.title' => 'Dit komfortable hus',
			'pages.onboard.onboardData.data3.description' => 'Hvis du leder efter et sted at bo, så tag et kig på vores huse til leje. Vi har et bredt udvalg af huse, du kan vælge imellem i hele landet.',
			'pages.signIn.title' => 'Velkommen tilbage',
			'pages.signIn.subtitle' => 'Log ind nu for at begynde en fantastisk rejse.',
			'pages.signIn.extra.rememberMe' => 'Husk mig',
			'pages.signIn.extra.signUpNavigator' => ({required InlineSpanBuilder getStarted}) => TextSpan(children: [ const TextSpan(text: 'Har du ikke en konto? '), getStarted(_root.action.getStarted), ]), 
			'pages.signIn.extra.forgotPassword' => '${_root.common.forgotPassword}?',
			'pages.forgotPassword.title' => 'Glemt adgangskode',
			'pages.forgotPassword.subtitle' => 'Indtast din e-mailadresse for at gendanne din adgangskode.',
			'pages.otpVerification.title' => 'Verifikation',
			'pages.otpVerification.subtitle' => ({required String email}) => '6-cifret pinkode er sendt til din e-mailadresse. ${email}',
			'pages.otpVerification.extra.codeResend.codeSendIn' => ({required Object minutes, required Object seconds}) => 'Kode sendt om ${minutes}:${seconds}',
			'pages.otpVerification.extra.codeResend.resendCode' => ({required InlineSpanBuilder resendCode}) => TextSpan(children: [ const TextSpan(text: ' '), resendCode('Send kode igen'), const TextSpan(text: ' '), ]), 
			'pages.resetPassword.title' => 'Nulstil adgangskode',
			'pages.resetPassword.subtitle' => 'Nulstil din adgangskode for at gendanne og logge ind på din konto',
			'pages.resetPassword.extra.dialog.title' => 'Ændret!',
			'pages.resetPassword.extra.dialog.subtitle' => 'Log ind med din nye adgangskode.\n Omdirigerer dig til log ind...',
			'pages.signUp.title' => 'Opret en konto',
			'pages.signUp.subtitle' => 'Tilmeld dig nu for at begynde en fantastisk rejse',
			'pages.signUp.extra.signInNavigator' => ({required InlineSpanBuilder signIn}) => TextSpan(children: [ const TextSpan(text: 'Har du en konto? '), signIn(_root.action.signIn), ]), 
			'pages.welcome.title' => 'Hvem er du?',
			'pages.welcome.subtitle' => 'Vælg venligst muligheden nedenfor.',
			'pages.welcome.extra.landlordTag' => 'Administrer dine egne ejendomme',
			'pages.welcome.extra.tenantTag' => 'Log ind på din lejerkonto',
			'pages.aboutUs.appbarTitle' => _root.common.aboutUs,
			'pages.termsAndConditions.appbarTitle' => _root.common.termsAndConditions,
			'pages.notificationList.appbarTitle' => 'Notifikationer',
			'pages.contactUs.appbarTitle' => _root.common.contactUs,
			'pages.contactUs.extra.messageHint' => 'Besked...',
			'pages.cancelRenting.appbarTitle' => _root.common.cancelRenting,
			'pages.cancelRenting.title' => 'Hvorfor ${_root.common.cancelRenting}?',
			'pages.cancelRenting.form.reason.hint' => 'Skriv årsag',
			'pages.cancelRenting.form.reason.errors.required' => 'Indtast venligst årsagen til annullering af lejemålet',
			'pages.invoiceDetails.appbarTitle' => _root.common.viewDetails,
			'pages.offlinePayment.appbarTitle' => 'Offline betaling',
			'pages.offlinePayment.form.paymentNote.label' => 'Betalingsnote (${_root.common.optional})',
			'pages.offlinePayment.form.paymentNote.hint' => 'Indtast noget tekst...',
			'pages.offlinePayment.extra.payAmount' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Betalingsbeløb: '), amount, ]), 
			'pages.offlinePayment.extra.accountHolderName' => 'Kontohavers navn',
			'pages.offlinePayment.extra.accountNumber' => 'Kontonummer',
			'pages.offlinePayment.extra.swiftCode' => 'Swift kode',
			'pages.offlinePayment.extra.branch' => 'Filial',
			'pages.offlinePayment.extra.fileTypeHint' => ({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [ const TextSpan(text: 'Vælg kun filer i formatet '), fileType('JPG, PNG,PDF'), const TextSpan(text: ' Eller '), fileType('DOC'), const TextSpan(text: '. Filstørrelse '), fileSize('2000 KB'), ]), 
			'pages.paymentStatus.success.actionButton' => 'Se faktura',
			'pages.paymentStatus.success.title' => _root.common.thankYou,
			'pages.paymentStatus.success.description' => 'Vi gennemgår betalingen og godkender den inden for 24 timer.',
			'pages.paymentStatus.fail.actionButton' => 'Prøv igen',
			'pages.paymentStatus.fail.title' => 'Ups! Betaling mislykkedes',
			'pages.paymentStatus.fail.description' => 'Din transaktion er mislykkedes på grund af en teknisk fejl.',
			'pages.propertyDetails.extra.landlord' => ({required InlineSpan landlordName}) => TextSpan(children: [ TextSpan(text: '${_root.common.landlord}: '), landlordName, ]), 
			'pages.propertyDetails.extra.ratingReviews' => ({required InlineSpan rating, required InlineSpanBuilder reviews}) => TextSpan(children: [ rating, const TextSpan(text: ' '), reviews(_root.common.reviews), ]), 
			'pages.propertyDetails.extra.features' => ({required InlineSpanBuilder fa}) => TextSpan(children: [ const TextSpan(text: 'Funktioner '), fa('(Faciliteter & Bekvemmeligheder)'), ]), 
			'pages.propertyDetails.extra.selectRentalPeriod' => 'Vælg lejeperiode',
			'pages.propertyDetails.extra.writeAReview' => '+ Skriv en anmeldelse',
			'pages.search.appbarTitle' => 'Søg',
			'pages.search.extra.hint' => 'Søg efter grunde, lejligheder, værelser...',
			'pages.search.extra.noRecentSearch' => 'Du har ingen seneste søgninger.',
			'pages.subscriptionPlan.appbarTitle' => 'Vælg din plan',
			'pages.subscriptionPlan.extra.subscriptionPaymentSuccess' => 'Betaling af abonnement lykkedes.\nDu kan nu få adgang til de abonnerede funktioner.',
			'pages.landlordMaintenanceReport.totalMaintenanceCost' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Samlede vedligeholdelsesomkostninger: '), amount, ]), 
			'pages.landlordMaintenanceReport.maintenancePending' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}',
			'pages.landlordMaintenanceReport.maintenanceProcessing' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}',
			'pages.landlordMaintenanceReport.maintenanceCompleted' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}',
			'pages.landlordMaintenanceReport.maintenanceRejected' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}',
			'enums.propertyStatus.allProperty' => 'Alle ejendomme',
			'enums.propertyStatus.pending' => 'Afventer',
			'enums.propertyStatus.active' => 'Aktiv',
			'enums.propertyStatus.inactive' => 'Inaktiv',
			'enums.propertyStatus.rejected' => 'Afvist',
			'enums.propertyType.rent' => 'Leje',
			'enums.propertyType.sale' => 'Salg',
			'enums.propertyCategory.apartment' => 'Lejlighed',
			'enums.propertyCategory.house' => 'Hus',
			'enums.propertyCategory.commercial' => 'Erhverv',
			'enums.propertyCategory.land' => 'Grund',
			'enums.propertyCategory.room' => 'Værelse',
			'enums.propertyCategory.unitOrFlat' => 'Enhed / Lejlighed',
			'enums.propertyCategory.bungalow' => 'Bungalow',
			'enums.propertyCategory.plot' => 'Parcel',
			'enums.applicationStatus.all' => 'Alle',
			'enums.applicationStatus.pending' => 'Afventer',
			'enums.applicationStatus.processing' => 'Behandles',
			'enums.applicationStatus.approved' => 'Godkendt',
			'enums.applicationStatus.rejected' => 'Afvist',
			'enums.myRentStatus.pending' => 'Afventer',
			'enums.myRentStatus.processing' => 'Behandles',
			'enums.myRentStatus.active' => 'Aktiv',
			'enums.myRentStatus.expired' => 'Udløbet',
			'enums.myRentStatus.cancelled' => 'Annulleret',
			'enums.maintenanceStatus.pending' => 'Afventer',
			'enums.maintenanceStatus.processing' => 'Behandles',
			'enums.maintenanceStatus.rejected' => 'Afvist',
			'enums.maintenanceStatus.completed' => 'Fuldført',
			'enums.tenantProfileType.privateIndividual' => 'Privat (Individuel)',
			'enums.tenantProfileType.company' => 'Firma',
			'enums.tenantType.newTenant' => 'Ny lejer',
			'enums.tenantType.activeTenant' => 'Aktiv lejer',
			'enums.tenantType.expiredTenant' => 'Udløbet lejer',
			'enums.paymentStatus.all' => 'Alle',
			'enums.paymentStatus.pending' => 'Afventer',
			'enums.paymentStatus.paid' => 'Betalt',
			'enums.paymentStatus.unpaid' => 'Ubetalt',
			'enums.paymentStatus.rejected' => 'Afvist',
			'enums.paymentStatus.refund' => 'Tilbagebetaling',
			'enums.paymentOptions.onlinePayment' => 'Online betaling',
			'enums.paymentOptions.offlinePayment' => 'Offline betaling',
			'enums.paymentType.securityDeposit' => 'Depositum',
			'enums.paymentType.rentPayment' => 'Huslejebetaling',
			'enums.paymentType.subscription' => 'Abonnement',
			'enums.gender.male' => 'Mand',
			'enums.gender.female' => 'Kvinde',
			'enums.gender.other' => 'Andet',
			'enums.ecRelation.wife' => 'Kone',
			'enums.ecRelation.parent' => 'Forælder',
			'enums.ecRelation.friend' => 'Ven',
			'enums.ecRelation.brother' => 'Bror',
			'enums.ecRelation.sister' => 'Søster',
			'enums.ecRelation.child' => 'Barn',
			'enums.vehicleType.car' => 'Bil',
			'enums.vehicleType.motorcycles' => 'Motorcykler',
			'enums.vehicleType.lorry' => 'Lastbil',
			'enums.sortBy.lowToHigh' => 'Lav til høj',
			'enums.sortBy.highToLow' => 'Høj til lav',
			'enums.residentialType.flat' => 'Lejlighed',
			'enums.residentialType.apartment' => 'Ejerlejlighed',
			'enums.residentialType.condominium' => 'Ejerlejlighed',
			'enums.residentialType.serviceResidence' => 'Servicebolig',
			'enums.residentialType.studio' => 'Studiolejlighed',
			'enums.residentialType.duplex' => 'Dobbelthus',
			'enums.residentialType.townhouseCondo' => 'Rækkehus Ejerlejlighed',
			'enums.residentialType.condo' => 'Ejerlejlighed / Servicebolig / Penthouse',
			'enums.residentialType.house' => 'Huse',
			'enums.residentialType.shoplot' => 'Butikslokale',
			'enums.residentialType.sharing' => 'Deling af hus / lejlighed',
			'enums.residentialType.others' => 'Andre',
			'enums.floorRange.high' => 'Høj',
			'enums.floorRange.medium' => 'Medium',
			'enums.floorRange.low' => 'Lav',
			'enums.furnishings.fullyFurnished' => 'Fuldt møbleret',
			'enums.furnishings.partiallyFurnished' => 'Delvist møbleret',
			'enums.furnishings.notFurnished' => 'Ikke møbleret',
			'enums.commercialPropertyType.officeSpace' => 'Kontorlokale',
			'enums.commercialPropertyType.retailSpace' => 'Detailhandelslokale',
			'enums.commercialPropertyType.shopLot' => 'Butikslokale',
			'enums.commercialPropertyType.warehouseFactory' => 'Lager / Fabrik',
			'enums.commercialPropertyType.hotelResort' => 'Hotel / Resort',
			'enums.commercialPropertyType.sofo' => 'Sofo',
			'enums.commercialPropertyType.soho' => 'Soho',
			'enums.commercialPropertyType.sovo' => 'Sovo',
			'enums.commercialPropertyType.others' => 'Andre',
			'enums.landPropertyType.residential' => 'Beboelse',
			'enums.landPropertyType.industrial' => 'Industriel',
			'enums.landPropertyType.agricultural' => 'Landbrugs',
			'enums.landPropertyType.commercial' => 'Erhverv',
			'enums.landPropertyType.mixedDevelopment' => 'Blandet udvikling',
			'enums.landPropertyType.others' => 'Andre',
			'enums.minimumRentalPeriod.sixMonths' => '6 Måneder',
			'enums.minimumRentalPeriod.oneYear' => '1 År',
			'enums.minimumRentalPeriod.oneAndHalfYears' => '1,5 År',
			'enums.minimumRentalPeriod.twoYears' => '2 År',
			'enums.minimumRentalPeriod.twoAndHalfYears' => '2,5 År',
			'enums.dropdownDateFilter.daily' => 'Dagligt',
			'enums.dropdownDateFilter.weekly' => 'Ugentligt',
			'enums.dropdownDateFilter.monthly' => 'Månedligt',
			'enums.dropdownDateFilter.yearly' => 'Årligt',
			'enums.dropdownDateFilter.custom' => 'Brugerdefineret',
			'enums.bungalowType.modern' => 'Moderne',
			'enums.bungalowType.cottage' => 'Sommerhus',
			'enums.bungalowType.luxury' => 'Luksus',
			'enums.bungalowType.ecoSmart' => 'Øko / Smart',
			'enums.bungalowType.beachSide' => 'Ved stranden',
			'enums.bungalowType.others' => 'Andre',
			_ => null,
		};
	}
}
