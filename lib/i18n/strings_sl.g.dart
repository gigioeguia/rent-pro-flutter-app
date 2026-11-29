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
class TranslationsSl with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsSl({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.sl,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <sl>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsSl _root = this; // ignore: unused_field

	@override 
	TranslationsSl $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsSl(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$sl common = _Translations$common$sl._(_root);
	@override late final _Translations$exceptions$sl exceptions = _Translations$exceptions$sl._(_root);
	@override late final _Translations$prompt$sl prompt = _Translations$prompt$sl._(_root);
	@override late final _Translations$form$sl form = _Translations$form$sl._(_root);
	@override late final _Translations$action$sl action = _Translations$action$sl._(_root);
	@override late final _Translations$pages$sl pages = _Translations$pages$sl._(_root);
	@override late final _Translations$enums$sl enums = _Translations$enums$sl._(_root);
}

// Path: common
class _Translations$common$sl implements Translations$common$en {
	_Translations$common$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get profile => 'Profil';
	@override String get language => 'Jezik';
	@override String get subscriptionPlan => 'Naročniški paket';
	@override String get contactUs => 'Kontakt';
	@override String get termsAndConditions => 'Pogoji in določila';
	@override String get aboutUs => 'O nas';
	@override String get logout => 'Odjava';
	@override String get editProfile => 'Uredi profil';
	@override String get fullName => 'Polno ime';
	@override String get email => 'E-pošta';
	@override String get mobileNumber => 'Mobilna številka';
	@override String get address => 'Naslov';
	@override String get postalCode => 'Poštna številka';
	@override String get city => 'Mesto';
	@override String get country => 'Država';
	@override String get state => 'Zvezna država / Provinca';
	@override String get password => 'Geslo';
	@override String get forgotPassword => 'Pozabljeno geslo';
	@override String get tenant => 'Najemnik';
	@override String get landlord => 'Najemodajalec';
	@override String get cancelRenting => 'Prekliči najem';
	@override String get startDate => 'Začetni datum';
	@override String get endDate => 'Končni datum';
	@override String get fromDate => 'Od datuma';
	@override String get toDate => 'Do datuma';
	@override String get online => 'Spletno';
	@override String get bankList => 'Seznam bank';
	@override String get withdrawMethod => 'Način dviga';
	@override String get uploadPaymentReceipt => 'Naloži potrdilo o plačilu';
	@override TextSpan offlinePaymentNote({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [
		const TextSpan(text: 'Opomba: '),
		note('Plačilo zahteva ročno potrditev s strani administratorja v roku'),
		const TextSpan(text: ' '),
		duraion('24~48 ur.'),
	]);
	@override String get reviews => 'Ocene';
	@override String get description => 'Opis';
	@override String get about => 'O';
	@override String get propertyTypes => 'Vrste nepremičnin';
	@override String get features => 'Lastnosti';
	@override String get floorPlans => 'Tlorisi';
	@override String get buildingDetails => 'Podrobnosti o zgradbi';
	@override String get buildingName => 'Ime zgradbe';
	@override String get propertyAddress => 'Naslov nepremičnine';
	@override String get completionYear => 'Leto dokončanja';
	@override String get lotNumber => 'Številka parcele';
	@override String get residentialType => 'Vrsta stanovanjske nepremičnine';
	@override String get furnishings => 'Opremljenost';
	@override String get floorRange => 'Razpon nadstropij';
	@override String get bedrooms => 'Spalnice';
	@override String get bathrooms => 'Kopalnice';
	@override String get propertySize => 'Velikost nepremičnine';
	@override String get rentalPeriod => 'Obdobje najema';
	@override String get securityDeposit => 'Varščina';
	@override String get utilityBill => 'Račun za storitve';
	@override String get facilities => 'Oprema';
	@override String get amenities => 'Udobje';
	@override String get expiringReason => 'Razlog za potek';
	@override String get tenantDetails => 'Podrobnosti najemnika';
	@override String get typeOfTenant => 'Vrsta najemnika';
	@override String get tenantName => 'Ime najemnika';
	@override String get nidPassport => 'NID/Potni list';
	@override String get nidPassportId => '${_root.common.nidPassport} ID';
	@override String get tenantId => 'ID najemnika';
	@override String get dateOfBirth => 'Datum rojstva';
	@override String get gender => 'Spol';
	@override String get nominee => 'Imenovani';
	@override String get name => 'Ime';
	@override String get optional => 'Izbirno';
	@override String get nomineeName => '${_root.common.nominee} ${_root.common.name}';
	@override String get nomineeEmail => '${_root.common.nominee} ${_root.common.email}';
	@override late final _Translations$common$nomineeMobile$sl nomineeMobile = _Translations$common$nomineeMobile$sl._(_root);
	@override String get emergencyContact => 'Kontakt v sili';
	@override String get relation => 'Razmerje';
	@override String get relationWith => '${_root.common.relation} Z';
	@override String get relationWithYou => '${_root.common.relationWith} Vami';
	@override String get company => 'Podjetje';
	@override String get companyName => '${_root.common.company} ${_root.common.name}';
	@override String get companySSMNo => '${_root.common.company} Številka SSM';
	@override String get workplace => 'Delovno mesto';
	@override String get officePhoneNo => 'Telefonska številka pisarne';
	@override String get officeMobileNo => 'Pisarna ${_root.common.mobileNumber}';
	@override String get vehicle => 'Vozilo';
	@override late final _Translations$common$vehiclesInfo$sl vehiclesInfo = _Translations$common$vehiclesInfo$sl._(_root);
	@override String get vehiclesType => '${_root.common.vehicle} Vrsta';
	@override late final _Translations$common$vehicleRegistrationNo$sl vehicleRegistrationNo = _Translations$common$vehicleRegistrationNo$sl._(_root);
	@override String get vehicleBrand => '${_root.common.vehicle} Znamka';
	@override String get rentProperty => 'Najem nepremičnine';
	@override String get propertyDetails => 'Podrobnosti nepremičnine';
	@override String get propertyId => 'ID nepremičnine';
	@override String get propertyType => 'Vrsta nepremičnine';
	@override String get propertyName => 'Ime nepremičnine';
	@override String get paymentDetails => 'Podrobnosti plačila';
	@override String get monthlyRent => 'Mesečna najemnina';
	@override String get thisMonthPayment => 'Plačilo za ta mesec';
	@override String get totalPaidRent => 'Skupaj plačana najemnina';
	@override String get dueRent => 'Zapadla najemnina';
	@override String get rentStartDate => 'Najem ${_root.common.startDate}';
	@override String get rentEndDate => 'Najem ${_root.common.endDate}';
	@override String get status => 'Status';
	@override String get rentAgreementPdf => 'PDF najemne pogodbe';
	@override String get noFile => 'Ni datoteke';
	@override String get tenantImageOp => 'Slika najemnika ${_root.common.optional}';
	@override String get addNewVechicle => 'Dodaj nova vozila';
	@override String get uploadNidPassport => 'Naloži NID/Potni list';
	@override String get nidPassportUploadNote => 'Sprejeta bo samo slikovna datoteka. Omejitev datoteke do 2,5 MB.';
	@override String get search => 'Iskanje';
	@override String get sortBy => 'Razvrsti po';
	@override String get subscription => 'Naročnina';
	@override String get downloading => 'Prenašanje...';
	@override String get downloadSuccess => 'Datoteka uspešno prenesena!';
	@override String get addPropertyBannerTitle => 'Želite oddati svojo nepremičnino?';
	@override String get application => 'Vloga';
	@override String get tenantHasPaidDeposit => 'Najemnik je plačal varščino.';
	@override String get askProcessingRentApplication => 'Ali ste prepričani, da obdelujete to zahtevo za najem nepremičnine?';
	@override String get dateAndTime => 'Datum in čas';
	@override String get applicationDetails => 'Podrobnosti vloge';
	@override String get depositStatus => 'Status varščine';
	@override String get uploadRentAgreement => 'Naloži najemno pogodbo';
	@override String get uploadFilePDF => 'Naloži datoteko (PDF)';
	@override String get askSelectRentAgreement => 'Izberite datoteko z dokumentom pogodbe.';
	@override String get landlordRentAgreementPDF => 'PDF najemne pogodbe najemodajalca';
	@override String get tenantRentAgreementPDF => 'PDF najemne pogodbe najemnika';
	@override TextSpan landlordApplicationApproveNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Opomba: '),
		note('Vlogo potrdite šele, ko najemnik plača varščino.'),
	]);
	@override String get reasonOfRejection => 'Razlog za zavrnitev';
	@override String get youveRejectedThisApplication => 'To vlogo ste zavrnili';
	@override String get landlordDetails => 'Podrobnosti najemodajalca';
	@override String get landlordName => 'Ime najemodajalca';
	@override String get downloadRentAgreement => 'Prenesi najemno pogodbo';
	@override TextSpan acceptTermsConditions({required InlineSpanBuilder toc}) => TextSpan(children: [
		const TextSpan(text: 'Sprejmi '),
		toc('Pogoje in določila'),
	]);
	@override TextSpan tenantAgreementSignNote1({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Opomba: '),
		note('Prenesite in preberite pogodbo. Podpisano pogodbo pošljite najemodajalcu preko WhatsAppa ali e-pošte.'),
	]);
	@override TextSpan tenantAgreementSignNote2({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Opomba: '),
		note('Najemodajalec potrdi vlogo, ko najemnik plača varščino, stroške in enomesečno najemnino vnaprej.'),
	]);
	@override TextSpan completeRentAgreementPdf({required InlineSpanBuilder complete}) => TextSpan(children: [
		const TextSpan(text: 'Najemna pogodba (PDF) '),
		complete('Celotna pogodba'),
	]);
	@override TextSpan tenantApplicationDepositNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Opomba: '),
		note('Najemodajalec potrdi vlogo, ko najemnik plača varščino, stroške in enomesečno najemnino vnaprej.'),
	]);
	@override String get whatsapp => 'Whatsapp';
	@override String get applicationList => 'Seznam vlog';
	@override String get viewDetails => 'Ogled podrobnosti';
	@override String get searchHint => '${_root.common.search}...';
	@override String get home => 'Domov';
	@override String get dashboard => 'Nadzorna plošča';
	@override String get tenants => 'Najemniki';
	@override String get maintenance => 'Vzdrževanje';
	@override String get maintenanceList => 'Seznam vzdrževanja';
	@override String get maintenanceReport => 'Poročilo o vzdrževanju';
	@override String get labor => 'Delavec';
	@override String get applications => 'Vloge';
	@override String get rentInvitation => 'Povabilo k najemu';
	@override String get payment => 'Plačilo';
	@override String get rentPayment => 'Plačilo najemnine';
	@override String get depositUtilityPayment => 'Plačilo varščine in stroškov';
	@override String get refundRequest => 'Zahteva za vračilo';
	@override String get withdrawRequest => 'Zahteva za dvig';
	@override String get myProperty => 'Moja nepremičnina';
	@override String get myRent => 'Moj najem';
	@override String get wishlist => 'Seznam želja';
	@override String get properties => 'Nepremičnine';
	@override String get allProperties => 'Vse nepremičnine';
	@override String get totalPropery => 'Skupaj nepremičnin';
	@override String get occupied => 'Zasedeno';
	@override String get vacant => 'Prazno';
	@override String get accounting => 'Računovodstvo';
	@override String get totalIncome => 'Skupni prihodek';
	@override String get totalExpense => 'Skupni odhodek';
	@override String get currentBalance => 'Trenutno stanje';
	@override String get totalWithdrawal => 'Skupaj (dvig)';
	@override String get totalProperties => 'Skupaj nepremičnin';
	@override String get totalTenant => 'Skupaj najemnikov';
	@override String get totalRentPaid => 'Skupaj plačana najemnina';
	@override String get totalRentDue => 'Skupaj zapadla najemnina';
	@override String get totalApplication => 'Skupaj vlog';
	@override String get pendingApplication => 'Vloge v čakanju';
	@override String get processingApplication => 'Vloge v obdelavi';
	@override String get approveApplication => 'Potrdi vlogo';
	@override String get rejectApplication => 'Zavrni vlogo';
	@override String get maintenanceCost => 'Stroški vzdrževanja';
	@override String get transactionSummary => 'Povzetek transakcij';
	@override String get maintenanceRequest => 'Zahteva za vzdrževanje';
	@override String get notifications => 'Obvestila';
	@override String get myProperties => 'Moje nepremičnine';
	@override String get recommendationProperties => 'Priporočene nepremičnine';
	@override String get laborList => 'Seznam delavcev';
	@override String get addLabor => 'Dodaj delavca';
	@override String get laborDetails => 'Podrobnosti o delavcu';
	@override String get laborSalary => 'Plača delavca';
	@override String get editLabor => 'Uredi delavca';
	@override String get addNewLabor => 'Dodaj novega delavca';
	@override String get enterAmount => 'Vnesite znesek';
	@override String get maintenanceDetails => 'Podrobnosti vzdrževanja';
	@override String get laborName => 'Ime delavca';
	@override String get comment => 'Komentar';
	@override String get image => 'Slika';
	@override String get complete => 'Dokončaj';
	@override String get details => 'Podrobnosti';
	@override String get title => 'Naslov';
	@override String get date => 'Datum';
	@override String get reason => 'Razlog';
	@override String get edit => 'Uredi';
	@override String get property => 'Nepremičnina';
	@override String get completeYourProfile => 'Dopolnite svoj profil';
	@override String get profileImage => 'Slika profila';
	@override String get imagePickHint => 'Samo slika JPEG in PNG z največjo velikostjo 120x120 slikovnih pik.';
	@override String get invoiceId => 'ID računa';
	@override String get depositAmount => 'Znesek varščine';
	@override String get landlordPhone => 'Telefon najemodajalca';
	@override String get rentalAdvance => 'Najemnina (predplačilo)';
	@override String get totalAmount => 'Skupni znesek';
	@override String get rentAmount => 'Znesek najemnine';
	@override String get adminCharge => 'Administrativna taksa';
	@override String get editAccount => 'Uredi račun';
	@override String get addNewAccount => 'Dodaj nov račun';
	@override String get transactionId => 'ID transakcije';
	@override String get transactionType => 'Vrsta transakcije';
	@override String get requestDate => 'Datum zahteve';
	@override String get amount => 'Znesek';
	@override String get fee => 'Provizija';
	@override String get paymentStatus => 'Status plačila';
	@override String get generatedTime => 'Čas generiranja';
	@override TextSpan systemGeneratedReportHint({required InlineSpan appName}) => TextSpan(children: [
		const TextSpan(text: 'To je sistemsko generirano poročilo za '),
		appName,
	]);
	@override String get withdrawHistory => 'Zgodovina dvigov';
	@override String get history => 'Zgodovina';
	@override String get withdrawAmount => 'Znesek dviga';
	@override String get availableBalance => 'Razpoložljivo stanje';
	@override String get withdrawCharge => 'Provizija za dvig';
	@override String get paymentMethod => 'Način plačila';
	@override String get requestSendSuccess => 'Zahteva uspešno poslana!';
	@override String get paymentReceiptSubmitSuccess => 'Potrdilo o plačilu uspešno oddano.';
	@override String get refundReason => 'Razlog za vračilo';
	@override String get note => 'Opomba';
	@override String get refundReceiveSuccess => 'Vračilo uspešno prejeto.';
	@override String get downloadPaymentReceipt => 'Prenesi potrdilo o plačilu';
	@override String get invoice => 'Račun';
	@override String get selectPropertyToSeeInvoice => 'Izberite nepremičnino za ogled številke računa...';
	@override String get bankAccName => 'Ime bančnega računa';
	@override String get bankName => 'Ime banke';
	@override String get bankAccNum => 'Številka bančnega računa';
	@override String get thankYou => 'Hvala!';
	@override String get basicInfo => 'Osnovne informacije';
	@override String get descriptionPricing => 'Opis in cene';
	@override String get contact => 'Kontakt';
	@override String get photos => 'Fotografije';
	@override String get successfullySubmitted => 'Uspešno oddano!';
	@override String get editProperty => 'Uredi nepremičnino';
	@override String get addNewProperty => 'Dodaj novo nepremičnino';
	@override String get propertyManageRequestSuccess => 'Vaš oglas je bil oddan v pregled.';
	@override String get postAnotherProperty => 'Objavi drugo nepremičnino';
	@override String get browseYourProperty => 'Prebrskaj svojo nepremičnino';
	@override TextSpan stepIndicator({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [
		const TextSpan(text: 'Korak '),
		step,
		const TextSpan(text: ' od '),
		totalSteps,
	]);
	@override String get whatWouldYouLikeToPost => 'Kaj želite objaviti?';
	@override String get category => 'Kategorija';
	@override String get invalidCategory => 'Neveljavna kategorija';
	@override String get unitNumber => 'Številka enote';
	@override String get sqft => 'kv. čevljev';
	@override String get propertySizeMustBeGreaterThan0 => 'Velikost nepremičnine mora biti večja od nič';
	@override String get whatAreTheFacility => 'Kakšna je oprema?';
	@override String get whatAreTheAmenity => 'Kakšno je udobje?';
	@override String get parkingLot => 'Parkirno mesto';
	@override String get houseType => 'Tip hiše';
	@override String get value => 'Vrednost';
	@override String get unitLotSize => 'Velikost enote / parcele';
	@override String get landSize => 'Velikost zemljišča';
	@override String get acres => 'aker(ji)';
	@override String get roomSize => 'Velikost sobe';
	@override String get askTenantPreference => 'Kakšna je vaša preferenca glede najemnika?';
	@override String get couple => 'Par';
	@override String describeTheProperty({required String propertyType}) => 'Opišite ${propertyType}';
	@override String get adTitle => 'Naslov oglasa';
	@override String get minimumRentalPeriod => 'Minimalno obdobje najema';
	@override String get whatsappNumber => '${_root.common.whatsapp} Številka';
	@override String get hideOrDisplayEmail => 'Skrij ali prikaži e-poštni naslov';
	@override String thankYouForPostingProperty({required String appName}) => 'Hvala za objavo na ${appName}!';
	@override String get propertyList => 'Seznam nepremičnin';
	@override String get newInviteRent => 'Novo povabilo k najemu';
	@override String get rentAgreement => 'Najemna pogodba';
	@override String get rentDetails => 'Podrobnosti najema';
	@override TextSpan landlordRentInvitationPendingNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Opomba: '),
		note('Počakajte, da najemnik sprejme povabilo.'),
	]);
	@override String get rent => 'Najemnina';
	@override String get editTenant => 'Uredi najemnika';
	@override String get addNewTenant => 'Dodaj novega najemnika';
	@override String get shareInstallLink => 'Deli povezavo za namestitev';
	@override String get tenantList => 'Seznam najemnikov';
	@override String get editMaintenanceRequest => 'Uredi zahtevo za vzdrževanje';
	@override String get addNewMaintenance => 'Dodaj novo vzdrževanje';
	@override String get landlordId => 'ID najemodajalca';
	@override TextSpan tenantAgrementUnderReviewNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Opomba '),
		note('Vaša pogodba je v pregledu. Počakajte, da najemodajalec potrdi vaš najem.'),
	]);
	@override String get editReview => 'Uredi oceno';
	@override String get writeAReview => 'Napiši oceno';
	@override String get selectRating => 'Izberi oceno';
	@override String get enterYourOpinion => 'Vnesite svoje mnenje';
	@override String get askToEnterReviewMsg => 'Vnesite sporočilo z oceno';
	@override String get pressBackAgainToExit => 'Ponovno pritisnite nazaj za izhod.';
	@override String get selectPaymentMethod => 'Izberite način plačila';
	@override String get filter => 'Filter';
	@override String get perMonth => '/1 mesec';
	@override String searchHintWithAppName({required String appName}) => 'Išči karkoli v ${appName}...';
	@override String get propertyInfo => 'Informacije o nepremičnini';
	@override String get units => 'Enote';
	@override String get depositPeriod => 'Obdobje varščine';
	@override String get facilitiesList => 'Seznam opreme';
	@override String get facility => 'Oprema';
	@override String get amenity => 'Udobje';
	@override String get amenitiesList => 'Seznam udobja';
	@override String get addNewFacility => 'Dodaj novo opremo';
	@override String get editFacility => 'Uredi opremo';
	@override String get facilityName => 'Ime opreme';
	@override String get amenityName => 'Ime udobja';
	@override String get addNewAmenity => 'Dodaj novo udobje';
	@override String get editAmenity => 'Uredi udobje';
	@override String get family => 'Družina';
	@override String get lateFee => 'Zamudna provizija';
	@override String get lateFeeAfterDays => '${_root.common.lateFee} Po (dneh)';
	@override String propertyPricing({required String propertyType}) => 'Cene ${propertyType}';
	@override String get thankYouSoMuchYouHaveJustPublishedYourProperty => 'Najlepša hvala, pravkar ste objavili svojo nepremičnino';
	@override String get titleAndDescription => 'Naslov in opis';
	@override String get rentPricing => 'Cene najema';
	@override String get step => 'Korak';
	@override String get of => 'OD';
	@override String get pricing => 'Cene';
	@override String get sameRentForAllUnit => 'Enaka najemnina za vse enote';
	@override String get unit => 'enota';
	@override String get pleaseSelectAnUnitFirst => 'Najprej izberite enoto.';
	@override String get saleAmount => 'Znesek prodaje';
	@override String get selectCategory => 'Izberi kategorijo';
	@override String get pleaseSelectACategory => 'Izberite kategorijo';
	@override String get pleaseEnterAdTitle => 'Vnesite naslov oglasa';
	@override String get addCoverPhoto => 'Dodaj naslovno fotografijo';
	@override String get findAProperty => 'Poišči nepremičnino';
	@override String get categories => 'Kategorije';
	@override String get recmmendedProperties => 'Priporočene nepremičnine';
	@override String get recentSearch => 'Nedavno iskanje';
	@override String get pleaseEnterYourAccountNumber => 'Vnesite številko računa.';
	@override String get pleaseSelectALanguageToContinue => 'Izberite jezik za nadaljevanje.';
	@override String get subscribe => 'Naroči se';
	@override String get noFacilitiesFound => 'Ni najdene opreme!';
	@override String get invalidLaborDetailsPleaseTryAgain => 'Neveljavni podatki o delavcu, poskusite znova';
	@override String get maintenanceWork => 'Vzdrževalna dela';
	@override String get selectLabor => 'Izberi delavca';
	@override String get enterMaintenanceCost => 'Vnesi stroške vzdrževanja';
	@override String get pleaseEnterMaintenanceCost => 'Vnesite stroške vzdrževanja';
	@override String get writeComment => 'Napiši komentar';
	@override String get maintenancePending => 'Vzdrževanje v teku';
	@override String get yourEarnings => 'Vaš zaslužek';
	@override String get totalPaid => 'Skupaj plačano';
	@override String get linkANewBankAccount => 'Poveži nov bančni račun';
	@override String get payoutRequest => 'Zahteva za izplačilo';
}

// Path: exceptions
class _Translations$exceptions$sl implements Translations$exceptions$en {
	_Translations$exceptions$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get somethingWentWrong => 'Prišlo je do napake, poskusite znova';
	@override String get noNidPassport => 'Ni priložene slike NID/Potnega lista.';
	@override String get noRentPropertyFound => 'Za tega najemnika ni najdenih nepremičnin za najem.';
	@override String get noPropertyFoundWithKeyWord => 'Ni najdenih nepremičnin!\nPoskusite z drugimi ključnimi besedami';
	@override String get noSubscriptionFoundRefreshPage => 'Ni najdenega naročniškega paketa!\nOsvežite stran in poskusite znova.';
	@override String invalidApiDataRefreshPage({required String dataType}) => 'Neveljaven ${dataType} info! Osvežite stran in poskusite znova.';
	@override String get invalidDownloadUrl => 'Neveljaven URL za prenos!';
	@override String failedToSaveFile({required String error}) => 'Shranjevanje datoteke ni uspelo! ${error}';
	@override String errorOpeningFile({required String error}) => 'Napaka pri odpiranju datoteke! ${error}';
	@override String get noVehicleInfoProvided => 'Ni posredovanih informacij o vozilu.';
	@override String get yourApplicationRejected => 'Vaša vloga je bila zavrnjena';
	@override late final _Translations$exceptions$noApplicationFoundHint$sl noApplicationFoundHint = _Translations$exceptions$noApplicationFoundHint$sl._(_root);
	@override late final _Translations$exceptions$noPropertyFoundHint$sl noPropertyFoundHint = _Translations$exceptions$noPropertyFoundHint$sl._(_root);
	@override String get noImageProvided => 'Ni priložene slike';
	@override late final _Translations$exceptions$noStatusMaintenantFound$sl noStatusMaintenantFound = _Translations$exceptions$noStatusMaintenantFound$sl._(_root);
	@override String get noDepositFound => 'Ni najdene varščine!\nVarščine si lahko ogledate, ko bodo na voljo';
	@override String get noRentPaymentFound => 'Ni najdenih plačil najemnine!\nPlačila najemnine si lahko ogledate, ko bodo na voljo';
	@override String get transactionSummaryApiException => 'Pridobivanje povzetka transakcije ni uspelo.';
	@override String get noWithdrawRequestFound => 'Ni najdenih zahtev!\nPoskusite ustvariti zahtevo za dvig, da jo vidite tukaj.';
	@override String get withdrawRequestNotApproved => 'Ta zahteva za dvig ni bila odobrena!.';
	@override String get nonZeroError => 'Vnesite veljaven znesek, večji od nič.';
	@override String minAmountError({required String minValue}) => 'Znesek mora biti vsaj ${minValue}.';
	@override String maxAmountError({required String maxValue}) => 'Znesek ne sme presegati ${maxValue}.';
	@override String get selectPaymentMethodHint => 'Najprej izberite način plačila.';
	@override late final _Translations$exceptions$noStatusRefundReqFound$sl noStatusRefundReqFound = _Translations$exceptions$noStatusRefundReqFound$sl._(_root);
	@override late final _Translations$exceptions$refundRequestHint$sl refundRequestHint = _Translations$exceptions$refundRequestHint$sl._(_root);
	@override String oneToTenRequiredField({required String value}) => 'Izberite število ${value}';
	@override String get invalidDateRange => 'Neveljaven datumski razpon.';
	@override String valueMustBeGreaterThanZero({required String value}) => '${value} mora biti večji od nič.';
	@override late final _Translations$exceptions$editProperty$sl editProperty = _Translations$exceptions$editProperty$sl._(_root);
	@override late final _Translations$exceptions$rentInvitation$sl rentInvitation = _Translations$exceptions$rentInvitation$sl._(_root);
	@override String get notenantFoundList => 'Ni najemnikov!\nPoskusite dodati najemnika, da ga vidite tukaj.';
	@override String get noFeaturesProvided => 'Ni priloženih lastnosti.';
	@override String get noNotificationFound => 'Ni razpoložljivih obvestil.\nSvoja obvestila si lahko ogledate tukaj, ko bodo na voljo.';
	@override String get noFacilitiesFound => 'Ni najdene opreme.';
	@override String get noAmenitiesFound => 'Ni najdenega udobja!';
	@override String get noLaborFound => 'Ni najdenega delavca\nPoskusite znova kasneje.';
	@override String get areYouSureYouWantToRemoveThisUnit => 'Ali ste prepričani, da želite odstraniti to enoto?';
}

// Path: prompt
class _Translations$prompt$sl implements Translations$prompt$en {
	_Translations$prompt$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$logout$sl logout = _Translations$prompt$logout$sl._(_root);
	@override late final _Translations$prompt$application$sl application = _Translations$prompt$application$sl._(_root);
	@override late final _Translations$prompt$labor$sl labor = _Translations$prompt$labor$sl._(_root);
	@override late final _Translations$prompt$maintenanceRequest$sl maintenanceRequest = _Translations$prompt$maintenanceRequest$sl._(_root);
	@override late final _Translations$prompt$withdrawMethod$sl withdrawMethod = _Translations$prompt$withdrawMethod$sl._(_root);
	@override late final _Translations$prompt$unsavedChanges$sl unsavedChanges = _Translations$prompt$unsavedChanges$sl._(_root);
	@override late final _Translations$prompt$property$sl property = _Translations$prompt$property$sl._(_root);
	@override late final _Translations$prompt$rentInvitation$sl rentInvitation = _Translations$prompt$rentInvitation$sl._(_root);
	@override late final _Translations$prompt$sessionExpired$sl sessionExpired = _Translations$prompt$sessionExpired$sl._(_root);
	@override late final _Translations$prompt$noInternet$sl noInternet = _Translations$prompt$noInternet$sl._(_root);
	@override late final _Translations$prompt$permissionHandler$sl permissionHandler = _Translations$prompt$permissionHandler$sl._(_root);
	@override late final _Translations$prompt$imagePicker$sl imagePicker = _Translations$prompt$imagePicker$sl._(_root);
	@override late final _Translations$prompt$verificationDialog$sl verificationDialog = _Translations$prompt$verificationDialog$sl._(_root);
	@override late final _Translations$prompt$notification$sl notification = _Translations$prompt$notification$sl._(_root);
	@override late final _Translations$prompt$genericDeletePrompt$sl genericDeletePrompt = _Translations$prompt$genericDeletePrompt$sl._(_root);
	@override late final _Translations$prompt$subscriptionModal$sl subscriptionModal = _Translations$prompt$subscriptionModal$sl._(_root);
}

// Path: form
class _Translations$form$sl implements Translations$form$en {
	_Translations$form$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$fullName$sl fullName = _Translations$form$fullName$sl._(_root);
	@override late final _Translations$form$email$sl email = _Translations$form$email$sl._(_root);
	@override late final _Translations$form$password$sl password = _Translations$form$password$sl._(_root);
	@override late final _Translations$form$confirmPassword$sl confirmPassword = _Translations$form$confirmPassword$sl._(_root);
	@override late final _Translations$form$mobileNumber$sl mobileNumber = _Translations$form$mobileNumber$sl._(_root);
	@override late final _Translations$form$address1$sl address1 = _Translations$form$address1$sl._(_root);
	@override late final _Translations$form$address2$sl address2 = _Translations$form$address2$sl._(_root);
	@override late final _Translations$form$postalCode$sl postalCode = _Translations$form$postalCode$sl._(_root);
	@override late final _Translations$form$city$sl city = _Translations$form$city$sl._(_root);
	@override late final _Translations$form$state$sl state = _Translations$form$state$sl._(_root);
	@override late final _Translations$form$country$sl country = _Translations$form$country$sl._(_root);
	@override late final _Translations$form$otp$sl otp = _Translations$form$otp$sl._(_root);
	@override late final _Translations$form$title$sl title = _Translations$form$title$sl._(_root);
	@override late final _Translations$form$date$sl date = _Translations$form$date$sl._(_root);
	@override late final _Translations$form$reason$sl reason = _Translations$form$reason$sl._(_root);
	@override late final _Translations$form$withdrawMethod$sl withdrawMethod = _Translations$form$withdrawMethod$sl._(_root);
	@override late final _Translations$form$fileField$sl fileField = _Translations$form$fileField$sl._(_root);
	@override late final _Translations$form$note$sl note = _Translations$form$note$sl._(_root);
	@override late final _Translations$form$gender$sl gender = _Translations$form$gender$sl._(_root);
	@override late final _Translations$form$anyField$sl anyField = _Translations$form$anyField$sl._(_root);
	@override late final _Translations$form$anyDropdown$sl anyDropdown = _Translations$form$anyDropdown$sl._(_root);
}

// Path: action
class _Translations$action$sl implements Translations$action$en {
	_Translations$action$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get next => 'Naprej';
	@override String get getStarted => 'Začni';
	@override String get skip => 'Preskoči';
	@override String get select => 'Izberi';
	@override String get save => 'Shrani';
	@override String get signIn => 'Prijava';
	@override String get signUp => 'Registracija';
	@override String get kContinue => 'Nadaljuj';
	@override String get clearAll => 'Počisti vse';
	@override String get cancelRenting => _root.common.cancelRenting;
	@override String get send => 'Pošlji';
	@override String get pay => 'Plačaj';
	@override String get remove => 'Odstrani';
	@override String get goBack => 'Nazaj';
	@override String get buyNow => 'Kupi zdaj';
	@override String get no => 'Ne';
	@override String get open => 'Odpri';
	@override String get addProperty => 'Dodaj nepremičnino';
	@override String get process => 'Obdelaj';
	@override String get approve => 'Odobri';
	@override String get reject => 'Zavrni';
	@override String get viewRent => 'Ogled najema';
	@override String get openNavigationMenu => 'Odpri navigacijski meni';
	@override String get seeAll => 'Prikaži vse';
	@override String get update => 'Posodobi';
	@override String get printTransaction => 'Natisni transakcijo';
	@override String get payoutRequest => 'Zahteva za izplačilo';
	@override String get addNew => '+ Dodaj novo';
	@override String get sendRequest => 'Pošlji zahtevo';
	@override String get print => 'Natisni';
	@override String get requestForRefund => 'Zahteva za vračilo';
	@override String get previous => 'Prejšnji';
	@override String get delete => 'Izbriši';
	@override String get applyProperty => 'Prijavi se za nepremičnino';
	@override String get viewApplication => 'Ogled vloge';
	@override String get inviteTenant => 'Povabi najemnika';
	@override String get inviteRent => 'Povabi k najemu';
	@override String get cancel => 'Prekliči';
	@override String get accept => 'Sprejmi';
	@override String get submit => 'Oddaj';
	@override String get yes => 'Da';
	@override String get okay => 'V redu';
	@override String get confirm => 'Potrdi';
	@override String get apply => 'Prijavi se';
	@override String get reset => 'Ponastavi';
	@override String get retry => 'Poskusi znova';
	@override String get viewAll => 'Prikaži vse';
	@override String get addMore => 'Dodaj več';
	@override String get done => 'Končano';
}

// Path: pages
class _Translations$pages$sl implements Translations$pages$en {
	_Translations$pages$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$language$sl language = _Translations$pages$language$sl._(_root);
	@override late final _Translations$pages$onboard$sl onboard = _Translations$pages$onboard$sl._(_root);
	@override late final _Translations$pages$signIn$sl signIn = _Translations$pages$signIn$sl._(_root);
	@override late final _Translations$pages$forgotPassword$sl forgotPassword = _Translations$pages$forgotPassword$sl._(_root);
	@override late final _Translations$pages$otpVerification$sl otpVerification = _Translations$pages$otpVerification$sl._(_root);
	@override late final _Translations$pages$resetPassword$sl resetPassword = _Translations$pages$resetPassword$sl._(_root);
	@override late final _Translations$pages$signUp$sl signUp = _Translations$pages$signUp$sl._(_root);
	@override late final _Translations$pages$welcome$sl welcome = _Translations$pages$welcome$sl._(_root);
	@override late final _Translations$pages$aboutUs$sl aboutUs = _Translations$pages$aboutUs$sl._(_root);
	@override late final _Translations$pages$termsAndConditions$sl termsAndConditions = _Translations$pages$termsAndConditions$sl._(_root);
	@override late final _Translations$pages$notificationList$sl notificationList = _Translations$pages$notificationList$sl._(_root);
	@override late final _Translations$pages$contactUs$sl contactUs = _Translations$pages$contactUs$sl._(_root);
	@override late final _Translations$pages$cancelRenting$sl cancelRenting = _Translations$pages$cancelRenting$sl._(_root);
	@override late final _Translations$pages$invoiceDetails$sl invoiceDetails = _Translations$pages$invoiceDetails$sl._(_root);
	@override late final _Translations$pages$offlinePayment$sl offlinePayment = _Translations$pages$offlinePayment$sl._(_root);
	@override late final _Translations$pages$paymentStatus$sl paymentStatus = _Translations$pages$paymentStatus$sl._(_root);
	@override late final _Translations$pages$propertyDetails$sl propertyDetails = _Translations$pages$propertyDetails$sl._(_root);
	@override late final _Translations$pages$search$sl search = _Translations$pages$search$sl._(_root);
	@override late final _Translations$pages$subscriptionPlan$sl subscriptionPlan = _Translations$pages$subscriptionPlan$sl._(_root);
	@override late final _Translations$pages$landlordMaintenanceReport$sl landlordMaintenanceReport = _Translations$pages$landlordMaintenanceReport$sl._(_root);
}

// Path: enums
class _Translations$enums$sl implements Translations$enums$en {
	_Translations$enums$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override late final _Translations$enums$propertyStatus$sl propertyStatus = _Translations$enums$propertyStatus$sl._(_root);
	@override late final _Translations$enums$propertyType$sl propertyType = _Translations$enums$propertyType$sl._(_root);
	@override late final _Translations$enums$propertyCategory$sl propertyCategory = _Translations$enums$propertyCategory$sl._(_root);
	@override late final _Translations$enums$applicationStatus$sl applicationStatus = _Translations$enums$applicationStatus$sl._(_root);
	@override late final _Translations$enums$myRentStatus$sl myRentStatus = _Translations$enums$myRentStatus$sl._(_root);
	@override late final _Translations$enums$maintenanceStatus$sl maintenanceStatus = _Translations$enums$maintenanceStatus$sl._(_root);
	@override late final _Translations$enums$tenantProfileType$sl tenantProfileType = _Translations$enums$tenantProfileType$sl._(_root);
	@override late final _Translations$enums$tenantType$sl tenantType = _Translations$enums$tenantType$sl._(_root);
	@override late final _Translations$enums$paymentStatus$sl paymentStatus = _Translations$enums$paymentStatus$sl._(_root);
	@override late final _Translations$enums$paymentOptions$sl paymentOptions = _Translations$enums$paymentOptions$sl._(_root);
	@override late final _Translations$enums$paymentType$sl paymentType = _Translations$enums$paymentType$sl._(_root);
	@override late final _Translations$enums$gender$sl gender = _Translations$enums$gender$sl._(_root);
	@override late final _Translations$enums$ecRelation$sl ecRelation = _Translations$enums$ecRelation$sl._(_root);
	@override late final _Translations$enums$vehicleType$sl vehicleType = _Translations$enums$vehicleType$sl._(_root);
	@override late final _Translations$enums$sortBy$sl sortBy = _Translations$enums$sortBy$sl._(_root);
	@override late final _Translations$enums$residentialType$sl residentialType = _Translations$enums$residentialType$sl._(_root);
	@override late final _Translations$enums$floorRange$sl floorRange = _Translations$enums$floorRange$sl._(_root);
	@override late final _Translations$enums$furnishings$sl furnishings = _Translations$enums$furnishings$sl._(_root);
	@override late final _Translations$enums$commercialPropertyType$sl commercialPropertyType = _Translations$enums$commercialPropertyType$sl._(_root);
	@override late final _Translations$enums$landPropertyType$sl landPropertyType = _Translations$enums$landPropertyType$sl._(_root);
	@override late final _Translations$enums$minimumRentalPeriod$sl minimumRentalPeriod = _Translations$enums$minimumRentalPeriod$sl._(_root);
	@override late final _Translations$enums$dropdownDateFilter$sl dropdownDateFilter = _Translations$enums$dropdownDateFilter$sl._(_root);
	@override late final _Translations$enums$bungalowType$sl bungalowType = _Translations$enums$bungalowType$sl._(_root);
}

// Path: common.nomineeMobile
class _Translations$common$nomineeMobile$sl implements Translations$common$nomineeMobile$en {
	_Translations$common$nomineeMobile$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get short => '${_root.common.nominee} Mob. št.';
	@override String get full => '${_root.common.nominee} ${_root.common.mobileNumber}';
}

// Path: common.vehiclesInfo
class _Translations$common$vehiclesInfo$sl implements Translations$common$vehiclesInfo$en {
	_Translations$common$vehiclesInfo$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get plain => 'Informacije o vozilih';
	@override String get optional => 'Informacije o vozilih (${_root.common.optional})';
}

// Path: common.vehicleRegistrationNo
class _Translations$common$vehicleRegistrationNo$sl implements Translations$common$vehicleRegistrationNo$en {
	_Translations$common$vehicleRegistrationNo$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get normal => 'Reg. št. vozila';
	@override String get short => 'Reg. št.';
	@override String get alt => 'Številka tablice';
}

// Path: exceptions.noApplicationFoundHint
class _Translations$exceptions$noApplicationFoundHint$sl implements Translations$exceptions$noApplicationFoundHint$en {
	_Translations$exceptions$noApplicationFoundHint$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String template({required String subject}) => 'Ni najdenih vlog!\n${subject} bo prikazana tukaj, ko bo na voljo.';
	@override late final _Translations$exceptions$noApplicationFoundHint$subjects$sl subjects = _Translations$exceptions$noApplicationFoundHint$subjects$sl._(_root);
}

// Path: exceptions.noPropertyFoundHint
class _Translations$exceptions$noPropertyFoundHint$sl implements Translations$exceptions$noPropertyFoundHint$en {
	_Translations$exceptions$noPropertyFoundHint$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get landlordHome => 'Ni najdenih nepremičnin!\nPoskusite dodati nepremičnino, da jo vidite tukaj.';
	@override String get tenantRecommended => 'Ni najdenih priporočenih nepremičnin\nPoskusite znova kasneje.';
	@override String get tenantAllProperty => 'Nepremičnine niso na voljo\nPoskusite znova kasneje.';
}

// Path: exceptions.noStatusMaintenantFound
class _Translations$exceptions$noStatusMaintenantFound$sl implements Translations$exceptions$noStatusMaintenantFound$en {
	_Translations$exceptions$noStatusMaintenantFound$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Ni najdenega ${status} vzdrževanja.';
	@override String get tenant => 'Ni najdenega vzdrževanja! Zahtevo za vzdrževanje lahko ustvarite, da jo vidite tukaj.';
}

// Path: exceptions.noStatusRefundReqFound
class _Translations$exceptions$noStatusRefundReqFound$sl implements Translations$exceptions$noStatusRefundReqFound$en {
	_Translations$exceptions$noStatusRefundReqFound$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Ni najdenih ${status} zahtev za vračilo!\nZahtevo za vračilo lahko vidite tukaj, ko bo na voljo.';
	@override String get tenant => 'Ni najdenih zahtev za vračilo!\nZahtevo za vračilo lahko ustvarite, da jo vidite tukaj.';
}

// Path: exceptions.refundRequestHint
class _Translations$exceptions$refundRequestHint$sl implements Translations$exceptions$refundRequestHint$en {
	_Translations$exceptions$refundRequestHint$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get inTenantList => 'Najemnik bo odobril vračilo, ko bo denar prejel nazaj';
	@override String get tenantReqSuccess => 'Zahtevo za vračilo bomo pregledali in jo odobrili v 24 urah.';
}

// Path: exceptions.editProperty
class _Translations$exceptions$editProperty$sl implements Translations$exceptions$editProperty$en {
	_Translations$exceptions$editProperty$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get rentalChange => 'Nepremičnina za najem se spreminja. Veljavna (učinkovita) mora biti samo za plačilo najemnine za naslednji mesec.';
	@override String get deleteOnRent => 'Vaša nepremičnina je že najeta s strani najemnika. Ne morete je izbrisati, dokler najprej ne odstranite najemnika';
	@override String get alreayRented => 'Ta nepremičnina je že najeta. Poskusite znova kasneje.\nLahko pa se obrnete na najemodajalca za več informacij.';
}

// Path: exceptions.rentInvitation
class _Translations$exceptions$rentInvitation$sl implements Translations$exceptions$rentInvitation$en {
	_Translations$exceptions$rentInvitation$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get landlordNoRentInvitation => 'Ni najdenih vabil za najem!\nPoskusite ustvariti vabilo za najem, da ga vidite tukaj.';
	@override String get tenantNoRentInvitation => 'Ni najdenih vabil za najem!\nVabilo za najem si lahko ogledate tukaj, ko bo na voljo.';
}

// Path: prompt.logout
class _Translations$prompt$logout$sl implements Translations$prompt$logout$en {
	_Translations$prompt$logout$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => _root.common.logout;
	@override String get message => 'Ali ste prepričani, da se želite odjaviti?';
}

// Path: prompt.application
class _Translations$prompt$application$sl implements Translations$prompt$application$en {
	_Translations$prompt$application$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Zakaj zavračate to vlogo?';
	@override late final _Translations$prompt$application$applicationSent$sl applicationSent = _Translations$prompt$application$applicationSent$sl._(_root);
}

// Path: prompt.labor
class _Translations$prompt$labor$sl implements Translations$prompt$labor$en {
	_Translations$prompt$labor$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$labor$delete$sl delete = _Translations$prompt$labor$delete$sl._(_root);
}

// Path: prompt.maintenanceRequest
class _Translations$prompt$maintenanceRequest$sl implements Translations$prompt$maintenanceRequest$en {
	_Translations$prompt$maintenanceRequest$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Zakaj je ta zahteva zavrnjena?';
	@override String get processTitle => 'Ali ste prepričani, da obdelujete to zahtevo za vzdrževanje?';
	@override String get completeTitle => 'Delo zaključeno?';
}

// Path: prompt.withdrawMethod
class _Translations$prompt$withdrawMethod$sl implements Translations$prompt$withdrawMethod$en {
	_Translations$prompt$withdrawMethod$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get deleteTitle => 'Izbriši način dviga?';
	@override String get deleteDescription => 'Ali ste prepričani, da želite izbrisati ta način dviga?';
}

// Path: prompt.unsavedChanges
class _Translations$prompt$unsavedChanges$sl implements Translations$prompt$unsavedChanges$en {
	_Translations$prompt$unsavedChanges$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ali ste prepričani, da se želite vrniti nazaj?';
	@override String get message => 'Spremenjena polja ne bodo shranjena!';
}

// Path: prompt.property
class _Translations$prompt$property$sl implements Translations$prompt$property$en {
	_Translations$prompt$property$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$property$delete$sl delete = _Translations$prompt$property$delete$sl._(_root);
}

// Path: prompt.rentInvitation
class _Translations$prompt$rentInvitation$sl implements Translations$prompt$rentInvitation$en {
	_Translations$prompt$rentInvitation$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$rentInvitation$landlordApprove$sl landlordApprove = _Translations$prompt$rentInvitation$landlordApprove$sl._(_root);
	@override late final _Translations$prompt$rentInvitation$tenantAccept$sl tenantAccept = _Translations$prompt$rentInvitation$tenantAccept$sl._(_root);
}

// Path: prompt.sessionExpired
class _Translations$prompt$sessionExpired$sl implements Translations$prompt$sessionExpired$en {
	_Translations$prompt$sessionExpired$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Seja je potekla';
	@override String get message => 'Vaša seja je potekla. Prosimo, ponovno se prijavite';
	@override String get action => 'Prijava';
}

// Path: prompt.noInternet
class _Translations$prompt$noInternet$sl implements Translations$prompt$noInternet$en {
	_Translations$prompt$noInternet$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ni internetne povezave';
	@override String get message => 'Preverite svojo Wi-Fi ali mobilno omrežno povezavo in poskusite znova';
	@override String get action => 'Poskusi Znova';
}

// Path: prompt.permissionHandler
class _Translations$prompt$permissionHandler$sl implements Translations$prompt$permissionHandler$en {
	_Translations$prompt$permissionHandler$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zahtevano dovoljenje!';
	@override String get message => 'Dovoljenja morate podeliti v nastavitvah aplikacije. Želite zdaj odpreti nastavitve?';
}

// Path: prompt.imagePicker
class _Translations$prompt$imagePicker$sl implements Translations$prompt$imagePicker$en {
	_Translations$prompt$imagePicker$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Izberite Možnost';
	@override String get gallery => 'Galerija';
	@override String get camera => 'Kamera';
}

// Path: prompt.verificationDialog
class _Translations$prompt$verificationDialog$sl implements Translations$prompt$verificationDialog$en {
	_Translations$prompt$verificationDialog$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Preverite svojo e-pošto';
	@override String get message => 'Poslali smo e-pošto s kodo za preverjanje';
	@override String messageWithEmail({required String? email}) => '${_root.prompt.verificationDialog.message} na ${email}';
}

// Path: prompt.notification
class _Translations$prompt$notification$sl implements Translations$prompt$notification$en {
	_Translations$prompt$notification$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get clearTitle => 'Počisti obvestila?';
	@override String get clearMessage => 'Ali ste prepričani, da želite počistiti vsa obvestila?';
}

// Path: prompt.genericDeletePrompt
class _Translations$prompt$genericDeletePrompt$sl implements Translations$prompt$genericDeletePrompt$en {
	_Translations$prompt$genericDeletePrompt$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String title({required String item}) => 'Ali želite izbrisati ta ${item}';
}

// Path: prompt.subscriptionModal
class _Translations$prompt$subscriptionModal$sl implements Translations$prompt$subscriptionModal$en {
	_Translations$prompt$subscriptionModal$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Naročnina je potekla!';
	@override String get message => 'Za nadaljevanje se prosimo naročite.';
}

// Path: form.fullName
class _Translations$form$fullName$sl implements Translations$form$fullName$en {
	_Translations$form$fullName$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.fullName;
	@override String get hint => 'Vnesite ${_root.common.fullName}';
	@override late final _Translations$form$fullName$errors$sl errors = _Translations$form$fullName$errors$sl._(_root);
}

// Path: form.email
class _Translations$form$email$sl implements Translations$form$email$en {
	_Translations$form$email$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.email;
	@override String get hint => 'Vnesite svojo ${_root.common.email}';
	@override late final _Translations$form$email$errors$sl errors = _Translations$form$email$errors$sl._(_root);
}

// Path: form.password
class _Translations$form$password$sl implements Translations$form$password$en {
	_Translations$form$password$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.password;
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$password$errors$sl errors = _Translations$form$password$errors$sl._(_root);
}

// Path: form.confirmPassword
class _Translations$form$confirmPassword$sl implements Translations$form$confirmPassword$en {
	_Translations$form$confirmPassword$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get label => 'Potrdi ${_root.common.password}';
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$confirmPassword$errors$sl errors = _Translations$form$confirmPassword$errors$sl._(_root);
}

// Path: form.mobileNumber
class _Translations$form$mobileNumber$sl implements Translations$form$mobileNumber$en {
	_Translations$form$mobileNumber$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.mobileNumber;
	@override String get hint => '(+60) 555-0123';
	@override late final _Translations$form$mobileNumber$errors$sl errors = _Translations$form$mobileNumber$errors$sl._(_root);
}

// Path: form.address1
class _Translations$form$address1$sl implements Translations$form$address1$en {
	_Translations$form$address1$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 1';
	@override String get hint => 'Hišna številka in ime ulice';
	@override late final _Translations$form$address1$errors$sl errors = _Translations$form$address1$errors$sl._(_root);
}

// Path: form.address2
class _Translations$form$address2$sl implements Translations$form$address2$en {
	_Translations$form$address2$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 2';
	@override String get hint => 'Apartma, apartma, enota itd.';
	@override late final _Translations$form$address2$errors$sl errors = _Translations$form$address2$errors$sl._(_root);
}

// Path: form.postalCode
class _Translations$form$postalCode$sl implements Translations$form$postalCode$en {
	_Translations$form$postalCode$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.postalCode;
	@override String get hint => 'Vnesite ${_root.common.postalCode}';
	@override late final _Translations$form$postalCode$errors$sl errors = _Translations$form$postalCode$errors$sl._(_root);
}

// Path: form.city
class _Translations$form$city$sl implements Translations$form$city$en {
	_Translations$form$city$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.city;
	@override String get hint => 'Vnesite ime ${_root.common.city}.';
	@override late final _Translations$form$city$errors$sl errors = _Translations$form$city$errors$sl._(_root);
}

// Path: form.state
class _Translations$form$state$sl implements Translations$form$state$en {
	_Translations$form$state$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.state;
	@override String get hint => 'Vnesite ime ${_root.common.state}.';
	@override late final _Translations$form$state$errors$sl errors = _Translations$form$state$errors$sl._(_root);
}

// Path: form.country
class _Translations$form$country$sl implements Translations$form$country$en {
	_Translations$form$country$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.country;
	@override String get hint => 'Izberite ${_root.common.country}.';
	@override late final _Translations$form$country$errors$sl errors = _Translations$form$country$errors$sl._(_root);
}

// Path: form.otp
class _Translations$form$otp$sl implements Translations$form$otp$en {
	_Translations$form$otp$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$otp$errors$sl errors = _Translations$form$otp$errors$sl._(_root);
}

// Path: form.title
class _Translations$form$title$sl implements Translations$form$title$en {
	_Translations$form$title$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get label => 'Naslov';
	@override String get hint => 'Vnesite naslov';
	@override late final _Translations$form$title$errors$sl errors = _Translations$form$title$errors$sl._(_root);
}

// Path: form.date
class _Translations$form$date$sl implements Translations$form$date$en {
	_Translations$form$date$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Izberite ${_root.form.date.label(label: label)}';
	@override late final _Translations$form$date$errors$sl errors = _Translations$form$date$errors$sl._(_root);
}

// Path: form.reason
class _Translations$form$reason$sl implements Translations$form$reason$en {
	_Translations$form$reason$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get label => 'Razlog';
	@override String get hint => 'Vnesite razlog';
	@override late final _Translations$form$reason$errors$sl errors = _Translations$form$reason$errors$sl._(_root);
}

// Path: form.withdrawMethod
class _Translations$form$withdrawMethod$sl implements Translations$form$withdrawMethod$en {
	_Translations$form$withdrawMethod$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.withdrawMethod;
	@override String get hint => 'Izberite ${_root.common.withdrawMethod}';
	@override late final _Translations$form$withdrawMethod$errors$sl errors = _Translations$form$withdrawMethod$errors$sl._(_root);
}

// Path: form.fileField
class _Translations$form$fileField$sl implements Translations$form$fileField$en {
	_Translations$form$fileField$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Naloži ${label}';
	@override late final _Translations$form$fileField$errors$sl errors = _Translations$form$fileField$errors$sl._(_root);
}

// Path: form.note
class _Translations$form$note$sl implements Translations$form$note$en {
	_Translations$form$note$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String label({required String note}) => '${note}';
	@override String hint({required String note}) => 'Vnesite ${_root.form.note.label(note: note)}';
	@override late final _Translations$form$note$errors$sl errors = _Translations$form$note$errors$sl._(_root);
}

// Path: form.gender
class _Translations$form$gender$sl implements Translations$form$gender$en {
	_Translations$form$gender$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.gender;
	@override String get hint => 'Izberite ${_root.common.gender}';
	@override late final _Translations$form$gender$errors$sl errors = _Translations$form$gender$errors$sl._(_root);
}

// Path: form.anyField
class _Translations$form$anyField$sl implements Translations$form$anyField$en {
	_Translations$form$anyField$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Vnesite ${_root.form.anyField.label(label: label)}';
	@override late final _Translations$form$anyField$errors$sl errors = _Translations$form$anyField$errors$sl._(_root);
}

// Path: form.anyDropdown
class _Translations$form$anyDropdown$sl implements Translations$form$anyDropdown$en {
	_Translations$form$anyDropdown$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Izberite ${_root.form.anyDropdown.label(label: label)}';
	@override late final _Translations$form$anyDropdown$errors$sl errors = _Translations$form$anyDropdown$errors$sl._(_root);
}

// Path: pages.language
class _Translations$pages$language$sl implements Translations$pages$language$en {
	_Translations$pages$language$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => '${_root.action.select} ${_root.common.language}';
}

// Path: pages.onboard
class _Translations$pages$onboard$sl implements Translations$pages$onboard$en {
	_Translations$pages$onboard$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$sl onboardData = _Translations$pages$onboard$onboardData$sl._(_root);
}

// Path: pages.signIn
class _Translations$pages$signIn$sl implements Translations$pages$signIn$en {
	_Translations$pages$signIn$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dobrodošli nazaj';
	@override String get subtitle => 'Prijavite se zdaj in začnite neverjetno potovanje.';
	@override late final _Translations$pages$signIn$extra$sl extra = _Translations$pages$signIn$extra$sl._(_root);
}

// Path: pages.forgotPassword
class _Translations$pages$forgotPassword$sl implements Translations$pages$forgotPassword$en {
	_Translations$pages$forgotPassword$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pozabljeno geslo';
	@override String get subtitle => 'Vnesite svoj e-poštni naslov za obnovitev gesla.';
}

// Path: pages.otpVerification
class _Translations$pages$otpVerification$sl implements Translations$pages$otpVerification$en {
	_Translations$pages$otpVerification$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Preverjanje';
	@override String subtitle({required String email}) => '6-mestna koda je bila poslana na vaš e-poštni naslov. ${email}';
	@override late final _Translations$pages$otpVerification$extra$sl extra = _Translations$pages$otpVerification$extra$sl._(_root);
}

// Path: pages.resetPassword
class _Translations$pages$resetPassword$sl implements Translations$pages$resetPassword$en {
	_Translations$pages$resetPassword$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ponastavitev gesla';
	@override String get subtitle => 'Ponastavite geslo za obnovitev in prijavo v svoj račun';
	@override late final _Translations$pages$resetPassword$extra$sl extra = _Translations$pages$resetPassword$extra$sl._(_root);
}

// Path: pages.signUp
class _Translations$pages$signUp$sl implements Translations$pages$signUp$en {
	_Translations$pages$signUp$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ustvarite račun';
	@override String get subtitle => 'Registrirajte se zdaj in začnite neverjetno potovanje';
	@override late final _Translations$pages$signUp$extra$sl extra = _Translations$pages$signUp$extra$sl._(_root);
}

// Path: pages.welcome
class _Translations$pages$welcome$sl implements Translations$pages$welcome$en {
	_Translations$pages$welcome$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kdo ste?';
	@override String get subtitle => 'Izberite možnost spodaj.';
	@override late final _Translations$pages$welcome$extra$sl extra = _Translations$pages$welcome$extra$sl._(_root);
}

// Path: pages.aboutUs
class _Translations$pages$aboutUs$sl implements Translations$pages$aboutUs$en {
	_Translations$pages$aboutUs$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.aboutUs;
}

// Path: pages.termsAndConditions
class _Translations$pages$termsAndConditions$sl implements Translations$pages$termsAndConditions$en {
	_Translations$pages$termsAndConditions$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.termsAndConditions;
}

// Path: pages.notificationList
class _Translations$pages$notificationList$sl implements Translations$pages$notificationList$en {
	_Translations$pages$notificationList$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Obvestila';
}

// Path: pages.contactUs
class _Translations$pages$contactUs$sl implements Translations$pages$contactUs$en {
	_Translations$pages$contactUs$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.contactUs;
	@override late final _Translations$pages$contactUs$extra$sl extra = _Translations$pages$contactUs$extra$sl._(_root);
}

// Path: pages.cancelRenting
class _Translations$pages$cancelRenting$sl implements Translations$pages$cancelRenting$en {
	_Translations$pages$cancelRenting$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.cancelRenting;
	@override String get title => 'Zakaj ${_root.common.cancelRenting}?';
	@override late final _Translations$pages$cancelRenting$form$sl form = _Translations$pages$cancelRenting$form$sl._(_root);
}

// Path: pages.invoiceDetails
class _Translations$pages$invoiceDetails$sl implements Translations$pages$invoiceDetails$en {
	_Translations$pages$invoiceDetails$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.viewDetails;
}

// Path: pages.offlinePayment
class _Translations$pages$offlinePayment$sl implements Translations$pages$offlinePayment$en {
	_Translations$pages$offlinePayment$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Plačilo brez povezave';
	@override late final _Translations$pages$offlinePayment$form$sl form = _Translations$pages$offlinePayment$form$sl._(_root);
	@override late final _Translations$pages$offlinePayment$extra$sl extra = _Translations$pages$offlinePayment$extra$sl._(_root);
}

// Path: pages.paymentStatus
class _Translations$pages$paymentStatus$sl implements Translations$pages$paymentStatus$en {
	_Translations$pages$paymentStatus$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$paymentStatus$success$sl success = _Translations$pages$paymentStatus$success$sl._(_root);
	@override late final _Translations$pages$paymentStatus$fail$sl fail = _Translations$pages$paymentStatus$fail$sl._(_root);
}

// Path: pages.propertyDetails
class _Translations$pages$propertyDetails$sl implements Translations$pages$propertyDetails$en {
	_Translations$pages$propertyDetails$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$propertyDetails$extra$sl extra = _Translations$pages$propertyDetails$extra$sl._(_root);
}

// Path: pages.search
class _Translations$pages$search$sl implements Translations$pages$search$en {
	_Translations$pages$search$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Iskanje';
	@override late final _Translations$pages$search$extra$sl extra = _Translations$pages$search$extra$sl._(_root);
}

// Path: pages.subscriptionPlan
class _Translations$pages$subscriptionPlan$sl implements Translations$pages$subscriptionPlan$en {
	_Translations$pages$subscriptionPlan$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Izberite svoj paket';
	@override late final _Translations$pages$subscriptionPlan$extra$sl extra = _Translations$pages$subscriptionPlan$extra$sl._(_root);
}

// Path: pages.landlordMaintenanceReport
class _Translations$pages$landlordMaintenanceReport$sl implements Translations$pages$landlordMaintenanceReport$en {
	_Translations$pages$landlordMaintenanceReport$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override TextSpan totalMaintenanceCost({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Skupni stroški vzdrževanja: '),
		amount,
	]);
	@override String get maintenancePending => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}';
	@override String get maintenanceProcessing => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}';
	@override String get maintenanceCompleted => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}';
	@override String get maintenanceRejected => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}';
}

// Path: enums.propertyStatus
class _Translations$enums$propertyStatus$sl implements Translations$enums$propertyStatus$en {
	_Translations$enums$propertyStatus$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get allProperty => 'Vse nepremičnine';
	@override String get pending => 'V čakanju';
	@override String get active => 'Aktivno';
	@override String get inactive => 'Neaktivno';
	@override String get rejected => 'Zavrnjeno';
}

// Path: enums.propertyType
class _Translations$enums$propertyType$sl implements Translations$enums$propertyType$en {
	_Translations$enums$propertyType$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get rent => 'Najem';
	@override String get sale => 'Prodaja';
}

// Path: enums.propertyCategory
class _Translations$enums$propertyCategory$sl implements Translations$enums$propertyCategory$en {
	_Translations$enums$propertyCategory$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get apartment => 'Stanovanje';
	@override String get house => 'Hiša';
	@override String get commercial => 'Poslovno';
	@override String get land => 'Zemljišče';
	@override String get room => 'Soba';
	@override String get unitOrFlat => 'Enota / Stanovanje';
	@override String get bungalow => 'Bungalov';
	@override String get plot => 'Parcela';
}

// Path: enums.applicationStatus
class _Translations$enums$applicationStatus$sl implements Translations$enums$applicationStatus$en {
	_Translations$enums$applicationStatus$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get all => 'Vse';
	@override String get pending => 'V čakanju';
	@override String get processing => 'V obdelavi';
	@override String get approved => 'Odobreno';
	@override String get rejected => 'Zavrnjeno';
}

// Path: enums.myRentStatus
class _Translations$enums$myRentStatus$sl implements Translations$enums$myRentStatus$en {
	_Translations$enums$myRentStatus$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get pending => 'V čakanju';
	@override String get processing => 'V obdelavi';
	@override String get active => 'Aktivno';
	@override String get expired => 'Poteklo';
	@override String get cancelled => 'Preklicano';
}

// Path: enums.maintenanceStatus
class _Translations$enums$maintenanceStatus$sl implements Translations$enums$maintenanceStatus$en {
	_Translations$enums$maintenanceStatus$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get pending => 'V čakanju';
	@override String get processing => 'V obdelavi';
	@override String get rejected => 'Zavrnjeno';
	@override String get completed => 'Zaključeno';
}

// Path: enums.tenantProfileType
class _Translations$enums$tenantProfileType$sl implements Translations$enums$tenantProfileType$en {
	_Translations$enums$tenantProfileType$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get privateIndividual => 'Zasebno (posameznik)';
	@override String get company => 'Podjetje';
}

// Path: enums.tenantType
class _Translations$enums$tenantType$sl implements Translations$enums$tenantType$en {
	_Translations$enums$tenantType$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get newTenant => 'Nov najemnik';
	@override String get activeTenant => 'Aktiven najemnik';
	@override String get expiredTenant => 'Potekel najemnik';
}

// Path: enums.paymentStatus
class _Translations$enums$paymentStatus$sl implements Translations$enums$paymentStatus$en {
	_Translations$enums$paymentStatus$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get all => 'Vse';
	@override String get pending => 'V čakanju';
	@override String get paid => 'Plačano';
	@override String get unpaid => 'Neplačano';
	@override String get rejected => 'Zavrnjeno';
	@override String get refund => 'Vračilo';
}

// Path: enums.paymentOptions
class _Translations$enums$paymentOptions$sl implements Translations$enums$paymentOptions$en {
	_Translations$enums$paymentOptions$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get onlinePayment => 'Spletno plačilo';
	@override String get offlinePayment => 'Plačilo brez povezave';
}

// Path: enums.paymentType
class _Translations$enums$paymentType$sl implements Translations$enums$paymentType$en {
	_Translations$enums$paymentType$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get securityDeposit => 'Varščina';
	@override String get rentPayment => 'Plačilo najemnine';
	@override String get subscription => 'Naročnina';
}

// Path: enums.gender
class _Translations$enums$gender$sl implements Translations$enums$gender$en {
	_Translations$enums$gender$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get male => 'Moški';
	@override String get female => 'Ženska';
	@override String get other => 'Drugo';
}

// Path: enums.ecRelation
class _Translations$enums$ecRelation$sl implements Translations$enums$ecRelation$en {
	_Translations$enums$ecRelation$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get wife => 'Žena';
	@override String get parent => 'Starš';
	@override String get friend => 'Prijatelj';
	@override String get brother => 'Brat';
	@override String get sister => 'Sestra';
	@override String get child => 'Otrok';
}

// Path: enums.vehicleType
class _Translations$enums$vehicleType$sl implements Translations$enums$vehicleType$en {
	_Translations$enums$vehicleType$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get car => 'Avto';
	@override String get motorcycles => 'Motorna kolesa';
	@override String get lorry => 'Tovornjak';
}

// Path: enums.sortBy
class _Translations$enums$sortBy$sl implements Translations$enums$sortBy$en {
	_Translations$enums$sortBy$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get lowToHigh => 'Naraščajoče';
	@override String get highToLow => 'Padajoče';
}

// Path: enums.residentialType
class _Translations$enums$residentialType$sl implements Translations$enums$residentialType$en {
	_Translations$enums$residentialType$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get flat => 'Stanovanje';
	@override String get apartment => 'Apartma';
	@override String get condominium => 'Kondominij';
	@override String get serviceResidence => 'Storitvena rezidenca';
	@override String get studio => 'Studio';
	@override String get duplex => 'Dupleks';
	@override String get townhouseCondo => 'Vrsta hiša / Kondominij';
	@override String get condo => 'Kondominij / Storitvena rezidenca / Penthouse';
	@override String get house => 'Hiše';
	@override String get shoplot => 'Trgovski prostor';
	@override String get sharing => 'Skupna raba hiše / stanovanja';
	@override String get others => 'Drugo';
}

// Path: enums.floorRange
class _Translations$enums$floorRange$sl implements Translations$enums$floorRange$en {
	_Translations$enums$floorRange$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get high => 'Visoko';
	@override String get medium => 'Srednje';
	@override String get low => 'Nizko';
}

// Path: enums.furnishings
class _Translations$enums$furnishings$sl implements Translations$enums$furnishings$en {
	_Translations$enums$furnishings$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get fullyFurnished => 'Popolnoma opremljeno';
	@override String get partiallyFurnished => 'Delno opremljeno';
	@override String get notFurnished => 'Neopremljeno';
}

// Path: enums.commercialPropertyType
class _Translations$enums$commercialPropertyType$sl implements Translations$enums$commercialPropertyType$en {
	_Translations$enums$commercialPropertyType$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get officeSpace => 'Pisarniški prostor';
	@override String get retailSpace => 'Maloprodajni prostor';
	@override String get shopLot => 'Trgovski prostor';
	@override String get warehouseFactory => 'Skladišče / Tovarna';
	@override String get hotelResort => 'Hotel / Letovišče';
	@override String get sofo => 'Sofo';
	@override String get soho => 'Soho';
	@override String get sovo => 'Sovo';
	@override String get others => 'Drugo';
}

// Path: enums.landPropertyType
class _Translations$enums$landPropertyType$sl implements Translations$enums$landPropertyType$en {
	_Translations$enums$landPropertyType$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get residential => 'Stanovanjsko';
	@override String get industrial => 'Industrijsko';
	@override String get agricultural => 'Kmetijsko';
	@override String get commercial => 'Poslovno';
	@override String get mixedDevelopment => 'Mešani razvoj';
	@override String get others => 'Drugo';
}

// Path: enums.minimumRentalPeriod
class _Translations$enums$minimumRentalPeriod$sl implements Translations$enums$minimumRentalPeriod$en {
	_Translations$enums$minimumRentalPeriod$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get sixMonths => '6 mesecev';
	@override String get oneYear => '1 leto';
	@override String get oneAndHalfYears => '1,5 leta';
	@override String get twoYears => '2 leti';
	@override String get twoAndHalfYears => '2,5 leta';
}

// Path: enums.dropdownDateFilter
class _Translations$enums$dropdownDateFilter$sl implements Translations$enums$dropdownDateFilter$en {
	_Translations$enums$dropdownDateFilter$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get daily => 'Dnevno';
	@override String get weekly => 'Tedensko';
	@override String get monthly => 'Mesečno';
	@override String get yearly => 'Letno';
	@override String get custom => 'Po meri';
}

// Path: enums.bungalowType
class _Translations$enums$bungalowType$sl implements Translations$enums$bungalowType$en {
	_Translations$enums$bungalowType$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get modern => 'Moderno';
	@override String get cottage => 'Koča';
	@override String get luxury => 'Luksuzno';
	@override String get ecoSmart => 'Eko / Pametno';
	@override String get beachSide => 'Obala';
	@override String get others => 'Drugo';
}

// Path: exceptions.noApplicationFoundHint.subjects
class _Translations$exceptions$noApplicationFoundHint$subjects$sl implements Translations$exceptions$noApplicationFoundHint$subjects$en {
	_Translations$exceptions$noApplicationFoundHint$subjects$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get tenant => 'Vaša vloga';
	@override String get landlord => 'Vloga najemnika';
}

// Path: prompt.application.applicationSent
class _Translations$prompt$application$applicationSent$sl implements Translations$prompt$application$applicationSent$en {
	_Translations$prompt$application$applicationSent$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get successfully => 'Vloga uspešno poslana!';
	@override String get sucessDescription => 'To vlogo si lahko ogledate na svojem seznamu vlog';
}

// Path: prompt.labor.delete
class _Translations$prompt$labor$delete$sl implements Translations$prompt$labor$delete$en {
	_Translations$prompt$labor$delete$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Izbriši delavca?';
	@override String get description => 'Ali ste prepričani, da želite izbrisati tega delavca?';
}

// Path: prompt.property.delete
class _Translations$prompt$property$delete$sl implements Translations$prompt$property$delete$en {
	_Translations$prompt$property$delete$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Izbriši nepremičnino?';
	@override String get message => 'Ali ste prepričani, da želite izbrisati to nepremičnino?';
}

// Path: prompt.rentInvitation.landlordApprove
class _Translations$prompt$rentInvitation$landlordApprove$sl implements Translations$prompt$rentInvitation$landlordApprove$en {
	_Translations$prompt$rentInvitation$landlordApprove$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ali ste prepričani, da želite odobriti ta najem?';
	@override String get description => 'Prepričajte se, da ste pregledali pogodbo, ki jo je podpisal najemnik.';
}

// Path: prompt.rentInvitation.tenantAccept
class _Translations$prompt$rentInvitation$tenantAccept$sl implements Translations$prompt$rentInvitation$tenantAccept$en {
	_Translations$prompt$rentInvitation$tenantAccept$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ali ste prepričani, da želite sprejeti to povabilo?';
	@override String get description => 'Prepričajte se, da ste prenesli datoteko PDF pogodbe!';
}

// Path: form.fullName.errors
class _Translations$form$fullName$errors$sl implements Translations$form$fullName$errors$en {
	_Translations$form$fullName$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Prosimo, vnesite svoje ${_root.common.fullName}';
}

// Path: form.email.errors
class _Translations$form$email$errors$sl implements Translations$form$email$errors$en {
	_Translations$form$email$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Prosimo, vnesite svoj ${_root.common.email} naslov';
	@override String get invalid => '⦸ Neveljavna e-pošta, poskusite znova';
}

// Path: form.password.errors
class _Translations$form$password$errors$sl implements Translations$form$password$errors$en {
	_Translations$form$password$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Prosimo, vnesite svoje ${_root.common.password}';
	@override String minLength({required Object count}) => 'Geslo mora imeti vsaj ${count} znakov!';
}

// Path: form.confirmPassword.errors
class _Translations$form$confirmPassword$errors$sl implements Translations$form$confirmPassword$errors$en {
	_Translations$form$confirmPassword$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Prosimo, vnesite svoje ${_root.common.password}';
	@override String get notMatched => 'Potrditev gesla se ne ujema!';
}

// Path: form.mobileNumber.errors
class _Translations$form$mobileNumber$errors$sl implements Translations$form$mobileNumber$errors$en {
	_Translations$form$mobileNumber$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Prosimo, vnesite svojo ${_root.common.mobileNumber}';
}

// Path: form.address1.errors
class _Translations$form$address1$errors$sl implements Translations$form$address1$errors$en {
	_Translations$form$address1$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Prosimo, vnesite svoj ${_root.form.address1.label}';
}

// Path: form.address2.errors
class _Translations$form$address2$errors$sl implements Translations$form$address2$errors$en {
	_Translations$form$address2$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Prosimo, vnesite svoj ${_root.form.address2.label}';
}

// Path: form.postalCode.errors
class _Translations$form$postalCode$errors$sl implements Translations$form$postalCode$errors$en {
	_Translations$form$postalCode$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Prosimo, vnesite svojo ${_root.common.postalCode}';
}

// Path: form.city.errors
class _Translations$form$city$errors$sl implements Translations$form$city$errors$en {
	_Translations$form$city$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Prosimo, vnesite ime vašega ${_root.common.city}.';
}

// Path: form.state.errors
class _Translations$form$state$errors$sl implements Translations$form$state$errors$en {
	_Translations$form$state$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Prosimo, vnesite ime vašega ${_root.common.state}.';
}

// Path: form.country.errors
class _Translations$form$country$errors$sl implements Translations$form$country$errors$en {
	_Translations$form$country$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Prosimo, izberite svojo ${_root.common.country}';
}

// Path: form.otp.errors
class _Translations$form$otp$errors$sl implements Translations$form$otp$errors$en {
	_Translations$form$otp$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Prosimo, vnesite OTP.';
	@override String get invalid => 'Prosimo, vnesite pravilen OTP.';
}

// Path: form.title.errors
class _Translations$form$title$errors$sl implements Translations$form$title$errors$en {
	_Translations$form$title$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Prosimo, vnesite naslov';
}

// Path: form.date.errors
class _Translations$form$date$errors$sl implements Translations$form$date$errors$en {
	_Translations$form$date$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Prosimo, izberite ${_root.form.date.label(label: label)}';
}

// Path: form.reason.errors
class _Translations$form$reason$errors$sl implements Translations$form$reason$errors$en {
	_Translations$form$reason$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Prosimo, vnesite razlog';
}

// Path: form.withdrawMethod.errors
class _Translations$form$withdrawMethod$errors$sl implements Translations$form$withdrawMethod$errors$en {
	_Translations$form$withdrawMethod$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Prosimo, izberite ${_root.common.withdrawMethod}';
}

// Path: form.fileField.errors
class _Translations$form$fileField$errors$sl implements Translations$form$fileField$errors$en {
	_Translations$form$fileField$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Prosimo, izberite ${label}';
}

// Path: form.note.errors
class _Translations$form$note$errors$sl implements Translations$form$note$errors$en {
	_Translations$form$note$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String required({required String note}) => 'Prosimo, vnesite ${_root.form.note.label(note: note)}';
}

// Path: form.gender.errors
class _Translations$form$gender$errors$sl implements Translations$form$gender$errors$en {
	_Translations$form$gender$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Prosimo, izberite ${_root.common.gender}';
}

// Path: form.anyField.errors
class _Translations$form$anyField$errors$sl implements Translations$form$anyField$errors$en {
	_Translations$form$anyField$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Prosimo, vnesite ${_root.form.anyField.label(label: label)}';
	@override String invalid({required String label}) => 'Prosimo, vnesite veljaven ${_root.form.anyField.label(label: label)}';
}

// Path: form.anyDropdown.errors
class _Translations$form$anyDropdown$errors$sl implements Translations$form$anyDropdown$errors$en {
	_Translations$form$anyDropdown$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Prosimo, izberite ${_root.form.anyDropdown.label(label: label)}';
	@override String invalid({required String label}) => 'Prosimo, izberite veljaven ${_root.form.anyDropdown.label(label: label)}';
}

// Path: pages.onboard.onboardData
class _Translations$pages$onboard$onboardData$sl implements Translations$pages$onboard$onboardData$en {
	_Translations$pages$onboard$onboardData$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$data1$sl data1 = _Translations$pages$onboard$onboardData$data1$sl._(_root);
	@override late final _Translations$pages$onboard$onboardData$data2$sl data2 = _Translations$pages$onboard$onboardData$data2$sl._(_root);
	@override late final _Translations$pages$onboard$onboardData$data3$sl data3 = _Translations$pages$onboard$onboardData$data3$sl._(_root);
}

// Path: pages.signIn.extra
class _Translations$pages$signIn$extra$sl implements Translations$pages$signIn$extra$en {
	_Translations$pages$signIn$extra$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get rememberMe => 'Zapomni si me';
	@override TextSpan signUpNavigator({required InlineSpanBuilder getStarted}) => TextSpan(children: [
		const TextSpan(text: 'Nimate računa? '),
		getStarted(_root.action.getStarted),
	]);
	@override String get forgotPassword => '${_root.common.forgotPassword}?';
}

// Path: pages.otpVerification.extra
class _Translations$pages$otpVerification$extra$sl implements Translations$pages$otpVerification$extra$en {
	_Translations$pages$otpVerification$extra$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$otpVerification$extra$codeResend$sl codeResend = _Translations$pages$otpVerification$extra$codeResend$sl._(_root);
}

// Path: pages.resetPassword.extra
class _Translations$pages$resetPassword$extra$sl implements Translations$pages$resetPassword$extra$en {
	_Translations$pages$resetPassword$extra$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$resetPassword$extra$dialog$sl dialog = _Translations$pages$resetPassword$extra$dialog$sl._(_root);
}

// Path: pages.signUp.extra
class _Translations$pages$signUp$extra$sl implements Translations$pages$signUp$extra$en {
	_Translations$pages$signUp$extra$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override TextSpan signInNavigator({required InlineSpanBuilder signIn}) => TextSpan(children: [
		const TextSpan(text: 'Imate račun? '),
		signIn(_root.action.signIn),
	]);
}

// Path: pages.welcome.extra
class _Translations$pages$welcome$extra$sl implements Translations$pages$welcome$extra$en {
	_Translations$pages$welcome$extra$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get landlordTag => 'Upravljajte svoje nepremičnine';
	@override String get tenantTag => 'Prijavite se v svoj najemniški račun';
}

// Path: pages.contactUs.extra
class _Translations$pages$contactUs$extra$sl implements Translations$pages$contactUs$extra$en {
	_Translations$pages$contactUs$extra$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get messageHint => 'Sporočilo...';
}

// Path: pages.cancelRenting.form
class _Translations$pages$cancelRenting$form$sl implements Translations$pages$cancelRenting$form$en {
	_Translations$pages$cancelRenting$form$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$cancelRenting$form$reason$sl reason = _Translations$pages$cancelRenting$form$reason$sl._(_root);
}

// Path: pages.offlinePayment.form
class _Translations$pages$offlinePayment$form$sl implements Translations$pages$offlinePayment$form$en {
	_Translations$pages$offlinePayment$form$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$offlinePayment$form$paymentNote$sl paymentNote = _Translations$pages$offlinePayment$form$paymentNote$sl._(_root);
}

// Path: pages.offlinePayment.extra
class _Translations$pages$offlinePayment$extra$sl implements Translations$pages$offlinePayment$extra$en {
	_Translations$pages$offlinePayment$extra$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override TextSpan payAmount({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Znesek plačila: '),
		amount,
	]);
	@override String get accountHolderName => 'Ime imetnika računa';
	@override String get accountNumber => 'Številka računa';
	@override String get swiftCode => 'Koda Swift';
	@override String get branch => 'Poslovalnica';
	@override TextSpan fileTypeHint({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [
		const TextSpan(text: 'Izberite samo datoteke formata '),
		fileType('JPG, PNG,PDF'),
		const TextSpan(text: ' ali '),
		fileType('DOC'),
		const TextSpan(text: '. Velikost datoteke '),
		fileSize('2000 KB'),
	]);
}

// Path: pages.paymentStatus.success
class _Translations$pages$paymentStatus$success$sl implements Translations$pages$paymentStatus$success$en {
	_Translations$pages$paymentStatus$success$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Ogled računa';
	@override String get title => _root.common.thankYou;
	@override String get description => 'Plačilo bomo pregledali in ga odobrili v 24 urah.';
}

// Path: pages.paymentStatus.fail
class _Translations$pages$paymentStatus$fail$sl implements Translations$pages$paymentStatus$fail$en {
	_Translations$pages$paymentStatus$fail$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Poskusi znova';
	@override String get title => 'Ups! Plačilo ni uspelo';
	@override String get description => 'Vaša transakcija ni uspela zaradi tehnične napake.';
}

// Path: pages.propertyDetails.extra
class _Translations$pages$propertyDetails$extra$sl implements Translations$pages$propertyDetails$extra$en {
	_Translations$pages$propertyDetails$extra$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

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
		const TextSpan(text: 'Lastnosti '),
		fa('(Oprema in Udobja)'),
	]);
	@override String get selectRentalPeriod => 'Izberite obdobje najema';
	@override String get writeAReview => '+ Napiši oceno';
}

// Path: pages.search.extra
class _Translations$pages$search$extra$sl implements Translations$pages$search$extra$en {
	_Translations$pages$search$extra$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Išči parcele, stanovanja, sobe...';
	@override String get noRecentSearch => 'Nimate nedavnih iskanj.';
}

// Path: pages.subscriptionPlan.extra
class _Translations$pages$subscriptionPlan$extra$sl implements Translations$pages$subscriptionPlan$extra$en {
	_Translations$pages$subscriptionPlan$extra$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get subscriptionPaymentSuccess => 'Plačilo naročnine je bilo uspešno.\nZdaj lahko dostopate do naročenih funkcij.';
}

// Path: pages.onboard.onboardData.data1
class _Translations$pages$onboard$onboardData$data1$sl implements Translations$pages$onboard$onboardData$data1$en {
	_Translations$pages$onboard$onboardData$data1$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Poiščite svojo nepremičnino';
	@override String get description => 'Poenostavili smo iskanje prostora, ki ustreza vašemu življenju – naj bo to soba, stanovanje ali hiša.';
}

// Path: pages.onboard.onboardData.data2
class _Translations$pages$onboard$onboardData$data2$sl implements Translations$pages$onboard$onboardData$data2$en {
	_Translations$pages$onboard$onboardData$data2$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Stanovanje v mestu';
	@override String get description => 'Prihranimo vam čas tako, da vas hitro povežemo z idealno nepremičnino, preden ta izgine, da lahko uživate v svojem novem domu, ali pa jo brezplačno objavite.';
}

// Path: pages.onboard.onboardData.data3
class _Translations$pages$onboard$onboardData$data3$sl implements Translations$pages$onboard$onboardData$data3$en {
	_Translations$pages$onboard$onboardData$data3$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vaša udobna hiša';
	@override String get description => 'Če iščete kraj za bivanje, si oglejte naše hiše za najem. Imamo široko paleto hiš, med katerimi lahko izbirate po vsej državi.';
}

// Path: pages.otpVerification.extra.codeResend
class _Translations$pages$otpVerification$extra$codeResend$sl implements Translations$pages$otpVerification$extra$codeResend$en {
	_Translations$pages$otpVerification$extra$codeResend$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String codeSendIn({required Object minutes, required Object seconds}) => 'Koda poslana v ${minutes}:${seconds}';
	@override TextSpan resendCode({required InlineSpanBuilder resendCode}) => TextSpan(children: [
		const TextSpan(text: ' '),
		resendCode('Ponovno pošlji kodo'),
		const TextSpan(text: ' '),
	]);
}

// Path: pages.resetPassword.extra.dialog
class _Translations$pages$resetPassword$extra$dialog$sl implements Translations$pages$resetPassword$extra$dialog$en {
	_Translations$pages$resetPassword$extra$dialog$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Uspešno spremenjeno!';
	@override String get subtitle => 'Prijavite se z novim geslom.\n Preusmeritev na Prijava...';
}

// Path: pages.cancelRenting.form.reason
class _Translations$pages$cancelRenting$form$reason$sl implements Translations$pages$cancelRenting$form$reason$en {
	_Translations$pages$cancelRenting$form$reason$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Napišite razlog';
	@override late final _Translations$pages$cancelRenting$form$reason$errors$sl errors = _Translations$pages$cancelRenting$form$reason$errors$sl._(_root);
}

// Path: pages.offlinePayment.form.paymentNote
class _Translations$pages$offlinePayment$form$paymentNote$sl implements Translations$pages$offlinePayment$form$paymentNote$en {
	_Translations$pages$offlinePayment$form$paymentNote$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get label => 'Opomba o plačilu (${_root.common.optional})';
	@override String get hint => 'Vnesite besedilo...';
}

// Path: pages.cancelRenting.form.reason.errors
class _Translations$pages$cancelRenting$form$reason$errors$sl implements Translations$pages$cancelRenting$form$reason$errors$en {
	_Translations$pages$cancelRenting$form$reason$errors$sl._(this._root);

	final TranslationsSl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Prosimo, vnesite razlog za preklic najema';
}

/// The flat map containing all translations for locale <sl>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsSl {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.profile' => 'Profil',
			'common.language' => 'Jezik',
			'common.subscriptionPlan' => 'Naročniški paket',
			'common.contactUs' => 'Kontakt',
			'common.termsAndConditions' => 'Pogoji in določila',
			'common.aboutUs' => 'O nas',
			'common.logout' => 'Odjava',
			'common.editProfile' => 'Uredi profil',
			'common.fullName' => 'Polno ime',
			'common.email' => 'E-pošta',
			'common.mobileNumber' => 'Mobilna številka',
			'common.address' => 'Naslov',
			'common.postalCode' => 'Poštna številka',
			'common.city' => 'Mesto',
			'common.country' => 'Država',
			'common.state' => 'Zvezna država / Provinca',
			'common.password' => 'Geslo',
			'common.forgotPassword' => 'Pozabljeno geslo',
			'common.tenant' => 'Najemnik',
			'common.landlord' => 'Najemodajalec',
			'common.cancelRenting' => 'Prekliči najem',
			'common.startDate' => 'Začetni datum',
			'common.endDate' => 'Končni datum',
			'common.fromDate' => 'Od datuma',
			'common.toDate' => 'Do datuma',
			'common.online' => 'Spletno',
			'common.bankList' => 'Seznam bank',
			'common.withdrawMethod' => 'Način dviga',
			'common.uploadPaymentReceipt' => 'Naloži potrdilo o plačilu',
			'common.offlinePaymentNote' => ({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [ const TextSpan(text: 'Opomba: '), note('Plačilo zahteva ročno potrditev s strani administratorja v roku'), const TextSpan(text: ' '), duraion('24~48 ur.'), ]), 
			'common.reviews' => 'Ocene',
			'common.description' => 'Opis',
			'common.about' => 'O',
			'common.propertyTypes' => 'Vrste nepremičnin',
			'common.features' => 'Lastnosti',
			'common.floorPlans' => 'Tlorisi',
			'common.buildingDetails' => 'Podrobnosti o zgradbi',
			'common.buildingName' => 'Ime zgradbe',
			'common.propertyAddress' => 'Naslov nepremičnine',
			'common.completionYear' => 'Leto dokončanja',
			'common.lotNumber' => 'Številka parcele',
			'common.residentialType' => 'Vrsta stanovanjske nepremičnine',
			'common.furnishings' => 'Opremljenost',
			'common.floorRange' => 'Razpon nadstropij',
			'common.bedrooms' => 'Spalnice',
			'common.bathrooms' => 'Kopalnice',
			'common.propertySize' => 'Velikost nepremičnine',
			'common.rentalPeriod' => 'Obdobje najema',
			'common.securityDeposit' => 'Varščina',
			'common.utilityBill' => 'Račun za storitve',
			'common.facilities' => 'Oprema',
			'common.amenities' => 'Udobje',
			'common.expiringReason' => 'Razlog za potek',
			'common.tenantDetails' => 'Podrobnosti najemnika',
			'common.typeOfTenant' => 'Vrsta najemnika',
			'common.tenantName' => 'Ime najemnika',
			'common.nidPassport' => 'NID/Potni list',
			'common.nidPassportId' => '${_root.common.nidPassport} ID',
			'common.tenantId' => 'ID najemnika',
			'common.dateOfBirth' => 'Datum rojstva',
			'common.gender' => 'Spol',
			'common.nominee' => 'Imenovani',
			'common.name' => 'Ime',
			'common.optional' => 'Izbirno',
			'common.nomineeName' => '${_root.common.nominee} ${_root.common.name}',
			'common.nomineeEmail' => '${_root.common.nominee} ${_root.common.email}',
			'common.nomineeMobile.short' => '${_root.common.nominee} Mob. št.',
			'common.nomineeMobile.full' => '${_root.common.nominee} ${_root.common.mobileNumber}',
			'common.emergencyContact' => 'Kontakt v sili',
			'common.relation' => 'Razmerje',
			'common.relationWith' => '${_root.common.relation} Z',
			'common.relationWithYou' => '${_root.common.relationWith} Vami',
			'common.company' => 'Podjetje',
			'common.companyName' => '${_root.common.company} ${_root.common.name}',
			'common.companySSMNo' => '${_root.common.company} Številka SSM',
			'common.workplace' => 'Delovno mesto',
			'common.officePhoneNo' => 'Telefonska številka pisarne',
			'common.officeMobileNo' => 'Pisarna ${_root.common.mobileNumber}',
			'common.vehicle' => 'Vozilo',
			'common.vehiclesInfo.plain' => 'Informacije o vozilih',
			'common.vehiclesInfo.optional' => 'Informacije o vozilih (${_root.common.optional})',
			'common.vehiclesType' => '${_root.common.vehicle} Vrsta',
			'common.vehicleRegistrationNo.normal' => 'Reg. št. vozila',
			'common.vehicleRegistrationNo.short' => 'Reg. št.',
			'common.vehicleRegistrationNo.alt' => 'Številka tablice',
			'common.vehicleBrand' => '${_root.common.vehicle} Znamka',
			'common.rentProperty' => 'Najem nepremičnine',
			'common.propertyDetails' => 'Podrobnosti nepremičnine',
			'common.propertyId' => 'ID nepremičnine',
			'common.propertyType' => 'Vrsta nepremičnine',
			'common.propertyName' => 'Ime nepremičnine',
			'common.paymentDetails' => 'Podrobnosti plačila',
			'common.monthlyRent' => 'Mesečna najemnina',
			'common.thisMonthPayment' => 'Plačilo za ta mesec',
			'common.totalPaidRent' => 'Skupaj plačana najemnina',
			'common.dueRent' => 'Zapadla najemnina',
			'common.rentStartDate' => 'Najem ${_root.common.startDate}',
			'common.rentEndDate' => 'Najem ${_root.common.endDate}',
			'common.status' => 'Status',
			'common.rentAgreementPdf' => 'PDF najemne pogodbe',
			'common.noFile' => 'Ni datoteke',
			'common.tenantImageOp' => 'Slika najemnika ${_root.common.optional}',
			'common.addNewVechicle' => 'Dodaj nova vozila',
			'common.uploadNidPassport' => 'Naloži NID/Potni list',
			'common.nidPassportUploadNote' => 'Sprejeta bo samo slikovna datoteka. Omejitev datoteke do 2,5 MB.',
			'common.search' => 'Iskanje',
			'common.sortBy' => 'Razvrsti po',
			'common.subscription' => 'Naročnina',
			'common.downloading' => 'Prenašanje...',
			'common.downloadSuccess' => 'Datoteka uspešno prenesena!',
			'common.addPropertyBannerTitle' => 'Želite oddati svojo nepremičnino?',
			'common.application' => 'Vloga',
			'common.tenantHasPaidDeposit' => 'Najemnik je plačal varščino.',
			'common.askProcessingRentApplication' => 'Ali ste prepričani, da obdelujete to zahtevo za najem nepremičnine?',
			'common.dateAndTime' => 'Datum in čas',
			'common.applicationDetails' => 'Podrobnosti vloge',
			'common.depositStatus' => 'Status varščine',
			'common.uploadRentAgreement' => 'Naloži najemno pogodbo',
			'common.uploadFilePDF' => 'Naloži datoteko (PDF)',
			'common.askSelectRentAgreement' => 'Izberite datoteko z dokumentom pogodbe.',
			'common.landlordRentAgreementPDF' => 'PDF najemne pogodbe najemodajalca',
			'common.tenantRentAgreementPDF' => 'PDF najemne pogodbe najemnika',
			'common.landlordApplicationApproveNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Opomba: '), note('Vlogo potrdite šele, ko najemnik plača varščino.'), ]), 
			'common.reasonOfRejection' => 'Razlog za zavrnitev',
			'common.youveRejectedThisApplication' => 'To vlogo ste zavrnili',
			'common.landlordDetails' => 'Podrobnosti najemodajalca',
			'common.landlordName' => 'Ime najemodajalca',
			'common.downloadRentAgreement' => 'Prenesi najemno pogodbo',
			'common.acceptTermsConditions' => ({required InlineSpanBuilder toc}) => TextSpan(children: [ const TextSpan(text: 'Sprejmi '), toc('Pogoje in določila'), ]), 
			'common.tenantAgreementSignNote1' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Opomba: '), note('Prenesite in preberite pogodbo. Podpisano pogodbo pošljite najemodajalcu preko WhatsAppa ali e-pošte.'), ]), 
			'common.tenantAgreementSignNote2' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Opomba: '), note('Najemodajalec potrdi vlogo, ko najemnik plača varščino, stroške in enomesečno najemnino vnaprej.'), ]), 
			'common.completeRentAgreementPdf' => ({required InlineSpanBuilder complete}) => TextSpan(children: [ const TextSpan(text: 'Najemna pogodba (PDF) '), complete('Celotna pogodba'), ]), 
			'common.tenantApplicationDepositNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Opomba: '), note('Najemodajalec potrdi vlogo, ko najemnik plača varščino, stroške in enomesečno najemnino vnaprej.'), ]), 
			'common.whatsapp' => 'Whatsapp',
			'common.applicationList' => 'Seznam vlog',
			'common.viewDetails' => 'Ogled podrobnosti',
			'common.searchHint' => '${_root.common.search}...',
			'common.home' => 'Domov',
			'common.dashboard' => 'Nadzorna plošča',
			'common.tenants' => 'Najemniki',
			'common.maintenance' => 'Vzdrževanje',
			'common.maintenanceList' => 'Seznam vzdrževanja',
			'common.maintenanceReport' => 'Poročilo o vzdrževanju',
			'common.labor' => 'Delavec',
			'common.applications' => 'Vloge',
			'common.rentInvitation' => 'Povabilo k najemu',
			'common.payment' => 'Plačilo',
			'common.rentPayment' => 'Plačilo najemnine',
			'common.depositUtilityPayment' => 'Plačilo varščine in stroškov',
			'common.refundRequest' => 'Zahteva za vračilo',
			'common.withdrawRequest' => 'Zahteva za dvig',
			'common.myProperty' => 'Moja nepremičnina',
			'common.myRent' => 'Moj najem',
			'common.wishlist' => 'Seznam želja',
			'common.properties' => 'Nepremičnine',
			'common.allProperties' => 'Vse nepremičnine',
			'common.totalPropery' => 'Skupaj nepremičnin',
			'common.occupied' => 'Zasedeno',
			'common.vacant' => 'Prazno',
			'common.accounting' => 'Računovodstvo',
			'common.totalIncome' => 'Skupni prihodek',
			'common.totalExpense' => 'Skupni odhodek',
			'common.currentBalance' => 'Trenutno stanje',
			'common.totalWithdrawal' => 'Skupaj (dvig)',
			'common.totalProperties' => 'Skupaj nepremičnin',
			'common.totalTenant' => 'Skupaj najemnikov',
			'common.totalRentPaid' => 'Skupaj plačana najemnina',
			'common.totalRentDue' => 'Skupaj zapadla najemnina',
			'common.totalApplication' => 'Skupaj vlog',
			'common.pendingApplication' => 'Vloge v čakanju',
			'common.processingApplication' => 'Vloge v obdelavi',
			'common.approveApplication' => 'Potrdi vlogo',
			'common.rejectApplication' => 'Zavrni vlogo',
			'common.maintenanceCost' => 'Stroški vzdrževanja',
			'common.transactionSummary' => 'Povzetek transakcij',
			'common.maintenanceRequest' => 'Zahteva za vzdrževanje',
			'common.notifications' => 'Obvestila',
			'common.myProperties' => 'Moje nepremičnine',
			'common.recommendationProperties' => 'Priporočene nepremičnine',
			'common.laborList' => 'Seznam delavcev',
			'common.addLabor' => 'Dodaj delavca',
			'common.laborDetails' => 'Podrobnosti o delavcu',
			'common.laborSalary' => 'Plača delavca',
			'common.editLabor' => 'Uredi delavca',
			'common.addNewLabor' => 'Dodaj novega delavca',
			'common.enterAmount' => 'Vnesite znesek',
			'common.maintenanceDetails' => 'Podrobnosti vzdrževanja',
			'common.laborName' => 'Ime delavca',
			'common.comment' => 'Komentar',
			'common.image' => 'Slika',
			'common.complete' => 'Dokončaj',
			'common.details' => 'Podrobnosti',
			'common.title' => 'Naslov',
			'common.date' => 'Datum',
			'common.reason' => 'Razlog',
			'common.edit' => 'Uredi',
			'common.property' => 'Nepremičnina',
			'common.completeYourProfile' => 'Dopolnite svoj profil',
			'common.profileImage' => 'Slika profila',
			'common.imagePickHint' => 'Samo slika JPEG in PNG z največjo velikostjo 120x120 slikovnih pik.',
			'common.invoiceId' => 'ID računa',
			'common.depositAmount' => 'Znesek varščine',
			'common.landlordPhone' => 'Telefon najemodajalca',
			'common.rentalAdvance' => 'Najemnina (predplačilo)',
			'common.totalAmount' => 'Skupni znesek',
			'common.rentAmount' => 'Znesek najemnine',
			'common.adminCharge' => 'Administrativna taksa',
			'common.editAccount' => 'Uredi račun',
			'common.addNewAccount' => 'Dodaj nov račun',
			'common.transactionId' => 'ID transakcije',
			'common.transactionType' => 'Vrsta transakcije',
			'common.requestDate' => 'Datum zahteve',
			'common.amount' => 'Znesek',
			'common.fee' => 'Provizija',
			'common.paymentStatus' => 'Status plačila',
			'common.generatedTime' => 'Čas generiranja',
			'common.systemGeneratedReportHint' => ({required InlineSpan appName}) => TextSpan(children: [ const TextSpan(text: 'To je sistemsko generirano poročilo za '), appName, ]), 
			'common.withdrawHistory' => 'Zgodovina dvigov',
			'common.history' => 'Zgodovina',
			'common.withdrawAmount' => 'Znesek dviga',
			'common.availableBalance' => 'Razpoložljivo stanje',
			'common.withdrawCharge' => 'Provizija za dvig',
			'common.paymentMethod' => 'Način plačila',
			'common.requestSendSuccess' => 'Zahteva uspešno poslana!',
			'common.paymentReceiptSubmitSuccess' => 'Potrdilo o plačilu uspešno oddano.',
			'common.refundReason' => 'Razlog za vračilo',
			'common.note' => 'Opomba',
			'common.refundReceiveSuccess' => 'Vračilo uspešno prejeto.',
			'common.downloadPaymentReceipt' => 'Prenesi potrdilo o plačilu',
			'common.invoice' => 'Račun',
			'common.selectPropertyToSeeInvoice' => 'Izberite nepremičnino za ogled številke računa...',
			'common.bankAccName' => 'Ime bančnega računa',
			'common.bankName' => 'Ime banke',
			'common.bankAccNum' => 'Številka bančnega računa',
			'common.thankYou' => 'Hvala!',
			'common.basicInfo' => 'Osnovne informacije',
			'common.descriptionPricing' => 'Opis in cene',
			'common.contact' => 'Kontakt',
			'common.photos' => 'Fotografije',
			'common.successfullySubmitted' => 'Uspešno oddano!',
			'common.editProperty' => 'Uredi nepremičnino',
			'common.addNewProperty' => 'Dodaj novo nepremičnino',
			'common.propertyManageRequestSuccess' => 'Vaš oglas je bil oddan v pregled.',
			'common.postAnotherProperty' => 'Objavi drugo nepremičnino',
			'common.browseYourProperty' => 'Prebrskaj svojo nepremičnino',
			'common.stepIndicator' => ({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [ const TextSpan(text: 'Korak '), step, const TextSpan(text: ' od '), totalSteps, ]), 
			'common.whatWouldYouLikeToPost' => 'Kaj želite objaviti?',
			'common.category' => 'Kategorija',
			'common.invalidCategory' => 'Neveljavna kategorija',
			'common.unitNumber' => 'Številka enote',
			'common.sqft' => 'kv. čevljev',
			'common.propertySizeMustBeGreaterThan0' => 'Velikost nepremičnine mora biti večja od nič',
			'common.whatAreTheFacility' => 'Kakšna je oprema?',
			'common.whatAreTheAmenity' => 'Kakšno je udobje?',
			'common.parkingLot' => 'Parkirno mesto',
			'common.houseType' => 'Tip hiše',
			'common.value' => 'Vrednost',
			'common.unitLotSize' => 'Velikost enote / parcele',
			'common.landSize' => 'Velikost zemljišča',
			'common.acres' => 'aker(ji)',
			'common.roomSize' => 'Velikost sobe',
			'common.askTenantPreference' => 'Kakšna je vaša preferenca glede najemnika?',
			'common.couple' => 'Par',
			'common.describeTheProperty' => ({required String propertyType}) => 'Opišite ${propertyType}',
			'common.adTitle' => 'Naslov oglasa',
			'common.minimumRentalPeriod' => 'Minimalno obdobje najema',
			'common.whatsappNumber' => '${_root.common.whatsapp} Številka',
			'common.hideOrDisplayEmail' => 'Skrij ali prikaži e-poštni naslov',
			'common.thankYouForPostingProperty' => ({required String appName}) => 'Hvala za objavo na ${appName}!',
			'common.propertyList' => 'Seznam nepremičnin',
			'common.newInviteRent' => 'Novo povabilo k najemu',
			'common.rentAgreement' => 'Najemna pogodba',
			'common.rentDetails' => 'Podrobnosti najema',
			'common.landlordRentInvitationPendingNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Opomba: '), note('Počakajte, da najemnik sprejme povabilo.'), ]), 
			'common.rent' => 'Najemnina',
			'common.editTenant' => 'Uredi najemnika',
			'common.addNewTenant' => 'Dodaj novega najemnika',
			'common.shareInstallLink' => 'Deli povezavo za namestitev',
			'common.tenantList' => 'Seznam najemnikov',
			'common.editMaintenanceRequest' => 'Uredi zahtevo za vzdrževanje',
			'common.addNewMaintenance' => 'Dodaj novo vzdrževanje',
			'common.landlordId' => 'ID najemodajalca',
			'common.tenantAgrementUnderReviewNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Opomba '), note('Vaša pogodba je v pregledu. Počakajte, da najemodajalec potrdi vaš najem.'), ]), 
			'common.editReview' => 'Uredi oceno',
			'common.writeAReview' => 'Napiši oceno',
			'common.selectRating' => 'Izberi oceno',
			'common.enterYourOpinion' => 'Vnesite svoje mnenje',
			'common.askToEnterReviewMsg' => 'Vnesite sporočilo z oceno',
			'common.pressBackAgainToExit' => 'Ponovno pritisnite nazaj za izhod.',
			'common.selectPaymentMethod' => 'Izberite način plačila',
			'common.filter' => 'Filter',
			'common.perMonth' => '/1 mesec',
			'common.searchHintWithAppName' => ({required String appName}) => 'Išči karkoli v ${appName}...',
			'common.propertyInfo' => 'Informacije o nepremičnini',
			'common.units' => 'Enote',
			'common.depositPeriod' => 'Obdobje varščine',
			'common.facilitiesList' => 'Seznam opreme',
			'common.facility' => 'Oprema',
			'common.amenity' => 'Udobje',
			'common.amenitiesList' => 'Seznam udobja',
			'common.addNewFacility' => 'Dodaj novo opremo',
			'common.editFacility' => 'Uredi opremo',
			'common.facilityName' => 'Ime opreme',
			'common.amenityName' => 'Ime udobja',
			'common.addNewAmenity' => 'Dodaj novo udobje',
			'common.editAmenity' => 'Uredi udobje',
			'common.family' => 'Družina',
			'common.lateFee' => 'Zamudna provizija',
			'common.lateFeeAfterDays' => '${_root.common.lateFee} Po (dneh)',
			'common.propertyPricing' => ({required String propertyType}) => 'Cene ${propertyType}',
			'common.thankYouSoMuchYouHaveJustPublishedYourProperty' => 'Najlepša hvala, pravkar ste objavili svojo nepremičnino',
			'common.titleAndDescription' => 'Naslov in opis',
			'common.rentPricing' => 'Cene najema',
			'common.step' => 'Korak',
			'common.of' => 'OD',
			'common.pricing' => 'Cene',
			'common.sameRentForAllUnit' => 'Enaka najemnina za vse enote',
			'common.unit' => 'enota',
			'common.pleaseSelectAnUnitFirst' => 'Najprej izberite enoto.',
			'common.saleAmount' => 'Znesek prodaje',
			'common.selectCategory' => 'Izberi kategorijo',
			'common.pleaseSelectACategory' => 'Izberite kategorijo',
			'common.pleaseEnterAdTitle' => 'Vnesite naslov oglasa',
			'common.addCoverPhoto' => 'Dodaj naslovno fotografijo',
			'common.findAProperty' => 'Poišči nepremičnino',
			'common.categories' => 'Kategorije',
			'common.recmmendedProperties' => 'Priporočene nepremičnine',
			'common.recentSearch' => 'Nedavno iskanje',
			'common.pleaseEnterYourAccountNumber' => 'Vnesite številko računa.',
			'common.pleaseSelectALanguageToContinue' => 'Izberite jezik za nadaljevanje.',
			'common.subscribe' => 'Naroči se',
			'common.noFacilitiesFound' => 'Ni najdene opreme!',
			'common.invalidLaborDetailsPleaseTryAgain' => 'Neveljavni podatki o delavcu, poskusite znova',
			'common.maintenanceWork' => 'Vzdrževalna dela',
			'common.selectLabor' => 'Izberi delavca',
			'common.enterMaintenanceCost' => 'Vnesi stroške vzdrževanja',
			'common.pleaseEnterMaintenanceCost' => 'Vnesite stroške vzdrževanja',
			'common.writeComment' => 'Napiši komentar',
			'common.maintenancePending' => 'Vzdrževanje v teku',
			'common.yourEarnings' => 'Vaš zaslužek',
			'common.totalPaid' => 'Skupaj plačano',
			'common.linkANewBankAccount' => 'Poveži nov bančni račun',
			'common.payoutRequest' => 'Zahteva za izplačilo',
			'exceptions.somethingWentWrong' => 'Prišlo je do napake, poskusite znova',
			'exceptions.noNidPassport' => 'Ni priložene slike NID/Potnega lista.',
			'exceptions.noRentPropertyFound' => 'Za tega najemnika ni najdenih nepremičnin za najem.',
			'exceptions.noPropertyFoundWithKeyWord' => 'Ni najdenih nepremičnin!\nPoskusite z drugimi ključnimi besedami',
			'exceptions.noSubscriptionFoundRefreshPage' => 'Ni najdenega naročniškega paketa!\nOsvežite stran in poskusite znova.',
			'exceptions.invalidApiDataRefreshPage' => ({required String dataType}) => 'Neveljaven ${dataType} info! Osvežite stran in poskusite znova.',
			'exceptions.invalidDownloadUrl' => 'Neveljaven URL za prenos!',
			'exceptions.failedToSaveFile' => ({required String error}) => 'Shranjevanje datoteke ni uspelo! ${error}',
			'exceptions.errorOpeningFile' => ({required String error}) => 'Napaka pri odpiranju datoteke! ${error}',
			'exceptions.noVehicleInfoProvided' => 'Ni posredovanih informacij o vozilu.',
			'exceptions.yourApplicationRejected' => 'Vaša vloga je bila zavrnjena',
			'exceptions.noApplicationFoundHint.template' => ({required String subject}) => 'Ni najdenih vlog!\n${subject} bo prikazana tukaj, ko bo na voljo.',
			'exceptions.noApplicationFoundHint.subjects.tenant' => 'Vaša vloga',
			'exceptions.noApplicationFoundHint.subjects.landlord' => 'Vloga najemnika',
			'exceptions.noPropertyFoundHint.landlordHome' => 'Ni najdenih nepremičnin!\nPoskusite dodati nepremičnino, da jo vidite tukaj.',
			'exceptions.noPropertyFoundHint.tenantRecommended' => 'Ni najdenih priporočenih nepremičnin\nPoskusite znova kasneje.',
			'exceptions.noPropertyFoundHint.tenantAllProperty' => 'Nepremičnine niso na voljo\nPoskusite znova kasneje.',
			'exceptions.noImageProvided' => 'Ni priložene slike',
			'exceptions.noStatusMaintenantFound.landlord' => ({required Object status}) => 'Ni najdenega ${status} vzdrževanja.',
			'exceptions.noStatusMaintenantFound.tenant' => 'Ni najdenega vzdrževanja! Zahtevo za vzdrževanje lahko ustvarite, da jo vidite tukaj.',
			'exceptions.noDepositFound' => 'Ni najdene varščine!\nVarščine si lahko ogledate, ko bodo na voljo',
			'exceptions.noRentPaymentFound' => 'Ni najdenih plačil najemnine!\nPlačila najemnine si lahko ogledate, ko bodo na voljo',
			'exceptions.transactionSummaryApiException' => 'Pridobivanje povzetka transakcije ni uspelo.',
			'exceptions.noWithdrawRequestFound' => 'Ni najdenih zahtev!\nPoskusite ustvariti zahtevo za dvig, da jo vidite tukaj.',
			'exceptions.withdrawRequestNotApproved' => 'Ta zahteva za dvig ni bila odobrena!.',
			'exceptions.nonZeroError' => 'Vnesite veljaven znesek, večji od nič.',
			'exceptions.minAmountError' => ({required String minValue}) => 'Znesek mora biti vsaj ${minValue}.',
			'exceptions.maxAmountError' => ({required String maxValue}) => 'Znesek ne sme presegati ${maxValue}.',
			'exceptions.selectPaymentMethodHint' => 'Najprej izberite način plačila.',
			'exceptions.noStatusRefundReqFound.landlord' => ({required Object status}) => 'Ni najdenih ${status} zahtev za vračilo!\nZahtevo za vračilo lahko vidite tukaj, ko bo na voljo.',
			'exceptions.noStatusRefundReqFound.tenant' => 'Ni najdenih zahtev za vračilo!\nZahtevo za vračilo lahko ustvarite, da jo vidite tukaj.',
			'exceptions.refundRequestHint.inTenantList' => 'Najemnik bo odobril vračilo, ko bo denar prejel nazaj',
			'exceptions.refundRequestHint.tenantReqSuccess' => 'Zahtevo za vračilo bomo pregledali in jo odobrili v 24 urah.',
			'exceptions.oneToTenRequiredField' => ({required String value}) => 'Izberite število ${value}',
			'exceptions.invalidDateRange' => 'Neveljaven datumski razpon.',
			'exceptions.valueMustBeGreaterThanZero' => ({required String value}) => '${value} mora biti večji od nič.',
			'exceptions.editProperty.rentalChange' => 'Nepremičnina za najem se spreminja. Veljavna (učinkovita) mora biti samo za plačilo najemnine za naslednji mesec.',
			'exceptions.editProperty.deleteOnRent' => 'Vaša nepremičnina je že najeta s strani najemnika. Ne morete je izbrisati, dokler najprej ne odstranite najemnika',
			'exceptions.editProperty.alreayRented' => 'Ta nepremičnina je že najeta. Poskusite znova kasneje.\nLahko pa se obrnete na najemodajalca za več informacij.',
			'exceptions.rentInvitation.landlordNoRentInvitation' => 'Ni najdenih vabil za najem!\nPoskusite ustvariti vabilo za najem, da ga vidite tukaj.',
			'exceptions.rentInvitation.tenantNoRentInvitation' => 'Ni najdenih vabil za najem!\nVabilo za najem si lahko ogledate tukaj, ko bo na voljo.',
			'exceptions.notenantFoundList' => 'Ni najemnikov!\nPoskusite dodati najemnika, da ga vidite tukaj.',
			'exceptions.noFeaturesProvided' => 'Ni priloženih lastnosti.',
			'exceptions.noNotificationFound' => 'Ni razpoložljivih obvestil.\nSvoja obvestila si lahko ogledate tukaj, ko bodo na voljo.',
			'exceptions.noFacilitiesFound' => 'Ni najdene opreme.',
			'exceptions.noAmenitiesFound' => 'Ni najdenega udobja!',
			'exceptions.noLaborFound' => 'Ni najdenega delavca\nPoskusite znova kasneje.',
			'exceptions.areYouSureYouWantToRemoveThisUnit' => 'Ali ste prepričani, da želite odstraniti to enoto?',
			'prompt.logout.title' => _root.common.logout,
			'prompt.logout.message' => 'Ali ste prepričani, da se želite odjaviti?',
			'prompt.application.rejectTitle' => 'Zakaj zavračate to vlogo?',
			'prompt.application.applicationSent.successfully' => 'Vloga uspešno poslana!',
			'prompt.application.applicationSent.sucessDescription' => 'To vlogo si lahko ogledate na svojem seznamu vlog',
			'prompt.labor.delete.title' => 'Izbriši delavca?',
			'prompt.labor.delete.description' => 'Ali ste prepričani, da želite izbrisati tega delavca?',
			'prompt.maintenanceRequest.rejectTitle' => 'Zakaj je ta zahteva zavrnjena?',
			'prompt.maintenanceRequest.processTitle' => 'Ali ste prepričani, da obdelujete to zahtevo za vzdrževanje?',
			'prompt.maintenanceRequest.completeTitle' => 'Delo zaključeno?',
			'prompt.withdrawMethod.deleteTitle' => 'Izbriši način dviga?',
			'prompt.withdrawMethod.deleteDescription' => 'Ali ste prepričani, da želite izbrisati ta način dviga?',
			'prompt.unsavedChanges.title' => 'Ali ste prepričani, da se želite vrniti nazaj?',
			'prompt.unsavedChanges.message' => 'Spremenjena polja ne bodo shranjena!',
			'prompt.property.delete.title' => 'Izbriši nepremičnino?',
			'prompt.property.delete.message' => 'Ali ste prepričani, da želite izbrisati to nepremičnino?',
			'prompt.rentInvitation.landlordApprove.title' => 'Ali ste prepričani, da želite odobriti ta najem?',
			'prompt.rentInvitation.landlordApprove.description' => 'Prepričajte se, da ste pregledali pogodbo, ki jo je podpisal najemnik.',
			'prompt.rentInvitation.tenantAccept.title' => 'Ali ste prepričani, da želite sprejeti to povabilo?',
			'prompt.rentInvitation.tenantAccept.description' => 'Prepričajte se, da ste prenesli datoteko PDF pogodbe!',
			'prompt.sessionExpired.title' => 'Seja je potekla',
			'prompt.sessionExpired.message' => 'Vaša seja je potekla. Prosimo, ponovno se prijavite',
			'prompt.sessionExpired.action' => 'Prijava',
			'prompt.noInternet.title' => 'Ni internetne povezave',
			'prompt.noInternet.message' => 'Preverite svojo Wi-Fi ali mobilno omrežno povezavo in poskusite znova',
			'prompt.noInternet.action' => 'Poskusi Znova',
			'prompt.permissionHandler.title' => 'Zahtevano dovoljenje!',
			'prompt.permissionHandler.message' => 'Dovoljenja morate podeliti v nastavitvah aplikacije. Želite zdaj odpreti nastavitve?',
			'prompt.imagePicker.title' => 'Izberite Možnost',
			'prompt.imagePicker.gallery' => 'Galerija',
			'prompt.imagePicker.camera' => 'Kamera',
			'prompt.verificationDialog.title' => 'Preverite svojo e-pošto',
			'prompt.verificationDialog.message' => 'Poslali smo e-pošto s kodo za preverjanje',
			'prompt.verificationDialog.messageWithEmail' => ({required String? email}) => '${_root.prompt.verificationDialog.message} na ${email}',
			'prompt.notification.clearTitle' => 'Počisti obvestila?',
			'prompt.notification.clearMessage' => 'Ali ste prepričani, da želite počistiti vsa obvestila?',
			'prompt.genericDeletePrompt.title' => ({required String item}) => 'Ali želite izbrisati ta ${item}',
			'prompt.subscriptionModal.title' => 'Naročnina je potekla!',
			'prompt.subscriptionModal.message' => 'Za nadaljevanje se prosimo naročite.',
			'form.fullName.label' => _root.common.fullName,
			'form.fullName.hint' => 'Vnesite ${_root.common.fullName}',
			'form.fullName.errors.required' => 'Prosimo, vnesite svoje ${_root.common.fullName}',
			'form.email.label' => _root.common.email,
			'form.email.hint' => 'Vnesite svojo ${_root.common.email}',
			'form.email.errors.required' => 'Prosimo, vnesite svoj ${_root.common.email} naslov',
			'form.email.errors.invalid' => '⦸ Neveljavna e-pošta, poskusite znova',
			'form.password.label' => _root.common.password,
			'form.password.hint' => '* * * * * * * *',
			'form.password.errors.required' => 'Prosimo, vnesite svoje ${_root.common.password}',
			'form.password.errors.minLength' => ({required Object count}) => 'Geslo mora imeti vsaj ${count} znakov!',
			'form.confirmPassword.label' => 'Potrdi ${_root.common.password}',
			'form.confirmPassword.hint' => '* * * * * * * *',
			'form.confirmPassword.errors.required' => 'Prosimo, vnesite svoje ${_root.common.password}',
			'form.confirmPassword.errors.notMatched' => 'Potrditev gesla se ne ujema!',
			'form.mobileNumber.label' => _root.common.mobileNumber,
			'form.mobileNumber.hint' => '(+60) 555-0123',
			'form.mobileNumber.errors.required' => 'Prosimo, vnesite svojo ${_root.common.mobileNumber}',
			'form.address1.label' => '${_root.common.address} 1',
			'form.address1.hint' => 'Hišna številka in ime ulice',
			'form.address1.errors.required' => 'Prosimo, vnesite svoj ${_root.form.address1.label}',
			'form.address2.label' => '${_root.common.address} 2',
			'form.address2.hint' => 'Apartma, apartma, enota itd.',
			'form.address2.errors.required' => 'Prosimo, vnesite svoj ${_root.form.address2.label}',
			'form.postalCode.label' => _root.common.postalCode,
			'form.postalCode.hint' => 'Vnesite ${_root.common.postalCode}',
			'form.postalCode.errors.required' => 'Prosimo, vnesite svojo ${_root.common.postalCode}',
			'form.city.label' => _root.common.city,
			'form.city.hint' => 'Vnesite ime ${_root.common.city}.',
			'form.city.errors.required' => 'Prosimo, vnesite ime vašega ${_root.common.city}.',
			'form.state.label' => _root.common.state,
			'form.state.hint' => 'Vnesite ime ${_root.common.state}.',
			'form.state.errors.required' => 'Prosimo, vnesite ime vašega ${_root.common.state}.',
			'form.country.label' => _root.common.country,
			'form.country.hint' => 'Izberite ${_root.common.country}.',
			'form.country.errors.required' => 'Prosimo, izberite svojo ${_root.common.country}',
			'form.otp.errors.required' => 'Prosimo, vnesite OTP.',
			'form.otp.errors.invalid' => 'Prosimo, vnesite pravilen OTP.',
			'form.title.label' => 'Naslov',
			'form.title.hint' => 'Vnesite naslov',
			'form.title.errors.required' => 'Prosimo, vnesite naslov',
			'form.date.label' => ({required String label}) => '${label}',
			'form.date.hint' => ({required String label}) => 'Izberite ${_root.form.date.label(label: label)}',
			'form.date.errors.required' => ({required String label}) => 'Prosimo, izberite ${_root.form.date.label(label: label)}',
			'form.reason.label' => 'Razlog',
			'form.reason.hint' => 'Vnesite razlog',
			'form.reason.errors.required' => 'Prosimo, vnesite razlog',
			'form.withdrawMethod.label' => _root.common.withdrawMethod,
			'form.withdrawMethod.hint' => 'Izberite ${_root.common.withdrawMethod}',
			'form.withdrawMethod.errors.required' => 'Prosimo, izberite ${_root.common.withdrawMethod}',
			'form.fileField.label' => ({required String label}) => '${label}',
			'form.fileField.hint' => ({required String label}) => 'Naloži ${label}',
			'form.fileField.errors.required' => ({required String label}) => 'Prosimo, izberite ${label}',
			'form.note.label' => ({required String note}) => '${note}',
			'form.note.hint' => ({required String note}) => 'Vnesite ${_root.form.note.label(note: note)}',
			'form.note.errors.required' => ({required String note}) => 'Prosimo, vnesite ${_root.form.note.label(note: note)}',
			'form.gender.label' => _root.common.gender,
			'form.gender.hint' => 'Izberite ${_root.common.gender}',
			'form.gender.errors.required' => 'Prosimo, izberite ${_root.common.gender}',
			'form.anyField.label' => ({required String label}) => '${label}',
			'form.anyField.hint' => ({required String label}) => 'Vnesite ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.required' => ({required String label}) => 'Prosimo, vnesite ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.invalid' => ({required String label}) => 'Prosimo, vnesite veljaven ${_root.form.anyField.label(label: label)}',
			'form.anyDropdown.label' => ({required String label}) => '${label}',
			'form.anyDropdown.hint' => ({required String label}) => 'Izberite ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.required' => ({required String label}) => 'Prosimo, izberite ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.invalid' => ({required String label}) => 'Prosimo, izberite veljaven ${_root.form.anyDropdown.label(label: label)}',
			'action.next' => 'Naprej',
			'action.getStarted' => 'Začni',
			'action.skip' => 'Preskoči',
			'action.select' => 'Izberi',
			'action.save' => 'Shrani',
			'action.signIn' => 'Prijava',
			'action.signUp' => 'Registracija',
			'action.kContinue' => 'Nadaljuj',
			'action.clearAll' => 'Počisti vse',
			'action.cancelRenting' => _root.common.cancelRenting,
			'action.send' => 'Pošlji',
			'action.pay' => 'Plačaj',
			'action.remove' => 'Odstrani',
			'action.goBack' => 'Nazaj',
			'action.buyNow' => 'Kupi zdaj',
			_ => null,
		} ?? switch (path) {
			'action.no' => 'Ne',
			'action.open' => 'Odpri',
			'action.addProperty' => 'Dodaj nepremičnino',
			'action.process' => 'Obdelaj',
			'action.approve' => 'Odobri',
			'action.reject' => 'Zavrni',
			'action.viewRent' => 'Ogled najema',
			'action.openNavigationMenu' => 'Odpri navigacijski meni',
			'action.seeAll' => 'Prikaži vse',
			'action.update' => 'Posodobi',
			'action.printTransaction' => 'Natisni transakcijo',
			'action.payoutRequest' => 'Zahteva za izplačilo',
			'action.addNew' => '+ Dodaj novo',
			'action.sendRequest' => 'Pošlji zahtevo',
			'action.print' => 'Natisni',
			'action.requestForRefund' => 'Zahteva za vračilo',
			'action.previous' => 'Prejšnji',
			'action.delete' => 'Izbriši',
			'action.applyProperty' => 'Prijavi se za nepremičnino',
			'action.viewApplication' => 'Ogled vloge',
			'action.inviteTenant' => 'Povabi najemnika',
			'action.inviteRent' => 'Povabi k najemu',
			'action.cancel' => 'Prekliči',
			'action.accept' => 'Sprejmi',
			'action.submit' => 'Oddaj',
			'action.yes' => 'Da',
			'action.okay' => 'V redu',
			'action.confirm' => 'Potrdi',
			'action.apply' => 'Prijavi se',
			'action.reset' => 'Ponastavi',
			'action.retry' => 'Poskusi znova',
			'action.viewAll' => 'Prikaži vse',
			'action.addMore' => 'Dodaj več',
			'action.done' => 'Končano',
			'pages.language.appbarTitle' => '${_root.action.select} ${_root.common.language}',
			'pages.onboard.onboardData.data1.title' => 'Poiščite svojo nepremičnino',
			'pages.onboard.onboardData.data1.description' => 'Poenostavili smo iskanje prostora, ki ustreza vašemu življenju – naj bo to soba, stanovanje ali hiša.',
			'pages.onboard.onboardData.data2.title' => 'Stanovanje v mestu',
			'pages.onboard.onboardData.data2.description' => 'Prihranimo vam čas tako, da vas hitro povežemo z idealno nepremičnino, preden ta izgine, da lahko uživate v svojem novem domu, ali pa jo brezplačno objavite.',
			'pages.onboard.onboardData.data3.title' => 'Vaša udobna hiša',
			'pages.onboard.onboardData.data3.description' => 'Če iščete kraj za bivanje, si oglejte naše hiše za najem. Imamo široko paleto hiš, med katerimi lahko izbirate po vsej državi.',
			'pages.signIn.title' => 'Dobrodošli nazaj',
			'pages.signIn.subtitle' => 'Prijavite se zdaj in začnite neverjetno potovanje.',
			'pages.signIn.extra.rememberMe' => 'Zapomni si me',
			'pages.signIn.extra.signUpNavigator' => ({required InlineSpanBuilder getStarted}) => TextSpan(children: [ const TextSpan(text: 'Nimate računa? '), getStarted(_root.action.getStarted), ]), 
			'pages.signIn.extra.forgotPassword' => '${_root.common.forgotPassword}?',
			'pages.forgotPassword.title' => 'Pozabljeno geslo',
			'pages.forgotPassword.subtitle' => 'Vnesite svoj e-poštni naslov za obnovitev gesla.',
			'pages.otpVerification.title' => 'Preverjanje',
			'pages.otpVerification.subtitle' => ({required String email}) => '6-mestna koda je bila poslana na vaš e-poštni naslov. ${email}',
			'pages.otpVerification.extra.codeResend.codeSendIn' => ({required Object minutes, required Object seconds}) => 'Koda poslana v ${minutes}:${seconds}',
			'pages.otpVerification.extra.codeResend.resendCode' => ({required InlineSpanBuilder resendCode}) => TextSpan(children: [ const TextSpan(text: ' '), resendCode('Ponovno pošlji kodo'), const TextSpan(text: ' '), ]), 
			'pages.resetPassword.title' => 'Ponastavitev gesla',
			'pages.resetPassword.subtitle' => 'Ponastavite geslo za obnovitev in prijavo v svoj račun',
			'pages.resetPassword.extra.dialog.title' => 'Uspešno spremenjeno!',
			'pages.resetPassword.extra.dialog.subtitle' => 'Prijavite se z novim geslom.\n Preusmeritev na Prijava...',
			'pages.signUp.title' => 'Ustvarite račun',
			'pages.signUp.subtitle' => 'Registrirajte se zdaj in začnite neverjetno potovanje',
			'pages.signUp.extra.signInNavigator' => ({required InlineSpanBuilder signIn}) => TextSpan(children: [ const TextSpan(text: 'Imate račun? '), signIn(_root.action.signIn), ]), 
			'pages.welcome.title' => 'Kdo ste?',
			'pages.welcome.subtitle' => 'Izberite možnost spodaj.',
			'pages.welcome.extra.landlordTag' => 'Upravljajte svoje nepremičnine',
			'pages.welcome.extra.tenantTag' => 'Prijavite se v svoj najemniški račun',
			'pages.aboutUs.appbarTitle' => _root.common.aboutUs,
			'pages.termsAndConditions.appbarTitle' => _root.common.termsAndConditions,
			'pages.notificationList.appbarTitle' => 'Obvestila',
			'pages.contactUs.appbarTitle' => _root.common.contactUs,
			'pages.contactUs.extra.messageHint' => 'Sporočilo...',
			'pages.cancelRenting.appbarTitle' => _root.common.cancelRenting,
			'pages.cancelRenting.title' => 'Zakaj ${_root.common.cancelRenting}?',
			'pages.cancelRenting.form.reason.hint' => 'Napišite razlog',
			'pages.cancelRenting.form.reason.errors.required' => 'Prosimo, vnesite razlog za preklic najema',
			'pages.invoiceDetails.appbarTitle' => _root.common.viewDetails,
			'pages.offlinePayment.appbarTitle' => 'Plačilo brez povezave',
			'pages.offlinePayment.form.paymentNote.label' => 'Opomba o plačilu (${_root.common.optional})',
			'pages.offlinePayment.form.paymentNote.hint' => 'Vnesite besedilo...',
			'pages.offlinePayment.extra.payAmount' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Znesek plačila: '), amount, ]), 
			'pages.offlinePayment.extra.accountHolderName' => 'Ime imetnika računa',
			'pages.offlinePayment.extra.accountNumber' => 'Številka računa',
			'pages.offlinePayment.extra.swiftCode' => 'Koda Swift',
			'pages.offlinePayment.extra.branch' => 'Poslovalnica',
			'pages.offlinePayment.extra.fileTypeHint' => ({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [ const TextSpan(text: 'Izberite samo datoteke formata '), fileType('JPG, PNG,PDF'), const TextSpan(text: ' ali '), fileType('DOC'), const TextSpan(text: '. Velikost datoteke '), fileSize('2000 KB'), ]), 
			'pages.paymentStatus.success.actionButton' => 'Ogled računa',
			'pages.paymentStatus.success.title' => _root.common.thankYou,
			'pages.paymentStatus.success.description' => 'Plačilo bomo pregledali in ga odobrili v 24 urah.',
			'pages.paymentStatus.fail.actionButton' => 'Poskusi znova',
			'pages.paymentStatus.fail.title' => 'Ups! Plačilo ni uspelo',
			'pages.paymentStatus.fail.description' => 'Vaša transakcija ni uspela zaradi tehnične napake.',
			'pages.propertyDetails.extra.landlord' => ({required InlineSpan landlordName}) => TextSpan(children: [ TextSpan(text: '${_root.common.landlord}: '), landlordName, ]), 
			'pages.propertyDetails.extra.ratingReviews' => ({required InlineSpan rating, required InlineSpanBuilder reviews}) => TextSpan(children: [ rating, const TextSpan(text: ' '), reviews(_root.common.reviews), ]), 
			'pages.propertyDetails.extra.features' => ({required InlineSpanBuilder fa}) => TextSpan(children: [ const TextSpan(text: 'Lastnosti '), fa('(Oprema in Udobja)'), ]), 
			'pages.propertyDetails.extra.selectRentalPeriod' => 'Izberite obdobje najema',
			'pages.propertyDetails.extra.writeAReview' => '+ Napiši oceno',
			'pages.search.appbarTitle' => 'Iskanje',
			'pages.search.extra.hint' => 'Išči parcele, stanovanja, sobe...',
			'pages.search.extra.noRecentSearch' => 'Nimate nedavnih iskanj.',
			'pages.subscriptionPlan.appbarTitle' => 'Izberite svoj paket',
			'pages.subscriptionPlan.extra.subscriptionPaymentSuccess' => 'Plačilo naročnine je bilo uspešno.\nZdaj lahko dostopate do naročenih funkcij.',
			'pages.landlordMaintenanceReport.totalMaintenanceCost' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Skupni stroški vzdrževanja: '), amount, ]), 
			'pages.landlordMaintenanceReport.maintenancePending' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}',
			'pages.landlordMaintenanceReport.maintenanceProcessing' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}',
			'pages.landlordMaintenanceReport.maintenanceCompleted' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}',
			'pages.landlordMaintenanceReport.maintenanceRejected' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}',
			'enums.propertyStatus.allProperty' => 'Vse nepremičnine',
			'enums.propertyStatus.pending' => 'V čakanju',
			'enums.propertyStatus.active' => 'Aktivno',
			'enums.propertyStatus.inactive' => 'Neaktivno',
			'enums.propertyStatus.rejected' => 'Zavrnjeno',
			'enums.propertyType.rent' => 'Najem',
			'enums.propertyType.sale' => 'Prodaja',
			'enums.propertyCategory.apartment' => 'Stanovanje',
			'enums.propertyCategory.house' => 'Hiša',
			'enums.propertyCategory.commercial' => 'Poslovno',
			'enums.propertyCategory.land' => 'Zemljišče',
			'enums.propertyCategory.room' => 'Soba',
			'enums.propertyCategory.unitOrFlat' => 'Enota / Stanovanje',
			'enums.propertyCategory.bungalow' => 'Bungalov',
			'enums.propertyCategory.plot' => 'Parcela',
			'enums.applicationStatus.all' => 'Vse',
			'enums.applicationStatus.pending' => 'V čakanju',
			'enums.applicationStatus.processing' => 'V obdelavi',
			'enums.applicationStatus.approved' => 'Odobreno',
			'enums.applicationStatus.rejected' => 'Zavrnjeno',
			'enums.myRentStatus.pending' => 'V čakanju',
			'enums.myRentStatus.processing' => 'V obdelavi',
			'enums.myRentStatus.active' => 'Aktivno',
			'enums.myRentStatus.expired' => 'Poteklo',
			'enums.myRentStatus.cancelled' => 'Preklicano',
			'enums.maintenanceStatus.pending' => 'V čakanju',
			'enums.maintenanceStatus.processing' => 'V obdelavi',
			'enums.maintenanceStatus.rejected' => 'Zavrnjeno',
			'enums.maintenanceStatus.completed' => 'Zaključeno',
			'enums.tenantProfileType.privateIndividual' => 'Zasebno (posameznik)',
			'enums.tenantProfileType.company' => 'Podjetje',
			'enums.tenantType.newTenant' => 'Nov najemnik',
			'enums.tenantType.activeTenant' => 'Aktiven najemnik',
			'enums.tenantType.expiredTenant' => 'Potekel najemnik',
			'enums.paymentStatus.all' => 'Vse',
			'enums.paymentStatus.pending' => 'V čakanju',
			'enums.paymentStatus.paid' => 'Plačano',
			'enums.paymentStatus.unpaid' => 'Neplačano',
			'enums.paymentStatus.rejected' => 'Zavrnjeno',
			'enums.paymentStatus.refund' => 'Vračilo',
			'enums.paymentOptions.onlinePayment' => 'Spletno plačilo',
			'enums.paymentOptions.offlinePayment' => 'Plačilo brez povezave',
			'enums.paymentType.securityDeposit' => 'Varščina',
			'enums.paymentType.rentPayment' => 'Plačilo najemnine',
			'enums.paymentType.subscription' => 'Naročnina',
			'enums.gender.male' => 'Moški',
			'enums.gender.female' => 'Ženska',
			'enums.gender.other' => 'Drugo',
			'enums.ecRelation.wife' => 'Žena',
			'enums.ecRelation.parent' => 'Starš',
			'enums.ecRelation.friend' => 'Prijatelj',
			'enums.ecRelation.brother' => 'Brat',
			'enums.ecRelation.sister' => 'Sestra',
			'enums.ecRelation.child' => 'Otrok',
			'enums.vehicleType.car' => 'Avto',
			'enums.vehicleType.motorcycles' => 'Motorna kolesa',
			'enums.vehicleType.lorry' => 'Tovornjak',
			'enums.sortBy.lowToHigh' => 'Naraščajoče',
			'enums.sortBy.highToLow' => 'Padajoče',
			'enums.residentialType.flat' => 'Stanovanje',
			'enums.residentialType.apartment' => 'Apartma',
			'enums.residentialType.condominium' => 'Kondominij',
			'enums.residentialType.serviceResidence' => 'Storitvena rezidenca',
			'enums.residentialType.studio' => 'Studio',
			'enums.residentialType.duplex' => 'Dupleks',
			'enums.residentialType.townhouseCondo' => 'Vrsta hiša / Kondominij',
			'enums.residentialType.condo' => 'Kondominij / Storitvena rezidenca / Penthouse',
			'enums.residentialType.house' => 'Hiše',
			'enums.residentialType.shoplot' => 'Trgovski prostor',
			'enums.residentialType.sharing' => 'Skupna raba hiše / stanovanja',
			'enums.residentialType.others' => 'Drugo',
			'enums.floorRange.high' => 'Visoko',
			'enums.floorRange.medium' => 'Srednje',
			'enums.floorRange.low' => 'Nizko',
			'enums.furnishings.fullyFurnished' => 'Popolnoma opremljeno',
			'enums.furnishings.partiallyFurnished' => 'Delno opremljeno',
			'enums.furnishings.notFurnished' => 'Neopremljeno',
			'enums.commercialPropertyType.officeSpace' => 'Pisarniški prostor',
			'enums.commercialPropertyType.retailSpace' => 'Maloprodajni prostor',
			'enums.commercialPropertyType.shopLot' => 'Trgovski prostor',
			'enums.commercialPropertyType.warehouseFactory' => 'Skladišče / Tovarna',
			'enums.commercialPropertyType.hotelResort' => 'Hotel / Letovišče',
			'enums.commercialPropertyType.sofo' => 'Sofo',
			'enums.commercialPropertyType.soho' => 'Soho',
			'enums.commercialPropertyType.sovo' => 'Sovo',
			'enums.commercialPropertyType.others' => 'Drugo',
			'enums.landPropertyType.residential' => 'Stanovanjsko',
			'enums.landPropertyType.industrial' => 'Industrijsko',
			'enums.landPropertyType.agricultural' => 'Kmetijsko',
			'enums.landPropertyType.commercial' => 'Poslovno',
			'enums.landPropertyType.mixedDevelopment' => 'Mešani razvoj',
			'enums.landPropertyType.others' => 'Drugo',
			'enums.minimumRentalPeriod.sixMonths' => '6 mesecev',
			'enums.minimumRentalPeriod.oneYear' => '1 leto',
			'enums.minimumRentalPeriod.oneAndHalfYears' => '1,5 leta',
			'enums.minimumRentalPeriod.twoYears' => '2 leti',
			'enums.minimumRentalPeriod.twoAndHalfYears' => '2,5 leta',
			'enums.dropdownDateFilter.daily' => 'Dnevno',
			'enums.dropdownDateFilter.weekly' => 'Tedensko',
			'enums.dropdownDateFilter.monthly' => 'Mesečno',
			'enums.dropdownDateFilter.yearly' => 'Letno',
			'enums.dropdownDateFilter.custom' => 'Po meri',
			'enums.bungalowType.modern' => 'Moderno',
			'enums.bungalowType.cottage' => 'Koča',
			'enums.bungalowType.luxury' => 'Luksuzno',
			'enums.bungalowType.ecoSmart' => 'Eko / Pametno',
			'enums.bungalowType.beachSide' => 'Obala',
			'enums.bungalowType.others' => 'Drugo',
			_ => null,
		};
	}
}
