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
class TranslationsEt with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEt({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.et,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <et>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsEt _root = this; // ignore: unused_field

	@override 
	TranslationsEt $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEt(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$et common = _Translations$common$et._(_root);
	@override late final _Translations$exceptions$et exceptions = _Translations$exceptions$et._(_root);
	@override late final _Translations$prompt$et prompt = _Translations$prompt$et._(_root);
	@override late final _Translations$form$et form = _Translations$form$et._(_root);
	@override late final _Translations$action$et action = _Translations$action$et._(_root);
	@override late final _Translations$pages$et pages = _Translations$pages$et._(_root);
	@override late final _Translations$enums$et enums = _Translations$enums$et._(_root);
}

// Path: common
class _Translations$common$et implements Translations$common$en {
	_Translations$common$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get profile => 'Profiil';
	@override String get language => 'Keel';
	@override String get subscriptionPlan => 'Liitumisplaan';
	@override String get contactUs => 'Võta meiega ühendust';
	@override String get termsAndConditions => 'Tingimused';
	@override String get aboutUs => 'Meist';
	@override String get logout => 'Logi välja';
	@override String get editProfile => 'Muuda profiili';
	@override String get fullName => 'Täisnimi';
	@override String get email => 'E-post';
	@override String get mobileNumber => 'Mobiilinumber';
	@override String get address => 'Aadress';
	@override String get postalCode => 'Postiindeks';
	@override String get city => 'Linn';
	@override String get country => 'Riik';
	@override String get state => 'Maakond/Osariik';
	@override String get password => 'Parool';
	@override String get forgotPassword => 'Unustasin parooli';
	@override String get tenant => 'Üürnik';
	@override String get landlord => 'Üürileandja';
	@override String get cancelRenting => 'Tühista üürimine';
	@override String get startDate => 'Alguskuupäev';
	@override String get endDate => 'Lõppkuupäev';
	@override String get fromDate => 'Alates kuupäevast';
	@override String get toDate => 'Kuni kuupäevani';
	@override String get online => 'Internetis';
	@override String get bankList => 'Pangaloend';
	@override String get withdrawMethod => 'Väljamakse meetod';
	@override String get uploadPaymentReceipt => 'Laadi üles maksekviitung';
	@override TextSpan offlinePaymentNote({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [
		const TextSpan(text: 'Märkus: '),
		note('Makse nõuab administraatori käsitsi kinnitust'),
		const TextSpan(text: ' '),
		duraion('24~48 tunni jooksul.'),
	]);
	@override String get reviews => 'Arvustused';
	@override String get description => 'Kirjeldus';
	@override String get about => 'Teave';
	@override String get propertyTypes => 'Kinnisvara tüübid';
	@override String get features => 'Omadused';
	@override String get floorPlans => 'Põrandaplaanid';
	@override String get buildingDetails => 'Hoone detailid';
	@override String get buildingName => 'Hoone nimi';
	@override String get propertyAddress => 'Kinnisvara aadress';
	@override String get completionYear => 'Valmimisaasta';
	@override String get lotNumber => 'Krundi number';
	@override String get residentialType => 'Elamutüüp';
	@override String get furnishings => 'Sisustus';
	@override String get floorRange => 'Korruse vahemik';
	@override String get bedrooms => 'Magamistoad';
	@override String get bathrooms => 'Vannitoad';
	@override String get propertySize => 'Kinnisvara suurus';
	@override String get rentalPeriod => 'Üüriperiood';
	@override String get securityDeposit => 'Tagatisraha';
	@override String get utilityBill => 'Kommunaalarve';
	@override String get facilities => 'Rajatised';
	@override String get amenities => 'Mugavused';
	@override String get expiringReason => 'Aegumise põhjus';
	@override String get tenantDetails => 'Üürniku detailid';
	@override String get typeOfTenant => 'Üürniku tüüp';
	@override String get tenantName => 'Üürniku nimi';
	@override String get nidPassport => 'ID/Pass';
	@override String get nidPassportId => '${_root.common.nidPassport} ID';
	@override String get tenantId => 'Üürniku ID';
	@override String get dateOfBirth => 'Sünnikuupäev';
	@override String get gender => 'Sugu';
	@override String get nominee => 'Volitatud isik';
	@override String get name => 'Nimi';
	@override String get optional => 'Valikuline';
	@override String get nomineeName => '${_root.common.nominee} ${_root.common.name}';
	@override String get nomineeEmail => '${_root.common.nominee} ${_root.common.email}';
	@override late final _Translations$common$nomineeMobile$et nomineeMobile = _Translations$common$nomineeMobile$et._(_root);
	@override String get emergencyContact => 'Hädaabikontakt';
	@override String get relation => 'Suhe';
	@override String get relationWith => '${_root.common.relation} isikuga';
	@override String get relationWithYou => '${_root.common.relation} Teiega';
	@override String get company => 'Ettevõte';
	@override String get companyName => '${_root.common.company} ${_root.common.name}';
	@override String get companySSMNo => '${_root.common.company} Äriregistri nr.';
	@override String get workplace => 'Töökoht';
	@override String get officePhoneNo => 'Kontori telefoninumber';
	@override String get officeMobileNo => 'Kontori ${_root.common.mobileNumber}';
	@override String get vehicle => 'Sõiduk';
	@override late final _Translations$common$vehiclesInfo$et vehiclesInfo = _Translations$common$vehiclesInfo$et._(_root);
	@override String get vehiclesType => '${_root.common.vehicle} tüüp';
	@override late final _Translations$common$vehicleRegistrationNo$et vehicleRegistrationNo = _Translations$common$vehicleRegistrationNo$et._(_root);
	@override String get vehicleBrand => '${_root.common.vehicle} Mark';
	@override String get rentProperty => 'Üüri kinnisvara';
	@override String get propertyDetails => 'Kinnisvara detailid';
	@override String get propertyId => 'Kinnisvara ID';
	@override String get propertyType => 'Kinnisvara tüüp';
	@override String get propertyName => 'Kinnisvara nimi';
	@override String get paymentDetails => 'Makse detailid';
	@override String get monthlyRent => 'Kuuüür';
	@override String get thisMonthPayment => 'Selle kuu makse';
	@override String get totalPaidRent => 'Üüritud summa kokku';
	@override String get dueRent => 'Tasumata üür';
	@override String get rentStartDate => 'Üüri ${_root.common.startDate}';
	@override String get rentEndDate => 'Üüri ${_root.common.endDate}';
	@override String get status => 'Olek';
	@override String get rentAgreementPdf => 'Üürilepingu PDF';
	@override String get noFile => 'Fail puudub';
	@override String get tenantImageOp => 'Üürniku pilt ${_root.common.optional}';
	@override String get addNewVechicle => 'Lisa uus sõiduk';
	@override String get uploadNidPassport => 'Laadi üles ID/Pass';
	@override String get nidPassportUploadNote => 'Vastu võetakse ainult pildifailid. Faili limiit kuni 2.5 MB.';
	@override String get search => 'Otsi';
	@override String get sortBy => 'Sorteeri';
	@override String get subscription => 'Liitumine';
	@override String get downloading => 'Allalaadimine...';
	@override String get downloadSuccess => 'Fail laaditi edukalt alla!';
	@override String get addPropertyBannerTitle => 'Kas soovite oma kinnisvara välja üürida?';
	@override String get application => 'Avaldus';
	@override String get tenantHasPaidDeposit => 'Üürnik on deposiidi tasunud.';
	@override String get askProcessingRentApplication => 'Kas olete kindel, et soovite seda üürimise taotlust töödelda?';
	@override String get dateAndTime => 'Kuupäev ja kellaaeg';
	@override String get applicationDetails => 'Avalduse detailid';
	@override String get depositStatus => 'Deposiidi olek';
	@override String get uploadRentAgreement => 'Laadi üles üürileping';
	@override String get uploadFilePDF => 'Laadi üles fail (PDF)';
	@override String get askSelectRentAgreement => 'Palun valige lepingudokument.';
	@override String get landlordRentAgreementPDF => 'Üürileandja üürilepingu PDF';
	@override String get tenantRentAgreementPDF => 'Üürniku üürilepingu PDF';
	@override TextSpan landlordApplicationApproveNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Märkus: '),
		note('Kinnita avaldus alles pärast seda, kui üürnik on deposiidimakse sooritanud.'),
	]);
	@override String get reasonOfRejection => 'Keeldumise põhjus';
	@override String get youveRejectedThisApplication => 'Olete selle avalduse tagasi lükanud';
	@override String get landlordDetails => 'Üürileandja detailid';
	@override String get landlordName => 'Üürileandja nimi';
	@override String get downloadRentAgreement => 'Laadi alla üürileping';
	@override TextSpan acceptTermsConditions({required InlineSpanBuilder toc}) => TextSpan(children: [
		const TextSpan(text: 'Nõustu '),
		toc('Tingimustega'),
	]);
	@override TextSpan tenantAgreementSignNote1({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Märkus: '),
		note('Palun laadige alla ja lugege leping. Palun saatke allkirjastatud leping üürileandjale WhatsAppi või e-posti teel.'),
	]);
	@override TextSpan tenantAgreementSignNote2({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Märkus: '),
		note('Üürileandja kinnitab avalduse, kui üürnik tasub tagatisraha, kommunaalkulud ja ühe kuu ettemakse.'),
	]);
	@override TextSpan completeRentAgreementPdf({required InlineSpanBuilder complete}) => TextSpan(children: [
		const TextSpan(text: 'Üürileping (PDF) '),
		complete('Täielik leping'),
	]);
	@override TextSpan tenantApplicationDepositNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Märkus : '),
		note('Üürileandja kinnitab avalduse, kui üürnik tasub tagatisraha, kommunaalkulud ja ühe kuu ettemakse.'),
	]);
	@override String get whatsapp => 'Whatsapp';
	@override String get applicationList => 'Avaldusteloend';
	@override String get viewDetails => 'Vaata detaile';
	@override String get searchHint => '${_root.common.search}...';
	@override String get home => 'Avaleht';
	@override String get dashboard => 'Armatuurlaud';
	@override String get tenants => 'Üürnikud';
	@override String get maintenance => 'Hooldus';
	@override String get maintenanceList => 'Hooldusloend';
	@override String get maintenanceReport => 'Hooldusaruanne';
	@override String get labor => 'Tööjõud';
	@override String get applications => 'Avalduse';
	@override String get rentInvitation => 'Üürikutse';
	@override String get payment => 'Makse';
	@override String get rentPayment => 'Üüri makse';
	@override String get depositUtilityPayment => 'Deposiidi ja kommunaalteenuste makse';
	@override String get refundRequest => 'Tagasimakse taotlus';
	@override String get withdrawRequest => 'Väljamakse taotlus';
	@override String get myProperty => 'Minu kinnisvara';
	@override String get myRent => 'Minu üür';
	@override String get wishlist => 'Sooviloend';
	@override String get properties => 'Kinnisvarad';
	@override String get allProperties => 'Kõik kinnisvarad';
	@override String get totalPropery => 'Kinnisvara kokku';
	@override String get occupied => 'Hõivatud';
	@override String get vacant => 'Vaba';
	@override String get accounting => 'Raamatupidamine';
	@override String get totalIncome => 'Sissetulek kokku';
	@override String get totalExpense => 'Kulu kokku';
	@override String get currentBalance => 'Praegune saldo';
	@override String get totalWithdrawal => 'Väljamakse kokku';
	@override String get totalProperties => 'Kinnisvarade kokku';
	@override String get totalTenant => 'Üürnikud kokku';
	@override String get totalRentPaid => 'Makstud üür kokku';
	@override String get totalRentDue => 'Tasumata üür kokku';
	@override String get totalApplication => 'Avalduse kokku';
	@override String get pendingApplication => 'Ootel avaldus';
	@override String get processingApplication => 'Töötlemisel avaldus';
	@override String get approveApplication => 'Kinnitatud avaldus';
	@override String get rejectApplication => 'Tagasilükatud avaldus';
	@override String get maintenanceCost => 'Hoolduskulu';
	@override String get transactionSummary => 'Tehingute kokkuvõte';
	@override String get maintenanceRequest => 'Hooldustaotlus';
	@override String get notifications => 'Teavitused';
	@override String get myProperties => 'Minu kinnisvarad';
	@override String get recommendationProperties => 'Soovitatavad kinnisvarad';
	@override String get laborList => 'Tööjõu loend';
	@override String get addLabor => 'Lisa tööjõud';
	@override String get laborDetails => 'Tööjõu detailid';
	@override String get laborSalary => 'Tööjõu palk';
	@override String get editLabor => 'Muuda tööjõudu';
	@override String get addNewLabor => 'Lisa uus tööjõud';
	@override String get enterAmount => 'Sisesta summa';
	@override String get maintenanceDetails => 'Hoolduse detailid';
	@override String get laborName => 'Tööjõu nimi';
	@override String get comment => 'Kommentaar';
	@override String get image => 'Pilt';
	@override String get complete => 'Lõpetatud';
	@override String get details => 'Detailid';
	@override String get title => 'Pealkiri';
	@override String get date => 'Kuupäev';
	@override String get reason => 'Põhjus';
	@override String get edit => 'Muuda';
	@override String get property => 'Kinnisvara';
	@override String get completeYourProfile => 'Täienda oma profiili';
	@override String get profileImage => 'Profiilipilt';
	@override String get imagePickHint => 'Ainult JPEG & PNG pildifailid maksimaalse suurusega 120x120 pikslit.';
	@override String get invoiceId => 'Arve ID';
	@override String get depositAmount => 'Deposiidi summa';
	@override String get landlordPhone => 'Üürileandja telefon';
	@override String get rentalAdvance => 'Üüri ettemakse';
	@override String get totalAmount => 'Kogusumma';
	@override String get rentAmount => 'Üürisumma';
	@override String get adminCharge => 'Haldustasu';
	@override String get editAccount => 'Muuda kontot';
	@override String get addNewAccount => 'Lisa uus konto';
	@override String get transactionId => 'Tehingu ID';
	@override String get transactionType => 'Tehingu tüüp';
	@override String get requestDate => 'Taotluse kuupäev';
	@override String get amount => 'Summa';
	@override String get fee => 'Tasu';
	@override String get paymentStatus => 'Makse olek';
	@override String get generatedTime => 'Genereeritud aeg';
	@override TextSpan systemGeneratedReportHint({required InlineSpan appName}) => TextSpan(children: [
		const TextSpan(text: 'See on süsteemi genereeritud aruanne '),
		appName,
	]);
	@override String get withdrawHistory => 'Väljamaksete ajalugu';
	@override String get history => 'Ajalugu';
	@override String get withdrawAmount => 'Väljamakse summa';
	@override String get availableBalance => 'Saadavalolev saldo';
	@override String get withdrawCharge => 'Väljamakse tasu';
	@override String get paymentMethod => 'Makseviis';
	@override String get requestSendSuccess => 'Taotlus saadetud edukalt!';
	@override String get paymentReceiptSubmitSuccess => 'Maksekviitung esitati edukalt.';
	@override String get refundReason => 'Tagasimakse põhjus';
	@override String get note => 'Märkus';
	@override String get refundReceiveSuccess => 'Tagasimakse edukalt laekunud.';
	@override String get downloadPaymentReceipt => 'Laadi alla maksekviitung';
	@override String get invoice => 'Arve';
	@override String get selectPropertyToSeeInvoice => 'Vali kinnisvara arve numbri nägemiseks...';
	@override String get bankAccName => 'Pangakonto nimi';
	@override String get bankName => 'Panga nimi';
	@override String get bankAccNum => 'Pangakonto number';
	@override String get thankYou => 'Aitäh!';
	@override String get basicInfo => 'Põhiandmed';
	@override String get descriptionPricing => 'Kirjeldus ja hinnakujundus';
	@override String get contact => 'Kontakt';
	@override String get photos => 'Fotod';
	@override String get successfullySubmitted => 'Edukalt esitatud!';
	@override String get editProperty => 'Muuda kinnisvara';
	@override String get addNewProperty => 'Lisa uus kinnisvara';
	@override String get propertyManageRequestSuccess => 'Teie reklaam on esitatud ülevaatamiseks.';
	@override String get postAnotherProperty => 'Postita veel üks kinnisvara';
	@override String get browseYourProperty => 'Sirvi oma kinnisvara';
	@override TextSpan stepIndicator({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [
		const TextSpan(text: 'Samm '),
		step,
		const TextSpan(text: ' / '),
		totalSteps,
	]);
	@override String get whatWouldYouLikeToPost => 'Mida sooviksite postitada?';
	@override String get category => 'Kategooria';
	@override String get invalidCategory => 'Kehtetu kategooria';
	@override String get unitNumber => 'Ühiku number';
	@override String get sqft => 'ruutjalga';
	@override String get propertySizeMustBeGreaterThan0 => 'Kinnisvara suurus peab olema suurem kui null';
	@override String get whatAreTheFacility => 'Millised on rajatised?';
	@override String get whatAreTheAmenity => 'Millised on mugavused?';
	@override String get parkingLot => 'Parkimiskoht';
	@override String get houseType => 'Maja tüüp';
	@override String get value => 'Väärtus';
	@override String get unitLotSize => 'Ühiku / Krundi suurus';
	@override String get landSize => 'Maa suurus';
	@override String get acres => 'aakrit';
	@override String get roomSize => 'Toa suurus';
	@override String get askTenantPreference => 'Milline on teie üürniku eelistus?';
	@override String get couple => 'Paar';
	@override String describeTheProperty({required String propertyType}) => 'Kirjeldage ${propertyType}';
	@override String get adTitle => 'Kuulutuse pealkiri';
	@override String get minimumRentalPeriod => 'Minimaalne üüriperiood';
	@override String get whatsappNumber => '${_root.common.whatsapp} number';
	@override String get hideOrDisplayEmail => 'Peida või kuva e-posti aadress';
	@override String thankYouForPostingProperty({required String appName}) => 'Täname postitamise eest ${appName}!';
	@override String get propertyList => 'Kinnisvara loend';
	@override String get newInviteRent => 'Uus üürikutse';
	@override String get rentAgreement => 'Üürileping';
	@override String get rentDetails => 'Üüri detailid';
	@override TextSpan landlordRentInvitationPendingNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Märkus: '),
		note('Palun oodake, kuni üürnik kutse vastu võtab.'),
	]);
	@override String get rent => 'Üür';
	@override String get editTenant => 'Muuda üürnikku';
	@override String get addNewTenant => 'Lisa uus üürnik';
	@override String get shareInstallLink => 'Jaga installilinki';
	@override String get tenantList => 'Üürnike loend';
	@override String get editMaintenanceRequest => 'Muuda hooldustaotlust';
	@override String get addNewMaintenance => 'Lisa uus hooldus';
	@override String get landlordId => 'Üürileandja ID';
	@override TextSpan tenantAgrementUnderReviewNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Märkus '),
		note('Teie leping on ülevaatamisel. Palun oodake, kuni üürileandja teie üürimise kinnitab.'),
	]);
	@override String get editReview => 'Muuda arvustust';
	@override String get writeAReview => 'Kirjuta arvustus';
	@override String get selectRating => 'Vali hinne';
	@override String get enterYourOpinion => 'Sisesta oma arvamus';
	@override String get askToEnterReviewMsg => 'Palun sisestage arvustuse sõnum';
	@override String get pressBackAgainToExit => 'Väljumiseks vajutage uuesti tagasi.';
	@override String get selectPaymentMethod => 'Vali makseviis';
	@override String get filter => 'Filter';
	@override String get perMonth => '/1 Kuu';
	@override String searchHintWithAppName({required String appName}) => 'Otsi midagi ${appName}...';
	@override String get propertyInfo => 'Kinnisvara info';
	@override String get units => 'Ühikud';
	@override String get depositPeriod => 'Deposiidi periood';
	@override String get facilitiesList => 'Rajatiste loend';
	@override String get facility => 'Rajatised';
	@override String get amenity => 'Mugavus';
	@override String get amenitiesList => 'Mugavuste loend';
	@override String get addNewFacility => 'Lisa uus rajatis';
	@override String get editFacility => 'Muuda rajatist';
	@override String get facilityName => 'Rajatise nimi';
	@override String get amenityName => 'Mugavuse nimi';
	@override String get addNewAmenity => 'Lisa uus mugavus';
	@override String get editAmenity => 'Muuda mugavust';
	@override String get family => 'Perekond';
	@override String get lateFee => 'Hilineja tasu';
	@override String get lateFeeAfterDays => '${_root.common.lateFee} (päeva) möödudes';
	@override String propertyPricing({required String propertyType}) => '${propertyType} hinnakujundus';
	@override String get thankYouSoMuchYouHaveJustPublishedYourProperty => 'Suur tänu, et just avaldasite oma kinnisvara';
	@override String get titleAndDescription => 'Pealkiri ja kirjeldus';
	@override String get rentPricing => 'Üüri hinnakujundus';
	@override String get step => 'Samm';
	@override String get of => 'JÄRGI';
	@override String get pricing => 'Hinnakujundus';
	@override String get sameRentForAllUnit => 'Sama üür kõigi ühikute jaoks';
	@override String get unit => 'ühik';
	@override String get pleaseSelectAnUnitFirst => 'Palun valige kõigepealt ühik.';
	@override String get saleAmount => 'Müügisumma';
	@override String get selectCategory => 'Vali kategooria';
	@override String get pleaseSelectACategory => 'Palun valige kategooria';
	@override String get pleaseEnterAdTitle => 'Palun sisestage kuulutuse pealkiri';
	@override String get addCoverPhoto => 'Lisa kaanefoto';
	@override String get findAProperty => 'Leia kinnisvara';
	@override String get categories => 'Kategooriad';
	@override String get recmmendedProperties => 'Soovitatavad kinnisvarad';
	@override String get recentSearch => 'Hiljutised otsingud';
	@override String get pleaseEnterYourAccountNumber => 'Palun sisestage oma kontonumber.';
	@override String get pleaseSelectALanguageToContinue => 'Palun valige jätkamiseks keel.';
	@override String get subscribe => 'Telli';
	@override String get noFacilitiesFound => 'Rajatisi ei leitud!';
	@override String get invalidLaborDetailsPleaseTryAgain => 'Kehtetud tööjõu detailid, palun proovige uuesti';
	@override String get maintenanceWork => 'Hooldustöö';
	@override String get selectLabor => 'Vali tööjõud';
	@override String get enterMaintenanceCost => 'Sisesta hoolduskulu';
	@override String get pleaseEnterMaintenanceCost => 'Palun sisestage hoolduskulu';
	@override String get writeComment => 'Kirjuta kommentaar';
	@override String get maintenancePending => 'Hooldus ootel';
	@override String get yourEarnings => 'Teie teenistus';
	@override String get totalPaid => 'Tasutud kokku';
	@override String get linkANewBankAccount => 'Seo uus pangakonto';
	@override String get payoutRequest => 'Väljamakse taotlus';
}

// Path: exceptions
class _Translations$exceptions$et implements Translations$exceptions$en {
	_Translations$exceptions$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get somethingWentWrong => 'Midagi läks valesti, proovige uuesti';
	@override String get noNidPassport => 'ID/Passi pilti ei esitatud.';
	@override String get noRentPropertyFound => 'Selle üürniku jaoks üüritavat kinnisvara ei leitud.';
	@override String get noPropertyFoundWithKeyWord => 'Kinnisvara ei leitud!\nPalun proovige teiste märksõnadega';
	@override String get noSubscriptionFoundRefreshPage => 'Liitumisplaani ei leitud!\nPalun värskendage lehte ja proovige uuesti.';
	@override String invalidApiDataRefreshPage({required String dataType}) => 'Kehtetu ${dataType} teave! Palun värskendage lehte ja proovige uuesti.';
	@override String get invalidDownloadUrl => 'Kehtetu allalaadimis-URL!';
	@override String failedToSaveFile({required String error}) => 'Faili salvestamine ebaõnnestus! ${error}';
	@override String errorOpeningFile({required String error}) => 'Viga faili avamisel! ${error}';
	@override String get noVehicleInfoProvided => 'Sõidukiteavet ei esitatud.';
	@override String get yourApplicationRejected => 'Teie avaldus on tagasi lükatud';
	@override late final _Translations$exceptions$noApplicationFoundHint$et noApplicationFoundHint = _Translations$exceptions$noApplicationFoundHint$et._(_root);
	@override late final _Translations$exceptions$noPropertyFoundHint$et noPropertyFoundHint = _Translations$exceptions$noPropertyFoundHint$et._(_root);
	@override String get noImageProvided => 'Pilti ei esitatud';
	@override late final _Translations$exceptions$noStatusMaintenantFound$et noStatusMaintenantFound = _Translations$exceptions$noStatusMaintenantFound$et._(_root);
	@override String get noDepositFound => 'Tagatisraha ei leitud!\nPalun vaadake tagatisraha, kui see on saadaval';
	@override String get noRentPaymentFound => 'Üüri makset ei leitud!\nPalun vaadake üüri makseid, kui need on saadaval';
	@override String get transactionSummaryApiException => 'Tehingute kokkuvõtte saamine ebaõnnestus.';
	@override String get noWithdrawRequestFound => 'Taotlust ei leitud!\nPalun proovige luua väljamakse taotlus, et seda siin näha.';
	@override String get withdrawRequestNotApproved => 'See väljamakse taotlus pole kinnitatud!.';
	@override String get nonZeroError => 'Palun sisestage kehtiv summa, mis on suurem kui null.';
	@override String minAmountError({required String minValue}) => 'Summa peab olema vähemalt ${minValue}.';
	@override String maxAmountError({required String maxValue}) => 'Summa ei tohi ületada ${maxValue}.';
	@override String get selectPaymentMethodHint => 'Palun valige esmalt makseviis.';
	@override late final _Translations$exceptions$noStatusRefundReqFound$et noStatusRefundReqFound = _Translations$exceptions$noStatusRefundReqFound$et._(_root);
	@override late final _Translations$exceptions$refundRequestHint$et refundRequestHint = _Translations$exceptions$refundRequestHint$et._(_root);
	@override String oneToTenRequiredField({required String value}) => 'Palun valige ${value} number';
	@override String get invalidDateRange => 'Kehtetu kuupäevavahemik.';
	@override String valueMustBeGreaterThanZero({required String value}) => '${value} peab olema suurem kui null.';
	@override late final _Translations$exceptions$editProperty$et editProperty = _Translations$exceptions$editProperty$et._(_root);
	@override late final _Translations$exceptions$rentInvitation$et rentInvitation = _Translations$exceptions$rentInvitation$et._(_root);
	@override String get notenantFoundList => 'Üürnikke pole!\nPalun proovige lisada üürnik, et teda siin näha.';
	@override String get noFeaturesProvided => 'Omadusi ei esitatud.';
	@override String get noNotificationFound => 'Teavitusi pole saadaval.\nSaate oma teavitusi siin näha, kui need on saadaval.';
	@override String get noFacilitiesFound => 'Rajatisi ei leitud.';
	@override String get noAmenitiesFound => 'Mugavusi ei leitud!';
	@override String get noLaborFound => 'Tööjõudu ei leitud\nPalun proovige hiljem uuesti.';
	@override String get areYouSureYouWantToRemoveThisUnit => 'Kas olete kindel, et soovite selle ühiku eemaldada?';
}

// Path: prompt
class _Translations$prompt$et implements Translations$prompt$en {
	_Translations$prompt$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$logout$et logout = _Translations$prompt$logout$et._(_root);
	@override late final _Translations$prompt$application$et application = _Translations$prompt$application$et._(_root);
	@override late final _Translations$prompt$labor$et labor = _Translations$prompt$labor$et._(_root);
	@override late final _Translations$prompt$maintenanceRequest$et maintenanceRequest = _Translations$prompt$maintenanceRequest$et._(_root);
	@override late final _Translations$prompt$withdrawMethod$et withdrawMethod = _Translations$prompt$withdrawMethod$et._(_root);
	@override late final _Translations$prompt$unsavedChanges$et unsavedChanges = _Translations$prompt$unsavedChanges$et._(_root);
	@override late final _Translations$prompt$property$et property = _Translations$prompt$property$et._(_root);
	@override late final _Translations$prompt$rentInvitation$et rentInvitation = _Translations$prompt$rentInvitation$et._(_root);
	@override late final _Translations$prompt$sessionExpired$et sessionExpired = _Translations$prompt$sessionExpired$et._(_root);
	@override late final _Translations$prompt$noInternet$et noInternet = _Translations$prompt$noInternet$et._(_root);
	@override late final _Translations$prompt$permissionHandler$et permissionHandler = _Translations$prompt$permissionHandler$et._(_root);
	@override late final _Translations$prompt$imagePicker$et imagePicker = _Translations$prompt$imagePicker$et._(_root);
	@override late final _Translations$prompt$verificationDialog$et verificationDialog = _Translations$prompt$verificationDialog$et._(_root);
	@override late final _Translations$prompt$notification$et notification = _Translations$prompt$notification$et._(_root);
	@override late final _Translations$prompt$genericDeletePrompt$et genericDeletePrompt = _Translations$prompt$genericDeletePrompt$et._(_root);
	@override late final _Translations$prompt$subscriptionModal$et subscriptionModal = _Translations$prompt$subscriptionModal$et._(_root);
}

// Path: form
class _Translations$form$et implements Translations$form$en {
	_Translations$form$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$fullName$et fullName = _Translations$form$fullName$et._(_root);
	@override late final _Translations$form$email$et email = _Translations$form$email$et._(_root);
	@override late final _Translations$form$password$et password = _Translations$form$password$et._(_root);
	@override late final _Translations$form$confirmPassword$et confirmPassword = _Translations$form$confirmPassword$et._(_root);
	@override late final _Translations$form$mobileNumber$et mobileNumber = _Translations$form$mobileNumber$et._(_root);
	@override late final _Translations$form$address1$et address1 = _Translations$form$address1$et._(_root);
	@override late final _Translations$form$address2$et address2 = _Translations$form$address2$et._(_root);
	@override late final _Translations$form$postalCode$et postalCode = _Translations$form$postalCode$et._(_root);
	@override late final _Translations$form$city$et city = _Translations$form$city$et._(_root);
	@override late final _Translations$form$state$et state = _Translations$form$state$et._(_root);
	@override late final _Translations$form$country$et country = _Translations$form$country$et._(_root);
	@override late final _Translations$form$otp$et otp = _Translations$form$otp$et._(_root);
	@override late final _Translations$form$title$et title = _Translations$form$title$et._(_root);
	@override late final _Translations$form$date$et date = _Translations$form$date$et._(_root);
	@override late final _Translations$form$reason$et reason = _Translations$form$reason$et._(_root);
	@override late final _Translations$form$withdrawMethod$et withdrawMethod = _Translations$form$withdrawMethod$et._(_root);
	@override late final _Translations$form$fileField$et fileField = _Translations$form$fileField$et._(_root);
	@override late final _Translations$form$note$et note = _Translations$form$note$et._(_root);
	@override late final _Translations$form$gender$et gender = _Translations$form$gender$et._(_root);
	@override late final _Translations$form$anyField$et anyField = _Translations$form$anyField$et._(_root);
	@override late final _Translations$form$anyDropdown$et anyDropdown = _Translations$form$anyDropdown$et._(_root);
}

// Path: action
class _Translations$action$et implements Translations$action$en {
	_Translations$action$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get next => 'Järgmine';
	@override String get getStarted => 'Alusta';
	@override String get skip => 'Jäta vahele';
	@override String get select => 'Vali';
	@override String get save => 'Salvesta';
	@override String get signIn => 'Logi sisse';
	@override String get signUp => 'Registreeri';
	@override String get kContinue => 'Jätka';
	@override String get clearAll => 'Kustuta kõik';
	@override String get cancelRenting => _root.common.cancelRenting;
	@override String get send => 'Saada';
	@override String get pay => 'Maksa';
	@override String get remove => 'Eemalda';
	@override String get goBack => 'Mine tagasi';
	@override String get buyNow => 'Osta nüüd';
	@override String get no => 'Ei';
	@override String get open => 'Ava';
	@override String get addProperty => 'Lisa kinnisvara';
	@override String get process => 'Töötle';
	@override String get approve => 'Kinnita';
	@override String get reject => 'Lükka tagasi';
	@override String get viewRent => 'Vaata üürimist';
	@override String get openNavigationMenu => 'Ava navigeerimismenüü';
	@override String get seeAll => 'Vaata kõiki';
	@override String get update => 'Uuenda';
	@override String get printTransaction => 'Prindi tehing';
	@override String get payoutRequest => 'Väljamakse taotlus';
	@override String get addNew => '+ Lisa uus';
	@override String get sendRequest => 'Saada taotlus';
	@override String get print => 'Prindi';
	@override String get requestForRefund => 'Taotle tagasimakset';
	@override String get previous => 'Eelmine';
	@override String get delete => 'Kustuta';
	@override String get applyProperty => 'Taotle kinnisvara';
	@override String get viewApplication => 'Vaata avaldust';
	@override String get inviteTenant => 'Kutsu üürnik';
	@override String get inviteRent => 'Kutsu üürima';
	@override String get cancel => 'Tühista';
	@override String get accept => 'Nõustu';
	@override String get submit => 'Esita';
	@override String get yes => 'Jah';
	@override String get okay => 'Selge';
	@override String get confirm => 'Kinnita';
	@override String get apply => 'Rakenda';
	@override String get reset => 'Lähtesta';
	@override String get retry => 'Proovi uuesti';
	@override String get viewAll => 'Vaata kõiki';
	@override String get addMore => 'Lisa veel';
	@override String get done => 'Valmis';
}

// Path: pages
class _Translations$pages$et implements Translations$pages$en {
	_Translations$pages$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$language$et language = _Translations$pages$language$et._(_root);
	@override late final _Translations$pages$onboard$et onboard = _Translations$pages$onboard$et._(_root);
	@override late final _Translations$pages$signIn$et signIn = _Translations$pages$signIn$et._(_root);
	@override late final _Translations$pages$forgotPassword$et forgotPassword = _Translations$pages$forgotPassword$et._(_root);
	@override late final _Translations$pages$otpVerification$et otpVerification = _Translations$pages$otpVerification$et._(_root);
	@override late final _Translations$pages$resetPassword$et resetPassword = _Translations$pages$resetPassword$et._(_root);
	@override late final _Translations$pages$signUp$et signUp = _Translations$pages$signUp$et._(_root);
	@override late final _Translations$pages$welcome$et welcome = _Translations$pages$welcome$et._(_root);
	@override late final _Translations$pages$aboutUs$et aboutUs = _Translations$pages$aboutUs$et._(_root);
	@override late final _Translations$pages$termsAndConditions$et termsAndConditions = _Translations$pages$termsAndConditions$et._(_root);
	@override late final _Translations$pages$notificationList$et notificationList = _Translations$pages$notificationList$et._(_root);
	@override late final _Translations$pages$contactUs$et contactUs = _Translations$pages$contactUs$et._(_root);
	@override late final _Translations$pages$cancelRenting$et cancelRenting = _Translations$pages$cancelRenting$et._(_root);
	@override late final _Translations$pages$invoiceDetails$et invoiceDetails = _Translations$pages$invoiceDetails$et._(_root);
	@override late final _Translations$pages$offlinePayment$et offlinePayment = _Translations$pages$offlinePayment$et._(_root);
	@override late final _Translations$pages$paymentStatus$et paymentStatus = _Translations$pages$paymentStatus$et._(_root);
	@override late final _Translations$pages$propertyDetails$et propertyDetails = _Translations$pages$propertyDetails$et._(_root);
	@override late final _Translations$pages$search$et search = _Translations$pages$search$et._(_root);
	@override late final _Translations$pages$subscriptionPlan$et subscriptionPlan = _Translations$pages$subscriptionPlan$et._(_root);
	@override late final _Translations$pages$landlordMaintenanceReport$et landlordMaintenanceReport = _Translations$pages$landlordMaintenanceReport$et._(_root);
}

// Path: enums
class _Translations$enums$et implements Translations$enums$en {
	_Translations$enums$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$enums$propertyStatus$et propertyStatus = _Translations$enums$propertyStatus$et._(_root);
	@override late final _Translations$enums$propertyType$et propertyType = _Translations$enums$propertyType$et._(_root);
	@override late final _Translations$enums$propertyCategory$et propertyCategory = _Translations$enums$propertyCategory$et._(_root);
	@override late final _Translations$enums$applicationStatus$et applicationStatus = _Translations$enums$applicationStatus$et._(_root);
	@override late final _Translations$enums$myRentStatus$et myRentStatus = _Translations$enums$myRentStatus$et._(_root);
	@override late final _Translations$enums$maintenanceStatus$et maintenanceStatus = _Translations$enums$maintenanceStatus$et._(_root);
	@override late final _Translations$enums$tenantProfileType$et tenantProfileType = _Translations$enums$tenantProfileType$et._(_root);
	@override late final _Translations$enums$tenantType$et tenantType = _Translations$enums$tenantType$et._(_root);
	@override late final _Translations$enums$paymentStatus$et paymentStatus = _Translations$enums$paymentStatus$et._(_root);
	@override late final _Translations$enums$paymentOptions$et paymentOptions = _Translations$enums$paymentOptions$et._(_root);
	@override late final _Translations$enums$paymentType$et paymentType = _Translations$enums$paymentType$et._(_root);
	@override late final _Translations$enums$gender$et gender = _Translations$enums$gender$et._(_root);
	@override late final _Translations$enums$ecRelation$et ecRelation = _Translations$enums$ecRelation$et._(_root);
	@override late final _Translations$enums$vehicleType$et vehicleType = _Translations$enums$vehicleType$et._(_root);
	@override late final _Translations$enums$sortBy$et sortBy = _Translations$enums$sortBy$et._(_root);
	@override late final _Translations$enums$residentialType$et residentialType = _Translations$enums$residentialType$et._(_root);
	@override late final _Translations$enums$floorRange$et floorRange = _Translations$enums$floorRange$et._(_root);
	@override late final _Translations$enums$furnishings$et furnishings = _Translations$enums$furnishings$et._(_root);
	@override late final _Translations$enums$commercialPropertyType$et commercialPropertyType = _Translations$enums$commercialPropertyType$et._(_root);
	@override late final _Translations$enums$landPropertyType$et landPropertyType = _Translations$enums$landPropertyType$et._(_root);
	@override late final _Translations$enums$minimumRentalPeriod$et minimumRentalPeriod = _Translations$enums$minimumRentalPeriod$et._(_root);
	@override late final _Translations$enums$dropdownDateFilter$et dropdownDateFilter = _Translations$enums$dropdownDateFilter$et._(_root);
	@override late final _Translations$enums$bungalowType$et bungalowType = _Translations$enums$bungalowType$et._(_root);
}

// Path: common.nomineeMobile
class _Translations$common$nomineeMobile$et implements Translations$common$nomineeMobile$en {
	_Translations$common$nomineeMobile$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get short => '${_root.common.nominee} Mob. Nr.';
	@override String get full => '${_root.common.nominee} ${_root.common.mobileNumber}';
}

// Path: common.vehiclesInfo
class _Translations$common$vehiclesInfo$et implements Translations$common$vehiclesInfo$en {
	_Translations$common$vehiclesInfo$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get plain => 'Sõiduki teave';
	@override String get optional => 'Sõiduki teave (${_root.common.optional})';
}

// Path: common.vehicleRegistrationNo
class _Translations$common$vehicleRegistrationNo$et implements Translations$common$vehicleRegistrationNo$en {
	_Translations$common$vehicleRegistrationNo$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get normal => 'Sõiduki registreerimisnumber';
	@override String get short => 'Reg. nr.';
	@override String get alt => 'Numbrimärk';
}

// Path: exceptions.noApplicationFoundHint
class _Translations$exceptions$noApplicationFoundHint$et implements Translations$exceptions$noApplicationFoundHint$en {
	_Translations$exceptions$noApplicationFoundHint$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String template({required String subject}) => 'Avaldust ei leitud!\n${subject} kuvatakse siin, kui see on saadaval.';
	@override late final _Translations$exceptions$noApplicationFoundHint$subjects$et subjects = _Translations$exceptions$noApplicationFoundHint$subjects$et._(_root);
}

// Path: exceptions.noPropertyFoundHint
class _Translations$exceptions$noPropertyFoundHint$et implements Translations$exceptions$noPropertyFoundHint$en {
	_Translations$exceptions$noPropertyFoundHint$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get landlordHome => 'Kinnisvara ei leitud!\nPalun proovige lisada kinnisvara, et seda siin näha.';
	@override String get tenantRecommended => 'Soovitatavaid kinnisvarasid ei leitud\nPalun proovige hiljem uuesti.';
	@override String get tenantAllProperty => 'Kinnisvarad pole saadaval\nPalun proovige hiljem uuesti.';
}

// Path: exceptions.noStatusMaintenantFound
class _Translations$exceptions$noStatusMaintenantFound$et implements Translations$exceptions$noStatusMaintenantFound$en {
	_Translations$exceptions$noStatusMaintenantFound$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Hooldust ${status} ei leitud.';
	@override String get tenant => 'Hooldust ei leitud! Hooldustaotluse nägemiseks võite selle luua siin.';
}

// Path: exceptions.noStatusRefundReqFound
class _Translations$exceptions$noStatusRefundReqFound$et implements Translations$exceptions$noStatusRefundReqFound$en {
	_Translations$exceptions$noStatusRefundReqFound$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Tagasimakse taotlust ${status} ei leitud!\nSaate tagasimakse taotlusi siin näha, kui need on saadaval.';
	@override String get tenant => 'Tagasimakse taotlust ei leitud!\nSaate tagasimakse taotluse luua, et seda siin näha.';
}

// Path: exceptions.refundRequestHint
class _Translations$exceptions$refundRequestHint$et implements Translations$exceptions$refundRequestHint$en {
	_Translations$exceptions$refundRequestHint$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get inTenantList => 'Üürnik kinnitab tagasimakse, kui ta raha tagasi saab';
	@override String get tenantReqSuccess => 'Me vaatame tagasimakse taotluse üle ja kinnitame selle 24 tunni jooksul.';
}

// Path: exceptions.editProperty
class _Translations$exceptions$editProperty$et implements Translations$exceptions$editProperty$en {
	_Translations$exceptions$editProperty$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get rentalChange => 'Üürikinnisvara muutub. See peab kehtima (olema efektiivne) ainult järgmise kuu üürimakse jaoks.';
	@override String get deleteOnRent => 'Teie kinnisvara on juba üürniku poolt üüritud. Seda ei saa kustutada enne, kui üürnik on esmalt eemaldatud';
	@override String get alreayRented => 'See kinnisvara on juba üüritud. Palun proovige hiljem uuesti.\nVõi võite lisateabe saamiseks üürileandjaga ühendust võtta.';
}

// Path: exceptions.rentInvitation
class _Translations$exceptions$rentInvitation$et implements Translations$exceptions$rentInvitation$en {
	_Translations$exceptions$rentInvitation$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get landlordNoRentInvitation => 'Üürikutset ei leitud!\nPalun proovige luua üürikutse, et seda siin näha.';
	@override String get tenantNoRentInvitation => 'Üürikutset ei leitud!\nSaate üürikutseid siin näha, kui need on saadaval.';
}

// Path: prompt.logout
class _Translations$prompt$logout$et implements Translations$prompt$logout$en {
	_Translations$prompt$logout$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => _root.common.logout;
	@override String get message => 'Kas olete kindel, et soovite välja logida?';
}

// Path: prompt.application
class _Translations$prompt$application$et implements Translations$prompt$application$en {
	_Translations$prompt$application$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Miks te lükkate selle avalduse tagasi?';
	@override late final _Translations$prompt$application$applicationSent$et applicationSent = _Translations$prompt$application$applicationSent$et._(_root);
}

// Path: prompt.labor
class _Translations$prompt$labor$et implements Translations$prompt$labor$en {
	_Translations$prompt$labor$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$labor$delete$et delete = _Translations$prompt$labor$delete$et._(_root);
}

// Path: prompt.maintenanceRequest
class _Translations$prompt$maintenanceRequest$et implements Translations$prompt$maintenanceRequest$en {
	_Translations$prompt$maintenanceRequest$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Miks lükatakse see taotlus tagasi?';
	@override String get processTitle => 'Kas olete kindel, et töötlete seda hooldustaotlust?';
	@override String get completeTitle => 'Töö lõpetatud?';
}

// Path: prompt.withdrawMethod
class _Translations$prompt$withdrawMethod$et implements Translations$prompt$withdrawMethod$en {
	_Translations$prompt$withdrawMethod$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get deleteTitle => 'Kustuta väljamakse meetod?';
	@override String get deleteDescription => 'Kas olete kindel, et soovite selle väljamakse meetodi kustutada?';
}

// Path: prompt.unsavedChanges
class _Translations$prompt$unsavedChanges$et implements Translations$prompt$unsavedChanges$en {
	_Translations$prompt$unsavedChanges$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kas olete kindel, et soovite tagasi minna?';
	@override String get message => 'Muudetud väljad ei salvestata!';
}

// Path: prompt.property
class _Translations$prompt$property$et implements Translations$prompt$property$en {
	_Translations$prompt$property$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$property$delete$et delete = _Translations$prompt$property$delete$et._(_root);
}

// Path: prompt.rentInvitation
class _Translations$prompt$rentInvitation$et implements Translations$prompt$rentInvitation$en {
	_Translations$prompt$rentInvitation$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$rentInvitation$landlordApprove$et landlordApprove = _Translations$prompt$rentInvitation$landlordApprove$et._(_root);
	@override late final _Translations$prompt$rentInvitation$tenantAccept$et tenantAccept = _Translations$prompt$rentInvitation$tenantAccept$et._(_root);
}

// Path: prompt.sessionExpired
class _Translations$prompt$sessionExpired$et implements Translations$prompt$sessionExpired$en {
	_Translations$prompt$sessionExpired$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Seanss aegus';
	@override String get message => 'Teie seanss on aegunud. Palun logige uuesti sisse';
	@override String get action => 'Logi sisse';
}

// Path: prompt.noInternet
class _Translations$prompt$noInternet$et implements Translations$prompt$noInternet$en {
	_Translations$prompt$noInternet$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Puudub Internetiühendus';
	@override String get message => 'Palun kontrollige oma Wi-Fi või mobiilivõrgu ühendust ja proovige uuesti';
	@override String get action => 'Proovi uuesti';
}

// Path: prompt.permissionHandler
class _Translations$prompt$permissionHandler$et implements Translations$prompt$permissionHandler$en {
	_Translations$prompt$permissionHandler$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Luba on vajalik!';
	@override String get message => 'Teil on vaja anda lubasid rakenduse seadetes. Kas soovite seaded kohe avada?';
}

// Path: prompt.imagePicker
class _Translations$prompt$imagePicker$et implements Translations$prompt$imagePicker$en {
	_Translations$prompt$imagePicker$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vali valik';
	@override String get gallery => 'Galerii';
	@override String get camera => 'Kaamera';
}

// Path: prompt.verificationDialog
class _Translations$prompt$verificationDialog$et implements Translations$prompt$verificationDialog$en {
	_Translations$prompt$verificationDialog$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kinnita oma e-post';
	@override String get message => 'Oleme saatnud kinnituskoodi e-kirja teel';
	@override String messageWithEmail({required String? email}) => '${_root.prompt.verificationDialog.message} aadressile ${email}';
}

// Path: prompt.notification
class _Translations$prompt$notification$et implements Translations$prompt$notification$en {
	_Translations$prompt$notification$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get clearTitle => 'Kustuta teavitused?';
	@override String get clearMessage => 'Kas olete kindel, et kustutate kõik teavitused?';
}

// Path: prompt.genericDeletePrompt
class _Translations$prompt$genericDeletePrompt$et implements Translations$prompt$genericDeletePrompt$en {
	_Translations$prompt$genericDeletePrompt$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String title({required String item}) => 'Kas soovite selle ${item} kustutada';
}

// Path: prompt.subscriptionModal
class _Translations$prompt$subscriptionModal$et implements Translations$prompt$subscriptionModal$en {
	_Translations$prompt$subscriptionModal$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Liitumine aegus!';
	@override String get message => 'Palun tellige jätkamiseks.';
}

// Path: form.fullName
class _Translations$form$fullName$et implements Translations$form$fullName$en {
	_Translations$form$fullName$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.fullName;
	@override String get hint => 'Sisesta ${_root.common.fullName}';
	@override late final _Translations$form$fullName$errors$et errors = _Translations$form$fullName$errors$et._(_root);
}

// Path: form.email
class _Translations$form$email$et implements Translations$form$email$en {
	_Translations$form$email$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.email;
	@override String get hint => 'Sisesta oma ${_root.common.email}';
	@override late final _Translations$form$email$errors$et errors = _Translations$form$email$errors$et._(_root);
}

// Path: form.password
class _Translations$form$password$et implements Translations$form$password$en {
	_Translations$form$password$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.password;
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$password$errors$et errors = _Translations$form$password$errors$et._(_root);
}

// Path: form.confirmPassword
class _Translations$form$confirmPassword$et implements Translations$form$confirmPassword$en {
	_Translations$form$confirmPassword$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get label => 'Kinnita ${_root.common.password}';
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$confirmPassword$errors$et errors = _Translations$form$confirmPassword$errors$et._(_root);
}

// Path: form.mobileNumber
class _Translations$form$mobileNumber$et implements Translations$form$mobileNumber$en {
	_Translations$form$mobileNumber$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.mobileNumber;
	@override String get hint => '(+60) 555-0123';
	@override late final _Translations$form$mobileNumber$errors$et errors = _Translations$form$mobileNumber$errors$et._(_root);
}

// Path: form.address1
class _Translations$form$address1$et implements Translations$form$address1$en {
	_Translations$form$address1$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 1';
	@override String get hint => 'Maja number ja tänava nimi';
	@override late final _Translations$form$address1$errors$et errors = _Translations$form$address1$errors$et._(_root);
}

// Path: form.address2
class _Translations$form$address2$et implements Translations$form$address2$en {
	_Translations$form$address2$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 2';
	@override String get hint => 'Korter, sviit, ühik jne';
	@override late final _Translations$form$address2$errors$et errors = _Translations$form$address2$errors$et._(_root);
}

// Path: form.postalCode
class _Translations$form$postalCode$et implements Translations$form$postalCode$en {
	_Translations$form$postalCode$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.postalCode;
	@override String get hint => 'Sisesta ${_root.common.postalCode}';
	@override late final _Translations$form$postalCode$errors$et errors = _Translations$form$postalCode$errors$et._(_root);
}

// Path: form.city
class _Translations$form$city$et implements Translations$form$city$en {
	_Translations$form$city$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.city;
	@override String get hint => 'Sisesta ${_root.common.city} nimi.';
	@override late final _Translations$form$city$errors$et errors = _Translations$form$city$errors$et._(_root);
}

// Path: form.state
class _Translations$form$state$et implements Translations$form$state$en {
	_Translations$form$state$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.state;
	@override String get hint => 'Sisesta ${_root.common.state} nimi.';
	@override late final _Translations$form$state$errors$et errors = _Translations$form$state$errors$et._(_root);
}

// Path: form.country
class _Translations$form$country$et implements Translations$form$country$en {
	_Translations$form$country$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.country;
	@override String get hint => 'Vali ${_root.common.country}.';
	@override late final _Translations$form$country$errors$et errors = _Translations$form$country$errors$et._(_root);
}

// Path: form.otp
class _Translations$form$otp$et implements Translations$form$otp$en {
	_Translations$form$otp$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$otp$errors$et errors = _Translations$form$otp$errors$et._(_root);
}

// Path: form.title
class _Translations$form$title$et implements Translations$form$title$en {
	_Translations$form$title$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get label => 'Pealkiri';
	@override String get hint => 'Sisesta pealkiri';
	@override late final _Translations$form$title$errors$et errors = _Translations$form$title$errors$et._(_root);
}

// Path: form.date
class _Translations$form$date$et implements Translations$form$date$en {
	_Translations$form$date$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Vali ${_root.form.date.label(label: label)}';
	@override late final _Translations$form$date$errors$et errors = _Translations$form$date$errors$et._(_root);
}

// Path: form.reason
class _Translations$form$reason$et implements Translations$form$reason$en {
	_Translations$form$reason$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get label => 'Põhjus';
	@override String get hint => 'Sisesta põhjus';
	@override late final _Translations$form$reason$errors$et errors = _Translations$form$reason$errors$et._(_root);
}

// Path: form.withdrawMethod
class _Translations$form$withdrawMethod$et implements Translations$form$withdrawMethod$en {
	_Translations$form$withdrawMethod$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.withdrawMethod;
	@override String get hint => 'Vali ${_root.common.withdrawMethod}';
	@override late final _Translations$form$withdrawMethod$errors$et errors = _Translations$form$withdrawMethod$errors$et._(_root);
}

// Path: form.fileField
class _Translations$form$fileField$et implements Translations$form$fileField$en {
	_Translations$form$fileField$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Laadi üles ${label}';
	@override late final _Translations$form$fileField$errors$et errors = _Translations$form$fileField$errors$et._(_root);
}

// Path: form.note
class _Translations$form$note$et implements Translations$form$note$en {
	_Translations$form$note$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String label({required String note}) => '${note}';
	@override String hint({required String note}) => 'Sisesta ${_root.form.note.label(note: note)}';
	@override late final _Translations$form$note$errors$et errors = _Translations$form$note$errors$et._(_root);
}

// Path: form.gender
class _Translations$form$gender$et implements Translations$form$gender$en {
	_Translations$form$gender$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.gender;
	@override String get hint => 'Vali ${_root.common.gender}';
	@override late final _Translations$form$gender$errors$et errors = _Translations$form$gender$errors$et._(_root);
}

// Path: form.anyField
class _Translations$form$anyField$et implements Translations$form$anyField$en {
	_Translations$form$anyField$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Sisesta ${_root.form.anyField.label(label: label)}';
	@override late final _Translations$form$anyField$errors$et errors = _Translations$form$anyField$errors$et._(_root);
}

// Path: form.anyDropdown
class _Translations$form$anyDropdown$et implements Translations$form$anyDropdown$en {
	_Translations$form$anyDropdown$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Vali ${_root.form.anyDropdown.label(label: label)}';
	@override late final _Translations$form$anyDropdown$errors$et errors = _Translations$form$anyDropdown$errors$et._(_root);
}

// Path: pages.language
class _Translations$pages$language$et implements Translations$pages$language$en {
	_Translations$pages$language$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => '${_root.action.select} ${_root.common.language}';
}

// Path: pages.onboard
class _Translations$pages$onboard$et implements Translations$pages$onboard$en {
	_Translations$pages$onboard$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$et onboardData = _Translations$pages$onboard$onboardData$et._(_root);
}

// Path: pages.signIn
class _Translations$pages$signIn$et implements Translations$pages$signIn$en {
	_Translations$pages$signIn$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tere tulemast tagasi';
	@override String get subtitle => 'Logi sisse kohe, et alustada imelist reisi.';
	@override late final _Translations$pages$signIn$extra$et extra = _Translations$pages$signIn$extra$et._(_root);
}

// Path: pages.forgotPassword
class _Translations$pages$forgotPassword$et implements Translations$pages$forgotPassword$en {
	_Translations$pages$forgotPassword$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Unustasin parooli';
	@override String get subtitle => 'Sisestage oma e-posti aadress parooli taastamiseks.';
}

// Path: pages.otpVerification
class _Translations$pages$otpVerification$et implements Translations$pages$otpVerification$en {
	_Translations$pages$otpVerification$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kinnitus';
	@override String subtitle({required String email}) => 'Teie e-posti aadressile on saadetud 6-kohaline PIN-kood. ${email}';
	@override late final _Translations$pages$otpVerification$extra$et extra = _Translations$pages$otpVerification$extra$et._(_root);
}

// Path: pages.resetPassword
class _Translations$pages$resetPassword$et implements Translations$pages$resetPassword$en {
	_Translations$pages$resetPassword$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Parooli lähtestamine';
	@override String get subtitle => 'Lähtestage oma parool taastamiseks ja logige oma kontole sisse';
	@override late final _Translations$pages$resetPassword$extra$et extra = _Translations$pages$resetPassword$extra$et._(_root);
}

// Path: pages.signUp
class _Translations$pages$signUp$et implements Translations$pages$signUp$en {
	_Translations$pages$signUp$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Loo konto';
	@override String get subtitle => 'Registreeruge kohe, et alustada imelist reisi';
	@override late final _Translations$pages$signUp$extra$et extra = _Translations$pages$signUp$extra$et._(_root);
}

// Path: pages.welcome
class _Translations$pages$welcome$et implements Translations$pages$welcome$en {
	_Translations$pages$welcome$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kes te olete?';
	@override String get subtitle => 'Palun valige allolev valik.';
	@override late final _Translations$pages$welcome$extra$et extra = _Translations$pages$welcome$extra$et._(_root);
}

// Path: pages.aboutUs
class _Translations$pages$aboutUs$et implements Translations$pages$aboutUs$en {
	_Translations$pages$aboutUs$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.aboutUs;
}

// Path: pages.termsAndConditions
class _Translations$pages$termsAndConditions$et implements Translations$pages$termsAndConditions$en {
	_Translations$pages$termsAndConditions$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.termsAndConditions;
}

// Path: pages.notificationList
class _Translations$pages$notificationList$et implements Translations$pages$notificationList$en {
	_Translations$pages$notificationList$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Teavitused';
}

// Path: pages.contactUs
class _Translations$pages$contactUs$et implements Translations$pages$contactUs$en {
	_Translations$pages$contactUs$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.contactUs;
	@override late final _Translations$pages$contactUs$extra$et extra = _Translations$pages$contactUs$extra$et._(_root);
}

// Path: pages.cancelRenting
class _Translations$pages$cancelRenting$et implements Translations$pages$cancelRenting$en {
	_Translations$pages$cancelRenting$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.cancelRenting;
	@override String get title => 'Miks te ${_root.common.cancelRenting}?';
	@override late final _Translations$pages$cancelRenting$form$et form = _Translations$pages$cancelRenting$form$et._(_root);
}

// Path: pages.invoiceDetails
class _Translations$pages$invoiceDetails$et implements Translations$pages$invoiceDetails$en {
	_Translations$pages$invoiceDetails$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.viewDetails;
}

// Path: pages.offlinePayment
class _Translations$pages$offlinePayment$et implements Translations$pages$offlinePayment$en {
	_Translations$pages$offlinePayment$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Võrguväline makse';
	@override late final _Translations$pages$offlinePayment$form$et form = _Translations$pages$offlinePayment$form$et._(_root);
	@override late final _Translations$pages$offlinePayment$extra$et extra = _Translations$pages$offlinePayment$extra$et._(_root);
}

// Path: pages.paymentStatus
class _Translations$pages$paymentStatus$et implements Translations$pages$paymentStatus$en {
	_Translations$pages$paymentStatus$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$paymentStatus$success$et success = _Translations$pages$paymentStatus$success$et._(_root);
	@override late final _Translations$pages$paymentStatus$fail$et fail = _Translations$pages$paymentStatus$fail$et._(_root);
}

// Path: pages.propertyDetails
class _Translations$pages$propertyDetails$et implements Translations$pages$propertyDetails$en {
	_Translations$pages$propertyDetails$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$propertyDetails$extra$et extra = _Translations$pages$propertyDetails$extra$et._(_root);
}

// Path: pages.search
class _Translations$pages$search$et implements Translations$pages$search$en {
	_Translations$pages$search$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Otsi';
	@override late final _Translations$pages$search$extra$et extra = _Translations$pages$search$extra$et._(_root);
}

// Path: pages.subscriptionPlan
class _Translations$pages$subscriptionPlan$et implements Translations$pages$subscriptionPlan$en {
	_Translations$pages$subscriptionPlan$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Vali oma plaan';
	@override late final _Translations$pages$subscriptionPlan$extra$et extra = _Translations$pages$subscriptionPlan$extra$et._(_root);
}

// Path: pages.landlordMaintenanceReport
class _Translations$pages$landlordMaintenanceReport$et implements Translations$pages$landlordMaintenanceReport$en {
	_Translations$pages$landlordMaintenanceReport$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override TextSpan totalMaintenanceCost({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Hoolduse kogukulu: '),
		amount,
	]);
	@override String get maintenancePending => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}';
	@override String get maintenanceProcessing => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}';
	@override String get maintenanceCompleted => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}';
	@override String get maintenanceRejected => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}';
}

// Path: enums.propertyStatus
class _Translations$enums$propertyStatus$et implements Translations$enums$propertyStatus$en {
	_Translations$enums$propertyStatus$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get allProperty => 'Kõik kinnisvarad';
	@override String get pending => 'Ootel';
	@override String get active => 'Aktiivne';
	@override String get inactive => 'Mitteaktiivne';
	@override String get rejected => 'Tagasi lükatud';
}

// Path: enums.propertyType
class _Translations$enums$propertyType$et implements Translations$enums$propertyType$en {
	_Translations$enums$propertyType$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get rent => 'Üür';
	@override String get sale => 'Müük';
}

// Path: enums.propertyCategory
class _Translations$enums$propertyCategory$et implements Translations$enums$propertyCategory$en {
	_Translations$enums$propertyCategory$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get apartment => 'Korter';
	@override String get house => 'Maja';
	@override String get commercial => 'Äripind';
	@override String get land => 'Maa';
	@override String get room => 'Tuba';
	@override String get unitOrFlat => 'Ühik / Korter';
	@override String get bungalow => 'Bungalo';
	@override String get plot => 'Krunt';
}

// Path: enums.applicationStatus
class _Translations$enums$applicationStatus$et implements Translations$enums$applicationStatus$en {
	_Translations$enums$applicationStatus$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get all => 'Kõik';
	@override String get pending => 'Ootel';
	@override String get processing => 'Töötlemisel';
	@override String get approved => 'Kinnitatud';
	@override String get rejected => 'Tagasi lükatud';
}

// Path: enums.myRentStatus
class _Translations$enums$myRentStatus$et implements Translations$enums$myRentStatus$en {
	_Translations$enums$myRentStatus$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get pending => 'Ootel';
	@override String get processing => 'Töötlemisel';
	@override String get active => 'Aktiivne';
	@override String get expired => 'Aegunud';
	@override String get cancelled => 'Tühistatud';
}

// Path: enums.maintenanceStatus
class _Translations$enums$maintenanceStatus$et implements Translations$enums$maintenanceStatus$en {
	_Translations$enums$maintenanceStatus$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get pending => 'Ootel';
	@override String get processing => 'Töötlemisel';
	@override String get rejected => 'Tagasi lükatud';
	@override String get completed => 'Lõpetatud';
}

// Path: enums.tenantProfileType
class _Translations$enums$tenantProfileType$et implements Translations$enums$tenantProfileType$en {
	_Translations$enums$tenantProfileType$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get privateIndividual => 'Eraisik (Individuaalne)';
	@override String get company => 'Ettevõte';
}

// Path: enums.tenantType
class _Translations$enums$tenantType$et implements Translations$enums$tenantType$en {
	_Translations$enums$tenantType$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get newTenant => 'Uus üürnik';
	@override String get activeTenant => 'Aktiivne üürnik';
	@override String get expiredTenant => 'Aegunud üürnik';
}

// Path: enums.paymentStatus
class _Translations$enums$paymentStatus$et implements Translations$enums$paymentStatus$en {
	_Translations$enums$paymentStatus$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get all => 'Kõik';
	@override String get pending => 'Ootel';
	@override String get paid => 'Makstud';
	@override String get unpaid => 'Maksmata';
	@override String get rejected => 'Tagasi lükatud';
	@override String get refund => 'Tagasimakse';
}

// Path: enums.paymentOptions
class _Translations$enums$paymentOptions$et implements Translations$enums$paymentOptions$en {
	_Translations$enums$paymentOptions$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get onlinePayment => 'Interneti makse';
	@override String get offlinePayment => 'Võrguväline makse';
}

// Path: enums.paymentType
class _Translations$enums$paymentType$et implements Translations$enums$paymentType$en {
	_Translations$enums$paymentType$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get securityDeposit => 'Tagatisraha';
	@override String get rentPayment => 'Üürimakse';
	@override String get subscription => 'Liitumine';
}

// Path: enums.gender
class _Translations$enums$gender$et implements Translations$enums$gender$en {
	_Translations$enums$gender$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get male => 'Mees';
	@override String get female => 'Naine';
	@override String get other => 'Muu';
}

// Path: enums.ecRelation
class _Translations$enums$ecRelation$et implements Translations$enums$ecRelation$en {
	_Translations$enums$ecRelation$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get wife => 'Naine';
	@override String get parent => 'Vanem';
	@override String get friend => 'Sõber';
	@override String get brother => 'Vend';
	@override String get sister => 'Õde';
	@override String get child => 'Laps';
}

// Path: enums.vehicleType
class _Translations$enums$vehicleType$et implements Translations$enums$vehicleType$en {
	_Translations$enums$vehicleType$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get car => 'Auto';
	@override String get motorcycles => 'Mootorrattad';
	@override String get lorry => 'Veoauto';
}

// Path: enums.sortBy
class _Translations$enums$sortBy$et implements Translations$enums$sortBy$en {
	_Translations$enums$sortBy$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get lowToHigh => 'Madalast kõrgeni';
	@override String get highToLow => 'Kõrgest madalani';
}

// Path: enums.residentialType
class _Translations$enums$residentialType$et implements Translations$enums$residentialType$en {
	_Translations$enums$residentialType$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get flat => 'Korter';
	@override String get apartment => 'Korter';
	@override String get condominium => 'Korteriühistu';
	@override String get serviceResidence => 'Teenindusresidents';
	@override String get studio => 'Stuudio';
	@override String get duplex => 'Kahekorruseline korter';
	@override String get townhouseCondo => 'Ridaelamu korteriühistu';
	@override String get condo => 'Korteriühistu / Teenindusresidents / Katusekorter';
	@override String get house => 'Majad';
	@override String get shoplot => 'Äripind';
	@override String get sharing => 'Maja / Korteri jagamine';
	@override String get others => 'Muud';
}

// Path: enums.floorRange
class _Translations$enums$floorRange$et implements Translations$enums$floorRange$en {
	_Translations$enums$floorRange$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get high => 'Kõrge';
	@override String get medium => 'Keskmine';
	@override String get low => 'Madal';
}

// Path: enums.furnishings
class _Translations$enums$furnishings$et implements Translations$enums$furnishings$en {
	_Translations$enums$furnishings$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get fullyFurnished => 'Täielikult sisustatud';
	@override String get partiallyFurnished => 'Osaliselt sisustatud';
	@override String get notFurnished => 'Sisustamata';
}

// Path: enums.commercialPropertyType
class _Translations$enums$commercialPropertyType$et implements Translations$enums$commercialPropertyType$en {
	_Translations$enums$commercialPropertyType$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get officeSpace => 'Büroopind';
	@override String get retailSpace => 'Kaubanduspind';
	@override String get shopLot => 'Äripind';
	@override String get warehouseFactory => 'Ladu / Tehas';
	@override String get hotelResort => 'Hotell / Kuurort';
	@override String get sofo => 'SOFO';
	@override String get soho => 'SOHO';
	@override String get sovo => 'SOVO';
	@override String get others => 'Muud';
}

// Path: enums.landPropertyType
class _Translations$enums$landPropertyType$et implements Translations$enums$landPropertyType$en {
	_Translations$enums$landPropertyType$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get residential => 'Elamumaa';
	@override String get industrial => 'Tööstusmaa';
	@override String get agricultural => 'Põllumajandusmaa';
	@override String get commercial => 'Ärimaa';
	@override String get mixedDevelopment => 'Segatüüpi arendus';
	@override String get others => 'Muud';
}

// Path: enums.minimumRentalPeriod
class _Translations$enums$minimumRentalPeriod$et implements Translations$enums$minimumRentalPeriod$en {
	_Translations$enums$minimumRentalPeriod$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get sixMonths => '6 kuud';
	@override String get oneYear => '1 aasta';
	@override String get oneAndHalfYears => '1,5 aastat';
	@override String get twoYears => '2 aastat';
	@override String get twoAndHalfYears => '2,5 aastat';
}

// Path: enums.dropdownDateFilter
class _Translations$enums$dropdownDateFilter$et implements Translations$enums$dropdownDateFilter$en {
	_Translations$enums$dropdownDateFilter$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get daily => 'Iga päev';
	@override String get weekly => 'Iga nädal';
	@override String get monthly => 'Iga kuu';
	@override String get yearly => 'Iga aasta';
	@override String get custom => 'Kohandatud';
}

// Path: enums.bungalowType
class _Translations$enums$bungalowType$et implements Translations$enums$bungalowType$en {
	_Translations$enums$bungalowType$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get modern => 'Moodne';
	@override String get cottage => 'Suvila';
	@override String get luxury => 'Luksus';
	@override String get ecoSmart => 'Öko / Nutikas';
	@override String get beachSide => 'Rannaäärne';
	@override String get others => 'Muud';
}

// Path: exceptions.noApplicationFoundHint.subjects
class _Translations$exceptions$noApplicationFoundHint$subjects$et implements Translations$exceptions$noApplicationFoundHint$subjects$en {
	_Translations$exceptions$noApplicationFoundHint$subjects$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get tenant => 'Teie avaldus';
	@override String get landlord => 'Üürniku avaldus';
}

// Path: prompt.application.applicationSent
class _Translations$prompt$application$applicationSent$et implements Translations$prompt$application$applicationSent$en {
	_Translations$prompt$application$applicationSent$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get successfully => 'Avaldus saadetud edukalt!';
	@override String get sucessDescription => 'Saate seda avaldust näha oma avalduste loendis';
}

// Path: prompt.labor.delete
class _Translations$prompt$labor$delete$et implements Translations$prompt$labor$delete$en {
	_Translations$prompt$labor$delete$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kustuta tööjõud?';
	@override String get description => 'Kas olete kindel, et soovite selle tööjõu kustutada?';
}

// Path: prompt.property.delete
class _Translations$prompt$property$delete$et implements Translations$prompt$property$delete$en {
	_Translations$prompt$property$delete$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kustuta kinnisvara?';
	@override String get message => 'Kas olete kindel, et soovite selle kinnisvara kustutada?';
}

// Path: prompt.rentInvitation.landlordApprove
class _Translations$prompt$rentInvitation$landlordApprove$et implements Translations$prompt$rentInvitation$landlordApprove$en {
	_Translations$prompt$rentInvitation$landlordApprove$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kas olete kindel, et kinnitate selle üürimise?';
	@override String get description => 'Veenduge, et olete üle vaadanud üürniku allkirjastatud lepingu.';
}

// Path: prompt.rentInvitation.tenantAccept
class _Translations$prompt$rentInvitation$tenantAccept$et implements Translations$prompt$rentInvitation$tenantAccept$en {
	_Translations$prompt$rentInvitation$tenantAccept$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kas olete kindel, et võtate selle kutse vastu?';
	@override String get description => 'Veenduge, et olete lepingu PDF-faili alla laadinud!';
}

// Path: form.fullName.errors
class _Translations$form$fullName$errors$et implements Translations$form$fullName$errors$en {
	_Translations$form$fullName$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Palun sisestage oma ${_root.common.fullName}';
}

// Path: form.email.errors
class _Translations$form$email$errors$et implements Translations$form$email$errors$en {
	_Translations$form$email$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Palun sisestage oma ${_root.common.email} aadress';
	@override String get invalid => '⦸ Kehtetu e-post, palun proovige uuesti';
}

// Path: form.password.errors
class _Translations$form$password$errors$et implements Translations$form$password$errors$en {
	_Translations$form$password$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Palun sisestage oma ${_root.common.password}';
	@override String minLength({required Object count}) => 'Parool peab olema vähemalt ${count} märki!';
}

// Path: form.confirmPassword.errors
class _Translations$form$confirmPassword$errors$et implements Translations$form$confirmPassword$errors$en {
	_Translations$form$confirmPassword$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Palun sisestage oma ${_root.common.password}';
	@override String get notMatched => 'Kinnita parool ei ühti!';
}

// Path: form.mobileNumber.errors
class _Translations$form$mobileNumber$errors$et implements Translations$form$mobileNumber$errors$en {
	_Translations$form$mobileNumber$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Palun sisestage oma ${_root.common.mobileNumber}';
}

// Path: form.address1.errors
class _Translations$form$address1$errors$et implements Translations$form$address1$errors$en {
	_Translations$form$address1$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Palun sisestage oma ${_root.form.address1.label}';
}

// Path: form.address2.errors
class _Translations$form$address2$errors$et implements Translations$form$address2$errors$en {
	_Translations$form$address2$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Palun sisestage oma ${_root.form.address2.label}';
}

// Path: form.postalCode.errors
class _Translations$form$postalCode$errors$et implements Translations$form$postalCode$errors$en {
	_Translations$form$postalCode$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Palun sisestage oma ${_root.common.postalCode}';
}

// Path: form.city.errors
class _Translations$form$city$errors$et implements Translations$form$city$errors$en {
	_Translations$form$city$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Palun sisestage oma ${_root.common.city} nimi.';
}

// Path: form.state.errors
class _Translations$form$state$errors$et implements Translations$form$state$errors$en {
	_Translations$form$state$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Palun sisestage oma ${_root.common.state} nimi.';
}

// Path: form.country.errors
class _Translations$form$country$errors$et implements Translations$form$country$errors$en {
	_Translations$form$country$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Palun valige oma ${_root.common.country}';
}

// Path: form.otp.errors
class _Translations$form$otp$errors$et implements Translations$form$otp$errors$en {
	_Translations$form$otp$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Palun sisestage OTP.';
	@override String get invalid => 'Palun sisestage õige OTP.';
}

// Path: form.title.errors
class _Translations$form$title$errors$et implements Translations$form$title$errors$en {
	_Translations$form$title$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Palun sisestage pealkiri';
}

// Path: form.date.errors
class _Translations$form$date$errors$et implements Translations$form$date$errors$en {
	_Translations$form$date$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Palun valige ${_root.form.date.label(label: label)}';
}

// Path: form.reason.errors
class _Translations$form$reason$errors$et implements Translations$form$reason$errors$en {
	_Translations$form$reason$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Palun sisestage põhjus';
}

// Path: form.withdrawMethod.errors
class _Translations$form$withdrawMethod$errors$et implements Translations$form$withdrawMethod$errors$en {
	_Translations$form$withdrawMethod$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Palun valige ${_root.common.withdrawMethod}';
}

// Path: form.fileField.errors
class _Translations$form$fileField$errors$et implements Translations$form$fileField$errors$en {
	_Translations$form$fileField$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Palun valige ${label}';
}

// Path: form.note.errors
class _Translations$form$note$errors$et implements Translations$form$note$errors$en {
	_Translations$form$note$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String required({required String note}) => 'Palun sisestage ${_root.form.note.label(note: note)}';
}

// Path: form.gender.errors
class _Translations$form$gender$errors$et implements Translations$form$gender$errors$en {
	_Translations$form$gender$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Palun valige ${_root.common.gender}';
}

// Path: form.anyField.errors
class _Translations$form$anyField$errors$et implements Translations$form$anyField$errors$en {
	_Translations$form$anyField$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Palun sisestage ${_root.form.anyField.label(label: label)}';
	@override String invalid({required String label}) => 'Palun sisestage kehtiv ${_root.form.anyField.label(label: label)}';
}

// Path: form.anyDropdown.errors
class _Translations$form$anyDropdown$errors$et implements Translations$form$anyDropdown$errors$en {
	_Translations$form$anyDropdown$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Palun valige ${_root.form.anyDropdown.label(label: label)}';
	@override String invalid({required String label}) => 'Palun valige kehtiv ${_root.form.anyDropdown.label(label: label)}';
}

// Path: pages.onboard.onboardData
class _Translations$pages$onboard$onboardData$et implements Translations$pages$onboard$onboardData$en {
	_Translations$pages$onboard$onboardData$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$data1$et data1 = _Translations$pages$onboard$onboardData$data1$et._(_root);
	@override late final _Translations$pages$onboard$onboardData$data2$et data2 = _Translations$pages$onboard$onboardData$data2$et._(_root);
	@override late final _Translations$pages$onboard$onboardData$data3$et data3 = _Translations$pages$onboard$onboardData$data3$et._(_root);
}

// Path: pages.signIn.extra
class _Translations$pages$signIn$extra$et implements Translations$pages$signIn$extra$en {
	_Translations$pages$signIn$extra$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get rememberMe => 'Mäleta mind';
	@override TextSpan signUpNavigator({required InlineSpanBuilder getStarted}) => TextSpan(children: [
		const TextSpan(text: 'Sul ei ole kontot? '),
		getStarted(_root.action.getStarted),
	]);
	@override String get forgotPassword => '${_root.common.forgotPassword}?';
}

// Path: pages.otpVerification.extra
class _Translations$pages$otpVerification$extra$et implements Translations$pages$otpVerification$extra$en {
	_Translations$pages$otpVerification$extra$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$otpVerification$extra$codeResend$et codeResend = _Translations$pages$otpVerification$extra$codeResend$et._(_root);
}

// Path: pages.resetPassword.extra
class _Translations$pages$resetPassword$extra$et implements Translations$pages$resetPassword$extra$en {
	_Translations$pages$resetPassword$extra$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$resetPassword$extra$dialog$et dialog = _Translations$pages$resetPassword$extra$dialog$et._(_root);
}

// Path: pages.signUp.extra
class _Translations$pages$signUp$extra$et implements Translations$pages$signUp$extra$en {
	_Translations$pages$signUp$extra$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override TextSpan signInNavigator({required InlineSpanBuilder signIn}) => TextSpan(children: [
		const TextSpan(text: 'On sul konto? '),
		signIn(_root.action.signIn),
	]);
}

// Path: pages.welcome.extra
class _Translations$pages$welcome$extra$et implements Translations$pages$welcome$extra$en {
	_Translations$pages$welcome$extra$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get landlordTag => 'Halda oma kinnisvara';
	@override String get tenantTag => 'Logi sisse oma üürikontole';
}

// Path: pages.contactUs.extra
class _Translations$pages$contactUs$extra$et implements Translations$pages$contactUs$extra$en {
	_Translations$pages$contactUs$extra$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get messageHint => 'Sõnum...';
}

// Path: pages.cancelRenting.form
class _Translations$pages$cancelRenting$form$et implements Translations$pages$cancelRenting$form$en {
	_Translations$pages$cancelRenting$form$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$cancelRenting$form$reason$et reason = _Translations$pages$cancelRenting$form$reason$et._(_root);
}

// Path: pages.offlinePayment.form
class _Translations$pages$offlinePayment$form$et implements Translations$pages$offlinePayment$form$en {
	_Translations$pages$offlinePayment$form$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$offlinePayment$form$paymentNote$et paymentNote = _Translations$pages$offlinePayment$form$paymentNote$et._(_root);
}

// Path: pages.offlinePayment.extra
class _Translations$pages$offlinePayment$extra$et implements Translations$pages$offlinePayment$extra$en {
	_Translations$pages$offlinePayment$extra$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override TextSpan payAmount({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Makse summa: '),
		amount,
	]);
	@override String get accountHolderName => 'Konto omaniku nimi';
	@override String get accountNumber => 'Kontonumber';
	@override String get swiftCode => 'SWIFT-kood';
	@override String get branch => 'Filiaal';
	@override TextSpan fileTypeHint({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [
		const TextSpan(text: 'Vali ainult '),
		fileType('JPG, PNG,PDF'),
		const TextSpan(text: ' Või '),
		fileType('DOC'),
		const TextSpan(text: ' formaadis failid. Faili suurus '),
		fileSize('2000 KB'),
	]);
}

// Path: pages.paymentStatus.success
class _Translations$pages$paymentStatus$success$et implements Translations$pages$paymentStatus$success$en {
	_Translations$pages$paymentStatus$success$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Vaata arvet';
	@override String get title => _root.common.thankYou;
	@override String get description => 'Me vaatame makse üle ja kinnitame selle 24 tunni jooksul.';
}

// Path: pages.paymentStatus.fail
class _Translations$pages$paymentStatus$fail$et implements Translations$pages$paymentStatus$fail$en {
	_Translations$pages$paymentStatus$fail$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Proovi uuesti';
	@override String get title => 'Oih! Makse ebaõnnestus';
	@override String get description => 'Teie tehing ebaõnnestus tehnilise vea tõttu.';
}

// Path: pages.propertyDetails.extra
class _Translations$pages$propertyDetails$extra$et implements Translations$pages$propertyDetails$extra$en {
	_Translations$pages$propertyDetails$extra$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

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
		const TextSpan(text: 'Omadused '),
		fa('(Rajatised ja Mugavused)'),
	]);
	@override String get selectRentalPeriod => 'Vali üüriperiood';
	@override String get writeAReview => '+ Kirjuta arvustus';
}

// Path: pages.search.extra
class _Translations$pages$search$extra$et implements Translations$pages$search$extra$en {
	_Translations$pages$search$extra$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Otsi krunte, kortereid, tube...';
	@override String get noRecentSearch => 'Teil ei ole hiljutisi otsinguid.';
}

// Path: pages.subscriptionPlan.extra
class _Translations$pages$subscriptionPlan$extra$et implements Translations$pages$subscriptionPlan$extra$en {
	_Translations$pages$subscriptionPlan$extra$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get subscriptionPaymentSuccess => 'Liitumismakse õnnestus.\nNüüd saate tellitud funktsioonidele juurde pääseda.';
}

// Path: pages.onboard.onboardData.data1
class _Translations$pages$onboard$onboardData$data1$et implements Translations$pages$onboard$onboardData$data1$en {
	_Translations$pages$onboard$onboardData$data1$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Leia oma kinnisvara';
	@override String get description => 'Oleme teinud lihtsaks leida koha, mis sobib teie eluga — olgu see siis tuba, korter või maja.';
}

// Path: pages.onboard.onboardData.data2
class _Translations$pages$onboard$onboardData$data2$et implements Translations$pages$onboard$onboardData$data2$en {
	_Translations$pages$onboard$onboardData$data2$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Korter linnas';
	@override String get description => 'Säästame teie aega, sobitades teid kiiresti täiusliku kinnisvaraga, enne kui see on läinud, et saaksite nautida oma uut kodu või tasuta oma kinnisvara üles panna.';
}

// Path: pages.onboard.onboardData.data3
class _Translations$pages$onboard$onboardData$data3$et implements Translations$pages$onboard$onboardData$data3$en {
	_Translations$pages$onboard$onboardData$data3$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Teie mugavuskodu';
	@override String get description => 'Kui otsite elukohta, siis vaadake meie üüritavaid maju. Meil on lai valik maju, mille hulgast saate valida üle kogu riigi.';
}

// Path: pages.otpVerification.extra.codeResend
class _Translations$pages$otpVerification$extra$codeResend$et implements Translations$pages$otpVerification$extra$codeResend$en {
	_Translations$pages$otpVerification$extra$codeResend$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String codeSendIn({required Object minutes, required Object seconds}) => 'Kood saadetud ${minutes}:${seconds}';
	@override TextSpan resendCode({required InlineSpanBuilder resendCode}) => TextSpan(children: [
		const TextSpan(text: ' '),
		resendCode('Saada kood uuesti'),
		const TextSpan(text: ' '),
	]);
}

// Path: pages.resetPassword.extra.dialog
class _Translations$pages$resetPassword$extra$dialog$et implements Translations$pages$resetPassword$extra$dialog$en {
	_Translations$pages$resetPassword$extra$dialog$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Edukalt muudetud!';
	@override String get subtitle => 'Logige sisse oma uue parooliga.\n Suunamine sisselogimisse...';
}

// Path: pages.cancelRenting.form.reason
class _Translations$pages$cancelRenting$form$reason$et implements Translations$pages$cancelRenting$form$reason$en {
	_Translations$pages$cancelRenting$form$reason$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Kirjuta põhjus';
	@override late final _Translations$pages$cancelRenting$form$reason$errors$et errors = _Translations$pages$cancelRenting$form$reason$errors$et._(_root);
}

// Path: pages.offlinePayment.form.paymentNote
class _Translations$pages$offlinePayment$form$paymentNote$et implements Translations$pages$offlinePayment$form$paymentNote$en {
	_Translations$pages$offlinePayment$form$paymentNote$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get label => 'Makse märkus (${_root.common.optional})';
	@override String get hint => 'Sisesta teksti...';
}

// Path: pages.cancelRenting.form.reason.errors
class _Translations$pages$cancelRenting$form$reason$errors$et implements Translations$pages$cancelRenting$form$reason$errors$en {
	_Translations$pages$cancelRenting$form$reason$errors$et._(this._root);

	final TranslationsEt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Palun sisestage üüri tühistamise põhjus';
}

/// The flat map containing all translations for locale <et>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEt {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.profile' => 'Profiil',
			'common.language' => 'Keel',
			'common.subscriptionPlan' => 'Liitumisplaan',
			'common.contactUs' => 'Võta meiega ühendust',
			'common.termsAndConditions' => 'Tingimused',
			'common.aboutUs' => 'Meist',
			'common.logout' => 'Logi välja',
			'common.editProfile' => 'Muuda profiili',
			'common.fullName' => 'Täisnimi',
			'common.email' => 'E-post',
			'common.mobileNumber' => 'Mobiilinumber',
			'common.address' => 'Aadress',
			'common.postalCode' => 'Postiindeks',
			'common.city' => 'Linn',
			'common.country' => 'Riik',
			'common.state' => 'Maakond/Osariik',
			'common.password' => 'Parool',
			'common.forgotPassword' => 'Unustasin parooli',
			'common.tenant' => 'Üürnik',
			'common.landlord' => 'Üürileandja',
			'common.cancelRenting' => 'Tühista üürimine',
			'common.startDate' => 'Alguskuupäev',
			'common.endDate' => 'Lõppkuupäev',
			'common.fromDate' => 'Alates kuupäevast',
			'common.toDate' => 'Kuni kuupäevani',
			'common.online' => 'Internetis',
			'common.bankList' => 'Pangaloend',
			'common.withdrawMethod' => 'Väljamakse meetod',
			'common.uploadPaymentReceipt' => 'Laadi üles maksekviitung',
			'common.offlinePaymentNote' => ({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [ const TextSpan(text: 'Märkus: '), note('Makse nõuab administraatori käsitsi kinnitust'), const TextSpan(text: ' '), duraion('24~48 tunni jooksul.'), ]), 
			'common.reviews' => 'Arvustused',
			'common.description' => 'Kirjeldus',
			'common.about' => 'Teave',
			'common.propertyTypes' => 'Kinnisvara tüübid',
			'common.features' => 'Omadused',
			'common.floorPlans' => 'Põrandaplaanid',
			'common.buildingDetails' => 'Hoone detailid',
			'common.buildingName' => 'Hoone nimi',
			'common.propertyAddress' => 'Kinnisvara aadress',
			'common.completionYear' => 'Valmimisaasta',
			'common.lotNumber' => 'Krundi number',
			'common.residentialType' => 'Elamutüüp',
			'common.furnishings' => 'Sisustus',
			'common.floorRange' => 'Korruse vahemik',
			'common.bedrooms' => 'Magamistoad',
			'common.bathrooms' => 'Vannitoad',
			'common.propertySize' => 'Kinnisvara suurus',
			'common.rentalPeriod' => 'Üüriperiood',
			'common.securityDeposit' => 'Tagatisraha',
			'common.utilityBill' => 'Kommunaalarve',
			'common.facilities' => 'Rajatised',
			'common.amenities' => 'Mugavused',
			'common.expiringReason' => 'Aegumise põhjus',
			'common.tenantDetails' => 'Üürniku detailid',
			'common.typeOfTenant' => 'Üürniku tüüp',
			'common.tenantName' => 'Üürniku nimi',
			'common.nidPassport' => 'ID/Pass',
			'common.nidPassportId' => '${_root.common.nidPassport} ID',
			'common.tenantId' => 'Üürniku ID',
			'common.dateOfBirth' => 'Sünnikuupäev',
			'common.gender' => 'Sugu',
			'common.nominee' => 'Volitatud isik',
			'common.name' => 'Nimi',
			'common.optional' => 'Valikuline',
			'common.nomineeName' => '${_root.common.nominee} ${_root.common.name}',
			'common.nomineeEmail' => '${_root.common.nominee} ${_root.common.email}',
			'common.nomineeMobile.short' => '${_root.common.nominee} Mob. Nr.',
			'common.nomineeMobile.full' => '${_root.common.nominee} ${_root.common.mobileNumber}',
			'common.emergencyContact' => 'Hädaabikontakt',
			'common.relation' => 'Suhe',
			'common.relationWith' => '${_root.common.relation} isikuga',
			'common.relationWithYou' => '${_root.common.relation} Teiega',
			'common.company' => 'Ettevõte',
			'common.companyName' => '${_root.common.company} ${_root.common.name}',
			'common.companySSMNo' => '${_root.common.company} Äriregistri nr.',
			'common.workplace' => 'Töökoht',
			'common.officePhoneNo' => 'Kontori telefoninumber',
			'common.officeMobileNo' => 'Kontori ${_root.common.mobileNumber}',
			'common.vehicle' => 'Sõiduk',
			'common.vehiclesInfo.plain' => 'Sõiduki teave',
			'common.vehiclesInfo.optional' => 'Sõiduki teave (${_root.common.optional})',
			'common.vehiclesType' => '${_root.common.vehicle} tüüp',
			'common.vehicleRegistrationNo.normal' => 'Sõiduki registreerimisnumber',
			'common.vehicleRegistrationNo.short' => 'Reg. nr.',
			'common.vehicleRegistrationNo.alt' => 'Numbrimärk',
			'common.vehicleBrand' => '${_root.common.vehicle} Mark',
			'common.rentProperty' => 'Üüri kinnisvara',
			'common.propertyDetails' => 'Kinnisvara detailid',
			'common.propertyId' => 'Kinnisvara ID',
			'common.propertyType' => 'Kinnisvara tüüp',
			'common.propertyName' => 'Kinnisvara nimi',
			'common.paymentDetails' => 'Makse detailid',
			'common.monthlyRent' => 'Kuuüür',
			'common.thisMonthPayment' => 'Selle kuu makse',
			'common.totalPaidRent' => 'Üüritud summa kokku',
			'common.dueRent' => 'Tasumata üür',
			'common.rentStartDate' => 'Üüri ${_root.common.startDate}',
			'common.rentEndDate' => 'Üüri ${_root.common.endDate}',
			'common.status' => 'Olek',
			'common.rentAgreementPdf' => 'Üürilepingu PDF',
			'common.noFile' => 'Fail puudub',
			'common.tenantImageOp' => 'Üürniku pilt ${_root.common.optional}',
			'common.addNewVechicle' => 'Lisa uus sõiduk',
			'common.uploadNidPassport' => 'Laadi üles ID/Pass',
			'common.nidPassportUploadNote' => 'Vastu võetakse ainult pildifailid. Faili limiit kuni 2.5 MB.',
			'common.search' => 'Otsi',
			'common.sortBy' => 'Sorteeri',
			'common.subscription' => 'Liitumine',
			'common.downloading' => 'Allalaadimine...',
			'common.downloadSuccess' => 'Fail laaditi edukalt alla!',
			'common.addPropertyBannerTitle' => 'Kas soovite oma kinnisvara välja üürida?',
			'common.application' => 'Avaldus',
			'common.tenantHasPaidDeposit' => 'Üürnik on deposiidi tasunud.',
			'common.askProcessingRentApplication' => 'Kas olete kindel, et soovite seda üürimise taotlust töödelda?',
			'common.dateAndTime' => 'Kuupäev ja kellaaeg',
			'common.applicationDetails' => 'Avalduse detailid',
			'common.depositStatus' => 'Deposiidi olek',
			'common.uploadRentAgreement' => 'Laadi üles üürileping',
			'common.uploadFilePDF' => 'Laadi üles fail (PDF)',
			'common.askSelectRentAgreement' => 'Palun valige lepingudokument.',
			'common.landlordRentAgreementPDF' => 'Üürileandja üürilepingu PDF',
			'common.tenantRentAgreementPDF' => 'Üürniku üürilepingu PDF',
			'common.landlordApplicationApproveNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Märkus: '), note('Kinnita avaldus alles pärast seda, kui üürnik on deposiidimakse sooritanud.'), ]), 
			'common.reasonOfRejection' => 'Keeldumise põhjus',
			'common.youveRejectedThisApplication' => 'Olete selle avalduse tagasi lükanud',
			'common.landlordDetails' => 'Üürileandja detailid',
			'common.landlordName' => 'Üürileandja nimi',
			'common.downloadRentAgreement' => 'Laadi alla üürileping',
			'common.acceptTermsConditions' => ({required InlineSpanBuilder toc}) => TextSpan(children: [ const TextSpan(text: 'Nõustu '), toc('Tingimustega'), ]), 
			'common.tenantAgreementSignNote1' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Märkus: '), note('Palun laadige alla ja lugege leping. Palun saatke allkirjastatud leping üürileandjale WhatsAppi või e-posti teel.'), ]), 
			'common.tenantAgreementSignNote2' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Märkus: '), note('Üürileandja kinnitab avalduse, kui üürnik tasub tagatisraha, kommunaalkulud ja ühe kuu ettemakse.'), ]), 
			'common.completeRentAgreementPdf' => ({required InlineSpanBuilder complete}) => TextSpan(children: [ const TextSpan(text: 'Üürileping (PDF) '), complete('Täielik leping'), ]), 
			'common.tenantApplicationDepositNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Märkus : '), note('Üürileandja kinnitab avalduse, kui üürnik tasub tagatisraha, kommunaalkulud ja ühe kuu ettemakse.'), ]), 
			'common.whatsapp' => 'Whatsapp',
			'common.applicationList' => 'Avaldusteloend',
			'common.viewDetails' => 'Vaata detaile',
			'common.searchHint' => '${_root.common.search}...',
			'common.home' => 'Avaleht',
			'common.dashboard' => 'Armatuurlaud',
			'common.tenants' => 'Üürnikud',
			'common.maintenance' => 'Hooldus',
			'common.maintenanceList' => 'Hooldusloend',
			'common.maintenanceReport' => 'Hooldusaruanne',
			'common.labor' => 'Tööjõud',
			'common.applications' => 'Avalduse',
			'common.rentInvitation' => 'Üürikutse',
			'common.payment' => 'Makse',
			'common.rentPayment' => 'Üüri makse',
			'common.depositUtilityPayment' => 'Deposiidi ja kommunaalteenuste makse',
			'common.refundRequest' => 'Tagasimakse taotlus',
			'common.withdrawRequest' => 'Väljamakse taotlus',
			'common.myProperty' => 'Minu kinnisvara',
			'common.myRent' => 'Minu üür',
			'common.wishlist' => 'Sooviloend',
			'common.properties' => 'Kinnisvarad',
			'common.allProperties' => 'Kõik kinnisvarad',
			'common.totalPropery' => 'Kinnisvara kokku',
			'common.occupied' => 'Hõivatud',
			'common.vacant' => 'Vaba',
			'common.accounting' => 'Raamatupidamine',
			'common.totalIncome' => 'Sissetulek kokku',
			'common.totalExpense' => 'Kulu kokku',
			'common.currentBalance' => 'Praegune saldo',
			'common.totalWithdrawal' => 'Väljamakse kokku',
			'common.totalProperties' => 'Kinnisvarade kokku',
			'common.totalTenant' => 'Üürnikud kokku',
			'common.totalRentPaid' => 'Makstud üür kokku',
			'common.totalRentDue' => 'Tasumata üür kokku',
			'common.totalApplication' => 'Avalduse kokku',
			'common.pendingApplication' => 'Ootel avaldus',
			'common.processingApplication' => 'Töötlemisel avaldus',
			'common.approveApplication' => 'Kinnitatud avaldus',
			'common.rejectApplication' => 'Tagasilükatud avaldus',
			'common.maintenanceCost' => 'Hoolduskulu',
			'common.transactionSummary' => 'Tehingute kokkuvõte',
			'common.maintenanceRequest' => 'Hooldustaotlus',
			'common.notifications' => 'Teavitused',
			'common.myProperties' => 'Minu kinnisvarad',
			'common.recommendationProperties' => 'Soovitatavad kinnisvarad',
			'common.laborList' => 'Tööjõu loend',
			'common.addLabor' => 'Lisa tööjõud',
			'common.laborDetails' => 'Tööjõu detailid',
			'common.laborSalary' => 'Tööjõu palk',
			'common.editLabor' => 'Muuda tööjõudu',
			'common.addNewLabor' => 'Lisa uus tööjõud',
			'common.enterAmount' => 'Sisesta summa',
			'common.maintenanceDetails' => 'Hoolduse detailid',
			'common.laborName' => 'Tööjõu nimi',
			'common.comment' => 'Kommentaar',
			'common.image' => 'Pilt',
			'common.complete' => 'Lõpetatud',
			'common.details' => 'Detailid',
			'common.title' => 'Pealkiri',
			'common.date' => 'Kuupäev',
			'common.reason' => 'Põhjus',
			'common.edit' => 'Muuda',
			'common.property' => 'Kinnisvara',
			'common.completeYourProfile' => 'Täienda oma profiili',
			'common.profileImage' => 'Profiilipilt',
			'common.imagePickHint' => 'Ainult JPEG & PNG pildifailid maksimaalse suurusega 120x120 pikslit.',
			'common.invoiceId' => 'Arve ID',
			'common.depositAmount' => 'Deposiidi summa',
			'common.landlordPhone' => 'Üürileandja telefon',
			'common.rentalAdvance' => 'Üüri ettemakse',
			'common.totalAmount' => 'Kogusumma',
			'common.rentAmount' => 'Üürisumma',
			'common.adminCharge' => 'Haldustasu',
			'common.editAccount' => 'Muuda kontot',
			'common.addNewAccount' => 'Lisa uus konto',
			'common.transactionId' => 'Tehingu ID',
			'common.transactionType' => 'Tehingu tüüp',
			'common.requestDate' => 'Taotluse kuupäev',
			'common.amount' => 'Summa',
			'common.fee' => 'Tasu',
			'common.paymentStatus' => 'Makse olek',
			'common.generatedTime' => 'Genereeritud aeg',
			'common.systemGeneratedReportHint' => ({required InlineSpan appName}) => TextSpan(children: [ const TextSpan(text: 'See on süsteemi genereeritud aruanne '), appName, ]), 
			'common.withdrawHistory' => 'Väljamaksete ajalugu',
			'common.history' => 'Ajalugu',
			'common.withdrawAmount' => 'Väljamakse summa',
			'common.availableBalance' => 'Saadavalolev saldo',
			'common.withdrawCharge' => 'Väljamakse tasu',
			'common.paymentMethod' => 'Makseviis',
			'common.requestSendSuccess' => 'Taotlus saadetud edukalt!',
			'common.paymentReceiptSubmitSuccess' => 'Maksekviitung esitati edukalt.',
			'common.refundReason' => 'Tagasimakse põhjus',
			'common.note' => 'Märkus',
			'common.refundReceiveSuccess' => 'Tagasimakse edukalt laekunud.',
			'common.downloadPaymentReceipt' => 'Laadi alla maksekviitung',
			'common.invoice' => 'Arve',
			'common.selectPropertyToSeeInvoice' => 'Vali kinnisvara arve numbri nägemiseks...',
			'common.bankAccName' => 'Pangakonto nimi',
			'common.bankName' => 'Panga nimi',
			'common.bankAccNum' => 'Pangakonto number',
			'common.thankYou' => 'Aitäh!',
			'common.basicInfo' => 'Põhiandmed',
			'common.descriptionPricing' => 'Kirjeldus ja hinnakujundus',
			'common.contact' => 'Kontakt',
			'common.photos' => 'Fotod',
			'common.successfullySubmitted' => 'Edukalt esitatud!',
			'common.editProperty' => 'Muuda kinnisvara',
			'common.addNewProperty' => 'Lisa uus kinnisvara',
			'common.propertyManageRequestSuccess' => 'Teie reklaam on esitatud ülevaatamiseks.',
			'common.postAnotherProperty' => 'Postita veel üks kinnisvara',
			'common.browseYourProperty' => 'Sirvi oma kinnisvara',
			'common.stepIndicator' => ({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [ const TextSpan(text: 'Samm '), step, const TextSpan(text: ' / '), totalSteps, ]), 
			'common.whatWouldYouLikeToPost' => 'Mida sooviksite postitada?',
			'common.category' => 'Kategooria',
			'common.invalidCategory' => 'Kehtetu kategooria',
			'common.unitNumber' => 'Ühiku number',
			'common.sqft' => 'ruutjalga',
			'common.propertySizeMustBeGreaterThan0' => 'Kinnisvara suurus peab olema suurem kui null',
			'common.whatAreTheFacility' => 'Millised on rajatised?',
			'common.whatAreTheAmenity' => 'Millised on mugavused?',
			'common.parkingLot' => 'Parkimiskoht',
			'common.houseType' => 'Maja tüüp',
			'common.value' => 'Väärtus',
			'common.unitLotSize' => 'Ühiku / Krundi suurus',
			'common.landSize' => 'Maa suurus',
			'common.acres' => 'aakrit',
			'common.roomSize' => 'Toa suurus',
			'common.askTenantPreference' => 'Milline on teie üürniku eelistus?',
			'common.couple' => 'Paar',
			'common.describeTheProperty' => ({required String propertyType}) => 'Kirjeldage ${propertyType}',
			'common.adTitle' => 'Kuulutuse pealkiri',
			'common.minimumRentalPeriod' => 'Minimaalne üüriperiood',
			'common.whatsappNumber' => '${_root.common.whatsapp} number',
			'common.hideOrDisplayEmail' => 'Peida või kuva e-posti aadress',
			'common.thankYouForPostingProperty' => ({required String appName}) => 'Täname postitamise eest ${appName}!',
			'common.propertyList' => 'Kinnisvara loend',
			'common.newInviteRent' => 'Uus üürikutse',
			'common.rentAgreement' => 'Üürileping',
			'common.rentDetails' => 'Üüri detailid',
			'common.landlordRentInvitationPendingNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Märkus: '), note('Palun oodake, kuni üürnik kutse vastu võtab.'), ]), 
			'common.rent' => 'Üür',
			'common.editTenant' => 'Muuda üürnikku',
			'common.addNewTenant' => 'Lisa uus üürnik',
			'common.shareInstallLink' => 'Jaga installilinki',
			'common.tenantList' => 'Üürnike loend',
			'common.editMaintenanceRequest' => 'Muuda hooldustaotlust',
			'common.addNewMaintenance' => 'Lisa uus hooldus',
			'common.landlordId' => 'Üürileandja ID',
			'common.tenantAgrementUnderReviewNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Märkus '), note('Teie leping on ülevaatamisel. Palun oodake, kuni üürileandja teie üürimise kinnitab.'), ]), 
			'common.editReview' => 'Muuda arvustust',
			'common.writeAReview' => 'Kirjuta arvustus',
			'common.selectRating' => 'Vali hinne',
			'common.enterYourOpinion' => 'Sisesta oma arvamus',
			'common.askToEnterReviewMsg' => 'Palun sisestage arvustuse sõnum',
			'common.pressBackAgainToExit' => 'Väljumiseks vajutage uuesti tagasi.',
			'common.selectPaymentMethod' => 'Vali makseviis',
			'common.filter' => 'Filter',
			'common.perMonth' => '/1 Kuu',
			'common.searchHintWithAppName' => ({required String appName}) => 'Otsi midagi ${appName}...',
			'common.propertyInfo' => 'Kinnisvara info',
			'common.units' => 'Ühikud',
			'common.depositPeriod' => 'Deposiidi periood',
			'common.facilitiesList' => 'Rajatiste loend',
			'common.facility' => 'Rajatised',
			'common.amenity' => 'Mugavus',
			'common.amenitiesList' => 'Mugavuste loend',
			'common.addNewFacility' => 'Lisa uus rajatis',
			'common.editFacility' => 'Muuda rajatist',
			'common.facilityName' => 'Rajatise nimi',
			'common.amenityName' => 'Mugavuse nimi',
			'common.addNewAmenity' => 'Lisa uus mugavus',
			'common.editAmenity' => 'Muuda mugavust',
			'common.family' => 'Perekond',
			'common.lateFee' => 'Hilineja tasu',
			'common.lateFeeAfterDays' => '${_root.common.lateFee} (päeva) möödudes',
			'common.propertyPricing' => ({required String propertyType}) => '${propertyType} hinnakujundus',
			'common.thankYouSoMuchYouHaveJustPublishedYourProperty' => 'Suur tänu, et just avaldasite oma kinnisvara',
			'common.titleAndDescription' => 'Pealkiri ja kirjeldus',
			'common.rentPricing' => 'Üüri hinnakujundus',
			'common.step' => 'Samm',
			'common.of' => 'JÄRGI',
			'common.pricing' => 'Hinnakujundus',
			'common.sameRentForAllUnit' => 'Sama üür kõigi ühikute jaoks',
			'common.unit' => 'ühik',
			'common.pleaseSelectAnUnitFirst' => 'Palun valige kõigepealt ühik.',
			'common.saleAmount' => 'Müügisumma',
			'common.selectCategory' => 'Vali kategooria',
			'common.pleaseSelectACategory' => 'Palun valige kategooria',
			'common.pleaseEnterAdTitle' => 'Palun sisestage kuulutuse pealkiri',
			'common.addCoverPhoto' => 'Lisa kaanefoto',
			'common.findAProperty' => 'Leia kinnisvara',
			'common.categories' => 'Kategooriad',
			'common.recmmendedProperties' => 'Soovitatavad kinnisvarad',
			'common.recentSearch' => 'Hiljutised otsingud',
			'common.pleaseEnterYourAccountNumber' => 'Palun sisestage oma kontonumber.',
			'common.pleaseSelectALanguageToContinue' => 'Palun valige jätkamiseks keel.',
			'common.subscribe' => 'Telli',
			'common.noFacilitiesFound' => 'Rajatisi ei leitud!',
			'common.invalidLaborDetailsPleaseTryAgain' => 'Kehtetud tööjõu detailid, palun proovige uuesti',
			'common.maintenanceWork' => 'Hooldustöö',
			'common.selectLabor' => 'Vali tööjõud',
			'common.enterMaintenanceCost' => 'Sisesta hoolduskulu',
			'common.pleaseEnterMaintenanceCost' => 'Palun sisestage hoolduskulu',
			'common.writeComment' => 'Kirjuta kommentaar',
			'common.maintenancePending' => 'Hooldus ootel',
			'common.yourEarnings' => 'Teie teenistus',
			'common.totalPaid' => 'Tasutud kokku',
			'common.linkANewBankAccount' => 'Seo uus pangakonto',
			'common.payoutRequest' => 'Väljamakse taotlus',
			'exceptions.somethingWentWrong' => 'Midagi läks valesti, proovige uuesti',
			'exceptions.noNidPassport' => 'ID/Passi pilti ei esitatud.',
			'exceptions.noRentPropertyFound' => 'Selle üürniku jaoks üüritavat kinnisvara ei leitud.',
			'exceptions.noPropertyFoundWithKeyWord' => 'Kinnisvara ei leitud!\nPalun proovige teiste märksõnadega',
			'exceptions.noSubscriptionFoundRefreshPage' => 'Liitumisplaani ei leitud!\nPalun värskendage lehte ja proovige uuesti.',
			'exceptions.invalidApiDataRefreshPage' => ({required String dataType}) => 'Kehtetu ${dataType} teave! Palun värskendage lehte ja proovige uuesti.',
			'exceptions.invalidDownloadUrl' => 'Kehtetu allalaadimis-URL!',
			'exceptions.failedToSaveFile' => ({required String error}) => 'Faili salvestamine ebaõnnestus! ${error}',
			'exceptions.errorOpeningFile' => ({required String error}) => 'Viga faili avamisel! ${error}',
			'exceptions.noVehicleInfoProvided' => 'Sõidukiteavet ei esitatud.',
			'exceptions.yourApplicationRejected' => 'Teie avaldus on tagasi lükatud',
			'exceptions.noApplicationFoundHint.template' => ({required String subject}) => 'Avaldust ei leitud!\n${subject} kuvatakse siin, kui see on saadaval.',
			'exceptions.noApplicationFoundHint.subjects.tenant' => 'Teie avaldus',
			'exceptions.noApplicationFoundHint.subjects.landlord' => 'Üürniku avaldus',
			'exceptions.noPropertyFoundHint.landlordHome' => 'Kinnisvara ei leitud!\nPalun proovige lisada kinnisvara, et seda siin näha.',
			'exceptions.noPropertyFoundHint.tenantRecommended' => 'Soovitatavaid kinnisvarasid ei leitud\nPalun proovige hiljem uuesti.',
			'exceptions.noPropertyFoundHint.tenantAllProperty' => 'Kinnisvarad pole saadaval\nPalun proovige hiljem uuesti.',
			'exceptions.noImageProvided' => 'Pilti ei esitatud',
			'exceptions.noStatusMaintenantFound.landlord' => ({required Object status}) => 'Hooldust ${status} ei leitud.',
			'exceptions.noStatusMaintenantFound.tenant' => 'Hooldust ei leitud! Hooldustaotluse nägemiseks võite selle luua siin.',
			'exceptions.noDepositFound' => 'Tagatisraha ei leitud!\nPalun vaadake tagatisraha, kui see on saadaval',
			'exceptions.noRentPaymentFound' => 'Üüri makset ei leitud!\nPalun vaadake üüri makseid, kui need on saadaval',
			'exceptions.transactionSummaryApiException' => 'Tehingute kokkuvõtte saamine ebaõnnestus.',
			'exceptions.noWithdrawRequestFound' => 'Taotlust ei leitud!\nPalun proovige luua väljamakse taotlus, et seda siin näha.',
			'exceptions.withdrawRequestNotApproved' => 'See väljamakse taotlus pole kinnitatud!.',
			'exceptions.nonZeroError' => 'Palun sisestage kehtiv summa, mis on suurem kui null.',
			'exceptions.minAmountError' => ({required String minValue}) => 'Summa peab olema vähemalt ${minValue}.',
			'exceptions.maxAmountError' => ({required String maxValue}) => 'Summa ei tohi ületada ${maxValue}.',
			'exceptions.selectPaymentMethodHint' => 'Palun valige esmalt makseviis.',
			'exceptions.noStatusRefundReqFound.landlord' => ({required Object status}) => 'Tagasimakse taotlust ${status} ei leitud!\nSaate tagasimakse taotlusi siin näha, kui need on saadaval.',
			'exceptions.noStatusRefundReqFound.tenant' => 'Tagasimakse taotlust ei leitud!\nSaate tagasimakse taotluse luua, et seda siin näha.',
			'exceptions.refundRequestHint.inTenantList' => 'Üürnik kinnitab tagasimakse, kui ta raha tagasi saab',
			'exceptions.refundRequestHint.tenantReqSuccess' => 'Me vaatame tagasimakse taotluse üle ja kinnitame selle 24 tunni jooksul.',
			'exceptions.oneToTenRequiredField' => ({required String value}) => 'Palun valige ${value} number',
			'exceptions.invalidDateRange' => 'Kehtetu kuupäevavahemik.',
			'exceptions.valueMustBeGreaterThanZero' => ({required String value}) => '${value} peab olema suurem kui null.',
			'exceptions.editProperty.rentalChange' => 'Üürikinnisvara muutub. See peab kehtima (olema efektiivne) ainult järgmise kuu üürimakse jaoks.',
			'exceptions.editProperty.deleteOnRent' => 'Teie kinnisvara on juba üürniku poolt üüritud. Seda ei saa kustutada enne, kui üürnik on esmalt eemaldatud',
			'exceptions.editProperty.alreayRented' => 'See kinnisvara on juba üüritud. Palun proovige hiljem uuesti.\nVõi võite lisateabe saamiseks üürileandjaga ühendust võtta.',
			'exceptions.rentInvitation.landlordNoRentInvitation' => 'Üürikutset ei leitud!\nPalun proovige luua üürikutse, et seda siin näha.',
			'exceptions.rentInvitation.tenantNoRentInvitation' => 'Üürikutset ei leitud!\nSaate üürikutseid siin näha, kui need on saadaval.',
			'exceptions.notenantFoundList' => 'Üürnikke pole!\nPalun proovige lisada üürnik, et teda siin näha.',
			'exceptions.noFeaturesProvided' => 'Omadusi ei esitatud.',
			'exceptions.noNotificationFound' => 'Teavitusi pole saadaval.\nSaate oma teavitusi siin näha, kui need on saadaval.',
			'exceptions.noFacilitiesFound' => 'Rajatisi ei leitud.',
			'exceptions.noAmenitiesFound' => 'Mugavusi ei leitud!',
			'exceptions.noLaborFound' => 'Tööjõudu ei leitud\nPalun proovige hiljem uuesti.',
			'exceptions.areYouSureYouWantToRemoveThisUnit' => 'Kas olete kindel, et soovite selle ühiku eemaldada?',
			'prompt.logout.title' => _root.common.logout,
			'prompt.logout.message' => 'Kas olete kindel, et soovite välja logida?',
			'prompt.application.rejectTitle' => 'Miks te lükkate selle avalduse tagasi?',
			'prompt.application.applicationSent.successfully' => 'Avaldus saadetud edukalt!',
			'prompt.application.applicationSent.sucessDescription' => 'Saate seda avaldust näha oma avalduste loendis',
			'prompt.labor.delete.title' => 'Kustuta tööjõud?',
			'prompt.labor.delete.description' => 'Kas olete kindel, et soovite selle tööjõu kustutada?',
			'prompt.maintenanceRequest.rejectTitle' => 'Miks lükatakse see taotlus tagasi?',
			'prompt.maintenanceRequest.processTitle' => 'Kas olete kindel, et töötlete seda hooldustaotlust?',
			'prompt.maintenanceRequest.completeTitle' => 'Töö lõpetatud?',
			'prompt.withdrawMethod.deleteTitle' => 'Kustuta väljamakse meetod?',
			'prompt.withdrawMethod.deleteDescription' => 'Kas olete kindel, et soovite selle väljamakse meetodi kustutada?',
			'prompt.unsavedChanges.title' => 'Kas olete kindel, et soovite tagasi minna?',
			'prompt.unsavedChanges.message' => 'Muudetud väljad ei salvestata!',
			'prompt.property.delete.title' => 'Kustuta kinnisvara?',
			'prompt.property.delete.message' => 'Kas olete kindel, et soovite selle kinnisvara kustutada?',
			'prompt.rentInvitation.landlordApprove.title' => 'Kas olete kindel, et kinnitate selle üürimise?',
			'prompt.rentInvitation.landlordApprove.description' => 'Veenduge, et olete üle vaadanud üürniku allkirjastatud lepingu.',
			'prompt.rentInvitation.tenantAccept.title' => 'Kas olete kindel, et võtate selle kutse vastu?',
			'prompt.rentInvitation.tenantAccept.description' => 'Veenduge, et olete lepingu PDF-faili alla laadinud!',
			'prompt.sessionExpired.title' => 'Seanss aegus',
			'prompt.sessionExpired.message' => 'Teie seanss on aegunud. Palun logige uuesti sisse',
			'prompt.sessionExpired.action' => 'Logi sisse',
			'prompt.noInternet.title' => 'Puudub Internetiühendus',
			'prompt.noInternet.message' => 'Palun kontrollige oma Wi-Fi või mobiilivõrgu ühendust ja proovige uuesti',
			'prompt.noInternet.action' => 'Proovi uuesti',
			'prompt.permissionHandler.title' => 'Luba on vajalik!',
			'prompt.permissionHandler.message' => 'Teil on vaja anda lubasid rakenduse seadetes. Kas soovite seaded kohe avada?',
			'prompt.imagePicker.title' => 'Vali valik',
			'prompt.imagePicker.gallery' => 'Galerii',
			'prompt.imagePicker.camera' => 'Kaamera',
			'prompt.verificationDialog.title' => 'Kinnita oma e-post',
			'prompt.verificationDialog.message' => 'Oleme saatnud kinnituskoodi e-kirja teel',
			'prompt.verificationDialog.messageWithEmail' => ({required String? email}) => '${_root.prompt.verificationDialog.message} aadressile ${email}',
			'prompt.notification.clearTitle' => 'Kustuta teavitused?',
			'prompt.notification.clearMessage' => 'Kas olete kindel, et kustutate kõik teavitused?',
			'prompt.genericDeletePrompt.title' => ({required String item}) => 'Kas soovite selle ${item} kustutada',
			'prompt.subscriptionModal.title' => 'Liitumine aegus!',
			'prompt.subscriptionModal.message' => 'Palun tellige jätkamiseks.',
			'form.fullName.label' => _root.common.fullName,
			'form.fullName.hint' => 'Sisesta ${_root.common.fullName}',
			'form.fullName.errors.required' => 'Palun sisestage oma ${_root.common.fullName}',
			'form.email.label' => _root.common.email,
			'form.email.hint' => 'Sisesta oma ${_root.common.email}',
			'form.email.errors.required' => 'Palun sisestage oma ${_root.common.email} aadress',
			'form.email.errors.invalid' => '⦸ Kehtetu e-post, palun proovige uuesti',
			'form.password.label' => _root.common.password,
			'form.password.hint' => '* * * * * * * *',
			'form.password.errors.required' => 'Palun sisestage oma ${_root.common.password}',
			'form.password.errors.minLength' => ({required Object count}) => 'Parool peab olema vähemalt ${count} märki!',
			'form.confirmPassword.label' => 'Kinnita ${_root.common.password}',
			'form.confirmPassword.hint' => '* * * * * * * *',
			'form.confirmPassword.errors.required' => 'Palun sisestage oma ${_root.common.password}',
			'form.confirmPassword.errors.notMatched' => 'Kinnita parool ei ühti!',
			'form.mobileNumber.label' => _root.common.mobileNumber,
			'form.mobileNumber.hint' => '(+60) 555-0123',
			'form.mobileNumber.errors.required' => 'Palun sisestage oma ${_root.common.mobileNumber}',
			'form.address1.label' => '${_root.common.address} 1',
			'form.address1.hint' => 'Maja number ja tänava nimi',
			'form.address1.errors.required' => 'Palun sisestage oma ${_root.form.address1.label}',
			'form.address2.label' => '${_root.common.address} 2',
			'form.address2.hint' => 'Korter, sviit, ühik jne',
			'form.address2.errors.required' => 'Palun sisestage oma ${_root.form.address2.label}',
			'form.postalCode.label' => _root.common.postalCode,
			'form.postalCode.hint' => 'Sisesta ${_root.common.postalCode}',
			'form.postalCode.errors.required' => 'Palun sisestage oma ${_root.common.postalCode}',
			'form.city.label' => _root.common.city,
			'form.city.hint' => 'Sisesta ${_root.common.city} nimi.',
			'form.city.errors.required' => 'Palun sisestage oma ${_root.common.city} nimi.',
			'form.state.label' => _root.common.state,
			'form.state.hint' => 'Sisesta ${_root.common.state} nimi.',
			'form.state.errors.required' => 'Palun sisestage oma ${_root.common.state} nimi.',
			'form.country.label' => _root.common.country,
			'form.country.hint' => 'Vali ${_root.common.country}.',
			'form.country.errors.required' => 'Palun valige oma ${_root.common.country}',
			'form.otp.errors.required' => 'Palun sisestage OTP.',
			'form.otp.errors.invalid' => 'Palun sisestage õige OTP.',
			'form.title.label' => 'Pealkiri',
			'form.title.hint' => 'Sisesta pealkiri',
			'form.title.errors.required' => 'Palun sisestage pealkiri',
			'form.date.label' => ({required String label}) => '${label}',
			'form.date.hint' => ({required String label}) => 'Vali ${_root.form.date.label(label: label)}',
			'form.date.errors.required' => ({required String label}) => 'Palun valige ${_root.form.date.label(label: label)}',
			'form.reason.label' => 'Põhjus',
			'form.reason.hint' => 'Sisesta põhjus',
			'form.reason.errors.required' => 'Palun sisestage põhjus',
			'form.withdrawMethod.label' => _root.common.withdrawMethod,
			'form.withdrawMethod.hint' => 'Vali ${_root.common.withdrawMethod}',
			'form.withdrawMethod.errors.required' => 'Palun valige ${_root.common.withdrawMethod}',
			'form.fileField.label' => ({required String label}) => '${label}',
			'form.fileField.hint' => ({required String label}) => 'Laadi üles ${label}',
			'form.fileField.errors.required' => ({required String label}) => 'Palun valige ${label}',
			'form.note.label' => ({required String note}) => '${note}',
			'form.note.hint' => ({required String note}) => 'Sisesta ${_root.form.note.label(note: note)}',
			'form.note.errors.required' => ({required String note}) => 'Palun sisestage ${_root.form.note.label(note: note)}',
			'form.gender.label' => _root.common.gender,
			'form.gender.hint' => 'Vali ${_root.common.gender}',
			'form.gender.errors.required' => 'Palun valige ${_root.common.gender}',
			'form.anyField.label' => ({required String label}) => '${label}',
			'form.anyField.hint' => ({required String label}) => 'Sisesta ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.required' => ({required String label}) => 'Palun sisestage ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.invalid' => ({required String label}) => 'Palun sisestage kehtiv ${_root.form.anyField.label(label: label)}',
			'form.anyDropdown.label' => ({required String label}) => '${label}',
			'form.anyDropdown.hint' => ({required String label}) => 'Vali ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.required' => ({required String label}) => 'Palun valige ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.invalid' => ({required String label}) => 'Palun valige kehtiv ${_root.form.anyDropdown.label(label: label)}',
			'action.next' => 'Järgmine',
			'action.getStarted' => 'Alusta',
			'action.skip' => 'Jäta vahele',
			'action.select' => 'Vali',
			'action.save' => 'Salvesta',
			'action.signIn' => 'Logi sisse',
			'action.signUp' => 'Registreeri',
			'action.kContinue' => 'Jätka',
			'action.clearAll' => 'Kustuta kõik',
			'action.cancelRenting' => _root.common.cancelRenting,
			'action.send' => 'Saada',
			'action.pay' => 'Maksa',
			'action.remove' => 'Eemalda',
			'action.goBack' => 'Mine tagasi',
			'action.buyNow' => 'Osta nüüd',
			_ => null,
		} ?? switch (path) {
			'action.no' => 'Ei',
			'action.open' => 'Ava',
			'action.addProperty' => 'Lisa kinnisvara',
			'action.process' => 'Töötle',
			'action.approve' => 'Kinnita',
			'action.reject' => 'Lükka tagasi',
			'action.viewRent' => 'Vaata üürimist',
			'action.openNavigationMenu' => 'Ava navigeerimismenüü',
			'action.seeAll' => 'Vaata kõiki',
			'action.update' => 'Uuenda',
			'action.printTransaction' => 'Prindi tehing',
			'action.payoutRequest' => 'Väljamakse taotlus',
			'action.addNew' => '+ Lisa uus',
			'action.sendRequest' => 'Saada taotlus',
			'action.print' => 'Prindi',
			'action.requestForRefund' => 'Taotle tagasimakset',
			'action.previous' => 'Eelmine',
			'action.delete' => 'Kustuta',
			'action.applyProperty' => 'Taotle kinnisvara',
			'action.viewApplication' => 'Vaata avaldust',
			'action.inviteTenant' => 'Kutsu üürnik',
			'action.inviteRent' => 'Kutsu üürima',
			'action.cancel' => 'Tühista',
			'action.accept' => 'Nõustu',
			'action.submit' => 'Esita',
			'action.yes' => 'Jah',
			'action.okay' => 'Selge',
			'action.confirm' => 'Kinnita',
			'action.apply' => 'Rakenda',
			'action.reset' => 'Lähtesta',
			'action.retry' => 'Proovi uuesti',
			'action.viewAll' => 'Vaata kõiki',
			'action.addMore' => 'Lisa veel',
			'action.done' => 'Valmis',
			'pages.language.appbarTitle' => '${_root.action.select} ${_root.common.language}',
			'pages.onboard.onboardData.data1.title' => 'Leia oma kinnisvara',
			'pages.onboard.onboardData.data1.description' => 'Oleme teinud lihtsaks leida koha, mis sobib teie eluga — olgu see siis tuba, korter või maja.',
			'pages.onboard.onboardData.data2.title' => 'Korter linnas',
			'pages.onboard.onboardData.data2.description' => 'Säästame teie aega, sobitades teid kiiresti täiusliku kinnisvaraga, enne kui see on läinud, et saaksite nautida oma uut kodu või tasuta oma kinnisvara üles panna.',
			'pages.onboard.onboardData.data3.title' => 'Teie mugavuskodu',
			'pages.onboard.onboardData.data3.description' => 'Kui otsite elukohta, siis vaadake meie üüritavaid maju. Meil on lai valik maju, mille hulgast saate valida üle kogu riigi.',
			'pages.signIn.title' => 'Tere tulemast tagasi',
			'pages.signIn.subtitle' => 'Logi sisse kohe, et alustada imelist reisi.',
			'pages.signIn.extra.rememberMe' => 'Mäleta mind',
			'pages.signIn.extra.signUpNavigator' => ({required InlineSpanBuilder getStarted}) => TextSpan(children: [ const TextSpan(text: 'Sul ei ole kontot? '), getStarted(_root.action.getStarted), ]), 
			'pages.signIn.extra.forgotPassword' => '${_root.common.forgotPassword}?',
			'pages.forgotPassword.title' => 'Unustasin parooli',
			'pages.forgotPassword.subtitle' => 'Sisestage oma e-posti aadress parooli taastamiseks.',
			'pages.otpVerification.title' => 'Kinnitus',
			'pages.otpVerification.subtitle' => ({required String email}) => 'Teie e-posti aadressile on saadetud 6-kohaline PIN-kood. ${email}',
			'pages.otpVerification.extra.codeResend.codeSendIn' => ({required Object minutes, required Object seconds}) => 'Kood saadetud ${minutes}:${seconds}',
			'pages.otpVerification.extra.codeResend.resendCode' => ({required InlineSpanBuilder resendCode}) => TextSpan(children: [ const TextSpan(text: ' '), resendCode('Saada kood uuesti'), const TextSpan(text: ' '), ]), 
			'pages.resetPassword.title' => 'Parooli lähtestamine',
			'pages.resetPassword.subtitle' => 'Lähtestage oma parool taastamiseks ja logige oma kontole sisse',
			'pages.resetPassword.extra.dialog.title' => 'Edukalt muudetud!',
			'pages.resetPassword.extra.dialog.subtitle' => 'Logige sisse oma uue parooliga.\n Suunamine sisselogimisse...',
			'pages.signUp.title' => 'Loo konto',
			'pages.signUp.subtitle' => 'Registreeruge kohe, et alustada imelist reisi',
			'pages.signUp.extra.signInNavigator' => ({required InlineSpanBuilder signIn}) => TextSpan(children: [ const TextSpan(text: 'On sul konto? '), signIn(_root.action.signIn), ]), 
			'pages.welcome.title' => 'Kes te olete?',
			'pages.welcome.subtitle' => 'Palun valige allolev valik.',
			'pages.welcome.extra.landlordTag' => 'Halda oma kinnisvara',
			'pages.welcome.extra.tenantTag' => 'Logi sisse oma üürikontole',
			'pages.aboutUs.appbarTitle' => _root.common.aboutUs,
			'pages.termsAndConditions.appbarTitle' => _root.common.termsAndConditions,
			'pages.notificationList.appbarTitle' => 'Teavitused',
			'pages.contactUs.appbarTitle' => _root.common.contactUs,
			'pages.contactUs.extra.messageHint' => 'Sõnum...',
			'pages.cancelRenting.appbarTitle' => _root.common.cancelRenting,
			'pages.cancelRenting.title' => 'Miks te ${_root.common.cancelRenting}?',
			'pages.cancelRenting.form.reason.hint' => 'Kirjuta põhjus',
			'pages.cancelRenting.form.reason.errors.required' => 'Palun sisestage üüri tühistamise põhjus',
			'pages.invoiceDetails.appbarTitle' => _root.common.viewDetails,
			'pages.offlinePayment.appbarTitle' => 'Võrguväline makse',
			'pages.offlinePayment.form.paymentNote.label' => 'Makse märkus (${_root.common.optional})',
			'pages.offlinePayment.form.paymentNote.hint' => 'Sisesta teksti...',
			'pages.offlinePayment.extra.payAmount' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Makse summa: '), amount, ]), 
			'pages.offlinePayment.extra.accountHolderName' => 'Konto omaniku nimi',
			'pages.offlinePayment.extra.accountNumber' => 'Kontonumber',
			'pages.offlinePayment.extra.swiftCode' => 'SWIFT-kood',
			'pages.offlinePayment.extra.branch' => 'Filiaal',
			'pages.offlinePayment.extra.fileTypeHint' => ({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [ const TextSpan(text: 'Vali ainult '), fileType('JPG, PNG,PDF'), const TextSpan(text: ' Või '), fileType('DOC'), const TextSpan(text: ' formaadis failid. Faili suurus '), fileSize('2000 KB'), ]), 
			'pages.paymentStatus.success.actionButton' => 'Vaata arvet',
			'pages.paymentStatus.success.title' => _root.common.thankYou,
			'pages.paymentStatus.success.description' => 'Me vaatame makse üle ja kinnitame selle 24 tunni jooksul.',
			'pages.paymentStatus.fail.actionButton' => 'Proovi uuesti',
			'pages.paymentStatus.fail.title' => 'Oih! Makse ebaõnnestus',
			'pages.paymentStatus.fail.description' => 'Teie tehing ebaõnnestus tehnilise vea tõttu.',
			'pages.propertyDetails.extra.landlord' => ({required InlineSpan landlordName}) => TextSpan(children: [ TextSpan(text: '${_root.common.landlord}: '), landlordName, ]), 
			'pages.propertyDetails.extra.ratingReviews' => ({required InlineSpan rating, required InlineSpanBuilder reviews}) => TextSpan(children: [ rating, const TextSpan(text: ' '), reviews(_root.common.reviews), ]), 
			'pages.propertyDetails.extra.features' => ({required InlineSpanBuilder fa}) => TextSpan(children: [ const TextSpan(text: 'Omadused '), fa('(Rajatised ja Mugavused)'), ]), 
			'pages.propertyDetails.extra.selectRentalPeriod' => 'Vali üüriperiood',
			'pages.propertyDetails.extra.writeAReview' => '+ Kirjuta arvustus',
			'pages.search.appbarTitle' => 'Otsi',
			'pages.search.extra.hint' => 'Otsi krunte, kortereid, tube...',
			'pages.search.extra.noRecentSearch' => 'Teil ei ole hiljutisi otsinguid.',
			'pages.subscriptionPlan.appbarTitle' => 'Vali oma plaan',
			'pages.subscriptionPlan.extra.subscriptionPaymentSuccess' => 'Liitumismakse õnnestus.\nNüüd saate tellitud funktsioonidele juurde pääseda.',
			'pages.landlordMaintenanceReport.totalMaintenanceCost' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Hoolduse kogukulu: '), amount, ]), 
			'pages.landlordMaintenanceReport.maintenancePending' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}',
			'pages.landlordMaintenanceReport.maintenanceProcessing' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}',
			'pages.landlordMaintenanceReport.maintenanceCompleted' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}',
			'pages.landlordMaintenanceReport.maintenanceRejected' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}',
			'enums.propertyStatus.allProperty' => 'Kõik kinnisvarad',
			'enums.propertyStatus.pending' => 'Ootel',
			'enums.propertyStatus.active' => 'Aktiivne',
			'enums.propertyStatus.inactive' => 'Mitteaktiivne',
			'enums.propertyStatus.rejected' => 'Tagasi lükatud',
			'enums.propertyType.rent' => 'Üür',
			'enums.propertyType.sale' => 'Müük',
			'enums.propertyCategory.apartment' => 'Korter',
			'enums.propertyCategory.house' => 'Maja',
			'enums.propertyCategory.commercial' => 'Äripind',
			'enums.propertyCategory.land' => 'Maa',
			'enums.propertyCategory.room' => 'Tuba',
			'enums.propertyCategory.unitOrFlat' => 'Ühik / Korter',
			'enums.propertyCategory.bungalow' => 'Bungalo',
			'enums.propertyCategory.plot' => 'Krunt',
			'enums.applicationStatus.all' => 'Kõik',
			'enums.applicationStatus.pending' => 'Ootel',
			'enums.applicationStatus.processing' => 'Töötlemisel',
			'enums.applicationStatus.approved' => 'Kinnitatud',
			'enums.applicationStatus.rejected' => 'Tagasi lükatud',
			'enums.myRentStatus.pending' => 'Ootel',
			'enums.myRentStatus.processing' => 'Töötlemisel',
			'enums.myRentStatus.active' => 'Aktiivne',
			'enums.myRentStatus.expired' => 'Aegunud',
			'enums.myRentStatus.cancelled' => 'Tühistatud',
			'enums.maintenanceStatus.pending' => 'Ootel',
			'enums.maintenanceStatus.processing' => 'Töötlemisel',
			'enums.maintenanceStatus.rejected' => 'Tagasi lükatud',
			'enums.maintenanceStatus.completed' => 'Lõpetatud',
			'enums.tenantProfileType.privateIndividual' => 'Eraisik (Individuaalne)',
			'enums.tenantProfileType.company' => 'Ettevõte',
			'enums.tenantType.newTenant' => 'Uus üürnik',
			'enums.tenantType.activeTenant' => 'Aktiivne üürnik',
			'enums.tenantType.expiredTenant' => 'Aegunud üürnik',
			'enums.paymentStatus.all' => 'Kõik',
			'enums.paymentStatus.pending' => 'Ootel',
			'enums.paymentStatus.paid' => 'Makstud',
			'enums.paymentStatus.unpaid' => 'Maksmata',
			'enums.paymentStatus.rejected' => 'Tagasi lükatud',
			'enums.paymentStatus.refund' => 'Tagasimakse',
			'enums.paymentOptions.onlinePayment' => 'Interneti makse',
			'enums.paymentOptions.offlinePayment' => 'Võrguväline makse',
			'enums.paymentType.securityDeposit' => 'Tagatisraha',
			'enums.paymentType.rentPayment' => 'Üürimakse',
			'enums.paymentType.subscription' => 'Liitumine',
			'enums.gender.male' => 'Mees',
			'enums.gender.female' => 'Naine',
			'enums.gender.other' => 'Muu',
			'enums.ecRelation.wife' => 'Naine',
			'enums.ecRelation.parent' => 'Vanem',
			'enums.ecRelation.friend' => 'Sõber',
			'enums.ecRelation.brother' => 'Vend',
			'enums.ecRelation.sister' => 'Õde',
			'enums.ecRelation.child' => 'Laps',
			'enums.vehicleType.car' => 'Auto',
			'enums.vehicleType.motorcycles' => 'Mootorrattad',
			'enums.vehicleType.lorry' => 'Veoauto',
			'enums.sortBy.lowToHigh' => 'Madalast kõrgeni',
			'enums.sortBy.highToLow' => 'Kõrgest madalani',
			'enums.residentialType.flat' => 'Korter',
			'enums.residentialType.apartment' => 'Korter',
			'enums.residentialType.condominium' => 'Korteriühistu',
			'enums.residentialType.serviceResidence' => 'Teenindusresidents',
			'enums.residentialType.studio' => 'Stuudio',
			'enums.residentialType.duplex' => 'Kahekorruseline korter',
			'enums.residentialType.townhouseCondo' => 'Ridaelamu korteriühistu',
			'enums.residentialType.condo' => 'Korteriühistu / Teenindusresidents / Katusekorter',
			'enums.residentialType.house' => 'Majad',
			'enums.residentialType.shoplot' => 'Äripind',
			'enums.residentialType.sharing' => 'Maja / Korteri jagamine',
			'enums.residentialType.others' => 'Muud',
			'enums.floorRange.high' => 'Kõrge',
			'enums.floorRange.medium' => 'Keskmine',
			'enums.floorRange.low' => 'Madal',
			'enums.furnishings.fullyFurnished' => 'Täielikult sisustatud',
			'enums.furnishings.partiallyFurnished' => 'Osaliselt sisustatud',
			'enums.furnishings.notFurnished' => 'Sisustamata',
			'enums.commercialPropertyType.officeSpace' => 'Büroopind',
			'enums.commercialPropertyType.retailSpace' => 'Kaubanduspind',
			'enums.commercialPropertyType.shopLot' => 'Äripind',
			'enums.commercialPropertyType.warehouseFactory' => 'Ladu / Tehas',
			'enums.commercialPropertyType.hotelResort' => 'Hotell / Kuurort',
			'enums.commercialPropertyType.sofo' => 'SOFO',
			'enums.commercialPropertyType.soho' => 'SOHO',
			'enums.commercialPropertyType.sovo' => 'SOVO',
			'enums.commercialPropertyType.others' => 'Muud',
			'enums.landPropertyType.residential' => 'Elamumaa',
			'enums.landPropertyType.industrial' => 'Tööstusmaa',
			'enums.landPropertyType.agricultural' => 'Põllumajandusmaa',
			'enums.landPropertyType.commercial' => 'Ärimaa',
			'enums.landPropertyType.mixedDevelopment' => 'Segatüüpi arendus',
			'enums.landPropertyType.others' => 'Muud',
			'enums.minimumRentalPeriod.sixMonths' => '6 kuud',
			'enums.minimumRentalPeriod.oneYear' => '1 aasta',
			'enums.minimumRentalPeriod.oneAndHalfYears' => '1,5 aastat',
			'enums.minimumRentalPeriod.twoYears' => '2 aastat',
			'enums.minimumRentalPeriod.twoAndHalfYears' => '2,5 aastat',
			'enums.dropdownDateFilter.daily' => 'Iga päev',
			'enums.dropdownDateFilter.weekly' => 'Iga nädal',
			'enums.dropdownDateFilter.monthly' => 'Iga kuu',
			'enums.dropdownDateFilter.yearly' => 'Iga aasta',
			'enums.dropdownDateFilter.custom' => 'Kohandatud',
			'enums.bungalowType.modern' => 'Moodne',
			'enums.bungalowType.cottage' => 'Suvila',
			'enums.bungalowType.luxury' => 'Luksus',
			'enums.bungalowType.ecoSmart' => 'Öko / Nutikas',
			'enums.bungalowType.beachSide' => 'Rannaäärne',
			'enums.bungalowType.others' => 'Muud',
			_ => null,
		};
	}
}
