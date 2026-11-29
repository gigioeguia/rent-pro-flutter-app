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
class TranslationsHr with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsHr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.hr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <hr>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsHr _root = this; // ignore: unused_field

	@override 
	TranslationsHr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsHr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$hr common = _Translations$common$hr._(_root);
	@override late final _Translations$exceptions$hr exceptions = _Translations$exceptions$hr._(_root);
	@override late final _Translations$prompt$hr prompt = _Translations$prompt$hr._(_root);
	@override late final _Translations$form$hr form = _Translations$form$hr._(_root);
	@override late final _Translations$action$hr action = _Translations$action$hr._(_root);
	@override late final _Translations$pages$hr pages = _Translations$pages$hr._(_root);
	@override late final _Translations$enums$hr enums = _Translations$enums$hr._(_root);
}

// Path: common
class _Translations$common$hr implements Translations$common$en {
	_Translations$common$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get profile => 'Profil';
	@override String get language => 'Jezik';
	@override String get subscriptionPlan => 'Pretplatnički Plan';
	@override String get contactUs => 'Kontaktirajte Nas';
	@override String get termsAndConditions => 'Uvjeti i Odredbe';
	@override String get aboutUs => 'O Nama';
	@override String get logout => 'Odjava';
	@override String get editProfile => 'Uredi Profil';
	@override String get fullName => 'Puno Ime';
	@override String get email => 'E-pošta';
	@override String get mobileNumber => 'Broj Mobitela';
	@override String get address => 'Adresa';
	@override String get postalCode => 'Poštanski Broj';
	@override String get city => 'Grad';
	@override String get country => 'Država';
	@override String get state => 'Županija/Regija';
	@override String get password => 'Lozinka';
	@override String get forgotPassword => 'Zaboravljena lozinka';
	@override String get tenant => 'Najmoprimac';
	@override String get landlord => 'Najmodavac';
	@override String get cancelRenting => 'Otkaži Najam';
	@override String get startDate => 'Datum Početka';
	@override String get endDate => 'Datum Završetka';
	@override String get fromDate => 'Od Datuma';
	@override String get toDate => 'Do Datuma';
	@override String get online => 'Online';
	@override String get bankList => 'Popis Banaka';
	@override String get withdrawMethod => 'Metoda Isplate';
	@override String get uploadPaymentReceipt => 'Učitaj Potvrdu o Plaćanju';
	@override TextSpan offlinePaymentNote({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [
		const TextSpan(text: 'Napomena: '),
		note('Plaćanje zahtijeva ručno odobrenje od strane administratora unutar'),
		const TextSpan(text: ' '),
		duraion('24~48 sati.'),
	]);
	@override String get reviews => 'Recenzije';
	@override String get description => 'Opis';
	@override String get about => 'O';
	@override String get propertyTypes => 'Vrste Nekretnina';
	@override String get features => 'Značajke';
	@override String get floorPlans => 'Tlocrti';
	@override String get buildingDetails => 'Detalji Zgrade';
	@override String get buildingName => 'Naziv Zgrade';
	@override String get propertyAddress => 'Adresa Nekretnine';
	@override String get completionYear => 'Godina Završetka';
	@override String get lotNumber => 'Broj Čestice';
	@override String get residentialType => 'Vrsta Stanovanja';
	@override String get furnishings => 'Namještaj';
	@override String get floorRange => 'Raspon Katova';
	@override String get bedrooms => 'Spavaće Sobe';
	@override String get bathrooms => 'Kupaonice';
	@override String get propertySize => 'Veličina Nekretnine';
	@override String get rentalPeriod => 'Razdoblje Najma';
	@override String get securityDeposit => 'Sigurnosni Polog';
	@override String get utilityBill => 'Račun za Režije';
	@override String get facilities => 'Sadržaji (Facilities)';
	@override String get amenities => 'Udobnosti (Amenities)';
	@override String get expiringReason => 'Razlog Isteka';
	@override String get tenantDetails => 'Detalji Najmoprimca';
	@override String get typeOfTenant => 'Vrsta Najmoprimca';
	@override String get tenantName => 'Ime Najmoprimca';
	@override String get nidPassport => 'OIB/Putovnica';
	@override String get nidPassportId => '${_root.common.nidPassport} ID';
	@override String get tenantId => 'ID Najmoprimca';
	@override String get dateOfBirth => 'Datum Rođenja';
	@override String get gender => 'Spol';
	@override String get nominee => 'Opunomoćenik';
	@override String get name => 'Ime';
	@override String get optional => 'Izborno';
	@override String get nomineeName => '${_root.common.nominee} ${_root.common.name}';
	@override String get nomineeEmail => '${_root.common.nominee} ${_root.common.email}';
	@override late final _Translations$common$nomineeMobile$hr nomineeMobile = _Translations$common$nomineeMobile$hr._(_root);
	@override String get emergencyContact => 'Hitni Kontakt';
	@override String get relation => 'Odnos';
	@override String get relationWith => '${_root.common.relation} s';
	@override String get relationWithYou => '${_root.common.relationWith} Vama';
	@override String get company => 'Tvrtka';
	@override String get companyName => '${_root.common.company} ${_root.common.name}';
	@override String get companySSMNo => '${_root.common.company} SSM Br.';
	@override String get workplace => 'Radno Mjesto';
	@override String get officePhoneNo => 'Uredski Broj Telefona';
	@override String get officeMobileNo => 'Uredski ${_root.common.mobileNumber}';
	@override String get vehicle => 'Vozilo';
	@override late final _Translations$common$vehiclesInfo$hr vehiclesInfo = _Translations$common$vehiclesInfo$hr._(_root);
	@override String get vehiclesType => '${_root.common.vehicle} Vrsta';
	@override late final _Translations$common$vehicleRegistrationNo$hr vehicleRegistrationNo = _Translations$common$vehicleRegistrationNo$hr._(_root);
	@override String get vehicleBrand => '${_root.common.vehicle} Marka';
	@override String get rentProperty => 'Iznajmi Nekretninu';
	@override String get propertyDetails => 'Detalji Nekretnine';
	@override String get propertyId => 'ID Nekretnine';
	@override String get propertyType => 'Vrsta Nekretnine';
	@override String get propertyName => 'Naziv Nekretnine';
	@override String get paymentDetails => 'Detalji Plaćanja';
	@override String get monthlyRent => 'Mjesečna Najamnina';
	@override String get thisMonthPayment => 'Plaćanje za Ovaj Mjesec';
	@override String get totalPaidRent => 'Ukupno Plaćena Najamnina';
	@override String get dueRent => 'Dug za Najam';
	@override String get rentStartDate => 'Najam ${_root.common.startDate}';
	@override String get rentEndDate => 'Najam ${_root.common.endDate}';
	@override String get status => 'Status';
	@override String get rentAgreementPdf => 'PDF Ugovor o Najmu';
	@override String get noFile => 'Nema Datoteke';
	@override String get tenantImageOp => 'Slika Najmoprimca ${_root.common.optional}';
	@override String get addNewVechicle => 'Dodaj Nova Vozila';
	@override String get uploadNidPassport => 'Učitaj OIB/Putovnicu';
	@override String get nidPassportUploadNote => 'Prihvaća se samo slikovna datoteka. Ograničenje datoteke do 2.5 MB.';
	@override String get search => 'Traži';
	@override String get sortBy => 'Sortiraj Po';
	@override String get subscription => 'Pretplata';
	@override String get downloading => 'Preuzimanje...';
	@override String get downloadSuccess => 'Datoteka uspješno preuzeta!';
	@override String get addPropertyBannerTitle => 'Želite Iznajmiti Svoju Nekretninu?';
	@override String get application => 'Prijava';
	@override String get tenantHasPaidDeposit => 'Najmoprimac je platio polog.';
	@override String get askProcessingRentApplication => 'Jeste li sigurni da želite obraditi ovaj zahtjev za najam nekretnine?';
	@override String get dateAndTime => 'Datum i Vrijeme';
	@override String get applicationDetails => 'Detalji Prijave';
	@override String get depositStatus => 'Status Pologa';
	@override String get uploadRentAgreement => 'Učitaj Ugovor o Najmu';
	@override String get uploadFilePDF => 'Učitaj Datoteku (PDF)';
	@override String get askSelectRentAgreement => 'Molimo odaberite datoteku dokumenta sporazuma.';
	@override String get landlordRentAgreementPDF => 'PDF Ugovor o Najmu Najmodavca';
	@override String get tenantRentAgreementPDF => 'PDF Ugovor o Najmu Najmoprimca';
	@override TextSpan landlordApplicationApproveNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Napomena: '),
		note('Odobrite prijavu tek nakon što najmoprimac izvrši plaćanje pologa.'),
	]);
	@override String get reasonOfRejection => 'Razlog Odbijanja';
	@override String get youveRejectedThisApplication => 'Odbili ste ovu prijavu';
	@override String get landlordDetails => 'Detalji Najmodavca';
	@override String get landlordName => 'Ime Najmodavca';
	@override String get downloadRentAgreement => 'Preuzmi Ugovor o Najmu';
	@override TextSpan acceptTermsConditions({required InlineSpanBuilder toc}) => TextSpan(children: [
		const TextSpan(text: 'Prihvatite '),
		toc('Uvjete i Odredbe'),
	]);
	@override TextSpan tenantAgreementSignNote1({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Napomena: '),
		note('Molimo preuzmite i pročitajte ugovor. Potpisani ugovor pošaljite najmodavcu putem WhatsAppa ili e-pošte.'),
	]);
	@override TextSpan tenantAgreementSignNote2({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Napomena: '),
		note('Najmodavac odobrava prijavu, kada najmoprimac plati polog za sigurnost, režije i jednomjesečnu avansnu najamninu.'),
	]);
	@override TextSpan completeRentAgreementPdf({required InlineSpanBuilder complete}) => TextSpan(children: [
		const TextSpan(text: 'Ugovor o Najmu (PDF) '),
		complete('Cjelovit Ugovor'),
	]);
	@override TextSpan tenantApplicationDepositNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Napomena: '),
		note('Najmodavac odobrava prijavu, kada najmoprimac plati polog za sigurnost, režije i jednomjesečnu avansnu najamninu.'),
	]);
	@override String get whatsapp => 'Whatsapp';
	@override String get applicationList => 'Popis Prijava';
	@override String get viewDetails => 'Prikaži Detalje';
	@override String get searchHint => '${_root.common.search}...';
	@override String get home => 'Početna';
	@override String get dashboard => 'Nadzorna Ploča';
	@override String get tenants => 'Najmoprimci';
	@override String get maintenance => 'Održavanje';
	@override String get maintenanceList => 'Popis Održavanja';
	@override String get maintenanceReport => 'Izvješće o Održavanju';
	@override String get labor => 'Radnik';
	@override String get applications => 'Prijave';
	@override String get rentInvitation => 'Pozivnica za Najam';
	@override String get payment => 'Plaćanje';
	@override String get rentPayment => 'Plaćanje Najamnine';
	@override String get depositUtilityPayment => 'Plaćanje Pologa i Režija';
	@override String get refundRequest => 'Zahtjev za Povrat Novca';
	@override String get withdrawRequest => 'Zahtjev za Isplatu';
	@override String get myProperty => 'Moja Nekretnina';
	@override String get myRent => 'Moj Najam';
	@override String get wishlist => 'Lista Želja';
	@override String get properties => 'Nekretnine';
	@override String get allProperties => 'Sve Nekretnine';
	@override String get totalPropery => 'Ukupno Nekretnina';
	@override String get occupied => 'Zauzeta';
	@override String get vacant => 'Slobodna';
	@override String get accounting => 'Računovodstvo';
	@override String get totalIncome => 'Ukupni Prihod';
	@override String get totalExpense => 'Ukupni Trošak';
	@override String get currentBalance => 'Trenutno Stanje';
	@override String get totalWithdrawal => 'Ukupno (Isplata)';
	@override String get totalProperties => 'Ukupno Nekretnina';
	@override String get totalTenant => 'Ukupno Najmoprimaca';
	@override String get totalRentPaid => 'Ukupno Plaćen Najam';
	@override String get totalRentDue => 'Ukupno Dugovan Najam';
	@override String get totalApplication => 'Ukupno Prijava';
	@override String get pendingApplication => 'Prijava na Čekanju';
	@override String get processingApplication => 'Prijava u Obradi';
	@override String get approveApplication => 'Odobri Prijavu';
	@override String get rejectApplication => 'Odbij Prijavu';
	@override String get maintenanceCost => 'Trošak Održavanja';
	@override String get transactionSummary => 'Sažetak Transakcija';
	@override String get maintenanceRequest => 'Zahtjev za Održavanje';
	@override String get notifications => 'Obavijesti';
	@override String get myProperties => 'Moje Nekretnine';
	@override String get recommendationProperties => 'Preporučene Nekretnine';
	@override String get laborList => 'Popis Radnika';
	@override String get addLabor => 'Dodaj Radnika';
	@override String get laborDetails => 'Detalji Radnika';
	@override String get laborSalary => 'Plaća Radnika';
	@override String get editLabor => 'Uredi Radnika';
	@override String get addNewLabor => 'Dodaj Novog Radnika';
	@override String get enterAmount => 'Unesite Iznos';
	@override String get maintenanceDetails => 'Detalji Održavanja';
	@override String get laborName => 'Ime Radnika';
	@override String get comment => 'Komentar';
	@override String get image => 'Slika';
	@override String get complete => 'Dovrši';
	@override String get details => 'Detalji';
	@override String get title => 'Naslov';
	@override String get date => 'Datum';
	@override String get reason => 'Razlog';
	@override String get edit => 'Uredi';
	@override String get property => 'Nekretnina';
	@override String get completeYourProfile => 'Dovršite Svoj Profil';
	@override String get profileImage => 'Slika Profila';
	@override String get imagePickHint => 'Samo JPEG i PNG slika s max. veličinom od 120x120 piksela.';
	@override String get invoiceId => 'ID Računa';
	@override String get depositAmount => 'Iznos Pologa';
	@override String get landlordPhone => 'Telefon Najmodavca';
	@override String get rentalAdvance => 'Najam (Avans)';
	@override String get totalAmount => 'Ukupni Iznos';
	@override String get rentAmount => 'Iznos Najamnine';
	@override String get adminCharge => 'Administrativna Naknada';
	@override String get editAccount => 'Uredi Račun';
	@override String get addNewAccount => 'Dodaj Novi Račun';
	@override String get transactionId => 'ID Transakcije';
	@override String get transactionType => 'Vrsta Transakcije';
	@override String get requestDate => 'Datum Zahtjeva';
	@override String get amount => 'Iznos';
	@override String get fee => 'Naknada';
	@override String get paymentStatus => 'Status Plaćanja';
	@override String get generatedTime => 'Generirano Vrijeme';
	@override TextSpan systemGeneratedReportHint({required InlineSpan appName}) => TextSpan(children: [
		const TextSpan(text: 'Ovo je izvješće generirano od strane sustava '),
		appName,
	]);
	@override String get withdrawHistory => 'Povijest Isplata';
	@override String get history => 'Povijest';
	@override String get withdrawAmount => 'Iznos Isplate';
	@override String get availableBalance => 'Dostupno Stanje';
	@override String get withdrawCharge => 'Naknada za Isplatu';
	@override String get paymentMethod => 'Metoda Plaćanja';
	@override String get requestSendSuccess => 'Zahtjev uspješno poslan!';
	@override String get paymentReceiptSubmitSuccess => 'Potvrda o plaćanju uspješno predana.';
	@override String get refundReason => 'Razlog Povrata Novca';
	@override String get note => 'Napomena';
	@override String get refundReceiveSuccess => 'Povrat novca uspješno primljen.';
	@override String get downloadPaymentReceipt => 'Preuzmi Potvrdu o Plaćanju';
	@override String get invoice => 'Račun';
	@override String get selectPropertyToSeeInvoice => 'Odaberite nekretninu da vidite broj računa...';
	@override String get bankAccName => 'Ime Bankovnog Računa';
	@override String get bankName => 'Naziv Banke';
	@override String get bankAccNum => 'Broj Bankovnog Računa';
	@override String get thankYou => 'Hvala Vam!';
	@override String get basicInfo => 'Osnovne Informacije';
	@override String get descriptionPricing => 'Opis i Cijene';
	@override String get contact => 'Kontakt';
	@override String get photos => 'Fotografije';
	@override String get successfullySubmitted => 'Uspješno predano!';
	@override String get editProperty => 'Uredi Nekretninu';
	@override String get addNewProperty => 'Dodaj Novu Nekretninu';
	@override String get propertyManageRequestSuccess => 'Vaš je oglas predan na pregled.';
	@override String get postAnotherProperty => 'Objavi Drugu Nekretninu';
	@override String get browseYourProperty => 'Pregledaj Svoju Nekretninu';
	@override TextSpan stepIndicator({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [
		const TextSpan(text: 'Korak '),
		step,
		const TextSpan(text: ' od '),
		totalSteps,
	]);
	@override String get whatWouldYouLikeToPost => 'Što biste željeli objaviti?';
	@override String get category => 'Kategorija';
	@override String get invalidCategory => 'Nevažeća Kategorija';
	@override String get unitNumber => 'Broj Jedinice';
	@override String get sqft => 'kv.ft.';
	@override String get propertySizeMustBeGreaterThan0 => 'Veličina nekretnine mora biti veća od nule';
	@override String get whatAreTheFacility => 'Koji su sadržaji?';
	@override String get whatAreTheAmenity => 'Koje su udobnosti?';
	@override String get parkingLot => 'Parkiralište';
	@override String get houseType => 'Tip Kuće';
	@override String get value => 'Vrijednost';
	@override String get unitLotSize => 'Veličina Jedinice / Čestice';
	@override String get landSize => 'Veličina Zemljišta';
	@override String get acres => 'jutro(a)';
	@override String get roomSize => 'Veličina Sobe';
	@override String get askTenantPreference => 'Koja je vaša preferencija najmoprimca?';
	@override String get couple => 'Par';
	@override String describeTheProperty({required String propertyType}) => 'Opišite ${propertyType}';
	@override String get adTitle => 'Naslov Oglasa';
	@override String get minimumRentalPeriod => 'Minimalno Razdoblje Najma';
	@override String get whatsappNumber => '${_root.common.whatsapp} Broj';
	@override String get hideOrDisplayEmail => 'Sakrij ili prikaži adresu e-pošte';
	@override String thankYouForPostingProperty({required String appName}) => 'Hvala Vam što ste objavili na ${appName}!';
	@override String get propertyList => 'Popis Nekretnina';
	@override String get newInviteRent => 'Nova Pozivnica za Najam';
	@override String get rentAgreement => 'Ugovor o Najmu';
	@override String get rentDetails => 'Detalji Najma';
	@override TextSpan landlordRentInvitationPendingNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Napomena: '),
		note('Molimo pričekajte da najmoprimac prihvati pozivnicu.'),
	]);
	@override String get rent => 'Najam';
	@override String get editTenant => 'Uredi Najmoprimca';
	@override String get addNewTenant => 'Dodaj Novog Najmoprimca';
	@override String get shareInstallLink => 'Podijeli Poveznicu za Instalaciju';
	@override String get tenantList => 'Popis Najmoprimaca';
	@override String get editMaintenanceRequest => 'Uredi Zahtjev za Održavanje';
	@override String get addNewMaintenance => 'Dodaj Novo Održavanje';
	@override String get landlordId => 'ID Najmodavca';
	@override TextSpan tenantAgrementUnderReviewNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Napomena '),
		note('Vaš je sporazum na pregledu. Molimo pričekajte dok najmodavac ne odobri vaš najam.'),
	]);
	@override String get editReview => 'Uredi Recenziju';
	@override String get writeAReview => 'Napiši Recenziju';
	@override String get selectRating => 'Odaberite Ocjenu';
	@override String get enterYourOpinion => 'Unesite Svoje Mišljenje';
	@override String get askToEnterReviewMsg => 'Molimo unesite poruku za recenziju';
	@override String get pressBackAgainToExit => 'Ponovno pritisnite natrag za izlaz.';
	@override String get selectPaymentMethod => 'Odaberite Metodu Plaćanja';
	@override String get filter => 'Filter';
	@override String get perMonth => '/1 Mjesec';
	@override String searchHintWithAppName({required String appName}) => 'Pretražite bilo što u ${appName}...';
	@override String get propertyInfo => 'Informacije o Nekretnini';
	@override String get units => 'Jedinice';
	@override String get depositPeriod => 'Razdoblje Pologa';
	@override String get facilitiesList => 'Popis Sadržaja';
	@override String get facility => 'Sadržaj';
	@override String get amenity => 'Udobnost';
	@override String get amenitiesList => 'Popis Udobnosti';
	@override String get addNewFacility => 'Dodaj Novi Sadržaj';
	@override String get editFacility => 'Uredi Sadržaj';
	@override String get facilityName => 'Naziv Sadržaja';
	@override String get amenityName => 'Naziv Udobnosti';
	@override String get addNewAmenity => 'Dodaj Novu Udobnost';
	@override String get editAmenity => 'Uredi Udobnost';
	@override String get family => 'Obitelj';
	@override String get lateFee => 'Zatezna Naknada';
	@override String get lateFeeAfterDays => '${_root.common.lateFee} Nakon (Dana)';
	@override String propertyPricing({required String propertyType}) => 'Cijene ${propertyType}';
	@override String get thankYouSoMuchYouHaveJustPublishedYourProperty => 'Puno vam hvala što ste upravo objavili svoju nekretninu';
	@override String get titleAndDescription => 'Naslov i Opis';
	@override String get rentPricing => 'Cijena Najamnine';
	@override String get step => 'Korak';
	@override String get of => 'OD';
	@override String get pricing => 'Cijene';
	@override String get sameRentForAllUnit => 'Ista najamnina za sve jedinice';
	@override String get unit => 'jedinica';
	@override String get pleaseSelectAnUnitFirst => 'Molimo prvo odaberite jedinicu.';
	@override String get saleAmount => 'Iznos Prodaje';
	@override String get selectCategory => 'Odaberite Kategoriju';
	@override String get pleaseSelectACategory => 'Molimo odaberite kategoriju';
	@override String get pleaseEnterAdTitle => 'Molimo unesite naslov oglasa';
	@override String get addCoverPhoto => 'Dodaj Naslovnu Fotografiju';
	@override String get findAProperty => 'Pronađi nekretninu';
	@override String get categories => 'Kategorije';
	@override String get recmmendedProperties => 'Preporučene Nekretnine';
	@override String get recentSearch => 'Nedavna Pretraga';
	@override String get pleaseEnterYourAccountNumber => 'Molimo unesite svoj broj računa.';
	@override String get pleaseSelectALanguageToContinue => 'Molimo odaberite jezik za nastavak.';
	@override String get subscribe => 'Pretplati se';
	@override String get noFacilitiesFound => 'Nisu pronađeni sadržaji!';
	@override String get invalidLaborDetailsPleaseTryAgain => 'Nevažeći detalji radnika, molimo pokušajte ponovo';
	@override String get maintenanceWork => 'Radovi na održavanju';
	@override String get selectLabor => 'Odaberite Radnika';
	@override String get enterMaintenanceCost => 'Unesite trošak održavanja';
	@override String get pleaseEnterMaintenanceCost => 'Molimo unesite trošak održavanja';
	@override String get writeComment => 'Napišite komentar';
	@override String get maintenancePending => 'Održavanje na Čekanju';
	@override String get yourEarnings => 'Vaša Zarada';
	@override String get totalPaid => 'Ukupno Plaćeno';
	@override String get linkANewBankAccount => 'Poveži novi bankovni račun';
	@override String get payoutRequest => 'Zahtjev za Isplatu';
}

// Path: exceptions
class _Translations$exceptions$hr implements Translations$exceptions$en {
	_Translations$exceptions$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get somethingWentWrong => 'Nešto je pošlo po zlu, molimo pokušajte ponovo';
	@override String get noNidPassport => 'Nije dostavljena slika OIB/Putovnice.';
	@override String get noRentPropertyFound => 'Nije pronađena nekretnina za najam za ovog najmoprimca.';
	@override String get noPropertyFoundWithKeyWord => 'Nije pronađena nekretnina!\nMolimo pokušajte s drugim ključnim riječima';
	@override String get noSubscriptionFoundRefreshPage => 'Nije pronađen pretplatnički plan!\nMolimo osvježite stranicu i pokušajte ponovo.';
	@override String invalidApiDataRefreshPage({required String dataType}) => 'Nevažeća ${dataType} informacija! Molimo osvježite stranicu i pokušajte ponovo.';
	@override String get invalidDownloadUrl => 'Nevažeći URL za preuzimanje!';
	@override String failedToSaveFile({required String error}) => 'Nije uspjelo spremanje datoteke! ${error}';
	@override String errorOpeningFile({required String error}) => 'Greška pri otvaranju datoteke! ${error}';
	@override String get noVehicleInfoProvided => 'Nisu dostavljene informacije o vozilu.';
	@override String get yourApplicationRejected => 'Vaša Prijava je odbijena';
	@override late final _Translations$exceptions$noApplicationFoundHint$hr noApplicationFoundHint = _Translations$exceptions$noApplicationFoundHint$hr._(_root);
	@override late final _Translations$exceptions$noPropertyFoundHint$hr noPropertyFoundHint = _Translations$exceptions$noPropertyFoundHint$hr._(_root);
	@override String get noImageProvided => 'Nije Dostavljena Slika';
	@override late final _Translations$exceptions$noStatusMaintenantFound$hr noStatusMaintenantFound = _Translations$exceptions$noStatusMaintenantFound$hr._(_root);
	@override String get noDepositFound => 'Nije pronađen sigurnosni polog!\nMolimo možete vidjeti sigurnosne pologe kada budu dostupni';
	@override String get noRentPaymentFound => 'Nije pronađeno plaćanje najamnine!\nMolimo možete vidjeti plaćanja najamnine kada budu dostupna';
	@override String get transactionSummaryApiException => 'Nije uspjelo dohvaćanje sažetka transakcija.';
	@override String get noWithdrawRequestFound => 'Nije pronađen zahtjev!\nMolimo pokušajte kreirati zahtjev za isplatu da ga vidite ovdje.';
	@override String get withdrawRequestNotApproved => 'Ovaj zahtjev za isplatu nije odobren!.';
	@override String get nonZeroError => 'Molimo unesite važeći iznos veći od nule.';
	@override String minAmountError({required String minValue}) => 'Iznos mora biti najmanje ${minValue}.';
	@override String maxAmountError({required String maxValue}) => 'Iznos ne smije prelaziti ${maxValue}.';
	@override String get selectPaymentMethodHint => 'Molimo prvo odaberite način plaćanja.';
	@override late final _Translations$exceptions$noStatusRefundReqFound$hr noStatusRefundReqFound = _Translations$exceptions$noStatusRefundReqFound$hr._(_root);
	@override late final _Translations$exceptions$refundRequestHint$hr refundRequestHint = _Translations$exceptions$refundRequestHint$hr._(_root);
	@override String oneToTenRequiredField({required String value}) => 'Molimo odaberite broj ${value}';
	@override String get invalidDateRange => 'Nevažeći raspon datuma.';
	@override String valueMustBeGreaterThanZero({required String value}) => '${value} mora biti veće od nule.';
	@override late final _Translations$exceptions$editProperty$hr editProperty = _Translations$exceptions$editProperty$hr._(_root);
	@override late final _Translations$exceptions$rentInvitation$hr rentInvitation = _Translations$exceptions$rentInvitation$hr._(_root);
	@override String get notenantFoundList => 'Nema najmoprimaca!\nMolimo pokušajte dodati najmoprimca da ga vidite ovdje.';
	@override String get noFeaturesProvided => 'Nisu dostavljene značajke.';
	@override String get noNotificationFound => 'Nema dostupnih obavijesti.\nOvdje možete vidjeti svoju obavijest kada bude dostupna.';
	@override String get noFacilitiesFound => 'Nisu pronađeni sadržaji.';
	@override String get noAmenitiesFound => 'Nisu pronađene udobnosti!';
	@override String get noLaborFound => 'Nije pronađen radnik\nMolimo pokušajte ponovo kasnije.';
	@override String get areYouSureYouWantToRemoveThisUnit => 'Jeste li sigurni da želite ukloniti ovu jedinicu?';
}

// Path: prompt
class _Translations$prompt$hr implements Translations$prompt$en {
	_Translations$prompt$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$logout$hr logout = _Translations$prompt$logout$hr._(_root);
	@override late final _Translations$prompt$application$hr application = _Translations$prompt$application$hr._(_root);
	@override late final _Translations$prompt$labor$hr labor = _Translations$prompt$labor$hr._(_root);
	@override late final _Translations$prompt$maintenanceRequest$hr maintenanceRequest = _Translations$prompt$maintenanceRequest$hr._(_root);
	@override late final _Translations$prompt$withdrawMethod$hr withdrawMethod = _Translations$prompt$withdrawMethod$hr._(_root);
	@override late final _Translations$prompt$unsavedChanges$hr unsavedChanges = _Translations$prompt$unsavedChanges$hr._(_root);
	@override late final _Translations$prompt$property$hr property = _Translations$prompt$property$hr._(_root);
	@override late final _Translations$prompt$rentInvitation$hr rentInvitation = _Translations$prompt$rentInvitation$hr._(_root);
	@override late final _Translations$prompt$sessionExpired$hr sessionExpired = _Translations$prompt$sessionExpired$hr._(_root);
	@override late final _Translations$prompt$noInternet$hr noInternet = _Translations$prompt$noInternet$hr._(_root);
	@override late final _Translations$prompt$permissionHandler$hr permissionHandler = _Translations$prompt$permissionHandler$hr._(_root);
	@override late final _Translations$prompt$imagePicker$hr imagePicker = _Translations$prompt$imagePicker$hr._(_root);
	@override late final _Translations$prompt$verificationDialog$hr verificationDialog = _Translations$prompt$verificationDialog$hr._(_root);
	@override late final _Translations$prompt$notification$hr notification = _Translations$prompt$notification$hr._(_root);
	@override late final _Translations$prompt$genericDeletePrompt$hr genericDeletePrompt = _Translations$prompt$genericDeletePrompt$hr._(_root);
	@override late final _Translations$prompt$subscriptionModal$hr subscriptionModal = _Translations$prompt$subscriptionModal$hr._(_root);
}

// Path: form
class _Translations$form$hr implements Translations$form$en {
	_Translations$form$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$fullName$hr fullName = _Translations$form$fullName$hr._(_root);
	@override late final _Translations$form$email$hr email = _Translations$form$email$hr._(_root);
	@override late final _Translations$form$password$hr password = _Translations$form$password$hr._(_root);
	@override late final _Translations$form$confirmPassword$hr confirmPassword = _Translations$form$confirmPassword$hr._(_root);
	@override late final _Translations$form$mobileNumber$hr mobileNumber = _Translations$form$mobileNumber$hr._(_root);
	@override late final _Translations$form$address1$hr address1 = _Translations$form$address1$hr._(_root);
	@override late final _Translations$form$address2$hr address2 = _Translations$form$address2$hr._(_root);
	@override late final _Translations$form$postalCode$hr postalCode = _Translations$form$postalCode$hr._(_root);
	@override late final _Translations$form$city$hr city = _Translations$form$city$hr._(_root);
	@override late final _Translations$form$state$hr state = _Translations$form$state$hr._(_root);
	@override late final _Translations$form$country$hr country = _Translations$form$country$hr._(_root);
	@override late final _Translations$form$otp$hr otp = _Translations$form$otp$hr._(_root);
	@override late final _Translations$form$title$hr title = _Translations$form$title$hr._(_root);
	@override late final _Translations$form$date$hr date = _Translations$form$date$hr._(_root);
	@override late final _Translations$form$reason$hr reason = _Translations$form$reason$hr._(_root);
	@override late final _Translations$form$withdrawMethod$hr withdrawMethod = _Translations$form$withdrawMethod$hr._(_root);
	@override late final _Translations$form$fileField$hr fileField = _Translations$form$fileField$hr._(_root);
	@override late final _Translations$form$note$hr note = _Translations$form$note$hr._(_root);
	@override late final _Translations$form$gender$hr gender = _Translations$form$gender$hr._(_root);
	@override late final _Translations$form$anyField$hr anyField = _Translations$form$anyField$hr._(_root);
	@override late final _Translations$form$anyDropdown$hr anyDropdown = _Translations$form$anyDropdown$hr._(_root);
}

// Path: action
class _Translations$action$hr implements Translations$action$en {
	_Translations$action$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get next => 'Dalje';
	@override String get getStarted => 'Započnite';
	@override String get skip => 'Preskoči';
	@override String get select => 'Odaberi';
	@override String get save => 'Spremi';
	@override String get signIn => 'Prijavi se';
	@override String get signUp => 'Registriraj se';
	@override String get kContinue => 'Nastavi';
	@override String get clearAll => 'Očisti Sve';
	@override String get cancelRenting => _root.common.cancelRenting;
	@override String get send => 'Pošalji';
	@override String get pay => 'Plati';
	@override String get remove => 'Ukloni';
	@override String get goBack => 'Idi Natrag';
	@override String get buyNow => 'Kupi Sada';
	@override String get no => 'Ne';
	@override String get open => 'Otvori';
	@override String get addProperty => 'Dodaj Nekretninu';
	@override String get process => 'Obrađuj';
	@override String get approve => 'Odobri';
	@override String get reject => 'Odbij';
	@override String get viewRent => 'Prikaži Najam';
	@override String get openNavigationMenu => 'Otvori navigacijski izbornik';
	@override String get seeAll => 'Vidi Sve';
	@override String get update => 'Ažuriraj';
	@override String get printTransaction => 'Ispiši Transakciju';
	@override String get payoutRequest => 'Zahtjev za Isplatu';
	@override String get addNew => '+ Dodaj Novo';
	@override String get sendRequest => 'Pošalji Zahtjev';
	@override String get print => 'Ispiši';
	@override String get requestForRefund => 'Zahtjev za Povrat Novca';
	@override String get previous => 'Prethodno';
	@override String get delete => 'Izbriši';
	@override String get applyProperty => 'Prijavi se za Nekretninu';
	@override String get viewApplication => 'Prikaži Prijavu';
	@override String get inviteTenant => 'Pozovi Najmoprimca';
	@override String get inviteRent => 'Pozovi na Najam';
	@override String get cancel => 'Otkaži';
	@override String get accept => 'Prihvati';
	@override String get submit => 'Predaj';
	@override String get yes => 'Da';
	@override String get okay => 'U redu';
	@override String get confirm => 'Potvrdi';
	@override String get apply => 'Primijeni';
	@override String get reset => 'Poništi';
	@override String get retry => 'Pokušaj Ponovo';
	@override String get viewAll => 'Prikaži Sve';
	@override String get addMore => 'Dodaj Još';
	@override String get done => 'Gotovo';
}

// Path: pages
class _Translations$pages$hr implements Translations$pages$en {
	_Translations$pages$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$language$hr language = _Translations$pages$language$hr._(_root);
	@override late final _Translations$pages$onboard$hr onboard = _Translations$pages$onboard$hr._(_root);
	@override late final _Translations$pages$signIn$hr signIn = _Translations$pages$signIn$hr._(_root);
	@override late final _Translations$pages$forgotPassword$hr forgotPassword = _Translations$pages$forgotPassword$hr._(_root);
	@override late final _Translations$pages$otpVerification$hr otpVerification = _Translations$pages$otpVerification$hr._(_root);
	@override late final _Translations$pages$resetPassword$hr resetPassword = _Translations$pages$resetPassword$hr._(_root);
	@override late final _Translations$pages$signUp$hr signUp = _Translations$pages$signUp$hr._(_root);
	@override late final _Translations$pages$welcome$hr welcome = _Translations$pages$welcome$hr._(_root);
	@override late final _Translations$pages$aboutUs$hr aboutUs = _Translations$pages$aboutUs$hr._(_root);
	@override late final _Translations$pages$termsAndConditions$hr termsAndConditions = _Translations$pages$termsAndConditions$hr._(_root);
	@override late final _Translations$pages$notificationList$hr notificationList = _Translations$pages$notificationList$hr._(_root);
	@override late final _Translations$pages$contactUs$hr contactUs = _Translations$pages$contactUs$hr._(_root);
	@override late final _Translations$pages$cancelRenting$hr cancelRenting = _Translations$pages$cancelRenting$hr._(_root);
	@override late final _Translations$pages$invoiceDetails$hr invoiceDetails = _Translations$pages$invoiceDetails$hr._(_root);
	@override late final _Translations$pages$offlinePayment$hr offlinePayment = _Translations$pages$offlinePayment$hr._(_root);
	@override late final _Translations$pages$paymentStatus$hr paymentStatus = _Translations$pages$paymentStatus$hr._(_root);
	@override late final _Translations$pages$propertyDetails$hr propertyDetails = _Translations$pages$propertyDetails$hr._(_root);
	@override late final _Translations$pages$search$hr search = _Translations$pages$search$hr._(_root);
	@override late final _Translations$pages$subscriptionPlan$hr subscriptionPlan = _Translations$pages$subscriptionPlan$hr._(_root);
	@override late final _Translations$pages$landlordMaintenanceReport$hr landlordMaintenanceReport = _Translations$pages$landlordMaintenanceReport$hr._(_root);
}

// Path: enums
class _Translations$enums$hr implements Translations$enums$en {
	_Translations$enums$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$enums$propertyStatus$hr propertyStatus = _Translations$enums$propertyStatus$hr._(_root);
	@override late final _Translations$enums$propertyType$hr propertyType = _Translations$enums$propertyType$hr._(_root);
	@override late final _Translations$enums$propertyCategory$hr propertyCategory = _Translations$enums$propertyCategory$hr._(_root);
	@override late final _Translations$enums$applicationStatus$hr applicationStatus = _Translations$enums$applicationStatus$hr._(_root);
	@override late final _Translations$enums$myRentStatus$hr myRentStatus = _Translations$enums$myRentStatus$hr._(_root);
	@override late final _Translations$enums$maintenanceStatus$hr maintenanceStatus = _Translations$enums$maintenanceStatus$hr._(_root);
	@override late final _Translations$enums$tenantProfileType$hr tenantProfileType = _Translations$enums$tenantProfileType$hr._(_root);
	@override late final _Translations$enums$tenantType$hr tenantType = _Translations$enums$tenantType$hr._(_root);
	@override late final _Translations$enums$paymentStatus$hr paymentStatus = _Translations$enums$paymentStatus$hr._(_root);
	@override late final _Translations$enums$paymentOptions$hr paymentOptions = _Translations$enums$paymentOptions$hr._(_root);
	@override late final _Translations$enums$paymentType$hr paymentType = _Translations$enums$paymentType$hr._(_root);
	@override late final _Translations$enums$gender$hr gender = _Translations$enums$gender$hr._(_root);
	@override late final _Translations$enums$ecRelation$hr ecRelation = _Translations$enums$ecRelation$hr._(_root);
	@override late final _Translations$enums$vehicleType$hr vehicleType = _Translations$enums$vehicleType$hr._(_root);
	@override late final _Translations$enums$sortBy$hr sortBy = _Translations$enums$sortBy$hr._(_root);
	@override late final _Translations$enums$residentialType$hr residentialType = _Translations$enums$residentialType$hr._(_root);
	@override late final _Translations$enums$floorRange$hr floorRange = _Translations$enums$floorRange$hr._(_root);
	@override late final _Translations$enums$furnishings$hr furnishings = _Translations$enums$furnishings$hr._(_root);
	@override late final _Translations$enums$commercialPropertyType$hr commercialPropertyType = _Translations$enums$commercialPropertyType$hr._(_root);
	@override late final _Translations$enums$landPropertyType$hr landPropertyType = _Translations$enums$landPropertyType$hr._(_root);
	@override late final _Translations$enums$minimumRentalPeriod$hr minimumRentalPeriod = _Translations$enums$minimumRentalPeriod$hr._(_root);
	@override late final _Translations$enums$dropdownDateFilter$hr dropdownDateFilter = _Translations$enums$dropdownDateFilter$hr._(_root);
	@override late final _Translations$enums$bungalowType$hr bungalowType = _Translations$enums$bungalowType$hr._(_root);
}

// Path: common.nomineeMobile
class _Translations$common$nomineeMobile$hr implements Translations$common$nomineeMobile$en {
	_Translations$common$nomineeMobile$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get short => '${_root.common.nominee} Br. Mob.';
	@override String get full => '${_root.common.nominee} ${_root.common.mobileNumber}';
}

// Path: common.vehiclesInfo
class _Translations$common$vehiclesInfo$hr implements Translations$common$vehiclesInfo$en {
	_Translations$common$vehiclesInfo$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get plain => 'Informacije o Vozilima';
	@override String get optional => 'Informacije o Vozilima (${_root.common.optional})';
}

// Path: common.vehicleRegistrationNo
class _Translations$common$vehicleRegistrationNo$hr implements Translations$common$vehicleRegistrationNo$en {
	_Translations$common$vehicleRegistrationNo$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get normal => 'Reg. Br. Vozila';
	@override String get short => 'Reg. Br.';
	@override String get alt => 'Br. Pločica';
}

// Path: exceptions.noApplicationFoundHint
class _Translations$exceptions$noApplicationFoundHint$hr implements Translations$exceptions$noApplicationFoundHint$en {
	_Translations$exceptions$noApplicationFoundHint$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String template({required String subject}) => 'Nije pronađena prijava!\n${subject} će biti prikazana ovdje kada bude dostupna.';
	@override late final _Translations$exceptions$noApplicationFoundHint$subjects$hr subjects = _Translations$exceptions$noApplicationFoundHint$subjects$hr._(_root);
}

// Path: exceptions.noPropertyFoundHint
class _Translations$exceptions$noPropertyFoundHint$hr implements Translations$exceptions$noPropertyFoundHint$en {
	_Translations$exceptions$noPropertyFoundHint$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get landlordHome => 'Nije pronađena nekretnina!\nMolimo pokušajte dodati nekretninu da je vidite ovdje.';
	@override String get tenantRecommended => 'Nisu pronađene Preporučene Nekretnine\nMolimo pokušajte ponovo kasnije.';
	@override String get tenantAllProperty => 'Nekretnine nisu dostupne\nMolimo pokušajte ponovo kasnije.';
}

// Path: exceptions.noStatusMaintenantFound
class _Translations$exceptions$noStatusMaintenantFound$hr implements Translations$exceptions$noStatusMaintenantFound$en {
	_Translations$exceptions$noStatusMaintenantFound$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Nije pronađeno ${status} održavanje.';
	@override String get tenant => 'Nije pronađeno održavanje! Možete kreirati zahtjev za održavanje da ga vidite ovdje.';
}

// Path: exceptions.noStatusRefundReqFound
class _Translations$exceptions$noStatusRefundReqFound$hr implements Translations$exceptions$noStatusRefundReqFound$en {
	_Translations$exceptions$noStatusRefundReqFound$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Nije pronađen ${status} zahtjev za povrat novca!\nOvdje možete vidjeti zahtjev za povrat novca kada bude dostupan.';
	@override String get tenant => 'Nije pronađen zahtjev za povrat novca!\nMožete kreirati zahtjev za povrat novca da ga vidite ovdje.';
}

// Path: exceptions.refundRequestHint
class _Translations$exceptions$refundRequestHint$hr implements Translations$exceptions$refundRequestHint$en {
	_Translations$exceptions$refundRequestHint$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get inTenantList => 'Najmoprimac će odobriti povrat novca kada dobije novac natrag';
	@override String get tenantReqSuccess => 'Pregledat ćemo zahtjev za povrat novca i odobriti ga unutar 24 sata.';
}

// Path: exceptions.editProperty
class _Translations$exceptions$editProperty$hr implements Translations$exceptions$editProperty$en {
	_Translations$exceptions$editProperty$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get rentalChange => 'Nekretnina za najam se mijenja. Mora biti važeća (učinkovita) samo za plaćanje najma sljedećeg mjeseca.';
	@override String get deleteOnRent => 'Vašu nekretninu već iznajmljuje najmoprimac. Ne može se izbrisati dok se najmoprimac prvo ne ukloni';
	@override String get alreayRented => 'Ova nekretnina je već iznajmljena. Molimo pokušajte ponovo kasnije.\nIli možete kontaktirati najmodavca za više informacija.';
}

// Path: exceptions.rentInvitation
class _Translations$exceptions$rentInvitation$hr implements Translations$exceptions$rentInvitation$en {
	_Translations$exceptions$rentInvitation$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get landlordNoRentInvitation => 'Nije pronađena pozivnica za najam!\nMolimo pokušajte kreirati pozivnicu za najam da je vidite ovdje.';
	@override String get tenantNoRentInvitation => 'Nije pronađena pozivnica za najam!\nOvdje možete vidjeti pozivnicu za najam kada bude dostupna.';
}

// Path: prompt.logout
class _Translations$prompt$logout$hr implements Translations$prompt$logout$en {
	_Translations$prompt$logout$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => _root.common.logout;
	@override String get message => 'Jeste li sigurni da se želite odjaviti?';
}

// Path: prompt.application
class _Translations$prompt$application$hr implements Translations$prompt$application$en {
	_Translations$prompt$application$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Zašto odbijate ovu prijavu?';
	@override late final _Translations$prompt$application$applicationSent$hr applicationSent = _Translations$prompt$application$applicationSent$hr._(_root);
}

// Path: prompt.labor
class _Translations$prompt$labor$hr implements Translations$prompt$labor$en {
	_Translations$prompt$labor$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$labor$delete$hr delete = _Translations$prompt$labor$delete$hr._(_root);
}

// Path: prompt.maintenanceRequest
class _Translations$prompt$maintenanceRequest$hr implements Translations$prompt$maintenanceRequest$en {
	_Translations$prompt$maintenanceRequest$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Zašto je ovaj zahtjev odbijen?';
	@override String get processTitle => 'Jeste li sigurni da obrađujete ovaj Zahtjev za Održavanje?';
	@override String get completeTitle => 'Posao završen?';
}

// Path: prompt.withdrawMethod
class _Translations$prompt$withdrawMethod$hr implements Translations$prompt$withdrawMethod$en {
	_Translations$prompt$withdrawMethod$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get deleteTitle => 'Izbrisati Metodu Isplate?';
	@override String get deleteDescription => 'Jeste li sigurni da želite izbrisati ovu metodu isplate?';
}

// Path: prompt.unsavedChanges
class _Translations$prompt$unsavedChanges$hr implements Translations$prompt$unsavedChanges$en {
	_Translations$prompt$unsavedChanges$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Jeste li sigurni da se želite vratiti?';
	@override String get message => 'Promijenjena polja neće biti spremljena!';
}

// Path: prompt.property
class _Translations$prompt$property$hr implements Translations$prompt$property$en {
	_Translations$prompt$property$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$property$delete$hr delete = _Translations$prompt$property$delete$hr._(_root);
}

// Path: prompt.rentInvitation
class _Translations$prompt$rentInvitation$hr implements Translations$prompt$rentInvitation$en {
	_Translations$prompt$rentInvitation$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$rentInvitation$landlordApprove$hr landlordApprove = _Translations$prompt$rentInvitation$landlordApprove$hr._(_root);
	@override late final _Translations$prompt$rentInvitation$tenantAccept$hr tenantAccept = _Translations$prompt$rentInvitation$tenantAccept$hr._(_root);
}

// Path: prompt.sessionExpired
class _Translations$prompt$sessionExpired$hr implements Translations$prompt$sessionExpired$en {
	_Translations$prompt$sessionExpired$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sesija istekla';
	@override String get message => 'Vaša sesija je istekla. Molimo prijavite se ponovo';
	@override String get action => 'Prijavi se';
}

// Path: prompt.noInternet
class _Translations$prompt$noInternet$hr implements Translations$prompt$noInternet$en {
	_Translations$prompt$noInternet$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nema Internetske Veze';
	@override String get message => 'Molimo provjerite svoju Wi-Fi ili mobilnu mrežnu vezu i pokušajte ponovo';
	@override String get action => 'Pokušaj Ponovo';
}

// Path: prompt.permissionHandler
class _Translations$prompt$permissionHandler$hr implements Translations$prompt$permissionHandler$en {
	_Translations$prompt$permissionHandler$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dopuštenje potrebno!';
	@override String get message => 'Morate dodijeliti dopuštenja u postavkama aplikacije. Želite li sada otvoriti postavke?';
}

// Path: prompt.imagePicker
class _Translations$prompt$imagePicker$hr implements Translations$prompt$imagePicker$en {
	_Translations$prompt$imagePicker$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Odaberite Opciju';
	@override String get gallery => 'Galerija';
	@override String get camera => 'Kamera';
}

// Path: prompt.verificationDialog
class _Translations$prompt$verificationDialog$hr implements Translations$prompt$verificationDialog$en {
	_Translations$prompt$verificationDialog$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Potvrdite Svoju E-poštu';
	@override String get message => 'Poslali smo e-poštu s kodom za potvrdu';
	@override String messageWithEmail({required String? email}) => '${_root.prompt.verificationDialog.message} na ${email}';
}

// Path: prompt.notification
class _Translations$prompt$notification$hr implements Translations$prompt$notification$en {
	_Translations$prompt$notification$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get clearTitle => 'Izbrisati obavijesti?';
	@override String get clearMessage => 'Jeste li sigurni da želite izbrisati sve obavijesti?';
}

// Path: prompt.genericDeletePrompt
class _Translations$prompt$genericDeletePrompt$hr implements Translations$prompt$genericDeletePrompt$en {
	_Translations$prompt$genericDeletePrompt$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String title({required String item}) => 'Želite li izbrisati ovaj ${item}';
}

// Path: prompt.subscriptionModal
class _Translations$prompt$subscriptionModal$hr implements Translations$prompt$subscriptionModal$en {
	_Translations$prompt$subscriptionModal$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pretplata Istekla!';
	@override String get message => 'Molimo pretplatite se za nastavak.';
}

// Path: form.fullName
class _Translations$form$fullName$hr implements Translations$form$fullName$en {
	_Translations$form$fullName$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.fullName;
	@override String get hint => 'Unesite ${_root.common.fullName}';
	@override late final _Translations$form$fullName$errors$hr errors = _Translations$form$fullName$errors$hr._(_root);
}

// Path: form.email
class _Translations$form$email$hr implements Translations$form$email$en {
	_Translations$form$email$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.email;
	@override String get hint => 'Unesite svoju ${_root.common.email}';
	@override late final _Translations$form$email$errors$hr errors = _Translations$form$email$errors$hr._(_root);
}

// Path: form.password
class _Translations$form$password$hr implements Translations$form$password$en {
	_Translations$form$password$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.password;
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$password$errors$hr errors = _Translations$form$password$errors$hr._(_root);
}

// Path: form.confirmPassword
class _Translations$form$confirmPassword$hr implements Translations$form$confirmPassword$en {
	_Translations$form$confirmPassword$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get label => 'Potvrdi ${_root.common.password}';
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$confirmPassword$errors$hr errors = _Translations$form$confirmPassword$errors$hr._(_root);
}

// Path: form.mobileNumber
class _Translations$form$mobileNumber$hr implements Translations$form$mobileNumber$en {
	_Translations$form$mobileNumber$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.mobileNumber;
	@override String get hint => '(+60) 555-0123';
	@override late final _Translations$form$mobileNumber$errors$hr errors = _Translations$form$mobileNumber$errors$hr._(_root);
}

// Path: form.address1
class _Translations$form$address1$hr implements Translations$form$address1$en {
	_Translations$form$address1$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 1';
	@override String get hint => 'Kućni broj i naziv ulice';
	@override late final _Translations$form$address1$errors$hr errors = _Translations$form$address1$errors$hr._(_root);
}

// Path: form.address2
class _Translations$form$address2$hr implements Translations$form$address2$en {
	_Translations$form$address2$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 2';
	@override String get hint => 'Stan, apartman, jedinica, itd.';
	@override late final _Translations$form$address2$errors$hr errors = _Translations$form$address2$errors$hr._(_root);
}

// Path: form.postalCode
class _Translations$form$postalCode$hr implements Translations$form$postalCode$en {
	_Translations$form$postalCode$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.postalCode;
	@override String get hint => 'Unesite ${_root.common.postalCode}';
	@override late final _Translations$form$postalCode$errors$hr errors = _Translations$form$postalCode$errors$hr._(_root);
}

// Path: form.city
class _Translations$form$city$hr implements Translations$form$city$en {
	_Translations$form$city$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.city;
	@override String get hint => 'Unesite naziv ${_root.common.city}.';
	@override late final _Translations$form$city$errors$hr errors = _Translations$form$city$errors$hr._(_root);
}

// Path: form.state
class _Translations$form$state$hr implements Translations$form$state$en {
	_Translations$form$state$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.state;
	@override String get hint => 'Unesite naziv ${_root.common.state}.';
	@override late final _Translations$form$state$errors$hr errors = _Translations$form$state$errors$hr._(_root);
}

// Path: form.country
class _Translations$form$country$hr implements Translations$form$country$en {
	_Translations$form$country$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.country;
	@override String get hint => 'Odaberite ${_root.common.country}.';
	@override late final _Translations$form$country$errors$hr errors = _Translations$form$country$errors$hr._(_root);
}

// Path: form.otp
class _Translations$form$otp$hr implements Translations$form$otp$en {
	_Translations$form$otp$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$otp$errors$hr errors = _Translations$form$otp$errors$hr._(_root);
}

// Path: form.title
class _Translations$form$title$hr implements Translations$form$title$en {
	_Translations$form$title$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get label => 'Naslov';
	@override String get hint => 'Unesite naslov';
	@override late final _Translations$form$title$errors$hr errors = _Translations$form$title$errors$hr._(_root);
}

// Path: form.date
class _Translations$form$date$hr implements Translations$form$date$en {
	_Translations$form$date$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Odaberite ${_root.form.date.label(label: label)}';
	@override late final _Translations$form$date$errors$hr errors = _Translations$form$date$errors$hr._(_root);
}

// Path: form.reason
class _Translations$form$reason$hr implements Translations$form$reason$en {
	_Translations$form$reason$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get label => 'Razlog';
	@override String get hint => 'Unesite razlog';
	@override late final _Translations$form$reason$errors$hr errors = _Translations$form$reason$errors$hr._(_root);
}

// Path: form.withdrawMethod
class _Translations$form$withdrawMethod$hr implements Translations$form$withdrawMethod$en {
	_Translations$form$withdrawMethod$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.withdrawMethod;
	@override String get hint => 'Odaberite ${_root.common.withdrawMethod}';
	@override late final _Translations$form$withdrawMethod$errors$hr errors = _Translations$form$withdrawMethod$errors$hr._(_root);
}

// Path: form.fileField
class _Translations$form$fileField$hr implements Translations$form$fileField$en {
	_Translations$form$fileField$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Učitaj ${label}';
	@override late final _Translations$form$fileField$errors$hr errors = _Translations$form$fileField$errors$hr._(_root);
}

// Path: form.note
class _Translations$form$note$hr implements Translations$form$note$en {
	_Translations$form$note$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String label({required String note}) => '${note}';
	@override String hint({required String note}) => 'Unesite ${_root.form.note.label(note: note)}';
	@override late final _Translations$form$note$errors$hr errors = _Translations$form$note$errors$hr._(_root);
}

// Path: form.gender
class _Translations$form$gender$hr implements Translations$form$gender$en {
	_Translations$form$gender$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.gender;
	@override String get hint => 'Odaberite ${_root.common.gender}';
	@override late final _Translations$form$gender$errors$hr errors = _Translations$form$gender$errors$hr._(_root);
}

// Path: form.anyField
class _Translations$form$anyField$hr implements Translations$form$anyField$en {
	_Translations$form$anyField$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Unesite ${_root.form.anyField.label(label: label)}';
	@override late final _Translations$form$anyField$errors$hr errors = _Translations$form$anyField$errors$hr._(_root);
}

// Path: form.anyDropdown
class _Translations$form$anyDropdown$hr implements Translations$form$anyDropdown$en {
	_Translations$form$anyDropdown$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Odaberite ${_root.form.anyDropdown.label(label: label)}';
	@override late final _Translations$form$anyDropdown$errors$hr errors = _Translations$form$anyDropdown$errors$hr._(_root);
}

// Path: pages.language
class _Translations$pages$language$hr implements Translations$pages$language$en {
	_Translations$pages$language$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => '${_root.action.select} ${_root.common.language}';
}

// Path: pages.onboard
class _Translations$pages$onboard$hr implements Translations$pages$onboard$en {
	_Translations$pages$onboard$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$hr onboardData = _Translations$pages$onboard$onboardData$hr._(_root);
}

// Path: pages.signIn
class _Translations$pages$signIn$hr implements Translations$pages$signIn$en {
	_Translations$pages$signIn$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dobrodošli Natrag';
	@override String get subtitle => 'Prijavite se sada za početak nevjerojatnog putovanja.';
	@override late final _Translations$pages$signIn$extra$hr extra = _Translations$pages$signIn$extra$hr._(_root);
}

// Path: pages.forgotPassword
class _Translations$pages$forgotPassword$hr implements Translations$pages$forgotPassword$en {
	_Translations$pages$forgotPassword$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zaboravljena lozinka';
	@override String get subtitle => 'Unesite svoju e-mail adresu za oporavak lozinke.';
}

// Path: pages.otpVerification
class _Translations$pages$otpVerification$hr implements Translations$pages$otpVerification$en {
	_Translations$pages$otpVerification$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Potvrda';
	@override String subtitle({required String email}) => '6-znamenkasti PIN poslan je na vašu e-mail adresu. ${email}';
	@override late final _Translations$pages$otpVerification$extra$hr extra = _Translations$pages$otpVerification$extra$hr._(_root);
}

// Path: pages.resetPassword
class _Translations$pages$resetPassword$hr implements Translations$pages$resetPassword$en {
	_Translations$pages$resetPassword$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Resetiraj lozinku';
	@override String get subtitle => 'Resetirajte svoju lozinku za oporavak i prijavu na svoj račun';
	@override late final _Translations$pages$resetPassword$extra$hr extra = _Translations$pages$resetPassword$extra$hr._(_root);
}

// Path: pages.signUp
class _Translations$pages$signUp$hr implements Translations$pages$signUp$en {
	_Translations$pages$signUp$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kreiraj Račun';
	@override String get subtitle => 'Registrirajte se sada za početak nevjerojatnog putovanja';
	@override late final _Translations$pages$signUp$extra$hr extra = _Translations$pages$signUp$extra$hr._(_root);
}

// Path: pages.welcome
class _Translations$pages$welcome$hr implements Translations$pages$welcome$en {
	_Translations$pages$welcome$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tko ste vi?';
	@override String get subtitle => 'Molimo odaberite opciju ispod.';
	@override late final _Translations$pages$welcome$extra$hr extra = _Translations$pages$welcome$extra$hr._(_root);
}

// Path: pages.aboutUs
class _Translations$pages$aboutUs$hr implements Translations$pages$aboutUs$en {
	_Translations$pages$aboutUs$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.aboutUs;
}

// Path: pages.termsAndConditions
class _Translations$pages$termsAndConditions$hr implements Translations$pages$termsAndConditions$en {
	_Translations$pages$termsAndConditions$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.termsAndConditions;
}

// Path: pages.notificationList
class _Translations$pages$notificationList$hr implements Translations$pages$notificationList$en {
	_Translations$pages$notificationList$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Obavijesti';
}

// Path: pages.contactUs
class _Translations$pages$contactUs$hr implements Translations$pages$contactUs$en {
	_Translations$pages$contactUs$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.contactUs;
	@override late final _Translations$pages$contactUs$extra$hr extra = _Translations$pages$contactUs$extra$hr._(_root);
}

// Path: pages.cancelRenting
class _Translations$pages$cancelRenting$hr implements Translations$pages$cancelRenting$en {
	_Translations$pages$cancelRenting$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.cancelRenting;
	@override String get title => 'Zašto ${_root.common.cancelRenting}?';
	@override late final _Translations$pages$cancelRenting$form$hr form = _Translations$pages$cancelRenting$form$hr._(_root);
}

// Path: pages.invoiceDetails
class _Translations$pages$invoiceDetails$hr implements Translations$pages$invoiceDetails$en {
	_Translations$pages$invoiceDetails$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.viewDetails;
}

// Path: pages.offlinePayment
class _Translations$pages$offlinePayment$hr implements Translations$pages$offlinePayment$en {
	_Translations$pages$offlinePayment$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Izvanmrežno Plaćanje';
	@override late final _Translations$pages$offlinePayment$form$hr form = _Translations$pages$offlinePayment$form$hr._(_root);
	@override late final _Translations$pages$offlinePayment$extra$hr extra = _Translations$pages$offlinePayment$extra$hr._(_root);
}

// Path: pages.paymentStatus
class _Translations$pages$paymentStatus$hr implements Translations$pages$paymentStatus$en {
	_Translations$pages$paymentStatus$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$paymentStatus$success$hr success = _Translations$pages$paymentStatus$success$hr._(_root);
	@override late final _Translations$pages$paymentStatus$fail$hr fail = _Translations$pages$paymentStatus$fail$hr._(_root);
}

// Path: pages.propertyDetails
class _Translations$pages$propertyDetails$hr implements Translations$pages$propertyDetails$en {
	_Translations$pages$propertyDetails$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$propertyDetails$extra$hr extra = _Translations$pages$propertyDetails$extra$hr._(_root);
}

// Path: pages.search
class _Translations$pages$search$hr implements Translations$pages$search$en {
	_Translations$pages$search$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Pretraživanje';
	@override late final _Translations$pages$search$extra$hr extra = _Translations$pages$search$extra$hr._(_root);
}

// Path: pages.subscriptionPlan
class _Translations$pages$subscriptionPlan$hr implements Translations$pages$subscriptionPlan$en {
	_Translations$pages$subscriptionPlan$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Odaberite Svoj Plan';
	@override late final _Translations$pages$subscriptionPlan$extra$hr extra = _Translations$pages$subscriptionPlan$extra$hr._(_root);
}

// Path: pages.landlordMaintenanceReport
class _Translations$pages$landlordMaintenanceReport$hr implements Translations$pages$landlordMaintenanceReport$en {
	_Translations$pages$landlordMaintenanceReport$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override TextSpan totalMaintenanceCost({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Ukupni Trošak Održavanja: '),
		amount,
	]);
	@override String get maintenancePending => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}';
	@override String get maintenanceProcessing => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}';
	@override String get maintenanceCompleted => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}';
	@override String get maintenanceRejected => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}';
}

// Path: enums.propertyStatus
class _Translations$enums$propertyStatus$hr implements Translations$enums$propertyStatus$en {
	_Translations$enums$propertyStatus$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get allProperty => 'Sve Nekretnine';
	@override String get pending => 'Na čekanju';
	@override String get active => 'Aktivno';
	@override String get inactive => 'Neaktivno';
	@override String get rejected => 'Odbijeno';
}

// Path: enums.propertyType
class _Translations$enums$propertyType$hr implements Translations$enums$propertyType$en {
	_Translations$enums$propertyType$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get rent => 'Najam';
	@override String get sale => 'Prodaja';
}

// Path: enums.propertyCategory
class _Translations$enums$propertyCategory$hr implements Translations$enums$propertyCategory$en {
	_Translations$enums$propertyCategory$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get apartment => 'Stan';
	@override String get house => 'Kuća';
	@override String get commercial => 'Poslovno';
	@override String get land => 'Zemljište';
	@override String get room => 'Soba';
	@override String get unitOrFlat => 'Jedinica / Stan';
	@override String get bungalow => 'Bungalov';
	@override String get plot => 'Parcela';
}

// Path: enums.applicationStatus
class _Translations$enums$applicationStatus$hr implements Translations$enums$applicationStatus$en {
	_Translations$enums$applicationStatus$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get all => 'Sve';
	@override String get pending => 'Na čekanju';
	@override String get processing => 'U obradi';
	@override String get approved => 'Odobreno';
	@override String get rejected => 'Odbijeno';
}

// Path: enums.myRentStatus
class _Translations$enums$myRentStatus$hr implements Translations$enums$myRentStatus$en {
	_Translations$enums$myRentStatus$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get pending => 'Na čekanju';
	@override String get processing => 'U obradi';
	@override String get active => 'Aktivno';
	@override String get expired => 'Isteklo';
	@override String get cancelled => 'Otkazano';
}

// Path: enums.maintenanceStatus
class _Translations$enums$maintenanceStatus$hr implements Translations$enums$maintenanceStatus$en {
	_Translations$enums$maintenanceStatus$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get pending => 'Na čekanju';
	@override String get processing => 'U obradi';
	@override String get rejected => 'Odbijeno';
	@override String get completed => 'Završeno';
}

// Path: enums.tenantProfileType
class _Translations$enums$tenantProfileType$hr implements Translations$enums$tenantProfileType$en {
	_Translations$enums$tenantProfileType$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get privateIndividual => 'Privatno (Pojedinac)';
	@override String get company => 'Tvrtka';
}

// Path: enums.tenantType
class _Translations$enums$tenantType$hr implements Translations$enums$tenantType$en {
	_Translations$enums$tenantType$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get newTenant => 'Novi Najmoprimac';
	@override String get activeTenant => 'Aktivan Najmoprimac';
	@override String get expiredTenant => 'Istekao Najmoprimac';
}

// Path: enums.paymentStatus
class _Translations$enums$paymentStatus$hr implements Translations$enums$paymentStatus$en {
	_Translations$enums$paymentStatus$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get all => 'Sve';
	@override String get pending => 'Na čekanju';
	@override String get paid => 'Plaćeno';
	@override String get unpaid => 'Neplaćeno';
	@override String get rejected => 'Odbijeno';
	@override String get refund => 'Povrat novca';
}

// Path: enums.paymentOptions
class _Translations$enums$paymentOptions$hr implements Translations$enums$paymentOptions$en {
	_Translations$enums$paymentOptions$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get onlinePayment => 'Online Plaćanje';
	@override String get offlinePayment => 'Izvanmrežno Plaćanje';
}

// Path: enums.paymentType
class _Translations$enums$paymentType$hr implements Translations$enums$paymentType$en {
	_Translations$enums$paymentType$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get securityDeposit => 'Sigurnosni Polog';
	@override String get rentPayment => 'Plaćanje Najamnine';
	@override String get subscription => 'Pretplata';
}

// Path: enums.gender
class _Translations$enums$gender$hr implements Translations$enums$gender$en {
	_Translations$enums$gender$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get male => 'Muški';
	@override String get female => 'Ženski';
	@override String get other => 'Ostalo';
}

// Path: enums.ecRelation
class _Translations$enums$ecRelation$hr implements Translations$enums$ecRelation$en {
	_Translations$enums$ecRelation$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get wife => 'Supruga';
	@override String get parent => 'Roditelj';
	@override String get friend => 'Prijatelj';
	@override String get brother => 'Brat';
	@override String get sister => 'Sestra';
	@override String get child => 'Dijete';
}

// Path: enums.vehicleType
class _Translations$enums$vehicleType$hr implements Translations$enums$vehicleType$en {
	_Translations$enums$vehicleType$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get car => 'Automobil';
	@override String get motorcycles => 'Motocikli';
	@override String get lorry => 'Kamion';
}

// Path: enums.sortBy
class _Translations$enums$sortBy$hr implements Translations$enums$sortBy$en {
	_Translations$enums$sortBy$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get lowToHigh => 'Nisko prema Visokom';
	@override String get highToLow => 'Visoko prema Niskom';
}

// Path: enums.residentialType
class _Translations$enums$residentialType$hr implements Translations$enums$residentialType$en {
	_Translations$enums$residentialType$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get flat => 'Stan (Flat)';
	@override String get apartment => 'Apartman';
	@override String get condominium => 'Etažni Vlasnički Stan';
	@override String get serviceResidence => 'Servisirani Smještaj';
	@override String get studio => 'Garsonijera';
	@override String get duplex => 'Dvoetažni Stan';
	@override String get townhouseCondo => 'Kuća u Nizu (Condo)';
	@override String get condo => 'Etažni Stan / Servisirani Smještaj / Penthouse';
	@override String get house => 'Kuće';
	@override String get shoplot => 'Poslovni Prostor';
	@override String get sharing => 'Dijeljenje kuće / stana';
	@override String get others => 'Ostalo';
}

// Path: enums.floorRange
class _Translations$enums$floorRange$hr implements Translations$enums$floorRange$en {
	_Translations$enums$floorRange$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get high => 'Visoko';
	@override String get medium => 'Srednje';
	@override String get low => 'Nisko';
}

// Path: enums.furnishings
class _Translations$enums$furnishings$hr implements Translations$enums$furnishings$en {
	_Translations$enums$furnishings$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get fullyFurnished => 'Potpuno Namješteno';
	@override String get partiallyFurnished => 'Djelomično Namješteno';
	@override String get notFurnished => 'Nenamješteno';
}

// Path: enums.commercialPropertyType
class _Translations$enums$commercialPropertyType$hr implements Translations$enums$commercialPropertyType$en {
	_Translations$enums$commercialPropertyType$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get officeSpace => 'Uredski prostor';
	@override String get retailSpace => 'Maloprodajni prostor';
	@override String get shopLot => 'Poslovni prostor (Shop lot)';
	@override String get warehouseFactory => 'Skladište / Tvornica';
	@override String get hotelResort => 'Hotel / Odmaralište';
	@override String get sofo => 'SOFO (Mali ured, Fleksibilni ured)';
	@override String get soho => 'SOHO (Mali ured, Kućni ured)';
	@override String get sovo => 'SOVO (Mali ured, Uredski prostor)';
	@override String get others => 'Ostalo';
}

// Path: enums.landPropertyType
class _Translations$enums$landPropertyType$hr implements Translations$enums$landPropertyType$en {
	_Translations$enums$landPropertyType$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get residential => 'Stambeno';
	@override String get industrial => 'Industrijsko';
	@override String get agricultural => 'Poljoprivredno';
	@override String get commercial => 'Poslovno';
	@override String get mixedDevelopment => 'Mješoviti Razvoj';
	@override String get others => 'Ostalo';
}

// Path: enums.minimumRentalPeriod
class _Translations$enums$minimumRentalPeriod$hr implements Translations$enums$minimumRentalPeriod$en {
	_Translations$enums$minimumRentalPeriod$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get sixMonths => '6 Mjeseci';
	@override String get oneYear => '1 Godina';
	@override String get oneAndHalfYears => '1.5 Godina';
	@override String get twoYears => '2 Godine';
	@override String get twoAndHalfYears => '2.5 Godina';
}

// Path: enums.dropdownDateFilter
class _Translations$enums$dropdownDateFilter$hr implements Translations$enums$dropdownDateFilter$en {
	_Translations$enums$dropdownDateFilter$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get daily => 'Dnevno';
	@override String get weekly => 'Tjedno';
	@override String get monthly => 'Mjesečno';
	@override String get yearly => 'Godišnje';
	@override String get custom => 'Prilagođeno';
}

// Path: enums.bungalowType
class _Translations$enums$bungalowType$hr implements Translations$enums$bungalowType$en {
	_Translations$enums$bungalowType$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get modern => 'Moderno';
	@override String get cottage => 'Vikendica';
	@override String get luxury => 'Luksuzno';
	@override String get ecoSmart => 'Eko / Pametno';
	@override String get beachSide => 'Uz Plažu';
	@override String get others => 'Ostalo';
}

// Path: exceptions.noApplicationFoundHint.subjects
class _Translations$exceptions$noApplicationFoundHint$subjects$hr implements Translations$exceptions$noApplicationFoundHint$subjects$en {
	_Translations$exceptions$noApplicationFoundHint$subjects$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get tenant => 'Vaša prijava';
	@override String get landlord => 'Prijava Najmoprimca';
}

// Path: prompt.application.applicationSent
class _Translations$prompt$application$applicationSent$hr implements Translations$prompt$application$applicationSent$en {
	_Translations$prompt$application$applicationSent$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get successfully => 'Prijava uspješno poslana!';
	@override String get sucessDescription => 'Ovu prijavu možete vidjeti na svom popisu prijava';
}

// Path: prompt.labor.delete
class _Translations$prompt$labor$delete$hr implements Translations$prompt$labor$delete$en {
	_Translations$prompt$labor$delete$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Izbrisati Radnika?';
	@override String get description => 'Jeste li sigurni da želite izbrisati ovog radnika?';
}

// Path: prompt.property.delete
class _Translations$prompt$property$delete$hr implements Translations$prompt$property$delete$en {
	_Translations$prompt$property$delete$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Izbrisati Nekretninu?';
	@override String get message => 'Jeste li sigurni da želite izbrisati ovu nekretninu?';
}

// Path: prompt.rentInvitation.landlordApprove
class _Translations$prompt$rentInvitation$landlordApprove$hr implements Translations$prompt$rentInvitation$landlordApprove$en {
	_Translations$prompt$rentInvitation$landlordApprove$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Jeste li sigurni da želite odobriti ovaj najam?';
	@override String get description => 'Provjerite jeste li pregledali ugovor koji je potpisao najmoprimac.';
}

// Path: prompt.rentInvitation.tenantAccept
class _Translations$prompt$rentInvitation$tenantAccept$hr implements Translations$prompt$rentInvitation$tenantAccept$en {
	_Translations$prompt$rentInvitation$tenantAccept$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Jeste li sigurni da želite prihvatiti ovu pozivnicu?';
	@override String get description => 'Provjerite jeste li preuzeli PDF datoteku sporazuma!';
}

// Path: form.fullName.errors
class _Translations$form$fullName$errors$hr implements Translations$form$fullName$errors$en {
	_Translations$form$fullName$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Molimo unesite svoje ${_root.common.fullName}';
}

// Path: form.email.errors
class _Translations$form$email$errors$hr implements Translations$form$email$errors$en {
	_Translations$form$email$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Molimo unesite svoju ${_root.common.email} adresu';
	@override String get invalid => '⦸ Nevažeća E-pošta, Molimo Pokušajte Ponovo';
}

// Path: form.password.errors
class _Translations$form$password$errors$hr implements Translations$form$password$errors$en {
	_Translations$form$password$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Molimo unesite svoju ${_root.common.password}';
	@override String minLength({required Object count}) => 'Lozinka mora imati najmanje ${count} znakova!';
}

// Path: form.confirmPassword.errors
class _Translations$form$confirmPassword$errors$hr implements Translations$form$confirmPassword$errors$en {
	_Translations$form$confirmPassword$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Molimo unesite svoju ${_root.common.password}';
	@override String get notMatched => 'Potvrda lozinke se ne podudara!';
}

// Path: form.mobileNumber.errors
class _Translations$form$mobileNumber$errors$hr implements Translations$form$mobileNumber$errors$en {
	_Translations$form$mobileNumber$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Molimo unesite svoj ${_root.common.mobileNumber}';
}

// Path: form.address1.errors
class _Translations$form$address1$errors$hr implements Translations$form$address1$errors$en {
	_Translations$form$address1$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Molimo unesite svoju ${_root.form.address1.label}';
}

// Path: form.address2.errors
class _Translations$form$address2$errors$hr implements Translations$form$address2$errors$en {
	_Translations$form$address2$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Molimo unesite svoju ${_root.form.address2.label}';
}

// Path: form.postalCode.errors
class _Translations$form$postalCode$errors$hr implements Translations$form$postalCode$errors$en {
	_Translations$form$postalCode$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Molimo unesite svoj ${_root.common.postalCode}';
}

// Path: form.city.errors
class _Translations$form$city$errors$hr implements Translations$form$city$errors$en {
	_Translations$form$city$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Molimo unesite naziv svog ${_root.common.city}.';
}

// Path: form.state.errors
class _Translations$form$state$errors$hr implements Translations$form$state$errors$en {
	_Translations$form$state$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Molimo unesite naziv svoje ${_root.common.state}.';
}

// Path: form.country.errors
class _Translations$form$country$errors$hr implements Translations$form$country$errors$en {
	_Translations$form$country$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Molimo odaberite svoju ${_root.common.country}';
}

// Path: form.otp.errors
class _Translations$form$otp$errors$hr implements Translations$form$otp$errors$en {
	_Translations$form$otp$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Molimo unesite OTP.';
	@override String get invalid => 'Molimo unesite ispravan OTP.';
}

// Path: form.title.errors
class _Translations$form$title$errors$hr implements Translations$form$title$errors$en {
	_Translations$form$title$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Molimo unesite naslov';
}

// Path: form.date.errors
class _Translations$form$date$errors$hr implements Translations$form$date$errors$en {
	_Translations$form$date$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Molimo odaberite ${_root.form.date.label(label: label)}';
}

// Path: form.reason.errors
class _Translations$form$reason$errors$hr implements Translations$form$reason$errors$en {
	_Translations$form$reason$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Molimo unesite razlog';
}

// Path: form.withdrawMethod.errors
class _Translations$form$withdrawMethod$errors$hr implements Translations$form$withdrawMethod$errors$en {
	_Translations$form$withdrawMethod$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Molimo odaberite ${_root.common.withdrawMethod}';
}

// Path: form.fileField.errors
class _Translations$form$fileField$errors$hr implements Translations$form$fileField$errors$en {
	_Translations$form$fileField$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Molimo odaberite ${label}';
}

// Path: form.note.errors
class _Translations$form$note$errors$hr implements Translations$form$note$errors$en {
	_Translations$form$note$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String required({required String note}) => 'Molimo unesite ${_root.form.note.label(note: note)}';
}

// Path: form.gender.errors
class _Translations$form$gender$errors$hr implements Translations$form$gender$errors$en {
	_Translations$form$gender$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Molimo odaberite ${_root.common.gender}';
}

// Path: form.anyField.errors
class _Translations$form$anyField$errors$hr implements Translations$form$anyField$errors$en {
	_Translations$form$anyField$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Molimo unesite ${_root.form.anyField.label(label: label)}';
	@override String invalid({required String label}) => 'Molimo unesite važeći ${_root.form.anyField.label(label: label)}';
}

// Path: form.anyDropdown.errors
class _Translations$form$anyDropdown$errors$hr implements Translations$form$anyDropdown$errors$en {
	_Translations$form$anyDropdown$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Molimo odaberite ${_root.form.anyDropdown.label(label: label)}';
	@override String invalid({required String label}) => 'Molimo odaberite važeći ${_root.form.anyDropdown.label(label: label)}';
}

// Path: pages.onboard.onboardData
class _Translations$pages$onboard$onboardData$hr implements Translations$pages$onboard$onboardData$en {
	_Translations$pages$onboard$onboardData$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$data1$hr data1 = _Translations$pages$onboard$onboardData$data1$hr._(_root);
	@override late final _Translations$pages$onboard$onboardData$data2$hr data2 = _Translations$pages$onboard$onboardData$data2$hr._(_root);
	@override late final _Translations$pages$onboard$onboardData$data3$hr data3 = _Translations$pages$onboard$onboardData$data3$hr._(_root);
}

// Path: pages.signIn.extra
class _Translations$pages$signIn$extra$hr implements Translations$pages$signIn$extra$en {
	_Translations$pages$signIn$extra$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get rememberMe => 'Zapamti Me';
	@override TextSpan signUpNavigator({required InlineSpanBuilder getStarted}) => TextSpan(children: [
		const TextSpan(text: 'Nemate račun? '),
		getStarted(_root.action.getStarted),
	]);
	@override String get forgotPassword => '${_root.common.forgotPassword}?';
}

// Path: pages.otpVerification.extra
class _Translations$pages$otpVerification$extra$hr implements Translations$pages$otpVerification$extra$en {
	_Translations$pages$otpVerification$extra$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$otpVerification$extra$codeResend$hr codeResend = _Translations$pages$otpVerification$extra$codeResend$hr._(_root);
}

// Path: pages.resetPassword.extra
class _Translations$pages$resetPassword$extra$hr implements Translations$pages$resetPassword$extra$en {
	_Translations$pages$resetPassword$extra$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$resetPassword$extra$dialog$hr dialog = _Translations$pages$resetPassword$extra$dialog$hr._(_root);
}

// Path: pages.signUp.extra
class _Translations$pages$signUp$extra$hr implements Translations$pages$signUp$extra$en {
	_Translations$pages$signUp$extra$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override TextSpan signInNavigator({required InlineSpanBuilder signIn}) => TextSpan(children: [
		const TextSpan(text: 'Imate račun? '),
		signIn(_root.action.signIn),
	]);
}

// Path: pages.welcome.extra
class _Translations$pages$welcome$extra$hr implements Translations$pages$welcome$extra$en {
	_Translations$pages$welcome$extra$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get landlordTag => 'Upravljajte vlastitim nekretninama';
	@override String get tenantTag => 'Prijavite se na svoj račun za najam';
}

// Path: pages.contactUs.extra
class _Translations$pages$contactUs$extra$hr implements Translations$pages$contactUs$extra$en {
	_Translations$pages$contactUs$extra$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get messageHint => 'Poruka...';
}

// Path: pages.cancelRenting.form
class _Translations$pages$cancelRenting$form$hr implements Translations$pages$cancelRenting$form$en {
	_Translations$pages$cancelRenting$form$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$cancelRenting$form$reason$hr reason = _Translations$pages$cancelRenting$form$reason$hr._(_root);
}

// Path: pages.offlinePayment.form
class _Translations$pages$offlinePayment$form$hr implements Translations$pages$offlinePayment$form$en {
	_Translations$pages$offlinePayment$form$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$offlinePayment$form$paymentNote$hr paymentNote = _Translations$pages$offlinePayment$form$paymentNote$hr._(_root);
}

// Path: pages.offlinePayment.extra
class _Translations$pages$offlinePayment$extra$hr implements Translations$pages$offlinePayment$extra$en {
	_Translations$pages$offlinePayment$extra$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override TextSpan payAmount({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Iznos Plaćanja: '),
		amount,
	]);
	@override String get accountHolderName => 'Ime Vlasnika Računa';
	@override String get accountNumber => 'Broj Računa';
	@override String get swiftCode => 'SWIFT Kod';
	@override String get branch => 'Poslovnica';
	@override TextSpan fileTypeHint({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [
		const TextSpan(text: 'Odaberite samo '),
		fileType('JPG, PNG,PDF'),
		const TextSpan(text: ' Ili '),
		fileType('DOC'),
		const TextSpan(text: ' format datoteke. Veličina datoteke '),
		fileSize('2000 KB'),
	]);
}

// Path: pages.paymentStatus.success
class _Translations$pages$paymentStatus$success$hr implements Translations$pages$paymentStatus$success$en {
	_Translations$pages$paymentStatus$success$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Prikaži Račun';
	@override String get title => _root.common.thankYou;
	@override String get description => 'Pregledat ćemo plaćanje i odobriti ga unutar 24 sata.';
}

// Path: pages.paymentStatus.fail
class _Translations$pages$paymentStatus$fail$hr implements Translations$pages$paymentStatus$fail$en {
	_Translations$pages$paymentStatus$fail$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Pokušaj Ponovo';
	@override String get title => 'Ups! Plaćanje Nije Uspjelo';
	@override String get description => 'Vaša transakcija nije uspjela zbog tehničke pogreške.';
}

// Path: pages.propertyDetails.extra
class _Translations$pages$propertyDetails$extra$hr implements Translations$pages$propertyDetails$extra$en {
	_Translations$pages$propertyDetails$extra$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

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
		const TextSpan(text: 'Značajke '),
		fa('(Sadržaji i Udobnosti)'),
	]);
	@override String get selectRentalPeriod => 'Odaberite Razdoblje Najma';
	@override String get writeAReview => '+ Napišite recenziju';
}

// Path: pages.search.extra
class _Translations$pages$search$extra$hr implements Translations$pages$search$extra$en {
	_Translations$pages$search$extra$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Pretražite parcele, stanove, sobe...';
	@override String get noRecentSearch => 'Nemate nedavnih pretraživanja.';
}

// Path: pages.subscriptionPlan.extra
class _Translations$pages$subscriptionPlan$extra$hr implements Translations$pages$subscriptionPlan$extra$en {
	_Translations$pages$subscriptionPlan$extra$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get subscriptionPaymentSuccess => 'Plaćanje pretplate uspješno.\nSada možete pristupiti pretplaćenim značajkama.';
}

// Path: pages.onboard.onboardData.data1
class _Translations$pages$onboard$onboardData$data1$hr implements Translations$pages$onboard$onboardData$data1$en {
	_Translations$pages$onboard$onboardData$data1$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pronađite Svoju Nekretninu';
	@override String get description => 'Pojednostavili smo pronalazak mjesta koje odgovara vašem životu — bilo da se radi o sobi, stanu ili kući.';
}

// Path: pages.onboard.onboardData.data2
class _Translations$pages$onboard$onboardData$data2$hr implements Translations$pages$onboard$onboardData$data2$en {
	_Translations$pages$onboard$onboardData$data2$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Stan u Gradu';
	@override String get description => 'Štedimo vam vrijeme brzim spajanjem s savršenom nekretninom prije nego što nestane, tako da možete uživati u svom novom domu, ili besplatno oglasiti vlastitu.';
}

// Path: pages.onboard.onboardData.data3
class _Translations$pages$onboard$onboardData$data3$hr implements Translations$pages$onboard$onboardData$data3$en {
	_Translations$pages$onboard$onboardData$data3$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vaš Udoban Dom';
	@override String get description => 'Ako tražite mjesto za život, pogledajte naše kuće za najam. Imamo širok izbor kuća diljem zemlje koje možete odabrati.';
}

// Path: pages.otpVerification.extra.codeResend
class _Translations$pages$otpVerification$extra$codeResend$hr implements Translations$pages$otpVerification$extra$codeResend$en {
	_Translations$pages$otpVerification$extra$codeResend$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String codeSendIn({required Object minutes, required Object seconds}) => 'Kod je poslan za ${minutes}:${seconds}';
	@override TextSpan resendCode({required InlineSpanBuilder resendCode}) => TextSpan(children: [
		const TextSpan(text: ' '),
		resendCode('Ponovno pošalji kod'),
		const TextSpan(text: ' '),
	]);
}

// Path: pages.resetPassword.extra.dialog
class _Translations$pages$resetPassword$extra$dialog$hr implements Translations$pages$resetPassword$extra$dialog$en {
	_Translations$pages$resetPassword$extra$dialog$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Uspješno promijenjeno!';
	@override String get subtitle => 'Prijavite se s novom lozinkom.\n Preusmjeravamo vas na Prijavu...';
}

// Path: pages.cancelRenting.form.reason
class _Translations$pages$cancelRenting$form$reason$hr implements Translations$pages$cancelRenting$form$reason$en {
	_Translations$pages$cancelRenting$form$reason$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Napiši razlog';
	@override late final _Translations$pages$cancelRenting$form$reason$errors$hr errors = _Translations$pages$cancelRenting$form$reason$errors$hr._(_root);
}

// Path: pages.offlinePayment.form.paymentNote
class _Translations$pages$offlinePayment$form$paymentNote$hr implements Translations$pages$offlinePayment$form$paymentNote$en {
	_Translations$pages$offlinePayment$form$paymentNote$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get label => 'Napomena o Plaćanju (${_root.common.optional})';
	@override String get hint => 'Unesite neki tekst...';
}

// Path: pages.cancelRenting.form.reason.errors
class _Translations$pages$cancelRenting$form$reason$errors$hr implements Translations$pages$cancelRenting$form$reason$errors$en {
	_Translations$pages$cancelRenting$form$reason$errors$hr._(this._root);

	final TranslationsHr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Molimo unesite razlog za otkazivanje najma';
}

/// The flat map containing all translations for locale <hr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsHr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.profile' => 'Profil',
			'common.language' => 'Jezik',
			'common.subscriptionPlan' => 'Pretplatnički Plan',
			'common.contactUs' => 'Kontaktirajte Nas',
			'common.termsAndConditions' => 'Uvjeti i Odredbe',
			'common.aboutUs' => 'O Nama',
			'common.logout' => 'Odjava',
			'common.editProfile' => 'Uredi Profil',
			'common.fullName' => 'Puno Ime',
			'common.email' => 'E-pošta',
			'common.mobileNumber' => 'Broj Mobitela',
			'common.address' => 'Adresa',
			'common.postalCode' => 'Poštanski Broj',
			'common.city' => 'Grad',
			'common.country' => 'Država',
			'common.state' => 'Županija/Regija',
			'common.password' => 'Lozinka',
			'common.forgotPassword' => 'Zaboravljena lozinka',
			'common.tenant' => 'Najmoprimac',
			'common.landlord' => 'Najmodavac',
			'common.cancelRenting' => 'Otkaži Najam',
			'common.startDate' => 'Datum Početka',
			'common.endDate' => 'Datum Završetka',
			'common.fromDate' => 'Od Datuma',
			'common.toDate' => 'Do Datuma',
			'common.online' => 'Online',
			'common.bankList' => 'Popis Banaka',
			'common.withdrawMethod' => 'Metoda Isplate',
			'common.uploadPaymentReceipt' => 'Učitaj Potvrdu o Plaćanju',
			'common.offlinePaymentNote' => ({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [ const TextSpan(text: 'Napomena: '), note('Plaćanje zahtijeva ručno odobrenje od strane administratora unutar'), const TextSpan(text: ' '), duraion('24~48 sati.'), ]), 
			'common.reviews' => 'Recenzije',
			'common.description' => 'Opis',
			'common.about' => 'O',
			'common.propertyTypes' => 'Vrste Nekretnina',
			'common.features' => 'Značajke',
			'common.floorPlans' => 'Tlocrti',
			'common.buildingDetails' => 'Detalji Zgrade',
			'common.buildingName' => 'Naziv Zgrade',
			'common.propertyAddress' => 'Adresa Nekretnine',
			'common.completionYear' => 'Godina Završetka',
			'common.lotNumber' => 'Broj Čestice',
			'common.residentialType' => 'Vrsta Stanovanja',
			'common.furnishings' => 'Namještaj',
			'common.floorRange' => 'Raspon Katova',
			'common.bedrooms' => 'Spavaće Sobe',
			'common.bathrooms' => 'Kupaonice',
			'common.propertySize' => 'Veličina Nekretnine',
			'common.rentalPeriod' => 'Razdoblje Najma',
			'common.securityDeposit' => 'Sigurnosni Polog',
			'common.utilityBill' => 'Račun za Režije',
			'common.facilities' => 'Sadržaji (Facilities)',
			'common.amenities' => 'Udobnosti (Amenities)',
			'common.expiringReason' => 'Razlog Isteka',
			'common.tenantDetails' => 'Detalji Najmoprimca',
			'common.typeOfTenant' => 'Vrsta Najmoprimca',
			'common.tenantName' => 'Ime Najmoprimca',
			'common.nidPassport' => 'OIB/Putovnica',
			'common.nidPassportId' => '${_root.common.nidPassport} ID',
			'common.tenantId' => 'ID Najmoprimca',
			'common.dateOfBirth' => 'Datum Rođenja',
			'common.gender' => 'Spol',
			'common.nominee' => 'Opunomoćenik',
			'common.name' => 'Ime',
			'common.optional' => 'Izborno',
			'common.nomineeName' => '${_root.common.nominee} ${_root.common.name}',
			'common.nomineeEmail' => '${_root.common.nominee} ${_root.common.email}',
			'common.nomineeMobile.short' => '${_root.common.nominee} Br. Mob.',
			'common.nomineeMobile.full' => '${_root.common.nominee} ${_root.common.mobileNumber}',
			'common.emergencyContact' => 'Hitni Kontakt',
			'common.relation' => 'Odnos',
			'common.relationWith' => '${_root.common.relation} s',
			'common.relationWithYou' => '${_root.common.relationWith} Vama',
			'common.company' => 'Tvrtka',
			'common.companyName' => '${_root.common.company} ${_root.common.name}',
			'common.companySSMNo' => '${_root.common.company} SSM Br.',
			'common.workplace' => 'Radno Mjesto',
			'common.officePhoneNo' => 'Uredski Broj Telefona',
			'common.officeMobileNo' => 'Uredski ${_root.common.mobileNumber}',
			'common.vehicle' => 'Vozilo',
			'common.vehiclesInfo.plain' => 'Informacije o Vozilima',
			'common.vehiclesInfo.optional' => 'Informacije o Vozilima (${_root.common.optional})',
			'common.vehiclesType' => '${_root.common.vehicle} Vrsta',
			'common.vehicleRegistrationNo.normal' => 'Reg. Br. Vozila',
			'common.vehicleRegistrationNo.short' => 'Reg. Br.',
			'common.vehicleRegistrationNo.alt' => 'Br. Pločica',
			'common.vehicleBrand' => '${_root.common.vehicle} Marka',
			'common.rentProperty' => 'Iznajmi Nekretninu',
			'common.propertyDetails' => 'Detalji Nekretnine',
			'common.propertyId' => 'ID Nekretnine',
			'common.propertyType' => 'Vrsta Nekretnine',
			'common.propertyName' => 'Naziv Nekretnine',
			'common.paymentDetails' => 'Detalji Plaćanja',
			'common.monthlyRent' => 'Mjesečna Najamnina',
			'common.thisMonthPayment' => 'Plaćanje za Ovaj Mjesec',
			'common.totalPaidRent' => 'Ukupno Plaćena Najamnina',
			'common.dueRent' => 'Dug za Najam',
			'common.rentStartDate' => 'Najam ${_root.common.startDate}',
			'common.rentEndDate' => 'Najam ${_root.common.endDate}',
			'common.status' => 'Status',
			'common.rentAgreementPdf' => 'PDF Ugovor o Najmu',
			'common.noFile' => 'Nema Datoteke',
			'common.tenantImageOp' => 'Slika Najmoprimca ${_root.common.optional}',
			'common.addNewVechicle' => 'Dodaj Nova Vozila',
			'common.uploadNidPassport' => 'Učitaj OIB/Putovnicu',
			'common.nidPassportUploadNote' => 'Prihvaća se samo slikovna datoteka. Ograničenje datoteke do 2.5 MB.',
			'common.search' => 'Traži',
			'common.sortBy' => 'Sortiraj Po',
			'common.subscription' => 'Pretplata',
			'common.downloading' => 'Preuzimanje...',
			'common.downloadSuccess' => 'Datoteka uspješno preuzeta!',
			'common.addPropertyBannerTitle' => 'Želite Iznajmiti Svoju Nekretninu?',
			'common.application' => 'Prijava',
			'common.tenantHasPaidDeposit' => 'Najmoprimac je platio polog.',
			'common.askProcessingRentApplication' => 'Jeste li sigurni da želite obraditi ovaj zahtjev za najam nekretnine?',
			'common.dateAndTime' => 'Datum i Vrijeme',
			'common.applicationDetails' => 'Detalji Prijave',
			'common.depositStatus' => 'Status Pologa',
			'common.uploadRentAgreement' => 'Učitaj Ugovor o Najmu',
			'common.uploadFilePDF' => 'Učitaj Datoteku (PDF)',
			'common.askSelectRentAgreement' => 'Molimo odaberite datoteku dokumenta sporazuma.',
			'common.landlordRentAgreementPDF' => 'PDF Ugovor o Najmu Najmodavca',
			'common.tenantRentAgreementPDF' => 'PDF Ugovor o Najmu Najmoprimca',
			'common.landlordApplicationApproveNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Napomena: '), note('Odobrite prijavu tek nakon što najmoprimac izvrši plaćanje pologa.'), ]), 
			'common.reasonOfRejection' => 'Razlog Odbijanja',
			'common.youveRejectedThisApplication' => 'Odbili ste ovu prijavu',
			'common.landlordDetails' => 'Detalji Najmodavca',
			'common.landlordName' => 'Ime Najmodavca',
			'common.downloadRentAgreement' => 'Preuzmi Ugovor o Najmu',
			'common.acceptTermsConditions' => ({required InlineSpanBuilder toc}) => TextSpan(children: [ const TextSpan(text: 'Prihvatite '), toc('Uvjete i Odredbe'), ]), 
			'common.tenantAgreementSignNote1' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Napomena: '), note('Molimo preuzmite i pročitajte ugovor. Potpisani ugovor pošaljite najmodavcu putem WhatsAppa ili e-pošte.'), ]), 
			'common.tenantAgreementSignNote2' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Napomena: '), note('Najmodavac odobrava prijavu, kada najmoprimac plati polog za sigurnost, režije i jednomjesečnu avansnu najamninu.'), ]), 
			'common.completeRentAgreementPdf' => ({required InlineSpanBuilder complete}) => TextSpan(children: [ const TextSpan(text: 'Ugovor o Najmu (PDF) '), complete('Cjelovit Ugovor'), ]), 
			'common.tenantApplicationDepositNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Napomena: '), note('Najmodavac odobrava prijavu, kada najmoprimac plati polog za sigurnost, režije i jednomjesečnu avansnu najamninu.'), ]), 
			'common.whatsapp' => 'Whatsapp',
			'common.applicationList' => 'Popis Prijava',
			'common.viewDetails' => 'Prikaži Detalje',
			'common.searchHint' => '${_root.common.search}...',
			'common.home' => 'Početna',
			'common.dashboard' => 'Nadzorna Ploča',
			'common.tenants' => 'Najmoprimci',
			'common.maintenance' => 'Održavanje',
			'common.maintenanceList' => 'Popis Održavanja',
			'common.maintenanceReport' => 'Izvješće o Održavanju',
			'common.labor' => 'Radnik',
			'common.applications' => 'Prijave',
			'common.rentInvitation' => 'Pozivnica za Najam',
			'common.payment' => 'Plaćanje',
			'common.rentPayment' => 'Plaćanje Najamnine',
			'common.depositUtilityPayment' => 'Plaćanje Pologa i Režija',
			'common.refundRequest' => 'Zahtjev za Povrat Novca',
			'common.withdrawRequest' => 'Zahtjev za Isplatu',
			'common.myProperty' => 'Moja Nekretnina',
			'common.myRent' => 'Moj Najam',
			'common.wishlist' => 'Lista Želja',
			'common.properties' => 'Nekretnine',
			'common.allProperties' => 'Sve Nekretnine',
			'common.totalPropery' => 'Ukupno Nekretnina',
			'common.occupied' => 'Zauzeta',
			'common.vacant' => 'Slobodna',
			'common.accounting' => 'Računovodstvo',
			'common.totalIncome' => 'Ukupni Prihod',
			'common.totalExpense' => 'Ukupni Trošak',
			'common.currentBalance' => 'Trenutno Stanje',
			'common.totalWithdrawal' => 'Ukupno (Isplata)',
			'common.totalProperties' => 'Ukupno Nekretnina',
			'common.totalTenant' => 'Ukupno Najmoprimaca',
			'common.totalRentPaid' => 'Ukupno Plaćen Najam',
			'common.totalRentDue' => 'Ukupno Dugovan Najam',
			'common.totalApplication' => 'Ukupno Prijava',
			'common.pendingApplication' => 'Prijava na Čekanju',
			'common.processingApplication' => 'Prijava u Obradi',
			'common.approveApplication' => 'Odobri Prijavu',
			'common.rejectApplication' => 'Odbij Prijavu',
			'common.maintenanceCost' => 'Trošak Održavanja',
			'common.transactionSummary' => 'Sažetak Transakcija',
			'common.maintenanceRequest' => 'Zahtjev za Održavanje',
			'common.notifications' => 'Obavijesti',
			'common.myProperties' => 'Moje Nekretnine',
			'common.recommendationProperties' => 'Preporučene Nekretnine',
			'common.laborList' => 'Popis Radnika',
			'common.addLabor' => 'Dodaj Radnika',
			'common.laborDetails' => 'Detalji Radnika',
			'common.laborSalary' => 'Plaća Radnika',
			'common.editLabor' => 'Uredi Radnika',
			'common.addNewLabor' => 'Dodaj Novog Radnika',
			'common.enterAmount' => 'Unesite Iznos',
			'common.maintenanceDetails' => 'Detalji Održavanja',
			'common.laborName' => 'Ime Radnika',
			'common.comment' => 'Komentar',
			'common.image' => 'Slika',
			'common.complete' => 'Dovrši',
			'common.details' => 'Detalji',
			'common.title' => 'Naslov',
			'common.date' => 'Datum',
			'common.reason' => 'Razlog',
			'common.edit' => 'Uredi',
			'common.property' => 'Nekretnina',
			'common.completeYourProfile' => 'Dovršite Svoj Profil',
			'common.profileImage' => 'Slika Profila',
			'common.imagePickHint' => 'Samo JPEG i PNG slika s max. veličinom od 120x120 piksela.',
			'common.invoiceId' => 'ID Računa',
			'common.depositAmount' => 'Iznos Pologa',
			'common.landlordPhone' => 'Telefon Najmodavca',
			'common.rentalAdvance' => 'Najam (Avans)',
			'common.totalAmount' => 'Ukupni Iznos',
			'common.rentAmount' => 'Iznos Najamnine',
			'common.adminCharge' => 'Administrativna Naknada',
			'common.editAccount' => 'Uredi Račun',
			'common.addNewAccount' => 'Dodaj Novi Račun',
			'common.transactionId' => 'ID Transakcije',
			'common.transactionType' => 'Vrsta Transakcije',
			'common.requestDate' => 'Datum Zahtjeva',
			'common.amount' => 'Iznos',
			'common.fee' => 'Naknada',
			'common.paymentStatus' => 'Status Plaćanja',
			'common.generatedTime' => 'Generirano Vrijeme',
			'common.systemGeneratedReportHint' => ({required InlineSpan appName}) => TextSpan(children: [ const TextSpan(text: 'Ovo je izvješće generirano od strane sustava '), appName, ]), 
			'common.withdrawHistory' => 'Povijest Isplata',
			'common.history' => 'Povijest',
			'common.withdrawAmount' => 'Iznos Isplate',
			'common.availableBalance' => 'Dostupno Stanje',
			'common.withdrawCharge' => 'Naknada za Isplatu',
			'common.paymentMethod' => 'Metoda Plaćanja',
			'common.requestSendSuccess' => 'Zahtjev uspješno poslan!',
			'common.paymentReceiptSubmitSuccess' => 'Potvrda o plaćanju uspješno predana.',
			'common.refundReason' => 'Razlog Povrata Novca',
			'common.note' => 'Napomena',
			'common.refundReceiveSuccess' => 'Povrat novca uspješno primljen.',
			'common.downloadPaymentReceipt' => 'Preuzmi Potvrdu o Plaćanju',
			'common.invoice' => 'Račun',
			'common.selectPropertyToSeeInvoice' => 'Odaberite nekretninu da vidite broj računa...',
			'common.bankAccName' => 'Ime Bankovnog Računa',
			'common.bankName' => 'Naziv Banke',
			'common.bankAccNum' => 'Broj Bankovnog Računa',
			'common.thankYou' => 'Hvala Vam!',
			'common.basicInfo' => 'Osnovne Informacije',
			'common.descriptionPricing' => 'Opis i Cijene',
			'common.contact' => 'Kontakt',
			'common.photos' => 'Fotografije',
			'common.successfullySubmitted' => 'Uspješno predano!',
			'common.editProperty' => 'Uredi Nekretninu',
			'common.addNewProperty' => 'Dodaj Novu Nekretninu',
			'common.propertyManageRequestSuccess' => 'Vaš je oglas predan na pregled.',
			'common.postAnotherProperty' => 'Objavi Drugu Nekretninu',
			'common.browseYourProperty' => 'Pregledaj Svoju Nekretninu',
			'common.stepIndicator' => ({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [ const TextSpan(text: 'Korak '), step, const TextSpan(text: ' od '), totalSteps, ]), 
			'common.whatWouldYouLikeToPost' => 'Što biste željeli objaviti?',
			'common.category' => 'Kategorija',
			'common.invalidCategory' => 'Nevažeća Kategorija',
			'common.unitNumber' => 'Broj Jedinice',
			'common.sqft' => 'kv.ft.',
			'common.propertySizeMustBeGreaterThan0' => 'Veličina nekretnine mora biti veća od nule',
			'common.whatAreTheFacility' => 'Koji su sadržaji?',
			'common.whatAreTheAmenity' => 'Koje su udobnosti?',
			'common.parkingLot' => 'Parkiralište',
			'common.houseType' => 'Tip Kuće',
			'common.value' => 'Vrijednost',
			'common.unitLotSize' => 'Veličina Jedinice / Čestice',
			'common.landSize' => 'Veličina Zemljišta',
			'common.acres' => 'jutro(a)',
			'common.roomSize' => 'Veličina Sobe',
			'common.askTenantPreference' => 'Koja je vaša preferencija najmoprimca?',
			'common.couple' => 'Par',
			'common.describeTheProperty' => ({required String propertyType}) => 'Opišite ${propertyType}',
			'common.adTitle' => 'Naslov Oglasa',
			'common.minimumRentalPeriod' => 'Minimalno Razdoblje Najma',
			'common.whatsappNumber' => '${_root.common.whatsapp} Broj',
			'common.hideOrDisplayEmail' => 'Sakrij ili prikaži adresu e-pošte',
			'common.thankYouForPostingProperty' => ({required String appName}) => 'Hvala Vam što ste objavili na ${appName}!',
			'common.propertyList' => 'Popis Nekretnina',
			'common.newInviteRent' => 'Nova Pozivnica za Najam',
			'common.rentAgreement' => 'Ugovor o Najmu',
			'common.rentDetails' => 'Detalji Najma',
			'common.landlordRentInvitationPendingNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Napomena: '), note('Molimo pričekajte da najmoprimac prihvati pozivnicu.'), ]), 
			'common.rent' => 'Najam',
			'common.editTenant' => 'Uredi Najmoprimca',
			'common.addNewTenant' => 'Dodaj Novog Najmoprimca',
			'common.shareInstallLink' => 'Podijeli Poveznicu za Instalaciju',
			'common.tenantList' => 'Popis Najmoprimaca',
			'common.editMaintenanceRequest' => 'Uredi Zahtjev za Održavanje',
			'common.addNewMaintenance' => 'Dodaj Novo Održavanje',
			'common.landlordId' => 'ID Najmodavca',
			'common.tenantAgrementUnderReviewNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Napomena '), note('Vaš je sporazum na pregledu. Molimo pričekajte dok najmodavac ne odobri vaš najam.'), ]), 
			'common.editReview' => 'Uredi Recenziju',
			'common.writeAReview' => 'Napiši Recenziju',
			'common.selectRating' => 'Odaberite Ocjenu',
			'common.enterYourOpinion' => 'Unesite Svoje Mišljenje',
			'common.askToEnterReviewMsg' => 'Molimo unesite poruku za recenziju',
			'common.pressBackAgainToExit' => 'Ponovno pritisnite natrag za izlaz.',
			'common.selectPaymentMethod' => 'Odaberite Metodu Plaćanja',
			'common.filter' => 'Filter',
			'common.perMonth' => '/1 Mjesec',
			'common.searchHintWithAppName' => ({required String appName}) => 'Pretražite bilo što u ${appName}...',
			'common.propertyInfo' => 'Informacije o Nekretnini',
			'common.units' => 'Jedinice',
			'common.depositPeriod' => 'Razdoblje Pologa',
			'common.facilitiesList' => 'Popis Sadržaja',
			'common.facility' => 'Sadržaj',
			'common.amenity' => 'Udobnost',
			'common.amenitiesList' => 'Popis Udobnosti',
			'common.addNewFacility' => 'Dodaj Novi Sadržaj',
			'common.editFacility' => 'Uredi Sadržaj',
			'common.facilityName' => 'Naziv Sadržaja',
			'common.amenityName' => 'Naziv Udobnosti',
			'common.addNewAmenity' => 'Dodaj Novu Udobnost',
			'common.editAmenity' => 'Uredi Udobnost',
			'common.family' => 'Obitelj',
			'common.lateFee' => 'Zatezna Naknada',
			'common.lateFeeAfterDays' => '${_root.common.lateFee} Nakon (Dana)',
			'common.propertyPricing' => ({required String propertyType}) => 'Cijene ${propertyType}',
			'common.thankYouSoMuchYouHaveJustPublishedYourProperty' => 'Puno vam hvala što ste upravo objavili svoju nekretninu',
			'common.titleAndDescription' => 'Naslov i Opis',
			'common.rentPricing' => 'Cijena Najamnine',
			'common.step' => 'Korak',
			'common.of' => 'OD',
			'common.pricing' => 'Cijene',
			'common.sameRentForAllUnit' => 'Ista najamnina za sve jedinice',
			'common.unit' => 'jedinica',
			'common.pleaseSelectAnUnitFirst' => 'Molimo prvo odaberite jedinicu.',
			'common.saleAmount' => 'Iznos Prodaje',
			'common.selectCategory' => 'Odaberite Kategoriju',
			'common.pleaseSelectACategory' => 'Molimo odaberite kategoriju',
			'common.pleaseEnterAdTitle' => 'Molimo unesite naslov oglasa',
			'common.addCoverPhoto' => 'Dodaj Naslovnu Fotografiju',
			'common.findAProperty' => 'Pronađi nekretninu',
			'common.categories' => 'Kategorije',
			'common.recmmendedProperties' => 'Preporučene Nekretnine',
			'common.recentSearch' => 'Nedavna Pretraga',
			'common.pleaseEnterYourAccountNumber' => 'Molimo unesite svoj broj računa.',
			'common.pleaseSelectALanguageToContinue' => 'Molimo odaberite jezik za nastavak.',
			'common.subscribe' => 'Pretplati se',
			'common.noFacilitiesFound' => 'Nisu pronađeni sadržaji!',
			'common.invalidLaborDetailsPleaseTryAgain' => 'Nevažeći detalji radnika, molimo pokušajte ponovo',
			'common.maintenanceWork' => 'Radovi na održavanju',
			'common.selectLabor' => 'Odaberite Radnika',
			'common.enterMaintenanceCost' => 'Unesite trošak održavanja',
			'common.pleaseEnterMaintenanceCost' => 'Molimo unesite trošak održavanja',
			'common.writeComment' => 'Napišite komentar',
			'common.maintenancePending' => 'Održavanje na Čekanju',
			'common.yourEarnings' => 'Vaša Zarada',
			'common.totalPaid' => 'Ukupno Plaćeno',
			'common.linkANewBankAccount' => 'Poveži novi bankovni račun',
			'common.payoutRequest' => 'Zahtjev za Isplatu',
			'exceptions.somethingWentWrong' => 'Nešto je pošlo po zlu, molimo pokušajte ponovo',
			'exceptions.noNidPassport' => 'Nije dostavljena slika OIB/Putovnice.',
			'exceptions.noRentPropertyFound' => 'Nije pronađena nekretnina za najam za ovog najmoprimca.',
			'exceptions.noPropertyFoundWithKeyWord' => 'Nije pronađena nekretnina!\nMolimo pokušajte s drugim ključnim riječima',
			'exceptions.noSubscriptionFoundRefreshPage' => 'Nije pronađen pretplatnički plan!\nMolimo osvježite stranicu i pokušajte ponovo.',
			'exceptions.invalidApiDataRefreshPage' => ({required String dataType}) => 'Nevažeća ${dataType} informacija! Molimo osvježite stranicu i pokušajte ponovo.',
			'exceptions.invalidDownloadUrl' => 'Nevažeći URL za preuzimanje!',
			'exceptions.failedToSaveFile' => ({required String error}) => 'Nije uspjelo spremanje datoteke! ${error}',
			'exceptions.errorOpeningFile' => ({required String error}) => 'Greška pri otvaranju datoteke! ${error}',
			'exceptions.noVehicleInfoProvided' => 'Nisu dostavljene informacije o vozilu.',
			'exceptions.yourApplicationRejected' => 'Vaša Prijava je odbijena',
			'exceptions.noApplicationFoundHint.template' => ({required String subject}) => 'Nije pronađena prijava!\n${subject} će biti prikazana ovdje kada bude dostupna.',
			'exceptions.noApplicationFoundHint.subjects.tenant' => 'Vaša prijava',
			'exceptions.noApplicationFoundHint.subjects.landlord' => 'Prijava Najmoprimca',
			'exceptions.noPropertyFoundHint.landlordHome' => 'Nije pronađena nekretnina!\nMolimo pokušajte dodati nekretninu da je vidite ovdje.',
			'exceptions.noPropertyFoundHint.tenantRecommended' => 'Nisu pronađene Preporučene Nekretnine\nMolimo pokušajte ponovo kasnije.',
			'exceptions.noPropertyFoundHint.tenantAllProperty' => 'Nekretnine nisu dostupne\nMolimo pokušajte ponovo kasnije.',
			'exceptions.noImageProvided' => 'Nije Dostavljena Slika',
			'exceptions.noStatusMaintenantFound.landlord' => ({required Object status}) => 'Nije pronađeno ${status} održavanje.',
			'exceptions.noStatusMaintenantFound.tenant' => 'Nije pronađeno održavanje! Možete kreirati zahtjev za održavanje da ga vidite ovdje.',
			'exceptions.noDepositFound' => 'Nije pronađen sigurnosni polog!\nMolimo možete vidjeti sigurnosne pologe kada budu dostupni',
			'exceptions.noRentPaymentFound' => 'Nije pronađeno plaćanje najamnine!\nMolimo možete vidjeti plaćanja najamnine kada budu dostupna',
			'exceptions.transactionSummaryApiException' => 'Nije uspjelo dohvaćanje sažetka transakcija.',
			'exceptions.noWithdrawRequestFound' => 'Nije pronađen zahtjev!\nMolimo pokušajte kreirati zahtjev za isplatu da ga vidite ovdje.',
			'exceptions.withdrawRequestNotApproved' => 'Ovaj zahtjev za isplatu nije odobren!.',
			'exceptions.nonZeroError' => 'Molimo unesite važeći iznos veći od nule.',
			'exceptions.minAmountError' => ({required String minValue}) => 'Iznos mora biti najmanje ${minValue}.',
			'exceptions.maxAmountError' => ({required String maxValue}) => 'Iznos ne smije prelaziti ${maxValue}.',
			'exceptions.selectPaymentMethodHint' => 'Molimo prvo odaberite način plaćanja.',
			'exceptions.noStatusRefundReqFound.landlord' => ({required Object status}) => 'Nije pronađen ${status} zahtjev za povrat novca!\nOvdje možete vidjeti zahtjev za povrat novca kada bude dostupan.',
			'exceptions.noStatusRefundReqFound.tenant' => 'Nije pronađen zahtjev za povrat novca!\nMožete kreirati zahtjev za povrat novca da ga vidite ovdje.',
			'exceptions.refundRequestHint.inTenantList' => 'Najmoprimac će odobriti povrat novca kada dobije novac natrag',
			'exceptions.refundRequestHint.tenantReqSuccess' => 'Pregledat ćemo zahtjev za povrat novca i odobriti ga unutar 24 sata.',
			'exceptions.oneToTenRequiredField' => ({required String value}) => 'Molimo odaberite broj ${value}',
			'exceptions.invalidDateRange' => 'Nevažeći raspon datuma.',
			'exceptions.valueMustBeGreaterThanZero' => ({required String value}) => '${value} mora biti veće od nule.',
			'exceptions.editProperty.rentalChange' => 'Nekretnina za najam se mijenja. Mora biti važeća (učinkovita) samo za plaćanje najma sljedećeg mjeseca.',
			'exceptions.editProperty.deleteOnRent' => 'Vašu nekretninu već iznajmljuje najmoprimac. Ne može se izbrisati dok se najmoprimac prvo ne ukloni',
			'exceptions.editProperty.alreayRented' => 'Ova nekretnina je već iznajmljena. Molimo pokušajte ponovo kasnije.\nIli možete kontaktirati najmodavca za više informacija.',
			'exceptions.rentInvitation.landlordNoRentInvitation' => 'Nije pronađena pozivnica za najam!\nMolimo pokušajte kreirati pozivnicu za najam da je vidite ovdje.',
			'exceptions.rentInvitation.tenantNoRentInvitation' => 'Nije pronađena pozivnica za najam!\nOvdje možete vidjeti pozivnicu za najam kada bude dostupna.',
			'exceptions.notenantFoundList' => 'Nema najmoprimaca!\nMolimo pokušajte dodati najmoprimca da ga vidite ovdje.',
			'exceptions.noFeaturesProvided' => 'Nisu dostavljene značajke.',
			'exceptions.noNotificationFound' => 'Nema dostupnih obavijesti.\nOvdje možete vidjeti svoju obavijest kada bude dostupna.',
			'exceptions.noFacilitiesFound' => 'Nisu pronađeni sadržaji.',
			'exceptions.noAmenitiesFound' => 'Nisu pronađene udobnosti!',
			'exceptions.noLaborFound' => 'Nije pronađen radnik\nMolimo pokušajte ponovo kasnije.',
			'exceptions.areYouSureYouWantToRemoveThisUnit' => 'Jeste li sigurni da želite ukloniti ovu jedinicu?',
			'prompt.logout.title' => _root.common.logout,
			'prompt.logout.message' => 'Jeste li sigurni da se želite odjaviti?',
			'prompt.application.rejectTitle' => 'Zašto odbijate ovu prijavu?',
			'prompt.application.applicationSent.successfully' => 'Prijava uspješno poslana!',
			'prompt.application.applicationSent.sucessDescription' => 'Ovu prijavu možete vidjeti na svom popisu prijava',
			'prompt.labor.delete.title' => 'Izbrisati Radnika?',
			'prompt.labor.delete.description' => 'Jeste li sigurni da želite izbrisati ovog radnika?',
			'prompt.maintenanceRequest.rejectTitle' => 'Zašto je ovaj zahtjev odbijen?',
			'prompt.maintenanceRequest.processTitle' => 'Jeste li sigurni da obrađujete ovaj Zahtjev za Održavanje?',
			'prompt.maintenanceRequest.completeTitle' => 'Posao završen?',
			'prompt.withdrawMethod.deleteTitle' => 'Izbrisati Metodu Isplate?',
			'prompt.withdrawMethod.deleteDescription' => 'Jeste li sigurni da želite izbrisati ovu metodu isplate?',
			'prompt.unsavedChanges.title' => 'Jeste li sigurni da se želite vratiti?',
			'prompt.unsavedChanges.message' => 'Promijenjena polja neće biti spremljena!',
			'prompt.property.delete.title' => 'Izbrisati Nekretninu?',
			'prompt.property.delete.message' => 'Jeste li sigurni da želite izbrisati ovu nekretninu?',
			'prompt.rentInvitation.landlordApprove.title' => 'Jeste li sigurni da želite odobriti ovaj najam?',
			'prompt.rentInvitation.landlordApprove.description' => 'Provjerite jeste li pregledali ugovor koji je potpisao najmoprimac.',
			'prompt.rentInvitation.tenantAccept.title' => 'Jeste li sigurni da želite prihvatiti ovu pozivnicu?',
			'prompt.rentInvitation.tenantAccept.description' => 'Provjerite jeste li preuzeli PDF datoteku sporazuma!',
			'prompt.sessionExpired.title' => 'Sesija istekla',
			'prompt.sessionExpired.message' => 'Vaša sesija je istekla. Molimo prijavite se ponovo',
			'prompt.sessionExpired.action' => 'Prijavi se',
			'prompt.noInternet.title' => 'Nema Internetske Veze',
			'prompt.noInternet.message' => 'Molimo provjerite svoju Wi-Fi ili mobilnu mrežnu vezu i pokušajte ponovo',
			'prompt.noInternet.action' => 'Pokušaj Ponovo',
			'prompt.permissionHandler.title' => 'Dopuštenje potrebno!',
			'prompt.permissionHandler.message' => 'Morate dodijeliti dopuštenja u postavkama aplikacije. Želite li sada otvoriti postavke?',
			'prompt.imagePicker.title' => 'Odaberite Opciju',
			'prompt.imagePicker.gallery' => 'Galerija',
			'prompt.imagePicker.camera' => 'Kamera',
			'prompt.verificationDialog.title' => 'Potvrdite Svoju E-poštu',
			'prompt.verificationDialog.message' => 'Poslali smo e-poštu s kodom za potvrdu',
			'prompt.verificationDialog.messageWithEmail' => ({required String? email}) => '${_root.prompt.verificationDialog.message} na ${email}',
			'prompt.notification.clearTitle' => 'Izbrisati obavijesti?',
			'prompt.notification.clearMessage' => 'Jeste li sigurni da želite izbrisati sve obavijesti?',
			'prompt.genericDeletePrompt.title' => ({required String item}) => 'Želite li izbrisati ovaj ${item}',
			'prompt.subscriptionModal.title' => 'Pretplata Istekla!',
			'prompt.subscriptionModal.message' => 'Molimo pretplatite se za nastavak.',
			'form.fullName.label' => _root.common.fullName,
			'form.fullName.hint' => 'Unesite ${_root.common.fullName}',
			'form.fullName.errors.required' => 'Molimo unesite svoje ${_root.common.fullName}',
			'form.email.label' => _root.common.email,
			'form.email.hint' => 'Unesite svoju ${_root.common.email}',
			'form.email.errors.required' => 'Molimo unesite svoju ${_root.common.email} adresu',
			'form.email.errors.invalid' => '⦸ Nevažeća E-pošta, Molimo Pokušajte Ponovo',
			'form.password.label' => _root.common.password,
			'form.password.hint' => '* * * * * * * *',
			'form.password.errors.required' => 'Molimo unesite svoju ${_root.common.password}',
			'form.password.errors.minLength' => ({required Object count}) => 'Lozinka mora imati najmanje ${count} znakova!',
			'form.confirmPassword.label' => 'Potvrdi ${_root.common.password}',
			'form.confirmPassword.hint' => '* * * * * * * *',
			'form.confirmPassword.errors.required' => 'Molimo unesite svoju ${_root.common.password}',
			'form.confirmPassword.errors.notMatched' => 'Potvrda lozinke se ne podudara!',
			'form.mobileNumber.label' => _root.common.mobileNumber,
			'form.mobileNumber.hint' => '(+60) 555-0123',
			'form.mobileNumber.errors.required' => 'Molimo unesite svoj ${_root.common.mobileNumber}',
			'form.address1.label' => '${_root.common.address} 1',
			'form.address1.hint' => 'Kućni broj i naziv ulice',
			'form.address1.errors.required' => 'Molimo unesite svoju ${_root.form.address1.label}',
			'form.address2.label' => '${_root.common.address} 2',
			'form.address2.hint' => 'Stan, apartman, jedinica, itd.',
			'form.address2.errors.required' => 'Molimo unesite svoju ${_root.form.address2.label}',
			'form.postalCode.label' => _root.common.postalCode,
			'form.postalCode.hint' => 'Unesite ${_root.common.postalCode}',
			'form.postalCode.errors.required' => 'Molimo unesite svoj ${_root.common.postalCode}',
			'form.city.label' => _root.common.city,
			'form.city.hint' => 'Unesite naziv ${_root.common.city}.',
			'form.city.errors.required' => 'Molimo unesite naziv svog ${_root.common.city}.',
			'form.state.label' => _root.common.state,
			'form.state.hint' => 'Unesite naziv ${_root.common.state}.',
			'form.state.errors.required' => 'Molimo unesite naziv svoje ${_root.common.state}.',
			'form.country.label' => _root.common.country,
			'form.country.hint' => 'Odaberite ${_root.common.country}.',
			'form.country.errors.required' => 'Molimo odaberite svoju ${_root.common.country}',
			'form.otp.errors.required' => 'Molimo unesite OTP.',
			'form.otp.errors.invalid' => 'Molimo unesite ispravan OTP.',
			'form.title.label' => 'Naslov',
			'form.title.hint' => 'Unesite naslov',
			'form.title.errors.required' => 'Molimo unesite naslov',
			'form.date.label' => ({required String label}) => '${label}',
			'form.date.hint' => ({required String label}) => 'Odaberite ${_root.form.date.label(label: label)}',
			'form.date.errors.required' => ({required String label}) => 'Molimo odaberite ${_root.form.date.label(label: label)}',
			'form.reason.label' => 'Razlog',
			'form.reason.hint' => 'Unesite razlog',
			'form.reason.errors.required' => 'Molimo unesite razlog',
			'form.withdrawMethod.label' => _root.common.withdrawMethod,
			'form.withdrawMethod.hint' => 'Odaberite ${_root.common.withdrawMethod}',
			'form.withdrawMethod.errors.required' => 'Molimo odaberite ${_root.common.withdrawMethod}',
			'form.fileField.label' => ({required String label}) => '${label}',
			'form.fileField.hint' => ({required String label}) => 'Učitaj ${label}',
			'form.fileField.errors.required' => ({required String label}) => 'Molimo odaberite ${label}',
			'form.note.label' => ({required String note}) => '${note}',
			'form.note.hint' => ({required String note}) => 'Unesite ${_root.form.note.label(note: note)}',
			'form.note.errors.required' => ({required String note}) => 'Molimo unesite ${_root.form.note.label(note: note)}',
			'form.gender.label' => _root.common.gender,
			'form.gender.hint' => 'Odaberite ${_root.common.gender}',
			'form.gender.errors.required' => 'Molimo odaberite ${_root.common.gender}',
			'form.anyField.label' => ({required String label}) => '${label}',
			'form.anyField.hint' => ({required String label}) => 'Unesite ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.required' => ({required String label}) => 'Molimo unesite ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.invalid' => ({required String label}) => 'Molimo unesite važeći ${_root.form.anyField.label(label: label)}',
			'form.anyDropdown.label' => ({required String label}) => '${label}',
			'form.anyDropdown.hint' => ({required String label}) => 'Odaberite ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.required' => ({required String label}) => 'Molimo odaberite ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.invalid' => ({required String label}) => 'Molimo odaberite važeći ${_root.form.anyDropdown.label(label: label)}',
			'action.next' => 'Dalje',
			'action.getStarted' => 'Započnite',
			'action.skip' => 'Preskoči',
			'action.select' => 'Odaberi',
			'action.save' => 'Spremi',
			'action.signIn' => 'Prijavi se',
			'action.signUp' => 'Registriraj se',
			'action.kContinue' => 'Nastavi',
			'action.clearAll' => 'Očisti Sve',
			'action.cancelRenting' => _root.common.cancelRenting,
			'action.send' => 'Pošalji',
			'action.pay' => 'Plati',
			'action.remove' => 'Ukloni',
			'action.goBack' => 'Idi Natrag',
			'action.buyNow' => 'Kupi Sada',
			_ => null,
		} ?? switch (path) {
			'action.no' => 'Ne',
			'action.open' => 'Otvori',
			'action.addProperty' => 'Dodaj Nekretninu',
			'action.process' => 'Obrađuj',
			'action.approve' => 'Odobri',
			'action.reject' => 'Odbij',
			'action.viewRent' => 'Prikaži Najam',
			'action.openNavigationMenu' => 'Otvori navigacijski izbornik',
			'action.seeAll' => 'Vidi Sve',
			'action.update' => 'Ažuriraj',
			'action.printTransaction' => 'Ispiši Transakciju',
			'action.payoutRequest' => 'Zahtjev za Isplatu',
			'action.addNew' => '+ Dodaj Novo',
			'action.sendRequest' => 'Pošalji Zahtjev',
			'action.print' => 'Ispiši',
			'action.requestForRefund' => 'Zahtjev za Povrat Novca',
			'action.previous' => 'Prethodno',
			'action.delete' => 'Izbriši',
			'action.applyProperty' => 'Prijavi se za Nekretninu',
			'action.viewApplication' => 'Prikaži Prijavu',
			'action.inviteTenant' => 'Pozovi Najmoprimca',
			'action.inviteRent' => 'Pozovi na Najam',
			'action.cancel' => 'Otkaži',
			'action.accept' => 'Prihvati',
			'action.submit' => 'Predaj',
			'action.yes' => 'Da',
			'action.okay' => 'U redu',
			'action.confirm' => 'Potvrdi',
			'action.apply' => 'Primijeni',
			'action.reset' => 'Poništi',
			'action.retry' => 'Pokušaj Ponovo',
			'action.viewAll' => 'Prikaži Sve',
			'action.addMore' => 'Dodaj Još',
			'action.done' => 'Gotovo',
			'pages.language.appbarTitle' => '${_root.action.select} ${_root.common.language}',
			'pages.onboard.onboardData.data1.title' => 'Pronađite Svoju Nekretninu',
			'pages.onboard.onboardData.data1.description' => 'Pojednostavili smo pronalazak mjesta koje odgovara vašem životu — bilo da se radi o sobi, stanu ili kući.',
			'pages.onboard.onboardData.data2.title' => 'Stan u Gradu',
			'pages.onboard.onboardData.data2.description' => 'Štedimo vam vrijeme brzim spajanjem s savršenom nekretninom prije nego što nestane, tako da možete uživati u svom novom domu, ili besplatno oglasiti vlastitu.',
			'pages.onboard.onboardData.data3.title' => 'Vaš Udoban Dom',
			'pages.onboard.onboardData.data3.description' => 'Ako tražite mjesto za život, pogledajte naše kuće za najam. Imamo širok izbor kuća diljem zemlje koje možete odabrati.',
			'pages.signIn.title' => 'Dobrodošli Natrag',
			'pages.signIn.subtitle' => 'Prijavite se sada za početak nevjerojatnog putovanja.',
			'pages.signIn.extra.rememberMe' => 'Zapamti Me',
			'pages.signIn.extra.signUpNavigator' => ({required InlineSpanBuilder getStarted}) => TextSpan(children: [ const TextSpan(text: 'Nemate račun? '), getStarted(_root.action.getStarted), ]), 
			'pages.signIn.extra.forgotPassword' => '${_root.common.forgotPassword}?',
			'pages.forgotPassword.title' => 'Zaboravljena lozinka',
			'pages.forgotPassword.subtitle' => 'Unesite svoju e-mail adresu za oporavak lozinke.',
			'pages.otpVerification.title' => 'Potvrda',
			'pages.otpVerification.subtitle' => ({required String email}) => '6-znamenkasti PIN poslan je na vašu e-mail adresu. ${email}',
			'pages.otpVerification.extra.codeResend.codeSendIn' => ({required Object minutes, required Object seconds}) => 'Kod je poslan za ${minutes}:${seconds}',
			'pages.otpVerification.extra.codeResend.resendCode' => ({required InlineSpanBuilder resendCode}) => TextSpan(children: [ const TextSpan(text: ' '), resendCode('Ponovno pošalji kod'), const TextSpan(text: ' '), ]), 
			'pages.resetPassword.title' => 'Resetiraj lozinku',
			'pages.resetPassword.subtitle' => 'Resetirajte svoju lozinku za oporavak i prijavu na svoj račun',
			'pages.resetPassword.extra.dialog.title' => 'Uspješno promijenjeno!',
			'pages.resetPassword.extra.dialog.subtitle' => 'Prijavite se s novom lozinkom.\n Preusmjeravamo vas na Prijavu...',
			'pages.signUp.title' => 'Kreiraj Račun',
			'pages.signUp.subtitle' => 'Registrirajte se sada za početak nevjerojatnog putovanja',
			'pages.signUp.extra.signInNavigator' => ({required InlineSpanBuilder signIn}) => TextSpan(children: [ const TextSpan(text: 'Imate račun? '), signIn(_root.action.signIn), ]), 
			'pages.welcome.title' => 'Tko ste vi?',
			'pages.welcome.subtitle' => 'Molimo odaberite opciju ispod.',
			'pages.welcome.extra.landlordTag' => 'Upravljajte vlastitim nekretninama',
			'pages.welcome.extra.tenantTag' => 'Prijavite se na svoj račun za najam',
			'pages.aboutUs.appbarTitle' => _root.common.aboutUs,
			'pages.termsAndConditions.appbarTitle' => _root.common.termsAndConditions,
			'pages.notificationList.appbarTitle' => 'Obavijesti',
			'pages.contactUs.appbarTitle' => _root.common.contactUs,
			'pages.contactUs.extra.messageHint' => 'Poruka...',
			'pages.cancelRenting.appbarTitle' => _root.common.cancelRenting,
			'pages.cancelRenting.title' => 'Zašto ${_root.common.cancelRenting}?',
			'pages.cancelRenting.form.reason.hint' => 'Napiši razlog',
			'pages.cancelRenting.form.reason.errors.required' => 'Molimo unesite razlog za otkazivanje najma',
			'pages.invoiceDetails.appbarTitle' => _root.common.viewDetails,
			'pages.offlinePayment.appbarTitle' => 'Izvanmrežno Plaćanje',
			'pages.offlinePayment.form.paymentNote.label' => 'Napomena o Plaćanju (${_root.common.optional})',
			'pages.offlinePayment.form.paymentNote.hint' => 'Unesite neki tekst...',
			'pages.offlinePayment.extra.payAmount' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Iznos Plaćanja: '), amount, ]), 
			'pages.offlinePayment.extra.accountHolderName' => 'Ime Vlasnika Računa',
			'pages.offlinePayment.extra.accountNumber' => 'Broj Računa',
			'pages.offlinePayment.extra.swiftCode' => 'SWIFT Kod',
			'pages.offlinePayment.extra.branch' => 'Poslovnica',
			'pages.offlinePayment.extra.fileTypeHint' => ({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [ const TextSpan(text: 'Odaberite samo '), fileType('JPG, PNG,PDF'), const TextSpan(text: ' Ili '), fileType('DOC'), const TextSpan(text: ' format datoteke. Veličina datoteke '), fileSize('2000 KB'), ]), 
			'pages.paymentStatus.success.actionButton' => 'Prikaži Račun',
			'pages.paymentStatus.success.title' => _root.common.thankYou,
			'pages.paymentStatus.success.description' => 'Pregledat ćemo plaćanje i odobriti ga unutar 24 sata.',
			'pages.paymentStatus.fail.actionButton' => 'Pokušaj Ponovo',
			'pages.paymentStatus.fail.title' => 'Ups! Plaćanje Nije Uspjelo',
			'pages.paymentStatus.fail.description' => 'Vaša transakcija nije uspjela zbog tehničke pogreške.',
			'pages.propertyDetails.extra.landlord' => ({required InlineSpan landlordName}) => TextSpan(children: [ TextSpan(text: '${_root.common.landlord}: '), landlordName, ]), 
			'pages.propertyDetails.extra.ratingReviews' => ({required InlineSpan rating, required InlineSpanBuilder reviews}) => TextSpan(children: [ rating, const TextSpan(text: ' '), reviews(_root.common.reviews), ]), 
			'pages.propertyDetails.extra.features' => ({required InlineSpanBuilder fa}) => TextSpan(children: [ const TextSpan(text: 'Značajke '), fa('(Sadržaji i Udobnosti)'), ]), 
			'pages.propertyDetails.extra.selectRentalPeriod' => 'Odaberite Razdoblje Najma',
			'pages.propertyDetails.extra.writeAReview' => '+ Napišite recenziju',
			'pages.search.appbarTitle' => 'Pretraživanje',
			'pages.search.extra.hint' => 'Pretražite parcele, stanove, sobe...',
			'pages.search.extra.noRecentSearch' => 'Nemate nedavnih pretraživanja.',
			'pages.subscriptionPlan.appbarTitle' => 'Odaberite Svoj Plan',
			'pages.subscriptionPlan.extra.subscriptionPaymentSuccess' => 'Plaćanje pretplate uspješno.\nSada možete pristupiti pretplaćenim značajkama.',
			'pages.landlordMaintenanceReport.totalMaintenanceCost' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Ukupni Trošak Održavanja: '), amount, ]), 
			'pages.landlordMaintenanceReport.maintenancePending' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}',
			'pages.landlordMaintenanceReport.maintenanceProcessing' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}',
			'pages.landlordMaintenanceReport.maintenanceCompleted' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}',
			'pages.landlordMaintenanceReport.maintenanceRejected' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}',
			'enums.propertyStatus.allProperty' => 'Sve Nekretnine',
			'enums.propertyStatus.pending' => 'Na čekanju',
			'enums.propertyStatus.active' => 'Aktivno',
			'enums.propertyStatus.inactive' => 'Neaktivno',
			'enums.propertyStatus.rejected' => 'Odbijeno',
			'enums.propertyType.rent' => 'Najam',
			'enums.propertyType.sale' => 'Prodaja',
			'enums.propertyCategory.apartment' => 'Stan',
			'enums.propertyCategory.house' => 'Kuća',
			'enums.propertyCategory.commercial' => 'Poslovno',
			'enums.propertyCategory.land' => 'Zemljište',
			'enums.propertyCategory.room' => 'Soba',
			'enums.propertyCategory.unitOrFlat' => 'Jedinica / Stan',
			'enums.propertyCategory.bungalow' => 'Bungalov',
			'enums.propertyCategory.plot' => 'Parcela',
			'enums.applicationStatus.all' => 'Sve',
			'enums.applicationStatus.pending' => 'Na čekanju',
			'enums.applicationStatus.processing' => 'U obradi',
			'enums.applicationStatus.approved' => 'Odobreno',
			'enums.applicationStatus.rejected' => 'Odbijeno',
			'enums.myRentStatus.pending' => 'Na čekanju',
			'enums.myRentStatus.processing' => 'U obradi',
			'enums.myRentStatus.active' => 'Aktivno',
			'enums.myRentStatus.expired' => 'Isteklo',
			'enums.myRentStatus.cancelled' => 'Otkazano',
			'enums.maintenanceStatus.pending' => 'Na čekanju',
			'enums.maintenanceStatus.processing' => 'U obradi',
			'enums.maintenanceStatus.rejected' => 'Odbijeno',
			'enums.maintenanceStatus.completed' => 'Završeno',
			'enums.tenantProfileType.privateIndividual' => 'Privatno (Pojedinac)',
			'enums.tenantProfileType.company' => 'Tvrtka',
			'enums.tenantType.newTenant' => 'Novi Najmoprimac',
			'enums.tenantType.activeTenant' => 'Aktivan Najmoprimac',
			'enums.tenantType.expiredTenant' => 'Istekao Najmoprimac',
			'enums.paymentStatus.all' => 'Sve',
			'enums.paymentStatus.pending' => 'Na čekanju',
			'enums.paymentStatus.paid' => 'Plaćeno',
			'enums.paymentStatus.unpaid' => 'Neplaćeno',
			'enums.paymentStatus.rejected' => 'Odbijeno',
			'enums.paymentStatus.refund' => 'Povrat novca',
			'enums.paymentOptions.onlinePayment' => 'Online Plaćanje',
			'enums.paymentOptions.offlinePayment' => 'Izvanmrežno Plaćanje',
			'enums.paymentType.securityDeposit' => 'Sigurnosni Polog',
			'enums.paymentType.rentPayment' => 'Plaćanje Najamnine',
			'enums.paymentType.subscription' => 'Pretplata',
			'enums.gender.male' => 'Muški',
			'enums.gender.female' => 'Ženski',
			'enums.gender.other' => 'Ostalo',
			'enums.ecRelation.wife' => 'Supruga',
			'enums.ecRelation.parent' => 'Roditelj',
			'enums.ecRelation.friend' => 'Prijatelj',
			'enums.ecRelation.brother' => 'Brat',
			'enums.ecRelation.sister' => 'Sestra',
			'enums.ecRelation.child' => 'Dijete',
			'enums.vehicleType.car' => 'Automobil',
			'enums.vehicleType.motorcycles' => 'Motocikli',
			'enums.vehicleType.lorry' => 'Kamion',
			'enums.sortBy.lowToHigh' => 'Nisko prema Visokom',
			'enums.sortBy.highToLow' => 'Visoko prema Niskom',
			'enums.residentialType.flat' => 'Stan (Flat)',
			'enums.residentialType.apartment' => 'Apartman',
			'enums.residentialType.condominium' => 'Etažni Vlasnički Stan',
			'enums.residentialType.serviceResidence' => 'Servisirani Smještaj',
			'enums.residentialType.studio' => 'Garsonijera',
			'enums.residentialType.duplex' => 'Dvoetažni Stan',
			'enums.residentialType.townhouseCondo' => 'Kuća u Nizu (Condo)',
			'enums.residentialType.condo' => 'Etažni Stan / Servisirani Smještaj / Penthouse',
			'enums.residentialType.house' => 'Kuće',
			'enums.residentialType.shoplot' => 'Poslovni Prostor',
			'enums.residentialType.sharing' => 'Dijeljenje kuće / stana',
			'enums.residentialType.others' => 'Ostalo',
			'enums.floorRange.high' => 'Visoko',
			'enums.floorRange.medium' => 'Srednje',
			'enums.floorRange.low' => 'Nisko',
			'enums.furnishings.fullyFurnished' => 'Potpuno Namješteno',
			'enums.furnishings.partiallyFurnished' => 'Djelomično Namješteno',
			'enums.furnishings.notFurnished' => 'Nenamješteno',
			'enums.commercialPropertyType.officeSpace' => 'Uredski prostor',
			'enums.commercialPropertyType.retailSpace' => 'Maloprodajni prostor',
			'enums.commercialPropertyType.shopLot' => 'Poslovni prostor (Shop lot)',
			'enums.commercialPropertyType.warehouseFactory' => 'Skladište / Tvornica',
			'enums.commercialPropertyType.hotelResort' => 'Hotel / Odmaralište',
			'enums.commercialPropertyType.sofo' => 'SOFO (Mali ured, Fleksibilni ured)',
			'enums.commercialPropertyType.soho' => 'SOHO (Mali ured, Kućni ured)',
			'enums.commercialPropertyType.sovo' => 'SOVO (Mali ured, Uredski prostor)',
			'enums.commercialPropertyType.others' => 'Ostalo',
			'enums.landPropertyType.residential' => 'Stambeno',
			'enums.landPropertyType.industrial' => 'Industrijsko',
			'enums.landPropertyType.agricultural' => 'Poljoprivredno',
			'enums.landPropertyType.commercial' => 'Poslovno',
			'enums.landPropertyType.mixedDevelopment' => 'Mješoviti Razvoj',
			'enums.landPropertyType.others' => 'Ostalo',
			'enums.minimumRentalPeriod.sixMonths' => '6 Mjeseci',
			'enums.minimumRentalPeriod.oneYear' => '1 Godina',
			'enums.minimumRentalPeriod.oneAndHalfYears' => '1.5 Godina',
			'enums.minimumRentalPeriod.twoYears' => '2 Godine',
			'enums.minimumRentalPeriod.twoAndHalfYears' => '2.5 Godina',
			'enums.dropdownDateFilter.daily' => 'Dnevno',
			'enums.dropdownDateFilter.weekly' => 'Tjedno',
			'enums.dropdownDateFilter.monthly' => 'Mjesečno',
			'enums.dropdownDateFilter.yearly' => 'Godišnje',
			'enums.dropdownDateFilter.custom' => 'Prilagođeno',
			'enums.bungalowType.modern' => 'Moderno',
			'enums.bungalowType.cottage' => 'Vikendica',
			'enums.bungalowType.luxury' => 'Luksuzno',
			'enums.bungalowType.ecoSmart' => 'Eko / Pametno',
			'enums.bungalowType.beachSide' => 'Uz Plažu',
			'enums.bungalowType.others' => 'Ostalo',
			_ => null,
		};
	}
}
