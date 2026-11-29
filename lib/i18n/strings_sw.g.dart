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
class TranslationsSw with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsSw({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.sw,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <sw>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsSw _root = this; // ignore: unused_field

	@override 
	TranslationsSw $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsSw(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$sw common = _Translations$common$sw._(_root);
	@override late final _Translations$exceptions$sw exceptions = _Translations$exceptions$sw._(_root);
	@override late final _Translations$prompt$sw prompt = _Translations$prompt$sw._(_root);
	@override late final _Translations$form$sw form = _Translations$form$sw._(_root);
	@override late final _Translations$action$sw action = _Translations$action$sw._(_root);
	@override late final _Translations$pages$sw pages = _Translations$pages$sw._(_root);
	@override late final _Translations$enums$sw enums = _Translations$enums$sw._(_root);
}

// Path: common
class _Translations$common$sw implements Translations$common$en {
	_Translations$common$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get profile => 'Profaili';
	@override String get language => 'Lugha';
	@override String get subscriptionPlan => 'Mpango wa Usajili';
	@override String get contactUs => 'Wasiliana Nasi';
	@override String get termsAndConditions => 'Masharti & Vigezo';
	@override String get aboutUs => 'Kuhusu Sisi';
	@override String get logout => 'Toka';
	@override String get editProfile => 'Hariri Profaili';
	@override String get fullName => 'Jina Kamili';
	@override String get email => 'Barua Pepe';
	@override String get mobileNumber => 'Namba ya Simu';
	@override String get address => 'Anwani';
	@override String get postalCode => 'Msimbo wa Posta';
	@override String get city => 'Jiji';
	@override String get country => 'Nchi';
	@override String get state => 'Jimbo/Mkoa';
	@override String get password => 'Nenosiri';
	@override String get forgotPassword => 'Umesahau nenosiri';
	@override String get tenant => 'Mpangaji';
	@override String get landlord => 'Mwenye Nyumba';
	@override String get cancelRenting => 'Batilisha Ukodishaji';
	@override String get startDate => 'Tarehe ya Kuanza';
	@override String get endDate => 'Tarehe ya Kuisha';
	@override String get fromDate => 'Kutoka Tarehe';
	@override String get toDate => 'Hadi Tarehe';
	@override String get online => 'Mtandaoni';
	@override String get bankList => 'Orodha ya Benki';
	@override String get withdrawMethod => 'Njia ya Kutoa Pesa';
	@override String get uploadPaymentReceipt => 'Pakia Stakabadhi ya Malipo';
	@override TextSpan offlinePaymentNote({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [
		const TextSpan(text: 'Kumbuka: '),
		note('Malipo yanahitaji idhini ya kibinafsi na msimamizi ndani ya'),
		const TextSpan(text: ' '),
		duraion('masaa 24~48.'),
	]);
	@override String get reviews => 'Tathmini';
	@override String get description => 'Maelezo';
	@override String get about => 'Kuhusu';
	@override String get propertyTypes => 'Aina za Mali';
	@override String get features => 'Vipengele';
	@override String get floorPlans => 'Ramani za Ghorofa';
	@override String get buildingDetails => 'Maelezo ya Jengo';
	@override String get buildingName => 'Jina la Jengo';
	@override String get propertyAddress => 'Anwani ya Mali';
	@override String get completionYear => 'Mwaka wa Kukamilika';
	@override String get lotNumber => 'Namba ya Kiwanja';
	@override String get residentialType => 'Aina ya Makazi';
	@override String get furnishings => 'Samani';
	@override String get floorRange => 'Kiwango cha Ghorofa';
	@override String get bedrooms => 'Vyumba vya Kulala';
	@override String get bathrooms => 'Bafu';
	@override String get propertySize => 'Ukubwa wa Mali';
	@override String get rentalPeriod => 'Kipindi cha Kodi';
	@override String get securityDeposit => 'Amana ya Usalama';
	@override String get utilityBill => 'Bili ya Huduma';
	@override String get facilities => 'Vifaa';
	@override String get amenities => 'Huduma';
	@override String get expiringReason => 'Sababu ya Kuisha Muda';
	@override String get tenantDetails => 'Maelezo ya Mpangaji';
	@override String get typeOfTenant => 'Aina ya Mpangaji';
	@override String get tenantName => 'Jina la Mpangaji';
	@override String get nidPassport => 'NID/Pasipoti';
	@override String get nidPassportId => '${_root.common.nidPassport} ID';
	@override String get tenantId => 'Kitambulisho cha Mpangaji';
	@override String get dateOfBirth => 'Tarehe ya Kuzaliwa';
	@override String get gender => 'Jinsia';
	@override String get nominee => 'Mteule';
	@override String get name => 'Jina';
	@override String get optional => 'Si lazima';
	@override String get nomineeName => '${_root.common.nominee} ${_root.common.name}';
	@override String get nomineeEmail => '${_root.common.nominee} ${_root.common.email}';
	@override late final _Translations$common$nomineeMobile$sw nomineeMobile = _Translations$common$nomineeMobile$sw._(_root);
	@override String get emergencyContact => 'Mawasiliano ya Dharura';
	@override String get relation => 'Uhusiano';
	@override String get relationWith => '${_root.common.relation} Na';
	@override String get relationWithYou => '${_root.common.relationWith} Wewe';
	@override String get company => 'Kampuni';
	@override String get companyName => '${_root.common.company} ${_root.common.name}';
	@override String get companySSMNo => '${_root.common.company} Namba ya SSM';
	@override String get workplace => 'Mahali pa Kazi';
	@override String get officePhoneNo => 'Namba ya Simu ya Ofisi';
	@override String get officeMobileNo => 'Ofisi ${_root.common.mobileNumber}';
	@override String get vehicle => 'Gari';
	@override late final _Translations$common$vehiclesInfo$sw vehiclesInfo = _Translations$common$vehiclesInfo$sw._(_root);
	@override String get vehiclesType => '${_root.common.vehicle} Aina';
	@override late final _Translations$common$vehicleRegistrationNo$sw vehicleRegistrationNo = _Translations$common$vehicleRegistrationNo$sw._(_root);
	@override String get vehicleBrand => '${_root.common.vehicle} Chapa';
	@override String get rentProperty => 'Kodisha Mali';
	@override String get propertyDetails => 'Maelezo ya Mali';
	@override String get propertyId => 'Kitambulisho cha Mali';
	@override String get propertyType => 'Aina ya Mali';
	@override String get propertyName => 'Jina la Mali';
	@override String get paymentDetails => 'Maelezo ya Malipo';
	@override String get monthlyRent => 'Kodi ya Mwezi';
	@override String get thisMonthPayment => 'Malipo ya Mwezi Huu';
	@override String get totalPaidRent => 'Jumla ya Kodi Iliyolipwa';
	@override String get dueRent => 'Kodi Inayodaiwa';
	@override String get rentStartDate => 'Kodi ${_root.common.startDate}';
	@override String get rentEndDate => 'Kodi ${_root.common.endDate}';
	@override String get status => 'Hali';
	@override String get rentAgreementPdf => 'Mkataba wa Kodi (PDF)';
	@override String get noFile => 'Hakuna Faili';
	@override String get tenantImageOp => 'Picha ya Mpangaji ${_root.common.optional}';
	@override String get addNewVechicle => 'Ongeza Magari Mapya';
	@override String get uploadNidPassport => 'Pakia NID/Pasipoti';
	@override String get nidPassportUploadNote => 'Aina ya faili ya picha pekee ndiyo itakubalika. Kiwango cha faili hadi MB 2.5.';
	@override String get search => 'Tafuta';
	@override String get sortBy => 'Panga Kwa';
	@override String get subscription => 'Usajili';
	@override String get downloading => 'Inapakua...';
	@override String get downloadSuccess => 'Faili imepakuliwa kwa ufanisi!';
	@override String get addPropertyBannerTitle => 'Unatafuta Kukodisha Mali Yako?';
	@override String get application => 'Maombi';
	@override String get tenantHasPaidDeposit => 'Mpangaji amelipa amana.';
	@override String get askProcessingRentApplication => 'Una uhakika wa kushughulikia ombi hili la kukodisha mali?';
	@override String get dateAndTime => 'Tarehe na Saa';
	@override String get applicationDetails => 'Maelezo ya Maombi';
	@override String get depositStatus => 'Hali ya Amana';
	@override String get uploadRentAgreement => 'Pakia Mkataba wa Kodi';
	@override String get uploadFilePDF => 'Pakia Faili (PDF)';
	@override String get askSelectRentAgreement => 'Tafadhali chagua faili ya hati ya mkataba.';
	@override String get landlordRentAgreementPDF => 'Mkataba wa Kodi wa Mwenye Nyumba (PDF)';
	@override String get tenantRentAgreementPDF => 'Mkataba wa Kodi wa Mpangaji (PDF)';
	@override TextSpan landlordApplicationApproveNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Kumbuka: '),
		note('Idhinisha ombi tu baada ya mpangaji kufanya malipo ya amana.'),
	]);
	@override String get reasonOfRejection => 'Sababu ya Kukataliwa';
	@override String get youveRejectedThisApplication => 'Umekataa ombi hili';
	@override String get landlordDetails => 'Maelezo ya Mwenye Nyumba';
	@override String get landlordName => 'Jina la Mwenye Nyumba';
	@override String get downloadRentAgreement => 'Pakua Mkataba wa Kodi';
	@override TextSpan acceptTermsConditions({required InlineSpanBuilder toc}) => TextSpan(children: [
		const TextSpan(text: 'Kubali '),
		toc('Masharti & Vigezo'),
	]);
	@override TextSpan tenantAgreementSignNote1({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Kumbuka: '),
		note('Tafadhali pakua na usome mkataba. Tafadhali tuma mkataba uliosainiwa kwa mwenye nyumba kupitia WhatsApp au barua pepe.'),
	]);
	@override TextSpan tenantAgreementSignNote2({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Kumbuka: '),
		note('Mwenye nyumba anaidhinisha ombi, wakati mpangaji anapolipwa usalama, bili ya huduma, na malipo ya kodi ya mwezi mmoja mapema.'),
	]);
	@override TextSpan completeRentAgreementPdf({required InlineSpanBuilder complete}) => TextSpan(children: [
		const TextSpan(text: 'Mkataba wa Kodi (PDF) '),
		complete('Mkataba Kamili'),
	]);
	@override TextSpan tenantApplicationDepositNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Kumbuka : '),
		note('Mwenye nyumba anaidhinisha ombi, wakati mpangaji anapolipwa usalama, bili ya huduma, na malipo ya kodi ya mwezi mmoja mapema.'),
	]);
	@override String get whatsapp => 'Whatsapp';
	@override String get applicationList => 'Orodha ya Maombi';
	@override String get viewDetails => 'Angalia Maelezo';
	@override String get searchHint => '${_root.common.search}...';
	@override String get home => 'Nyumbani';
	@override String get dashboard => 'Dashibodi';
	@override String get tenants => 'Wapangaji';
	@override String get maintenance => 'Matengenezo';
	@override String get maintenanceList => 'Orodha ya Matengenezo';
	@override String get maintenanceReport => 'Ripoti ya Matengenezo';
	@override String get labor => 'Kazi';
	@override String get applications => 'Maombi';
	@override String get rentInvitation => 'Mwaliko wa Kodi';
	@override String get payment => 'Malipo';
	@override String get rentPayment => 'Malipo ya Kodi';
	@override String get depositUtilityPayment => 'Amana & Malipo ya Huduma';
	@override String get refundRequest => 'Ombi la Marejesho';
	@override String get withdrawRequest => 'Ombi la Kutoa Pesa';
	@override String get myProperty => 'Mali Yangu';
	@override String get myRent => 'Kodi Yangu';
	@override String get wishlist => 'Orodha ya Matamanio';
	@override String get properties => 'Mali';
	@override String get allProperties => 'Mali Zote';
	@override String get totalPropery => 'Jumla ya Mali';
	@override String get occupied => 'Imekaliwa';
	@override String get vacant => 'Wazi';
	@override String get accounting => 'Uhasibu';
	@override String get totalIncome => 'Jumla ya Mapato';
	@override String get totalExpense => 'Jumla ya Gharama';
	@override String get currentBalance => 'Salio la Sasa';
	@override String get totalWithdrawal => 'Jumla (Kutoa Pesa)';
	@override String get totalProperties => 'Jumla ya Mali';
	@override String get totalTenant => 'Jumla ya Mpangaji';
	@override String get totalRentPaid => 'Jumla ya Kodi Iliyolipwa';
	@override String get totalRentDue => 'Jumla ya Kodi Inayodaiwa';
	@override String get totalApplication => 'Jumla ya Maombi';
	@override String get pendingApplication => 'Maombi Yanayosubiri';
	@override String get processingApplication => 'Maombi Yanayoshughulikiwa';
	@override String get approveApplication => 'Idhinisha Maombi';
	@override String get rejectApplication => 'Kataa Maombi';
	@override String get maintenanceCost => 'Gharama ya Matengenezo';
	@override String get transactionSummary => 'Muhtasari wa Muamala';
	@override String get maintenanceRequest => 'Ombi la Matengenezo';
	@override String get notifications => 'Arifa';
	@override String get myProperties => 'Mali Zangu';
	@override String get recommendationProperties => 'Mali Zinazopendekezwa';
	@override String get laborList => 'Orodha ya Kazi';
	@override String get addLabor => 'Ongeza Kazi';
	@override String get laborDetails => 'Maelezo ya Kazi';
	@override String get laborSalary => 'Mshahara wa Kazi';
	@override String get editLabor => 'Hariri Kazi';
	@override String get addNewLabor => 'Ongeza Kazi Mpya';
	@override String get enterAmount => 'Weka Kiasi';
	@override String get maintenanceDetails => 'Maelezo ya Matengenezo';
	@override String get laborName => 'Jina la Kazi';
	@override String get comment => 'Maoni';
	@override String get image => 'Picha';
	@override String get complete => 'Kamilisha';
	@override String get details => 'Maelezo';
	@override String get title => 'Kichwa';
	@override String get date => 'Tarehe';
	@override String get reason => 'Sababu';
	@override String get edit => 'Hariri';
	@override String get property => 'Mali';
	@override String get completeYourProfile => 'Kamilisha Profaili Yako';
	@override String get profileImage => 'Picha ya Profaili';
	@override String get imagePickHint => 'Picha ya JPEG & PNG pekee yenye ukubwa wa juu wa pikseli 120x120.';
	@override String get invoiceId => 'Kitambulisho cha Ankara';
	@override String get depositAmount => 'Kiasi cha Amana';
	@override String get landlordPhone => 'Simu ya Mwenye Nyumba';
	@override String get rentalAdvance => 'Kodi (Mapema)';
	@override String get totalAmount => 'Jumla ya Kiasi';
	@override String get rentAmount => 'Kiasi cha Kodi';
	@override String get adminCharge => 'Malipo ya Utawala';
	@override String get editAccount => 'Hariri Akaunti';
	@override String get addNewAccount => 'Ongeza Akaunti Mpya';
	@override String get transactionId => 'Kitambulisho cha Muamala';
	@override String get transactionType => 'Aina ya Muamala';
	@override String get requestDate => 'Tarehe ya Ombi';
	@override String get amount => 'Kiasi';
	@override String get fee => 'Ada';
	@override String get paymentStatus => 'Hali ya Malipo';
	@override String get generatedTime => 'Wakati Uliotolewa';
	@override TextSpan systemGeneratedReportHint({required InlineSpan appName}) => TextSpan(children: [
		const TextSpan(text: 'Hii ni ripoti iliyotolewa na mfumo wa '),
		appName,
	]);
	@override String get withdrawHistory => 'Historia ya Kutoa Pesa';
	@override String get history => 'Historia';
	@override String get withdrawAmount => 'Kiasi cha Kutoa Pesa';
	@override String get availableBalance => 'Salio Lililopo';
	@override String get withdrawCharge => 'Malipo ya Kutoa Pesa';
	@override String get paymentMethod => 'Njia ya Malipo';
	@override String get requestSendSuccess => 'Ombi limetumwa kwa ufanisi!';
	@override String get paymentReceiptSubmitSuccess => 'Stakabadhi ya malipo imewasilishwa kwa ufanisi.';
	@override String get refundReason => 'Sababu ya Marejesho';
	@override String get note => 'Kumbuka';
	@override String get refundReceiveSuccess => 'Marejesho yamepokelewa kwa ufanisi.';
	@override String get downloadPaymentReceipt => 'Pakua Stakabadhi ya Malipo';
	@override String get invoice => 'Ankara';
	@override String get selectPropertyToSeeInvoice => 'Chagua mali ili kuona namba ya ankara...';
	@override String get bankAccName => 'Jina la Akaunti ya Benki';
	@override String get bankName => 'Jina la Benki';
	@override String get bankAccNum => 'Namba ya Akaunti ya Benki';
	@override String get thankYou => 'Asante!';
	@override String get basicInfo => 'Taarifa za Msingi';
	@override String get descriptionPricing => 'Maelezo & Bei';
	@override String get contact => 'Mawasiliano';
	@override String get photos => 'Picha';
	@override String get successfullySubmitted => 'Imewasilishwa kwa ufanisi!';
	@override String get editProperty => 'Hariri Mali';
	@override String get addNewProperty => 'Ongeza Mali Mpya';
	@override String get propertyManageRequestSuccess => 'Tangazo lako limewasilishwa kwa ajili ya ukaguzi.';
	@override String get postAnotherProperty => 'Tuma Mali Nyingine';
	@override String get browseYourProperty => 'Vinjari Mali Yako';
	@override TextSpan stepIndicator({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [
		const TextSpan(text: 'Hatua '),
		step,
		const TextSpan(text: ' kati ya '),
		totalSteps,
	]);
	@override String get whatWouldYouLikeToPost => 'Ungependa Kutuma Nini?';
	@override String get category => 'Kategoria';
	@override String get invalidCategory => 'Kategoria Batili';
	@override String get unitNumber => 'Namba ya Sehemu';
	@override String get sqft => 'sq.ft.';
	@override String get propertySizeMustBeGreaterThan0 => 'Ukubwa wa mali unapaswa kuwa mkubwa kuliko sifuri';
	@override String get whatAreTheFacility => 'Ni vifaa gani vipo?';
	@override String get whatAreTheAmenity => 'Ni huduma gani zipo?';
	@override String get parkingLot => 'Eneo la Kuegesha Magari';
	@override String get houseType => 'Aina ya Nyumba';
	@override String get value => 'Thamani';
	@override String get unitLotSize => 'Ukubwa wa Sehemu / Kiwanja';
	@override String get landSize => 'Ukubwa wa Ardhi';
	@override String get acres => 'ekari';
	@override String get roomSize => 'Ukubwa wa Chumba';
	@override String get askTenantPreference => 'Upendeleo wako wa mpangaji ni upi?';
	@override String get couple => 'Wanandoa';
	@override String describeTheProperty({required String propertyType}) => 'Elezea ${propertyType}';
	@override String get adTitle => 'Kichwa cha Tangazo';
	@override String get minimumRentalPeriod => 'Kipindi cha Chini cha Kodi';
	@override String get whatsappNumber => '${_root.common.whatsapp} Namba';
	@override String get hideOrDisplayEmail => 'Ficha au onyesha anwani ya barua pepe';
	@override String thankYouForPostingProperty({required String appName}) => 'Asante kwa kutuma kwenye ${appName}!';
	@override String get propertyList => 'Orodha ya Mali';
	@override String get newInviteRent => 'Mwaliko Mpya wa Kodi';
	@override String get rentAgreement => 'Mkataba wa Kodi';
	@override String get rentDetails => 'Maelezo ya Kodi';
	@override TextSpan landlordRentInvitationPendingNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Kumbuka: '),
		note('Tafadhali subiri mpangaji akubali mwaliko.'),
	]);
	@override String get rent => 'Kodi';
	@override String get editTenant => 'Hariri Mpangaji';
	@override String get addNewTenant => 'Ongeza Mpangaji Mpya';
	@override String get shareInstallLink => 'Shiriki Kiungo cha Kusakinisha';
	@override String get tenantList => 'Orodha ya Wapangaji';
	@override String get editMaintenanceRequest => 'Hariri Ombi la Matengenezo';
	@override String get addNewMaintenance => 'Ongeza Matengenezo Mapya';
	@override String get landlordId => 'Kitambulisho cha Mwenye Nyumba';
	@override TextSpan tenantAgrementUnderReviewNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Kumbuka '),
		note('Mkataba wako unakaguliwa. Tafadhali subiri hadi mwenye nyumba aruhusu kodi yako.'),
	]);
	@override String get editReview => 'Hariri Tathmini';
	@override String get writeAReview => 'Andika tathmini';
	@override String get selectRating => 'Chagua Ukadiriaji';
	@override String get enterYourOpinion => 'Weka Maoni Yako';
	@override String get askToEnterReviewMsg => 'Tafadhali weka ujumbe wa tathmini';
	@override String get pressBackAgainToExit => 'Bonyeza tena kurudi nyuma ili kutoka.';
	@override String get selectPaymentMethod => 'Chagua Njia ya Malipo';
	@override String get filter => 'Chuja';
	@override String get perMonth => '/Mwezi 1';
	@override String searchHintWithAppName({required String appName}) => 'Tafuta chochote katika ${appName}...';
	@override String get propertyInfo => 'Taarifa za Mali';
	@override String get units => 'Sehemu';
	@override String get depositPeriod => 'Kipindi cha Amana';
	@override String get facilitiesList => 'Orodha ya Vifaa';
	@override String get facility => 'Kifaa';
	@override String get amenity => 'Huduma';
	@override String get amenitiesList => 'Orodha ya Huduma';
	@override String get addNewFacility => 'Ongeza Kifaa Kipya';
	@override String get editFacility => 'Hariri Kifaa';
	@override String get facilityName => 'Jina la Kifaa';
	@override String get amenityName => 'Jina la Huduma';
	@override String get addNewAmenity => 'Ongeza Huduma Mpya';
	@override String get editAmenity => 'Hariri Huduma';
	@override String get family => 'Familia';
	@override String get lateFee => 'Ada ya Kuchelewa';
	@override String get lateFeeAfterDays => '${_root.common.lateFee} Baada ya (Siku)';
	@override String propertyPricing({required String propertyType}) => 'Bei ya ${propertyType}';
	@override String get thankYouSoMuchYouHaveJustPublishedYourProperty => 'Asante sana umemaliza kuchapisha mali yako';
	@override String get titleAndDescription => 'Kichwa na Maelezo';
	@override String get rentPricing => 'Bei ya Kodi';
	@override String get step => 'Hatua';
	@override String get of => 'KATI YA';
	@override String get pricing => 'Bei';
	@override String get sameRentForAllUnit => 'Kodi sawa kwa sehemu zote';
	@override String get unit => 'sehemu';
	@override String get pleaseSelectAnUnitFirst => 'Tafadhali chagua sehemu kwanza.';
	@override String get saleAmount => 'Kiasi cha Uuzaji';
	@override String get selectCategory => 'Chagua Kategoria';
	@override String get pleaseSelectACategory => 'Tafadhali chagua kategoria';
	@override String get pleaseEnterAdTitle => 'Tafadhali weka kichwa cha tangazo';
	@override String get addCoverPhoto => 'Ongeza Picha ya Jalada';
	@override String get findAProperty => 'Tafuta mali';
	@override String get categories => 'Kategoria';
	@override String get recmmendedProperties => 'Mali Zinazopendekezwa';
	@override String get recentSearch => 'Utafutaji wa Hivi Karibuni';
	@override String get pleaseEnterYourAccountNumber => 'Tafadhali weka namba ya akaunti yako.';
	@override String get pleaseSelectALanguageToContinue => 'Tafadhali chagua lugha ili kuendelea.';
	@override String get subscribe => 'Jisajili';
	@override String get noFacilitiesFound => 'Hakuna vifaa vilivyopatikana!';
	@override String get invalidLaborDetailsPleaseTryAgain => 'Maelezo ya kazi si sahihi, tafadhali jaribu tena';
	@override String get maintenanceWork => 'Kazi ya matengenezo';
	@override String get selectLabor => 'Chagua Kazi';
	@override String get enterMaintenanceCost => 'Weka gharama ya matengenezo';
	@override String get pleaseEnterMaintenanceCost => 'Tafadhali weka gharama ya matengenezo';
	@override String get writeComment => 'Andika maoni';
	@override String get maintenancePending => 'Matengenezo Yanayosubiri';
	@override String get yourEarnings => 'Mapato Yako';
	@override String get totalPaid => 'Jumla Iliyolipwa';
	@override String get linkANewBankAccount => 'Unganisha akaunti mpya ya benki';
	@override String get payoutRequest => 'Ombi la Malipo';
}

// Path: exceptions
class _Translations$exceptions$sw implements Translations$exceptions$en {
	_Translations$exceptions$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get somethingWentWrong => 'Kuna kitu kimekosea, tafadhali jaribu tena';
	@override String get noNidPassport => 'Hakuna picha ya NID/Pasipoti iliyotolewa.';
	@override String get noRentPropertyFound => 'Hakuna mali ya kukodi iliyopatikana kwa mpangaji huyu.';
	@override String get noPropertyFoundWithKeyWord => 'Hakuna mali iliyopatikana!\nTafadhali jaribu na maneno tofauti';
	@override String get noSubscriptionFoundRefreshPage => 'Hakuna mpango wa usajili uliopatikana!\nTafadhali onyesha upya ukurasa na ujaribu tena.';
	@override String invalidApiDataRefreshPage({required String dataType}) => 'Maelezo ya ${dataType} si sahihi! Tafadhali onyesha upya ukurasa na ujaribu tena.';
	@override String get invalidDownloadUrl => 'Kiungo cha kupakua si sahihi!';
	@override String failedToSaveFile({required String error}) => 'Imeshindwa kuhifadhi faili! ${error}';
	@override String errorOpeningFile({required String error}) => 'Kuna kosa katika kufungua faili! ${error}';
	@override String get noVehicleInfoProvided => 'Hakuna taarifa za gari zilizotolewa.';
	@override String get yourApplicationRejected => 'Ombi Lako limekataliwa';
	@override late final _Translations$exceptions$noApplicationFoundHint$sw noApplicationFoundHint = _Translations$exceptions$noApplicationFoundHint$sw._(_root);
	@override late final _Translations$exceptions$noPropertyFoundHint$sw noPropertyFoundHint = _Translations$exceptions$noPropertyFoundHint$sw._(_root);
	@override String get noImageProvided => 'Hakuna Picha Iliyotolewa';
	@override late final _Translations$exceptions$noStatusMaintenantFound$sw noStatusMaintenantFound = _Translations$exceptions$noStatusMaintenantFound$sw._(_root);
	@override String get noDepositFound => 'Hakuna amana ya usalama iliyopatikana!\nUnaweza kuona amana za usalama zitakapopatikana';
	@override String get noRentPaymentFound => 'Hakuna malipo ya kodi yaliyopatikana!\nUnaweza kuona malipo ya kodi yanapopatikana';
	@override String get transactionSummaryApiException => 'Imeshindwa kupata muhtasari wa muamala.';
	@override String get noWithdrawRequestFound => 'Hakuna ombi lililopatikana!\nTafadhali jaribu kuunda ombi la kutoa pesa ili kuona hapa.';
	@override String get withdrawRequestNotApproved => 'Ombi hili la kutoa pesa halijaidhinishwa!.';
	@override String get nonZeroError => 'Tafadhali weka kiasi halali zaidi ya sifuri.';
	@override String minAmountError({required String minValue}) => 'Kiasi lazima kiwe angalau ${minValue}.';
	@override String maxAmountError({required String maxValue}) => 'Kiasi lazima kisizidi ${maxValue}.';
	@override String get selectPaymentMethodHint => 'Tafadhali chagua njia ya malipo kwanza.';
	@override late final _Translations$exceptions$noStatusRefundReqFound$sw noStatusRefundReqFound = _Translations$exceptions$noStatusRefundReqFound$sw._(_root);
	@override late final _Translations$exceptions$refundRequestHint$sw refundRequestHint = _Translations$exceptions$refundRequestHint$sw._(_root);
	@override String oneToTenRequiredField({required String value}) => 'Tafadhali chagua idadi ya ${value}';
	@override String get invalidDateRange => 'Kiwango cha tarehe si sahihi.';
	@override String valueMustBeGreaterThanZero({required String value}) => '${value} lazima iwe kubwa kuliko sifuri.';
	@override late final _Translations$exceptions$editProperty$sw editProperty = _Translations$exceptions$editProperty$sw._(_root);
	@override late final _Translations$exceptions$rentInvitation$sw rentInvitation = _Translations$exceptions$rentInvitation$sw._(_root);
	@override String get notenantFoundList => 'Hakuna wapangaji!\nTafadhali jaribu kuongeza mpangaji ili kuona hapa.';
	@override String get noFeaturesProvided => 'Hakuna vipengele vilivyotolewa.';
	@override String get noNotificationFound => 'Hakuna arifa inayopatikana.\nUnaweza kuona arifa yako hapa itakapopatikana.';
	@override String get noFacilitiesFound => 'Hakuna vifaa vilivyopatikana.';
	@override String get noAmenitiesFound => 'Hakuna huduma zilizopatikana!';
	@override String get noLaborFound => 'Hakuna kazi iliyopatikana\nTafadhali jaribu tena baadaye.';
	@override String get areYouSureYouWantToRemoveThisUnit => 'Una uhakika unataka kuondoa sehemu hii?';
}

// Path: prompt
class _Translations$prompt$sw implements Translations$prompt$en {
	_Translations$prompt$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$logout$sw logout = _Translations$prompt$logout$sw._(_root);
	@override late final _Translations$prompt$application$sw application = _Translations$prompt$application$sw._(_root);
	@override late final _Translations$prompt$labor$sw labor = _Translations$prompt$labor$sw._(_root);
	@override late final _Translations$prompt$maintenanceRequest$sw maintenanceRequest = _Translations$prompt$maintenanceRequest$sw._(_root);
	@override late final _Translations$prompt$withdrawMethod$sw withdrawMethod = _Translations$prompt$withdrawMethod$sw._(_root);
	@override late final _Translations$prompt$unsavedChanges$sw unsavedChanges = _Translations$prompt$unsavedChanges$sw._(_root);
	@override late final _Translations$prompt$property$sw property = _Translations$prompt$property$sw._(_root);
	@override late final _Translations$prompt$rentInvitation$sw rentInvitation = _Translations$prompt$rentInvitation$sw._(_root);
	@override late final _Translations$prompt$sessionExpired$sw sessionExpired = _Translations$prompt$sessionExpired$sw._(_root);
	@override late final _Translations$prompt$noInternet$sw noInternet = _Translations$prompt$noInternet$sw._(_root);
	@override late final _Translations$prompt$permissionHandler$sw permissionHandler = _Translations$prompt$permissionHandler$sw._(_root);
	@override late final _Translations$prompt$imagePicker$sw imagePicker = _Translations$prompt$imagePicker$sw._(_root);
	@override late final _Translations$prompt$verificationDialog$sw verificationDialog = _Translations$prompt$verificationDialog$sw._(_root);
	@override late final _Translations$prompt$notification$sw notification = _Translations$prompt$notification$sw._(_root);
	@override late final _Translations$prompt$genericDeletePrompt$sw genericDeletePrompt = _Translations$prompt$genericDeletePrompt$sw._(_root);
	@override late final _Translations$prompt$subscriptionModal$sw subscriptionModal = _Translations$prompt$subscriptionModal$sw._(_root);
}

// Path: form
class _Translations$form$sw implements Translations$form$en {
	_Translations$form$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$fullName$sw fullName = _Translations$form$fullName$sw._(_root);
	@override late final _Translations$form$email$sw email = _Translations$form$email$sw._(_root);
	@override late final _Translations$form$password$sw password = _Translations$form$password$sw._(_root);
	@override late final _Translations$form$confirmPassword$sw confirmPassword = _Translations$form$confirmPassword$sw._(_root);
	@override late final _Translations$form$mobileNumber$sw mobileNumber = _Translations$form$mobileNumber$sw._(_root);
	@override late final _Translations$form$address1$sw address1 = _Translations$form$address1$sw._(_root);
	@override late final _Translations$form$address2$sw address2 = _Translations$form$address2$sw._(_root);
	@override late final _Translations$form$postalCode$sw postalCode = _Translations$form$postalCode$sw._(_root);
	@override late final _Translations$form$city$sw city = _Translations$form$city$sw._(_root);
	@override late final _Translations$form$state$sw state = _Translations$form$state$sw._(_root);
	@override late final _Translations$form$country$sw country = _Translations$form$country$sw._(_root);
	@override late final _Translations$form$otp$sw otp = _Translations$form$otp$sw._(_root);
	@override late final _Translations$form$title$sw title = _Translations$form$title$sw._(_root);
	@override late final _Translations$form$date$sw date = _Translations$form$date$sw._(_root);
	@override late final _Translations$form$reason$sw reason = _Translations$form$reason$sw._(_root);
	@override late final _Translations$form$withdrawMethod$sw withdrawMethod = _Translations$form$withdrawMethod$sw._(_root);
	@override late final _Translations$form$fileField$sw fileField = _Translations$form$fileField$sw._(_root);
	@override late final _Translations$form$note$sw note = _Translations$form$note$sw._(_root);
	@override late final _Translations$form$gender$sw gender = _Translations$form$gender$sw._(_root);
	@override late final _Translations$form$anyField$sw anyField = _Translations$form$anyField$sw._(_root);
	@override late final _Translations$form$anyDropdown$sw anyDropdown = _Translations$form$anyDropdown$sw._(_root);
}

// Path: action
class _Translations$action$sw implements Translations$action$en {
	_Translations$action$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get next => 'Inayofuata';
	@override String get getStarted => 'Anza';
	@override String get skip => 'Ruka';
	@override String get select => 'Chagua';
	@override String get save => 'Hifadhi';
	@override String get signIn => 'Ingia';
	@override String get signUp => 'Jisajili';
	@override String get kContinue => 'Endelea';
	@override String get clearAll => 'Futa Zote';
	@override String get cancelRenting => _root.common.cancelRenting;
	@override String get send => 'Tuma';
	@override String get pay => 'Lipa';
	@override String get remove => 'Ondoa';
	@override String get goBack => 'Rudi Nyuma';
	@override String get buyNow => 'Nunua Sasa';
	@override String get no => 'Hapana';
	@override String get open => 'Fungua';
	@override String get addProperty => 'Ongeza Mali';
	@override String get process => 'Shughulikia';
	@override String get approve => 'Idhinisha';
	@override String get reject => 'Kataa';
	@override String get viewRent => 'Angalia Kodi';
	@override String get openNavigationMenu => 'Fungua menyu ya kusogeza';
	@override String get seeAll => 'Angalia Zote';
	@override String get update => 'Sasisha';
	@override String get printTransaction => 'Chapisha Muamala';
	@override String get payoutRequest => 'Ombi la Malipo';
	@override String get addNew => '+ Ongeza Mpya';
	@override String get sendRequest => 'Tuma Ombi';
	@override String get print => 'Chapisha';
	@override String get requestForRefund => 'Ombi la Marejesho';
	@override String get previous => 'Iliyotangulia';
	@override String get delete => 'Futa';
	@override String get applyProperty => 'Ombea Mali';
	@override String get viewApplication => 'Angalia Maombi';
	@override String get inviteTenant => 'Mwaliko wa Mpangaji';
	@override String get inviteRent => 'Mwaliko wa Kodi';
	@override String get cancel => 'Ghairi';
	@override String get accept => 'Kubali';
	@override String get submit => 'Wasilisha';
	@override String get yes => 'Ndio';
	@override String get okay => 'Sawa';
	@override String get confirm => 'Thibitisha';
	@override String get apply => 'Tuma';
	@override String get reset => 'Weka Upya';
	@override String get retry => 'Jaribu Tena';
	@override String get viewAll => 'Angalia Zote';
	@override String get addMore => 'Ongeza Zaidi';
	@override String get done => 'Kamilika';
}

// Path: pages
class _Translations$pages$sw implements Translations$pages$en {
	_Translations$pages$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$language$sw language = _Translations$pages$language$sw._(_root);
	@override late final _Translations$pages$onboard$sw onboard = _Translations$pages$onboard$sw._(_root);
	@override late final _Translations$pages$signIn$sw signIn = _Translations$pages$signIn$sw._(_root);
	@override late final _Translations$pages$forgotPassword$sw forgotPassword = _Translations$pages$forgotPassword$sw._(_root);
	@override late final _Translations$pages$otpVerification$sw otpVerification = _Translations$pages$otpVerification$sw._(_root);
	@override late final _Translations$pages$resetPassword$sw resetPassword = _Translations$pages$resetPassword$sw._(_root);
	@override late final _Translations$pages$signUp$sw signUp = _Translations$pages$signUp$sw._(_root);
	@override late final _Translations$pages$welcome$sw welcome = _Translations$pages$welcome$sw._(_root);
	@override late final _Translations$pages$aboutUs$sw aboutUs = _Translations$pages$aboutUs$sw._(_root);
	@override late final _Translations$pages$termsAndConditions$sw termsAndConditions = _Translations$pages$termsAndConditions$sw._(_root);
	@override late final _Translations$pages$notificationList$sw notificationList = _Translations$pages$notificationList$sw._(_root);
	@override late final _Translations$pages$contactUs$sw contactUs = _Translations$pages$contactUs$sw._(_root);
	@override late final _Translations$pages$cancelRenting$sw cancelRenting = _Translations$pages$cancelRenting$sw._(_root);
	@override late final _Translations$pages$invoiceDetails$sw invoiceDetails = _Translations$pages$invoiceDetails$sw._(_root);
	@override late final _Translations$pages$offlinePayment$sw offlinePayment = _Translations$pages$offlinePayment$sw._(_root);
	@override late final _Translations$pages$paymentStatus$sw paymentStatus = _Translations$pages$paymentStatus$sw._(_root);
	@override late final _Translations$pages$propertyDetails$sw propertyDetails = _Translations$pages$propertyDetails$sw._(_root);
	@override late final _Translations$pages$search$sw search = _Translations$pages$search$sw._(_root);
	@override late final _Translations$pages$subscriptionPlan$sw subscriptionPlan = _Translations$pages$subscriptionPlan$sw._(_root);
	@override late final _Translations$pages$landlordMaintenanceReport$sw landlordMaintenanceReport = _Translations$pages$landlordMaintenanceReport$sw._(_root);
}

// Path: enums
class _Translations$enums$sw implements Translations$enums$en {
	_Translations$enums$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override late final _Translations$enums$propertyStatus$sw propertyStatus = _Translations$enums$propertyStatus$sw._(_root);
	@override late final _Translations$enums$propertyType$sw propertyType = _Translations$enums$propertyType$sw._(_root);
	@override late final _Translations$enums$propertyCategory$sw propertyCategory = _Translations$enums$propertyCategory$sw._(_root);
	@override late final _Translations$enums$applicationStatus$sw applicationStatus = _Translations$enums$applicationStatus$sw._(_root);
	@override late final _Translations$enums$myRentStatus$sw myRentStatus = _Translations$enums$myRentStatus$sw._(_root);
	@override late final _Translations$enums$maintenanceStatus$sw maintenanceStatus = _Translations$enums$maintenanceStatus$sw._(_root);
	@override late final _Translations$enums$tenantProfileType$sw tenantProfileType = _Translations$enums$tenantProfileType$sw._(_root);
	@override late final _Translations$enums$tenantType$sw tenantType = _Translations$enums$tenantType$sw._(_root);
	@override late final _Translations$enums$paymentStatus$sw paymentStatus = _Translations$enums$paymentStatus$sw._(_root);
	@override late final _Translations$enums$paymentOptions$sw paymentOptions = _Translations$enums$paymentOptions$sw._(_root);
	@override late final _Translations$enums$paymentType$sw paymentType = _Translations$enums$paymentType$sw._(_root);
	@override late final _Translations$enums$gender$sw gender = _Translations$enums$gender$sw._(_root);
	@override late final _Translations$enums$ecRelation$sw ecRelation = _Translations$enums$ecRelation$sw._(_root);
	@override late final _Translations$enums$vehicleType$sw vehicleType = _Translations$enums$vehicleType$sw._(_root);
	@override late final _Translations$enums$sortBy$sw sortBy = _Translations$enums$sortBy$sw._(_root);
	@override late final _Translations$enums$residentialType$sw residentialType = _Translations$enums$residentialType$sw._(_root);
	@override late final _Translations$enums$floorRange$sw floorRange = _Translations$enums$floorRange$sw._(_root);
	@override late final _Translations$enums$furnishings$sw furnishings = _Translations$enums$furnishings$sw._(_root);
	@override late final _Translations$enums$commercialPropertyType$sw commercialPropertyType = _Translations$enums$commercialPropertyType$sw._(_root);
	@override late final _Translations$enums$landPropertyType$sw landPropertyType = _Translations$enums$landPropertyType$sw._(_root);
	@override late final _Translations$enums$minimumRentalPeriod$sw minimumRentalPeriod = _Translations$enums$minimumRentalPeriod$sw._(_root);
	@override late final _Translations$enums$dropdownDateFilter$sw dropdownDateFilter = _Translations$enums$dropdownDateFilter$sw._(_root);
	@override late final _Translations$enums$bungalowType$sw bungalowType = _Translations$enums$bungalowType$sw._(_root);
}

// Path: common.nomineeMobile
class _Translations$common$nomineeMobile$sw implements Translations$common$nomineeMobile$en {
	_Translations$common$nomineeMobile$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get short => '${_root.common.nominee} Namba ya Simu ya Mkononi (Mo. No.)';
	@override String get full => '${_root.common.nominee} ${_root.common.mobileNumber}';
}

// Path: common.vehiclesInfo
class _Translations$common$vehiclesInfo$sw implements Translations$common$vehiclesInfo$en {
	_Translations$common$vehiclesInfo$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get plain => 'Maelezo ya Magari';
	@override String get optional => 'Maelezo ya Magari (${_root.common.optional})';
}

// Path: common.vehicleRegistrationNo
class _Translations$common$vehicleRegistrationNo$sw implements Translations$common$vehicleRegistrationNo$en {
	_Translations$common$vehicleRegistrationNo$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get normal => 'Namba ya Usajili wa Gari';
	@override String get short => 'Namba ya Usajili';
	@override String get alt => 'Namba ya Bamba';
}

// Path: exceptions.noApplicationFoundHint
class _Translations$exceptions$noApplicationFoundHint$sw implements Translations$exceptions$noApplicationFoundHint$en {
	_Translations$exceptions$noApplicationFoundHint$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String template({required String subject}) => 'Hakuna ombi lililopatikana!\n${subject} itaonyeshwa hapa itakapopatikana.';
	@override late final _Translations$exceptions$noApplicationFoundHint$subjects$sw subjects = _Translations$exceptions$noApplicationFoundHint$subjects$sw._(_root);
}

// Path: exceptions.noPropertyFoundHint
class _Translations$exceptions$noPropertyFoundHint$sw implements Translations$exceptions$noPropertyFoundHint$en {
	_Translations$exceptions$noPropertyFoundHint$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get landlordHome => 'Hakuna mali iliyopatikana!\nTafadhali jaribu kuongeza mali ili kuona hapa.';
	@override String get tenantRecommended => 'Hakuna Mali Zilizopendekezwa zilizopatikana\nTafadhali jaribu tena baadaye.';
	@override String get tenantAllProperty => 'Mali hazipatikani\nTafadhali jaribu tena baadaye.';
}

// Path: exceptions.noStatusMaintenantFound
class _Translations$exceptions$noStatusMaintenantFound$sw implements Translations$exceptions$noStatusMaintenantFound$en {
	_Translations$exceptions$noStatusMaintenantFound$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Hakuna matengenezo ya ${status} yaliyopatikana.';
	@override String get tenant => 'Hakuna matengenezo yaliyopatikana! Unaweza kuunda ombi la matengenezo ili kuona hapa.';
}

// Path: exceptions.noStatusRefundReqFound
class _Translations$exceptions$noStatusRefundReqFound$sw implements Translations$exceptions$noStatusRefundReqFound$en {
	_Translations$exceptions$noStatusRefundReqFound$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Hakuna ombi la marejesho ya ${status} lililopatikana!\nUnaweza kuona ombi la marejesho hapa litakapopatikana.';
	@override String get tenant => 'Hakuna ombi la marejesho lililopatikana!\nUnaweza kuunda ombi la marejesho ili kuona hapa.';
}

// Path: exceptions.refundRequestHint
class _Translations$exceptions$refundRequestHint$sw implements Translations$exceptions$refundRequestHint$en {
	_Translations$exceptions$refundRequestHint$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get inTenantList => 'Mpangaji ataidhinisha marejesho atakapopata pesa kurudi';
	@override String get tenantReqSuccess => 'Tutakagua ombi la Marejesho & kulidhinisha ndani ya masaa 24.';
}

// Path: exceptions.editProperty
class _Translations$exceptions$editProperty$sw implements Translations$exceptions$editProperty$en {
	_Translations$exceptions$editProperty$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get rentalChange => 'Mali ya kukodisha inabadilika. Lazima iwe halali (inayofaa) kwa malipo ya kodi ya mwezi ujao tu.';
	@override String get deleteOnRent => 'Mali yako tayari imekodiwa na mpangaji. Haiwezi kufutwa hadi umwondoe mpangaji kwanza';
	@override String get alreayRented => 'Mali hii tayari imekodiwa. Tafadhali jaribu tena baadaye.\nAu unaweza kuwasiliana na mwenye nyumba kwa maelezo zaidi.';
}

// Path: exceptions.rentInvitation
class _Translations$exceptions$rentInvitation$sw implements Translations$exceptions$rentInvitation$en {
	_Translations$exceptions$rentInvitation$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get landlordNoRentInvitation => 'Hakuna mwaliko wa kodi uliopatikana!\nTafadhali jaribu kuunda mwaliko wa kodi ili kuona hapa.';
	@override String get tenantNoRentInvitation => 'Hakuna mwaliko wa kodi uliopatikana!\nUnaweza kuona mwaliko wa kodi hapa utakapopatikana.';
}

// Path: prompt.logout
class _Translations$prompt$logout$sw implements Translations$prompt$logout$en {
	_Translations$prompt$logout$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => _root.common.logout;
	@override String get message => 'Una uhakika wa kutoka?';
}

// Path: prompt.application
class _Translations$prompt$application$sw implements Translations$prompt$application$en {
	_Translations$prompt$application$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Kwa nini unakataa ombi hili?';
	@override late final _Translations$prompt$application$applicationSent$sw applicationSent = _Translations$prompt$application$applicationSent$sw._(_root);
}

// Path: prompt.labor
class _Translations$prompt$labor$sw implements Translations$prompt$labor$en {
	_Translations$prompt$labor$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$labor$delete$sw delete = _Translations$prompt$labor$delete$sw._(_root);
}

// Path: prompt.maintenanceRequest
class _Translations$prompt$maintenanceRequest$sw implements Translations$prompt$maintenanceRequest$en {
	_Translations$prompt$maintenanceRequest$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Kwa nini ombi hili linakataliwa?';
	@override String get processTitle => 'Una uhakika wa Kushughulikia ombi hili la Matengenezo?';
	@override String get completeTitle => 'Kazi imekamilika?';
}

// Path: prompt.withdrawMethod
class _Translations$prompt$withdrawMethod$sw implements Translations$prompt$withdrawMethod$en {
	_Translations$prompt$withdrawMethod$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get deleteTitle => 'Futa Njia ya Kutoa Pesa?';
	@override String get deleteDescription => 'Una uhakika wa kufuta njia hii ya kutoa pesa?';
}

// Path: prompt.unsavedChanges
class _Translations$prompt$unsavedChanges$sw implements Translations$prompt$unsavedChanges$en {
	_Translations$prompt$unsavedChanges$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Una uhakika wa kurudi nyuma?';
	@override String get message => 'Sehemu ambazo zimebadilishwa hazitahifadhiwa!';
}

// Path: prompt.property
class _Translations$prompt$property$sw implements Translations$prompt$property$en {
	_Translations$prompt$property$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$property$delete$sw delete = _Translations$prompt$property$delete$sw._(_root);
}

// Path: prompt.rentInvitation
class _Translations$prompt$rentInvitation$sw implements Translations$prompt$rentInvitation$en {
	_Translations$prompt$rentInvitation$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$rentInvitation$landlordApprove$sw landlordApprove = _Translations$prompt$rentInvitation$landlordApprove$sw._(_root);
	@override late final _Translations$prompt$rentInvitation$tenantAccept$sw tenantAccept = _Translations$prompt$rentInvitation$tenantAccept$sw._(_root);
}

// Path: prompt.sessionExpired
class _Translations$prompt$sessionExpired$sw implements Translations$prompt$sessionExpired$en {
	_Translations$prompt$sessionExpired$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kikao kimeisha muda wake';
	@override String get message => 'Kikao chako kimeisha muda wake. Tafadhali ingia tena';
	@override String get action => 'Ingia';
}

// Path: prompt.noInternet
class _Translations$prompt$noInternet$sw implements Translations$prompt$noInternet$en {
	_Translations$prompt$noInternet$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hakuna Muunganisho wa Mtandao';
	@override String get message => 'Tafadhali angalia muunganisho wako wa Wi-Fi au mtandao wa simu na ujaribu tena';
	@override String get action => 'Jaribu Tena';
}

// Path: prompt.permissionHandler
class _Translations$prompt$permissionHandler$sw implements Translations$prompt$permissionHandler$en {
	_Translations$prompt$permissionHandler$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ruhusa inahitajika!';
	@override String get message => 'Unahitaji kutoa ruhusa katika mipangilio ya programu. Ungependa kufungua mipangilio sasa?';
}

// Path: prompt.imagePicker
class _Translations$prompt$imagePicker$sw implements Translations$prompt$imagePicker$en {
	_Translations$prompt$imagePicker$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Chagua Chaguo';
	@override String get gallery => 'Matunzio';
	@override String get camera => 'Kamera';
}

// Path: prompt.verificationDialog
class _Translations$prompt$verificationDialog$sw implements Translations$prompt$verificationDialog$en {
	_Translations$prompt$verificationDialog$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Thibitisha Barua Pepe Yako';
	@override String get message => 'Tumetuma barua pepe ya msimbo wa uthibitisho';
	@override String messageWithEmail({required String? email}) => '${_root.prompt.verificationDialog.message} kwa ${email}';
}

// Path: prompt.notification
class _Translations$prompt$notification$sw implements Translations$prompt$notification$en {
	_Translations$prompt$notification$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get clearTitle => 'Futa arifa?';
	@override String get clearMessage => 'Una uhakika wa kufuta arifa zote?';
}

// Path: prompt.genericDeletePrompt
class _Translations$prompt$genericDeletePrompt$sw implements Translations$prompt$genericDeletePrompt$en {
	_Translations$prompt$genericDeletePrompt$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String title({required String item}) => 'Je, unataka kufuta ${item} hii';
}

// Path: prompt.subscriptionModal
class _Translations$prompt$subscriptionModal$sw implements Translations$prompt$subscriptionModal$en {
	_Translations$prompt$subscriptionModal$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Usajili umeisha muda!';
	@override String get message => 'Tafadhali jisajili ili kuendelea.';
}

// Path: form.fullName
class _Translations$form$fullName$sw implements Translations$form$fullName$en {
	_Translations$form$fullName$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.fullName;
	@override String get hint => 'Weka ${_root.common.fullName}';
	@override late final _Translations$form$fullName$errors$sw errors = _Translations$form$fullName$errors$sw._(_root);
}

// Path: form.email
class _Translations$form$email$sw implements Translations$form$email$en {
	_Translations$form$email$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.email;
	@override String get hint => 'Weka ${_root.common.email} yako';
	@override late final _Translations$form$email$errors$sw errors = _Translations$form$email$errors$sw._(_root);
}

// Path: form.password
class _Translations$form$password$sw implements Translations$form$password$en {
	_Translations$form$password$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.password;
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$password$errors$sw errors = _Translations$form$password$errors$sw._(_root);
}

// Path: form.confirmPassword
class _Translations$form$confirmPassword$sw implements Translations$form$confirmPassword$en {
	_Translations$form$confirmPassword$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get label => 'Thibitisha ${_root.common.password}';
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$confirmPassword$errors$sw errors = _Translations$form$confirmPassword$errors$sw._(_root);
}

// Path: form.mobileNumber
class _Translations$form$mobileNumber$sw implements Translations$form$mobileNumber$en {
	_Translations$form$mobileNumber$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.mobileNumber;
	@override String get hint => '(+60) 555-0123';
	@override late final _Translations$form$mobileNumber$errors$sw errors = _Translations$form$mobileNumber$errors$sw._(_root);
}

// Path: form.address1
class _Translations$form$address1$sw implements Translations$form$address1$en {
	_Translations$form$address1$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 1';
	@override String get hint => 'Namba ya nyumba na jina la barabara';
	@override late final _Translations$form$address1$errors$sw errors = _Translations$form$address1$errors$sw._(_root);
}

// Path: form.address2
class _Translations$form$address2$sw implements Translations$form$address2$en {
	_Translations$form$address2$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 2';
	@override String get hint => 'Ghorofa, seti, kitengo, n.k.';
	@override late final _Translations$form$address2$errors$sw errors = _Translations$form$address2$errors$sw._(_root);
}

// Path: form.postalCode
class _Translations$form$postalCode$sw implements Translations$form$postalCode$en {
	_Translations$form$postalCode$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.postalCode;
	@override String get hint => 'Weka ${_root.common.postalCode}';
	@override late final _Translations$form$postalCode$errors$sw errors = _Translations$form$postalCode$errors$sw._(_root);
}

// Path: form.city
class _Translations$form$city$sw implements Translations$form$city$en {
	_Translations$form$city$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.city;
	@override String get hint => 'Weka jina la ${_root.common.city}.';
	@override late final _Translations$form$city$errors$sw errors = _Translations$form$city$errors$sw._(_root);
}

// Path: form.state
class _Translations$form$state$sw implements Translations$form$state$en {
	_Translations$form$state$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.state;
	@override String get hint => 'Weka jina la ${_root.common.state}.';
	@override late final _Translations$form$state$errors$sw errors = _Translations$form$state$errors$sw._(_root);
}

// Path: form.country
class _Translations$form$country$sw implements Translations$form$country$en {
	_Translations$form$country$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.country;
	@override String get hint => 'Chagua ${_root.common.country}.';
	@override late final _Translations$form$country$errors$sw errors = _Translations$form$country$errors$sw._(_root);
}

// Path: form.otp
class _Translations$form$otp$sw implements Translations$form$otp$en {
	_Translations$form$otp$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$otp$errors$sw errors = _Translations$form$otp$errors$sw._(_root);
}

// Path: form.title
class _Translations$form$title$sw implements Translations$form$title$en {
	_Translations$form$title$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get label => 'Kichwa';
	@override String get hint => 'Weka kichwa';
	@override late final _Translations$form$title$errors$sw errors = _Translations$form$title$errors$sw._(_root);
}

// Path: form.date
class _Translations$form$date$sw implements Translations$form$date$en {
	_Translations$form$date$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Chagua ${_root.form.date.label(label: label)}';
	@override late final _Translations$form$date$errors$sw errors = _Translations$form$date$errors$sw._(_root);
}

// Path: form.reason
class _Translations$form$reason$sw implements Translations$form$reason$en {
	_Translations$form$reason$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get label => 'Sababu';
	@override String get hint => 'Weka sababu';
	@override late final _Translations$form$reason$errors$sw errors = _Translations$form$reason$errors$sw._(_root);
}

// Path: form.withdrawMethod
class _Translations$form$withdrawMethod$sw implements Translations$form$withdrawMethod$en {
	_Translations$form$withdrawMethod$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.withdrawMethod;
	@override String get hint => 'Chagua ${_root.common.withdrawMethod}';
	@override late final _Translations$form$withdrawMethod$errors$sw errors = _Translations$form$withdrawMethod$errors$sw._(_root);
}

// Path: form.fileField
class _Translations$form$fileField$sw implements Translations$form$fileField$en {
	_Translations$form$fileField$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Pakia ${label}';
	@override late final _Translations$form$fileField$errors$sw errors = _Translations$form$fileField$errors$sw._(_root);
}

// Path: form.note
class _Translations$form$note$sw implements Translations$form$note$en {
	_Translations$form$note$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String label({required String note}) => '${note}';
	@override String hint({required String note}) => 'Weka ${_root.form.note.label(note: note)}';
	@override late final _Translations$form$note$errors$sw errors = _Translations$form$note$errors$sw._(_root);
}

// Path: form.gender
class _Translations$form$gender$sw implements Translations$form$gender$en {
	_Translations$form$gender$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.gender;
	@override String get hint => 'Chagua ${_root.common.gender}';
	@override late final _Translations$form$gender$errors$sw errors = _Translations$form$gender$errors$sw._(_root);
}

// Path: form.anyField
class _Translations$form$anyField$sw implements Translations$form$anyField$en {
	_Translations$form$anyField$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Weka ${_root.form.anyField.label(label: label)}';
	@override late final _Translations$form$anyField$errors$sw errors = _Translations$form$anyField$errors$sw._(_root);
}

// Path: form.anyDropdown
class _Translations$form$anyDropdown$sw implements Translations$form$anyDropdown$en {
	_Translations$form$anyDropdown$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Chagua ${_root.form.anyDropdown.label(label: label)}';
	@override late final _Translations$form$anyDropdown$errors$sw errors = _Translations$form$anyDropdown$errors$sw._(_root);
}

// Path: pages.language
class _Translations$pages$language$sw implements Translations$pages$language$en {
	_Translations$pages$language$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => '${_root.action.select} ${_root.common.language}';
}

// Path: pages.onboard
class _Translations$pages$onboard$sw implements Translations$pages$onboard$en {
	_Translations$pages$onboard$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$sw onboardData = _Translations$pages$onboard$onboardData$sw._(_root);
}

// Path: pages.signIn
class _Translations$pages$signIn$sw implements Translations$pages$signIn$en {
	_Translations$pages$signIn$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Karibu Tena';
	@override String get subtitle => 'Ingia sasa ili uanze safari ya kushangaza.';
	@override late final _Translations$pages$signIn$extra$sw extra = _Translations$pages$signIn$extra$sw._(_root);
}

// Path: pages.forgotPassword
class _Translations$pages$forgotPassword$sw implements Translations$pages$forgotPassword$en {
	_Translations$pages$forgotPassword$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Umesahau nenosiri';
	@override String get subtitle => 'Weka anwani yako ya Barua Pepe ili kurejesha nenosiri lako.';
}

// Path: pages.otpVerification
class _Translations$pages$otpVerification$sw implements Translations$pages$otpVerification$en {
	_Translations$pages$otpVerification$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Uthibitisho';
	@override String subtitle({required String email}) => 'Pini ya tarakimu 6 imetumwa kwa anwani yako ya barua pepe. ${email}';
	@override late final _Translations$pages$otpVerification$extra$sw extra = _Translations$pages$otpVerification$extra$sw._(_root);
}

// Path: pages.resetPassword
class _Translations$pages$resetPassword$sw implements Translations$pages$resetPassword$en {
	_Translations$pages$resetPassword$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Weka upya nenosiri';
	@override String get subtitle => 'Weka upya nenosiri lako ili kurejesha na kuingia katika akaunti yako';
	@override late final _Translations$pages$resetPassword$extra$sw extra = _Translations$pages$resetPassword$extra$sw._(_root);
}

// Path: pages.signUp
class _Translations$pages$signUp$sw implements Translations$pages$signUp$en {
	_Translations$pages$signUp$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Fungua Akaunti';
	@override String get subtitle => 'Jisajili sasa ili uanze safari ya kushangaza';
	@override late final _Translations$pages$signUp$extra$sw extra = _Translations$pages$signUp$extra$sw._(_root);
}

// Path: pages.welcome
class _Translations$pages$welcome$sw implements Translations$pages$welcome$en {
	_Translations$pages$welcome$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Wewe ni nani?';
	@override String get subtitle => 'Tafadhali chagua chaguo hapa chini.';
	@override late final _Translations$pages$welcome$extra$sw extra = _Translations$pages$welcome$extra$sw._(_root);
}

// Path: pages.aboutUs
class _Translations$pages$aboutUs$sw implements Translations$pages$aboutUs$en {
	_Translations$pages$aboutUs$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.aboutUs;
}

// Path: pages.termsAndConditions
class _Translations$pages$termsAndConditions$sw implements Translations$pages$termsAndConditions$en {
	_Translations$pages$termsAndConditions$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.termsAndConditions;
}

// Path: pages.notificationList
class _Translations$pages$notificationList$sw implements Translations$pages$notificationList$en {
	_Translations$pages$notificationList$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Arifa';
}

// Path: pages.contactUs
class _Translations$pages$contactUs$sw implements Translations$pages$contactUs$en {
	_Translations$pages$contactUs$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.contactUs;
	@override late final _Translations$pages$contactUs$extra$sw extra = _Translations$pages$contactUs$extra$sw._(_root);
}

// Path: pages.cancelRenting
class _Translations$pages$cancelRenting$sw implements Translations$pages$cancelRenting$en {
	_Translations$pages$cancelRenting$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.cancelRenting;
	@override String get title => 'Kwa nini una ${_root.common.cancelRenting}?';
	@override late final _Translations$pages$cancelRenting$form$sw form = _Translations$pages$cancelRenting$form$sw._(_root);
}

// Path: pages.invoiceDetails
class _Translations$pages$invoiceDetails$sw implements Translations$pages$invoiceDetails$en {
	_Translations$pages$invoiceDetails$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.viewDetails;
}

// Path: pages.offlinePayment
class _Translations$pages$offlinePayment$sw implements Translations$pages$offlinePayment$en {
	_Translations$pages$offlinePayment$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Malipo ya Nje ya Mtandao';
	@override late final _Translations$pages$offlinePayment$form$sw form = _Translations$pages$offlinePayment$form$sw._(_root);
	@override late final _Translations$pages$offlinePayment$extra$sw extra = _Translations$pages$offlinePayment$extra$sw._(_root);
}

// Path: pages.paymentStatus
class _Translations$pages$paymentStatus$sw implements Translations$pages$paymentStatus$en {
	_Translations$pages$paymentStatus$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$paymentStatus$success$sw success = _Translations$pages$paymentStatus$success$sw._(_root);
	@override late final _Translations$pages$paymentStatus$fail$sw fail = _Translations$pages$paymentStatus$fail$sw._(_root);
}

// Path: pages.propertyDetails
class _Translations$pages$propertyDetails$sw implements Translations$pages$propertyDetails$en {
	_Translations$pages$propertyDetails$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$propertyDetails$extra$sw extra = _Translations$pages$propertyDetails$extra$sw._(_root);
}

// Path: pages.search
class _Translations$pages$search$sw implements Translations$pages$search$en {
	_Translations$pages$search$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Tafuta';
	@override late final _Translations$pages$search$extra$sw extra = _Translations$pages$search$extra$sw._(_root);
}

// Path: pages.subscriptionPlan
class _Translations$pages$subscriptionPlan$sw implements Translations$pages$subscriptionPlan$en {
	_Translations$pages$subscriptionPlan$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Chagua Mpango Wako';
	@override late final _Translations$pages$subscriptionPlan$extra$sw extra = _Translations$pages$subscriptionPlan$extra$sw._(_root);
}

// Path: pages.landlordMaintenanceReport
class _Translations$pages$landlordMaintenanceReport$sw implements Translations$pages$landlordMaintenanceReport$en {
	_Translations$pages$landlordMaintenanceReport$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override TextSpan totalMaintenanceCost({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Jumla ya Gharama ya Matengenezo: '),
		amount,
	]);
	@override String get maintenancePending => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}';
	@override String get maintenanceProcessing => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}';
	@override String get maintenanceCompleted => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}';
	@override String get maintenanceRejected => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}';
}

// Path: enums.propertyStatus
class _Translations$enums$propertyStatus$sw implements Translations$enums$propertyStatus$en {
	_Translations$enums$propertyStatus$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get allProperty => 'Mali Zote';
	@override String get pending => 'Inasubiri';
	@override String get active => 'Inatumika';
	@override String get inactive => 'Haifanyi kazi';
	@override String get rejected => 'Imekataliwa';
}

// Path: enums.propertyType
class _Translations$enums$propertyType$sw implements Translations$enums$propertyType$en {
	_Translations$enums$propertyType$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get rent => 'Kodi';
	@override String get sale => 'Uuzaji';
}

// Path: enums.propertyCategory
class _Translations$enums$propertyCategory$sw implements Translations$enums$propertyCategory$en {
	_Translations$enums$propertyCategory$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get apartment => 'Ghorofa';
	@override String get house => 'Nyumba';
	@override String get commercial => 'Biashara';
	@override String get land => 'Ardhi';
	@override String get room => 'Chumba';
	@override String get unitOrFlat => 'Sehemu / Fleti';
	@override String get bungalow => 'Bungalow';
	@override String get plot => 'Kiwanja';
}

// Path: enums.applicationStatus
class _Translations$enums$applicationStatus$sw implements Translations$enums$applicationStatus$en {
	_Translations$enums$applicationStatus$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get all => 'Zote';
	@override String get pending => 'Inasubiri';
	@override String get processing => 'Inashughulikiwa';
	@override String get approved => 'Imeidhinishwa';
	@override String get rejected => 'Imekataliwa';
}

// Path: enums.myRentStatus
class _Translations$enums$myRentStatus$sw implements Translations$enums$myRentStatus$en {
	_Translations$enums$myRentStatus$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get pending => 'Inasubiri';
	@override String get processing => 'Inashughulikiwa';
	@override String get active => 'Inatumika';
	@override String get expired => 'Imeisha Muda';
	@override String get cancelled => 'Imeghairiwa';
}

// Path: enums.maintenanceStatus
class _Translations$enums$maintenanceStatus$sw implements Translations$enums$maintenanceStatus$en {
	_Translations$enums$maintenanceStatus$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get pending => 'Inasubiri';
	@override String get processing => 'Inashughulikiwa';
	@override String get rejected => 'Imekataliwa';
	@override String get completed => 'Imekamilika';
}

// Path: enums.tenantProfileType
class _Translations$enums$tenantProfileType$sw implements Translations$enums$tenantProfileType$en {
	_Translations$enums$tenantProfileType$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get privateIndividual => 'Binafsi (Mtu Mmoja)';
	@override String get company => 'Kampuni';
}

// Path: enums.tenantType
class _Translations$enums$tenantType$sw implements Translations$enums$tenantType$en {
	_Translations$enums$tenantType$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get newTenant => 'Mpangaji Mpya';
	@override String get activeTenant => 'Mpangaji Anayefanya Kazi';
	@override String get expiredTenant => 'Mpangaji Aliyeisha Muda';
}

// Path: enums.paymentStatus
class _Translations$enums$paymentStatus$sw implements Translations$enums$paymentStatus$en {
	_Translations$enums$paymentStatus$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get all => 'Zote';
	@override String get pending => 'Inasubiri';
	@override String get paid => 'Imelipwa';
	@override String get unpaid => 'Haijalipwa';
	@override String get rejected => 'Imekataliwa';
	@override String get refund => 'Marejesho';
}

// Path: enums.paymentOptions
class _Translations$enums$paymentOptions$sw implements Translations$enums$paymentOptions$en {
	_Translations$enums$paymentOptions$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get onlinePayment => 'Malipo ya Mtandaoni';
	@override String get offlinePayment => 'Malipo ya Nje ya Mtandao';
}

// Path: enums.paymentType
class _Translations$enums$paymentType$sw implements Translations$enums$paymentType$en {
	_Translations$enums$paymentType$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get securityDeposit => 'Amana ya Usalama';
	@override String get rentPayment => 'Malipo ya Kodi';
	@override String get subscription => 'Usajili';
}

// Path: enums.gender
class _Translations$enums$gender$sw implements Translations$enums$gender$en {
	_Translations$enums$gender$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get male => 'Mwanamume';
	@override String get female => 'Mwanamke';
	@override String get other => 'Nyingine';
}

// Path: enums.ecRelation
class _Translations$enums$ecRelation$sw implements Translations$enums$ecRelation$en {
	_Translations$enums$ecRelation$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get wife => 'Mke';
	@override String get parent => 'Mzazi';
	@override String get friend => 'Rafiki';
	@override String get brother => 'Kaka';
	@override String get sister => 'Dada';
	@override String get child => 'Mtoto';
}

// Path: enums.vehicleType
class _Translations$enums$vehicleType$sw implements Translations$enums$vehicleType$en {
	_Translations$enums$vehicleType$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get car => 'Gari';
	@override String get motorcycles => 'Pikipiki';
	@override String get lorry => 'Lori';
}

// Path: enums.sortBy
class _Translations$enums$sortBy$sw implements Translations$enums$sortBy$en {
	_Translations$enums$sortBy$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get lowToHigh => 'Chini kwenda Juu';
	@override String get highToLow => 'Juu kwenda Chini';
}

// Path: enums.residentialType
class _Translations$enums$residentialType$sw implements Translations$enums$residentialType$en {
	_Translations$enums$residentialType$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get flat => 'Fleti';
	@override String get apartment => 'Ghorofa';
	@override String get condominium => 'Kondominiamu';
	@override String get serviceResidence => 'Makazi ya Huduma';
	@override String get studio => 'Studio';
	@override String get duplex => 'Duplex';
	@override String get townhouseCondo => 'Nyumba ya Mjini Kondomu';
	@override String get condo => 'Kondomu / Makazi ya Huduma / Penthouse';
	@override String get house => 'Nyumba';
	@override String get shoplot => 'Sehemu ya Duka';
	@override String get sharing => 'Kushiriki nyumba / Fleti';
	@override String get others => 'Nyingine';
}

// Path: enums.floorRange
class _Translations$enums$floorRange$sw implements Translations$enums$floorRange$en {
	_Translations$enums$floorRange$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get high => 'Juu';
	@override String get medium => 'Kati';
	@override String get low => 'Chini';
}

// Path: enums.furnishings
class _Translations$enums$furnishings$sw implements Translations$enums$furnishings$en {
	_Translations$enums$furnishings$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get fullyFurnished => 'Samani Kamili';
	@override String get partiallyFurnished => 'Samani Kiasi';
	@override String get notFurnished => 'Bila Samani';
}

// Path: enums.commercialPropertyType
class _Translations$enums$commercialPropertyType$sw implements Translations$enums$commercialPropertyType$en {
	_Translations$enums$commercialPropertyType$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get officeSpace => 'Eneo la Ofisi';
	@override String get retailSpace => 'Eneo la Rejareja';
	@override String get shopLot => 'Sehemu ya Duka';
	@override String get warehouseFactory => 'Ghala / Kiwanda';
	@override String get hotelResort => 'Hoteli / Mapumziko';
	@override String get sofo => 'Sofo';
	@override String get soho => 'Soho';
	@override String get sovo => 'Sovo';
	@override String get others => 'Nyingine';
}

// Path: enums.landPropertyType
class _Translations$enums$landPropertyType$sw implements Translations$enums$landPropertyType$en {
	_Translations$enums$landPropertyType$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get residential => 'Makazi';
	@override String get industrial => 'Viwanda';
	@override String get agricultural => 'Kilimo';
	@override String get commercial => 'Biashara';
	@override String get mixedDevelopment => 'Maendeleo Mchanganyiko';
	@override String get others => 'Nyingine';
}

// Path: enums.minimumRentalPeriod
class _Translations$enums$minimumRentalPeriod$sw implements Translations$enums$minimumRentalPeriod$en {
	_Translations$enums$minimumRentalPeriod$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get sixMonths => 'Miezi 6';
	@override String get oneYear => 'Mwaka 1';
	@override String get oneAndHalfYears => 'Miaka 1.5';
	@override String get twoYears => 'Miaka 2';
	@override String get twoAndHalfYears => 'Miaka 2.5';
}

// Path: enums.dropdownDateFilter
class _Translations$enums$dropdownDateFilter$sw implements Translations$enums$dropdownDateFilter$en {
	_Translations$enums$dropdownDateFilter$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get daily => 'Kila Siku';
	@override String get weekly => 'Kila Wiki';
	@override String get monthly => 'Kila Mwezi';
	@override String get yearly => 'Kila Mwaka';
	@override String get custom => 'Maalum';
}

// Path: enums.bungalowType
class _Translations$enums$bungalowType$sw implements Translations$enums$bungalowType$en {
	_Translations$enums$bungalowType$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get modern => 'Ya Kisasa';
	@override String get cottage => 'Kijumba';
	@override String get luxury => 'Anasa';
	@override String get ecoSmart => 'Eco / Smart';
	@override String get beachSide => 'Kando ya Pwani';
	@override String get others => 'Nyingine';
}

// Path: exceptions.noApplicationFoundHint.subjects
class _Translations$exceptions$noApplicationFoundHint$subjects$sw implements Translations$exceptions$noApplicationFoundHint$subjects$en {
	_Translations$exceptions$noApplicationFoundHint$subjects$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get tenant => 'Ombi lako';
	@override String get landlord => 'Ombi la mpangaji';
}

// Path: prompt.application.applicationSent
class _Translations$prompt$application$applicationSent$sw implements Translations$prompt$application$applicationSent$en {
	_Translations$prompt$application$applicationSent$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get successfully => 'Ombi limetumwa kwa ufanisi!';
	@override String get sucessDescription => 'Unaweza kuona ombi hili katika orodha yako ya maombi';
}

// Path: prompt.labor.delete
class _Translations$prompt$labor$delete$sw implements Translations$prompt$labor$delete$en {
	_Translations$prompt$labor$delete$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Futa Kazi?';
	@override String get description => 'Una uhakika wa kufuta kazi hii?';
}

// Path: prompt.property.delete
class _Translations$prompt$property$delete$sw implements Translations$prompt$property$delete$en {
	_Translations$prompt$property$delete$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Futa Mali?';
	@override String get message => 'Una uhakika wa kufuta mali hii?';
}

// Path: prompt.rentInvitation.landlordApprove
class _Translations$prompt$rentInvitation$landlordApprove$sw implements Translations$prompt$rentInvitation$landlordApprove$en {
	_Translations$prompt$rentInvitation$landlordApprove$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Una uhakika wa kuidhinisha kodi hii?';
	@override String get description => 'Hakikisha umepitia mkataba uliosainiwa na mpangaji.';
}

// Path: prompt.rentInvitation.tenantAccept
class _Translations$prompt$rentInvitation$tenantAccept$sw implements Translations$prompt$rentInvitation$tenantAccept$en {
	_Translations$prompt$rentInvitation$tenantAccept$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Una uhakika wa kukubali mwaliko huu?';
	@override String get description => 'Hakikisha umepakua faili ya mkataba ya pdf!';
}

// Path: form.fullName.errors
class _Translations$form$fullName$errors$sw implements Translations$form$fullName$errors$en {
	_Translations$form$fullName$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get required => 'Tafadhali weka ${_root.common.fullName} yako';
}

// Path: form.email.errors
class _Translations$form$email$errors$sw implements Translations$form$email$errors$en {
	_Translations$form$email$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get required => 'Tafadhali weka anwani yako ya ${_root.common.email}';
	@override String get invalid => '⦸ Barua Pepe Si Sahihi, Tafadhali Jaribu Tena';
}

// Path: form.password.errors
class _Translations$form$password$errors$sw implements Translations$form$password$errors$en {
	_Translations$form$password$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get required => 'Tafadhali weka ${_root.common.password} yako';
	@override String minLength({required Object count}) => 'Nenosiri lazima liwe na angalau herufi ${count}!';
}

// Path: form.confirmPassword.errors
class _Translations$form$confirmPassword$errors$sw implements Translations$form$confirmPassword$errors$en {
	_Translations$form$confirmPassword$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get required => 'Tafadhali weka ${_root.common.password} yako';
	@override String get notMatched => 'Thibitisha nenosiri hailingani!';
}

// Path: form.mobileNumber.errors
class _Translations$form$mobileNumber$errors$sw implements Translations$form$mobileNumber$errors$en {
	_Translations$form$mobileNumber$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get required => 'Tafadhali weka ${_root.common.mobileNumber} yako';
}

// Path: form.address1.errors
class _Translations$form$address1$errors$sw implements Translations$form$address1$errors$en {
	_Translations$form$address1$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get required => 'Tafadhali weka ${_root.form.address1.label} yako';
}

// Path: form.address2.errors
class _Translations$form$address2$errors$sw implements Translations$form$address2$errors$en {
	_Translations$form$address2$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get required => 'Tafadhali weka ${_root.form.address2.label} yako';
}

// Path: form.postalCode.errors
class _Translations$form$postalCode$errors$sw implements Translations$form$postalCode$errors$en {
	_Translations$form$postalCode$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get required => 'Tafadhali weka ${_root.common.postalCode} yako';
}

// Path: form.city.errors
class _Translations$form$city$errors$sw implements Translations$form$city$errors$en {
	_Translations$form$city$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get required => 'Tafadhali weka jina la ${_root.common.city} yako.';
}

// Path: form.state.errors
class _Translations$form$state$errors$sw implements Translations$form$state$errors$en {
	_Translations$form$state$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get required => 'Tafadhali weka jina la ${_root.common.state} yako.';
}

// Path: form.country.errors
class _Translations$form$country$errors$sw implements Translations$form$country$errors$en {
	_Translations$form$country$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get required => 'Tafadhali chagua ${_root.common.country} yako';
}

// Path: form.otp.errors
class _Translations$form$otp$errors$sw implements Translations$form$otp$errors$en {
	_Translations$form$otp$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get required => 'Tafadhali weka otp.';
	@override String get invalid => 'Tafadhali weka otp sahihi.';
}

// Path: form.title.errors
class _Translations$form$title$errors$sw implements Translations$form$title$errors$en {
	_Translations$form$title$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get required => 'Tafadhali weka kichwa';
}

// Path: form.date.errors
class _Translations$form$date$errors$sw implements Translations$form$date$errors$en {
	_Translations$form$date$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Tafadhali chagua ${_root.form.date.label(label: label)}';
}

// Path: form.reason.errors
class _Translations$form$reason$errors$sw implements Translations$form$reason$errors$en {
	_Translations$form$reason$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get required => 'Tafadhali weka sababu';
}

// Path: form.withdrawMethod.errors
class _Translations$form$withdrawMethod$errors$sw implements Translations$form$withdrawMethod$errors$en {
	_Translations$form$withdrawMethod$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get required => 'Tafadhali chagua ${_root.common.withdrawMethod}';
}

// Path: form.fileField.errors
class _Translations$form$fileField$errors$sw implements Translations$form$fileField$errors$en {
	_Translations$form$fileField$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Tafadhali chagua ${label}';
}

// Path: form.note.errors
class _Translations$form$note$errors$sw implements Translations$form$note$errors$en {
	_Translations$form$note$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String required({required String note}) => 'Tafadhali weka ${_root.form.note.label(note: note)}';
}

// Path: form.gender.errors
class _Translations$form$gender$errors$sw implements Translations$form$gender$errors$en {
	_Translations$form$gender$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get required => 'Tafadhali chagua ${_root.common.gender}';
}

// Path: form.anyField.errors
class _Translations$form$anyField$errors$sw implements Translations$form$anyField$errors$en {
	_Translations$form$anyField$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Tafadhali weka ${_root.form.anyField.label(label: label)}';
	@override String invalid({required String label}) => 'Tafadhali weka ${_root.form.anyField.label(label: label)} sahihi';
}

// Path: form.anyDropdown.errors
class _Translations$form$anyDropdown$errors$sw implements Translations$form$anyDropdown$errors$en {
	_Translations$form$anyDropdown$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Tafadhali chagua ${_root.form.anyDropdown.label(label: label)}';
	@override String invalid({required String label}) => 'Tafadhali chagua ${_root.form.anyDropdown.label(label: label)} sahihi';
}

// Path: pages.onboard.onboardData
class _Translations$pages$onboard$onboardData$sw implements Translations$pages$onboard$onboardData$en {
	_Translations$pages$onboard$onboardData$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$data1$sw data1 = _Translations$pages$onboard$onboardData$data1$sw._(_root);
	@override late final _Translations$pages$onboard$onboardData$data2$sw data2 = _Translations$pages$onboard$onboardData$data2$sw._(_root);
	@override late final _Translations$pages$onboard$onboardData$data3$sw data3 = _Translations$pages$onboard$onboardData$data3$sw._(_root);
}

// Path: pages.signIn.extra
class _Translations$pages$signIn$extra$sw implements Translations$pages$signIn$extra$en {
	_Translations$pages$signIn$extra$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get rememberMe => 'Nikumbuke';
	@override TextSpan signUpNavigator({required InlineSpanBuilder getStarted}) => TextSpan(children: [
		const TextSpan(text: 'Huna akaunti? '),
		getStarted(_root.action.getStarted),
	]);
	@override String get forgotPassword => '${_root.common.forgotPassword}?';
}

// Path: pages.otpVerification.extra
class _Translations$pages$otpVerification$extra$sw implements Translations$pages$otpVerification$extra$en {
	_Translations$pages$otpVerification$extra$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$otpVerification$extra$codeResend$sw codeResend = _Translations$pages$otpVerification$extra$codeResend$sw._(_root);
}

// Path: pages.resetPassword.extra
class _Translations$pages$resetPassword$extra$sw implements Translations$pages$resetPassword$extra$en {
	_Translations$pages$resetPassword$extra$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$resetPassword$extra$dialog$sw dialog = _Translations$pages$resetPassword$extra$dialog$sw._(_root);
}

// Path: pages.signUp.extra
class _Translations$pages$signUp$extra$sw implements Translations$pages$signUp$extra$en {
	_Translations$pages$signUp$extra$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override TextSpan signInNavigator({required InlineSpanBuilder signIn}) => TextSpan(children: [
		const TextSpan(text: 'Una akaunti? '),
		signIn(_root.action.signIn),
	]);
}

// Path: pages.welcome.extra
class _Translations$pages$welcome$extra$sw implements Translations$pages$welcome$extra$en {
	_Translations$pages$welcome$extra$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get landlordTag => 'Dhibiti mali zako mwenyewe';
	@override String get tenantTag => 'Ingia katika akaunti yako ya kodi';
}

// Path: pages.contactUs.extra
class _Translations$pages$contactUs$extra$sw implements Translations$pages$contactUs$extra$en {
	_Translations$pages$contactUs$extra$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get messageHint => 'Ujumbe...';
}

// Path: pages.cancelRenting.form
class _Translations$pages$cancelRenting$form$sw implements Translations$pages$cancelRenting$form$en {
	_Translations$pages$cancelRenting$form$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$cancelRenting$form$reason$sw reason = _Translations$pages$cancelRenting$form$reason$sw._(_root);
}

// Path: pages.offlinePayment.form
class _Translations$pages$offlinePayment$form$sw implements Translations$pages$offlinePayment$form$en {
	_Translations$pages$offlinePayment$form$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$offlinePayment$form$paymentNote$sw paymentNote = _Translations$pages$offlinePayment$form$paymentNote$sw._(_root);
}

// Path: pages.offlinePayment.extra
class _Translations$pages$offlinePayment$extra$sw implements Translations$pages$offlinePayment$extra$en {
	_Translations$pages$offlinePayment$extra$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override TextSpan payAmount({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Kiasi cha Kulipa: '),
		amount,
	]);
	@override String get accountHolderName => 'Jina la Mwenye Akaunti';
	@override String get accountNumber => 'Namba ya Akaunti';
	@override String get swiftCode => 'Msimbo wa Swift';
	@override String get branch => 'Tawi';
	@override TextSpan fileTypeHint({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [
		const TextSpan(text: 'Chagua '),
		fileType('JPG, PNG,PDF'),
		const TextSpan(text: ' Au faili za fomati '),
		fileType('DOC'),
		const TextSpan(text: ' pekee. Ukubwa wa faili '),
		fileSize('2000 KB'),
	]);
}

// Path: pages.paymentStatus.success
class _Translations$pages$paymentStatus$success$sw implements Translations$pages$paymentStatus$success$en {
	_Translations$pages$paymentStatus$success$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Angalia Ankara';
	@override String get title => _root.common.thankYou;
	@override String get description => 'Tutakagua malipo & kuyidhinisha ndani ya masaa 24.';
}

// Path: pages.paymentStatus.fail
class _Translations$pages$paymentStatus$fail$sw implements Translations$pages$paymentStatus$fail$en {
	_Translations$pages$paymentStatus$fail$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Jaribu Tena';
	@override String get title => 'Loo! Malipo Yameshindwa';
	@override String get description => 'Muamala wako umeshindwa kwa sababu ya hitilafu ya kiufundi.';
}

// Path: pages.propertyDetails.extra
class _Translations$pages$propertyDetails$extra$sw implements Translations$pages$propertyDetails$extra$en {
	_Translations$pages$propertyDetails$extra$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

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
		const TextSpan(text: 'Vipengele '),
		fa('(Vifaa & Huduma)'),
	]);
	@override String get selectRentalPeriod => 'Chagua Kipindi cha Kodi';
	@override String get writeAReview => '+ Andika tathmini';
}

// Path: pages.search.extra
class _Translations$pages$search$extra$sw implements Translations$pages$search$extra$en {
	_Translations$pages$search$extra$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Tafuta viwanja, vyumba, vyumba vya kulala...';
	@override String get noRecentSearch => 'Huna utafutaji wa hivi karibuni.';
}

// Path: pages.subscriptionPlan.extra
class _Translations$pages$subscriptionPlan$extra$sw implements Translations$pages$subscriptionPlan$extra$en {
	_Translations$pages$subscriptionPlan$extra$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get subscriptionPaymentSuccess => 'Malipo ya usajili yamefanikiwa.\nUnaweza kufikia vipengele vilivyojisajili sasa.';
}

// Path: pages.onboard.onboardData.data1
class _Translations$pages$onboard$onboardData$data1$sw implements Translations$pages$onboard$onboardData$data1$en {
	_Translations$pages$onboard$onboardData$data1$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tafuta Mali Yako';
	@override String get description => 'Tumefanya iwe rahisi kupata mahali panapofaa maisha yako — iwe ni chumba, ghorofa, au nyumba.';
}

// Path: pages.onboard.onboardData.data2
class _Translations$pages$onboard$onboardData$data2$sw implements Translations$pages$onboard$onboardData$data2$en {
	_Translations$pages$onboard$onboardData$data2$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ghorofa Mjini';
	@override String get description => 'Tunakuokoa wakati kwa kulinganisha haraka na mali inayofaa kabla haijaondoka ili uweze kufurahia nyumba yako mpya, au uorodheshe yako mwenyewe bure.';
}

// Path: pages.onboard.onboardData.data3
class _Translations$pages$onboard$onboardData$data3$sw implements Translations$pages$onboard$onboardData$data3$en {
	_Translations$pages$onboard$onboardData$data3$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nyumba Yako ya Starehe';
	@override String get description => 'Ikiwa unatafuta mahali pa kuishi basi angalia nyumba zetu za kukodi. Tuna aina mbalimbali za nyumba za kuchagua kutoka nchi nzima.';
}

// Path: pages.otpVerification.extra.codeResend
class _Translations$pages$otpVerification$extra$codeResend$sw implements Translations$pages$otpVerification$extra$codeResend$en {
	_Translations$pages$otpVerification$extra$codeResend$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String codeSendIn({required Object minutes, required Object seconds}) => 'Msimbo utatumwa baada ya ${minutes}:${seconds}';
	@override TextSpan resendCode({required InlineSpanBuilder resendCode}) => TextSpan(children: [
		const TextSpan(text: ' '),
		resendCode('Tuma msimbo tena'),
		const TextSpan(text: ' '),
	]);
}

// Path: pages.resetPassword.extra.dialog
class _Translations$pages$resetPassword$extra$dialog$sw implements Translations$pages$resetPassword$extra$dialog$en {
	_Translations$pages$resetPassword$extra$dialog$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Imefanywa kwa ufanisi!';
	@override String get subtitle => 'Ingia kwa nenosiri lako jipya.\n Inakuelekeza kwenye Ingia...';
}

// Path: pages.cancelRenting.form.reason
class _Translations$pages$cancelRenting$form$reason$sw implements Translations$pages$cancelRenting$form$reason$en {
	_Translations$pages$cancelRenting$form$reason$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Andika sababu';
	@override late final _Translations$pages$cancelRenting$form$reason$errors$sw errors = _Translations$pages$cancelRenting$form$reason$errors$sw._(_root);
}

// Path: pages.offlinePayment.form.paymentNote
class _Translations$pages$offlinePayment$form$paymentNote$sw implements Translations$pages$offlinePayment$form$paymentNote$en {
	_Translations$pages$offlinePayment$form$paymentNote$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get label => 'Kumbuka Malipo (${_root.common.optional})';
	@override String get hint => 'Weka maandishi fulani...';
}

// Path: pages.cancelRenting.form.reason.errors
class _Translations$pages$cancelRenting$form$reason$errors$sw implements Translations$pages$cancelRenting$form$reason$errors$en {
	_Translations$pages$cancelRenting$form$reason$errors$sw._(this._root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get required => 'Tafadhali weka sababu ya kughairi kodi';
}

/// The flat map containing all translations for locale <sw>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsSw {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.profile' => 'Profaili',
			'common.language' => 'Lugha',
			'common.subscriptionPlan' => 'Mpango wa Usajili',
			'common.contactUs' => 'Wasiliana Nasi',
			'common.termsAndConditions' => 'Masharti & Vigezo',
			'common.aboutUs' => 'Kuhusu Sisi',
			'common.logout' => 'Toka',
			'common.editProfile' => 'Hariri Profaili',
			'common.fullName' => 'Jina Kamili',
			'common.email' => 'Barua Pepe',
			'common.mobileNumber' => 'Namba ya Simu',
			'common.address' => 'Anwani',
			'common.postalCode' => 'Msimbo wa Posta',
			'common.city' => 'Jiji',
			'common.country' => 'Nchi',
			'common.state' => 'Jimbo/Mkoa',
			'common.password' => 'Nenosiri',
			'common.forgotPassword' => 'Umesahau nenosiri',
			'common.tenant' => 'Mpangaji',
			'common.landlord' => 'Mwenye Nyumba',
			'common.cancelRenting' => 'Batilisha Ukodishaji',
			'common.startDate' => 'Tarehe ya Kuanza',
			'common.endDate' => 'Tarehe ya Kuisha',
			'common.fromDate' => 'Kutoka Tarehe',
			'common.toDate' => 'Hadi Tarehe',
			'common.online' => 'Mtandaoni',
			'common.bankList' => 'Orodha ya Benki',
			'common.withdrawMethod' => 'Njia ya Kutoa Pesa',
			'common.uploadPaymentReceipt' => 'Pakia Stakabadhi ya Malipo',
			'common.offlinePaymentNote' => ({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [ const TextSpan(text: 'Kumbuka: '), note('Malipo yanahitaji idhini ya kibinafsi na msimamizi ndani ya'), const TextSpan(text: ' '), duraion('masaa 24~48.'), ]), 
			'common.reviews' => 'Tathmini',
			'common.description' => 'Maelezo',
			'common.about' => 'Kuhusu',
			'common.propertyTypes' => 'Aina za Mali',
			'common.features' => 'Vipengele',
			'common.floorPlans' => 'Ramani za Ghorofa',
			'common.buildingDetails' => 'Maelezo ya Jengo',
			'common.buildingName' => 'Jina la Jengo',
			'common.propertyAddress' => 'Anwani ya Mali',
			'common.completionYear' => 'Mwaka wa Kukamilika',
			'common.lotNumber' => 'Namba ya Kiwanja',
			'common.residentialType' => 'Aina ya Makazi',
			'common.furnishings' => 'Samani',
			'common.floorRange' => 'Kiwango cha Ghorofa',
			'common.bedrooms' => 'Vyumba vya Kulala',
			'common.bathrooms' => 'Bafu',
			'common.propertySize' => 'Ukubwa wa Mali',
			'common.rentalPeriod' => 'Kipindi cha Kodi',
			'common.securityDeposit' => 'Amana ya Usalama',
			'common.utilityBill' => 'Bili ya Huduma',
			'common.facilities' => 'Vifaa',
			'common.amenities' => 'Huduma',
			'common.expiringReason' => 'Sababu ya Kuisha Muda',
			'common.tenantDetails' => 'Maelezo ya Mpangaji',
			'common.typeOfTenant' => 'Aina ya Mpangaji',
			'common.tenantName' => 'Jina la Mpangaji',
			'common.nidPassport' => 'NID/Pasipoti',
			'common.nidPassportId' => '${_root.common.nidPassport} ID',
			'common.tenantId' => 'Kitambulisho cha Mpangaji',
			'common.dateOfBirth' => 'Tarehe ya Kuzaliwa',
			'common.gender' => 'Jinsia',
			'common.nominee' => 'Mteule',
			'common.name' => 'Jina',
			'common.optional' => 'Si lazima',
			'common.nomineeName' => '${_root.common.nominee} ${_root.common.name}',
			'common.nomineeEmail' => '${_root.common.nominee} ${_root.common.email}',
			'common.nomineeMobile.short' => '${_root.common.nominee} Namba ya Simu ya Mkononi (Mo. No.)',
			'common.nomineeMobile.full' => '${_root.common.nominee} ${_root.common.mobileNumber}',
			'common.emergencyContact' => 'Mawasiliano ya Dharura',
			'common.relation' => 'Uhusiano',
			'common.relationWith' => '${_root.common.relation} Na',
			'common.relationWithYou' => '${_root.common.relationWith} Wewe',
			'common.company' => 'Kampuni',
			'common.companyName' => '${_root.common.company} ${_root.common.name}',
			'common.companySSMNo' => '${_root.common.company} Namba ya SSM',
			'common.workplace' => 'Mahali pa Kazi',
			'common.officePhoneNo' => 'Namba ya Simu ya Ofisi',
			'common.officeMobileNo' => 'Ofisi ${_root.common.mobileNumber}',
			'common.vehicle' => 'Gari',
			'common.vehiclesInfo.plain' => 'Maelezo ya Magari',
			'common.vehiclesInfo.optional' => 'Maelezo ya Magari (${_root.common.optional})',
			'common.vehiclesType' => '${_root.common.vehicle} Aina',
			'common.vehicleRegistrationNo.normal' => 'Namba ya Usajili wa Gari',
			'common.vehicleRegistrationNo.short' => 'Namba ya Usajili',
			'common.vehicleRegistrationNo.alt' => 'Namba ya Bamba',
			'common.vehicleBrand' => '${_root.common.vehicle} Chapa',
			'common.rentProperty' => 'Kodisha Mali',
			'common.propertyDetails' => 'Maelezo ya Mali',
			'common.propertyId' => 'Kitambulisho cha Mali',
			'common.propertyType' => 'Aina ya Mali',
			'common.propertyName' => 'Jina la Mali',
			'common.paymentDetails' => 'Maelezo ya Malipo',
			'common.monthlyRent' => 'Kodi ya Mwezi',
			'common.thisMonthPayment' => 'Malipo ya Mwezi Huu',
			'common.totalPaidRent' => 'Jumla ya Kodi Iliyolipwa',
			'common.dueRent' => 'Kodi Inayodaiwa',
			'common.rentStartDate' => 'Kodi ${_root.common.startDate}',
			'common.rentEndDate' => 'Kodi ${_root.common.endDate}',
			'common.status' => 'Hali',
			'common.rentAgreementPdf' => 'Mkataba wa Kodi (PDF)',
			'common.noFile' => 'Hakuna Faili',
			'common.tenantImageOp' => 'Picha ya Mpangaji ${_root.common.optional}',
			'common.addNewVechicle' => 'Ongeza Magari Mapya',
			'common.uploadNidPassport' => 'Pakia NID/Pasipoti',
			'common.nidPassportUploadNote' => 'Aina ya faili ya picha pekee ndiyo itakubalika. Kiwango cha faili hadi MB 2.5.',
			'common.search' => 'Tafuta',
			'common.sortBy' => 'Panga Kwa',
			'common.subscription' => 'Usajili',
			'common.downloading' => 'Inapakua...',
			'common.downloadSuccess' => 'Faili imepakuliwa kwa ufanisi!',
			'common.addPropertyBannerTitle' => 'Unatafuta Kukodisha Mali Yako?',
			'common.application' => 'Maombi',
			'common.tenantHasPaidDeposit' => 'Mpangaji amelipa amana.',
			'common.askProcessingRentApplication' => 'Una uhakika wa kushughulikia ombi hili la kukodisha mali?',
			'common.dateAndTime' => 'Tarehe na Saa',
			'common.applicationDetails' => 'Maelezo ya Maombi',
			'common.depositStatus' => 'Hali ya Amana',
			'common.uploadRentAgreement' => 'Pakia Mkataba wa Kodi',
			'common.uploadFilePDF' => 'Pakia Faili (PDF)',
			'common.askSelectRentAgreement' => 'Tafadhali chagua faili ya hati ya mkataba.',
			'common.landlordRentAgreementPDF' => 'Mkataba wa Kodi wa Mwenye Nyumba (PDF)',
			'common.tenantRentAgreementPDF' => 'Mkataba wa Kodi wa Mpangaji (PDF)',
			'common.landlordApplicationApproveNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Kumbuka: '), note('Idhinisha ombi tu baada ya mpangaji kufanya malipo ya amana.'), ]), 
			'common.reasonOfRejection' => 'Sababu ya Kukataliwa',
			'common.youveRejectedThisApplication' => 'Umekataa ombi hili',
			'common.landlordDetails' => 'Maelezo ya Mwenye Nyumba',
			'common.landlordName' => 'Jina la Mwenye Nyumba',
			'common.downloadRentAgreement' => 'Pakua Mkataba wa Kodi',
			'common.acceptTermsConditions' => ({required InlineSpanBuilder toc}) => TextSpan(children: [ const TextSpan(text: 'Kubali '), toc('Masharti & Vigezo'), ]), 
			'common.tenantAgreementSignNote1' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Kumbuka: '), note('Tafadhali pakua na usome mkataba. Tafadhali tuma mkataba uliosainiwa kwa mwenye nyumba kupitia WhatsApp au barua pepe.'), ]), 
			'common.tenantAgreementSignNote2' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Kumbuka: '), note('Mwenye nyumba anaidhinisha ombi, wakati mpangaji anapolipwa usalama, bili ya huduma, na malipo ya kodi ya mwezi mmoja mapema.'), ]), 
			'common.completeRentAgreementPdf' => ({required InlineSpanBuilder complete}) => TextSpan(children: [ const TextSpan(text: 'Mkataba wa Kodi (PDF) '), complete('Mkataba Kamili'), ]), 
			'common.tenantApplicationDepositNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Kumbuka : '), note('Mwenye nyumba anaidhinisha ombi, wakati mpangaji anapolipwa usalama, bili ya huduma, na malipo ya kodi ya mwezi mmoja mapema.'), ]), 
			'common.whatsapp' => 'Whatsapp',
			'common.applicationList' => 'Orodha ya Maombi',
			'common.viewDetails' => 'Angalia Maelezo',
			'common.searchHint' => '${_root.common.search}...',
			'common.home' => 'Nyumbani',
			'common.dashboard' => 'Dashibodi',
			'common.tenants' => 'Wapangaji',
			'common.maintenance' => 'Matengenezo',
			'common.maintenanceList' => 'Orodha ya Matengenezo',
			'common.maintenanceReport' => 'Ripoti ya Matengenezo',
			'common.labor' => 'Kazi',
			'common.applications' => 'Maombi',
			'common.rentInvitation' => 'Mwaliko wa Kodi',
			'common.payment' => 'Malipo',
			'common.rentPayment' => 'Malipo ya Kodi',
			'common.depositUtilityPayment' => 'Amana & Malipo ya Huduma',
			'common.refundRequest' => 'Ombi la Marejesho',
			'common.withdrawRequest' => 'Ombi la Kutoa Pesa',
			'common.myProperty' => 'Mali Yangu',
			'common.myRent' => 'Kodi Yangu',
			'common.wishlist' => 'Orodha ya Matamanio',
			'common.properties' => 'Mali',
			'common.allProperties' => 'Mali Zote',
			'common.totalPropery' => 'Jumla ya Mali',
			'common.occupied' => 'Imekaliwa',
			'common.vacant' => 'Wazi',
			'common.accounting' => 'Uhasibu',
			'common.totalIncome' => 'Jumla ya Mapato',
			'common.totalExpense' => 'Jumla ya Gharama',
			'common.currentBalance' => 'Salio la Sasa',
			'common.totalWithdrawal' => 'Jumla (Kutoa Pesa)',
			'common.totalProperties' => 'Jumla ya Mali',
			'common.totalTenant' => 'Jumla ya Mpangaji',
			'common.totalRentPaid' => 'Jumla ya Kodi Iliyolipwa',
			'common.totalRentDue' => 'Jumla ya Kodi Inayodaiwa',
			'common.totalApplication' => 'Jumla ya Maombi',
			'common.pendingApplication' => 'Maombi Yanayosubiri',
			'common.processingApplication' => 'Maombi Yanayoshughulikiwa',
			'common.approveApplication' => 'Idhinisha Maombi',
			'common.rejectApplication' => 'Kataa Maombi',
			'common.maintenanceCost' => 'Gharama ya Matengenezo',
			'common.transactionSummary' => 'Muhtasari wa Muamala',
			'common.maintenanceRequest' => 'Ombi la Matengenezo',
			'common.notifications' => 'Arifa',
			'common.myProperties' => 'Mali Zangu',
			'common.recommendationProperties' => 'Mali Zinazopendekezwa',
			'common.laborList' => 'Orodha ya Kazi',
			'common.addLabor' => 'Ongeza Kazi',
			'common.laborDetails' => 'Maelezo ya Kazi',
			'common.laborSalary' => 'Mshahara wa Kazi',
			'common.editLabor' => 'Hariri Kazi',
			'common.addNewLabor' => 'Ongeza Kazi Mpya',
			'common.enterAmount' => 'Weka Kiasi',
			'common.maintenanceDetails' => 'Maelezo ya Matengenezo',
			'common.laborName' => 'Jina la Kazi',
			'common.comment' => 'Maoni',
			'common.image' => 'Picha',
			'common.complete' => 'Kamilisha',
			'common.details' => 'Maelezo',
			'common.title' => 'Kichwa',
			'common.date' => 'Tarehe',
			'common.reason' => 'Sababu',
			'common.edit' => 'Hariri',
			'common.property' => 'Mali',
			'common.completeYourProfile' => 'Kamilisha Profaili Yako',
			'common.profileImage' => 'Picha ya Profaili',
			'common.imagePickHint' => 'Picha ya JPEG & PNG pekee yenye ukubwa wa juu wa pikseli 120x120.',
			'common.invoiceId' => 'Kitambulisho cha Ankara',
			'common.depositAmount' => 'Kiasi cha Amana',
			'common.landlordPhone' => 'Simu ya Mwenye Nyumba',
			'common.rentalAdvance' => 'Kodi (Mapema)',
			'common.totalAmount' => 'Jumla ya Kiasi',
			'common.rentAmount' => 'Kiasi cha Kodi',
			'common.adminCharge' => 'Malipo ya Utawala',
			'common.editAccount' => 'Hariri Akaunti',
			'common.addNewAccount' => 'Ongeza Akaunti Mpya',
			'common.transactionId' => 'Kitambulisho cha Muamala',
			'common.transactionType' => 'Aina ya Muamala',
			'common.requestDate' => 'Tarehe ya Ombi',
			'common.amount' => 'Kiasi',
			'common.fee' => 'Ada',
			'common.paymentStatus' => 'Hali ya Malipo',
			'common.generatedTime' => 'Wakati Uliotolewa',
			'common.systemGeneratedReportHint' => ({required InlineSpan appName}) => TextSpan(children: [ const TextSpan(text: 'Hii ni ripoti iliyotolewa na mfumo wa '), appName, ]), 
			'common.withdrawHistory' => 'Historia ya Kutoa Pesa',
			'common.history' => 'Historia',
			'common.withdrawAmount' => 'Kiasi cha Kutoa Pesa',
			'common.availableBalance' => 'Salio Lililopo',
			'common.withdrawCharge' => 'Malipo ya Kutoa Pesa',
			'common.paymentMethod' => 'Njia ya Malipo',
			'common.requestSendSuccess' => 'Ombi limetumwa kwa ufanisi!',
			'common.paymentReceiptSubmitSuccess' => 'Stakabadhi ya malipo imewasilishwa kwa ufanisi.',
			'common.refundReason' => 'Sababu ya Marejesho',
			'common.note' => 'Kumbuka',
			'common.refundReceiveSuccess' => 'Marejesho yamepokelewa kwa ufanisi.',
			'common.downloadPaymentReceipt' => 'Pakua Stakabadhi ya Malipo',
			'common.invoice' => 'Ankara',
			'common.selectPropertyToSeeInvoice' => 'Chagua mali ili kuona namba ya ankara...',
			'common.bankAccName' => 'Jina la Akaunti ya Benki',
			'common.bankName' => 'Jina la Benki',
			'common.bankAccNum' => 'Namba ya Akaunti ya Benki',
			'common.thankYou' => 'Asante!',
			'common.basicInfo' => 'Taarifa za Msingi',
			'common.descriptionPricing' => 'Maelezo & Bei',
			'common.contact' => 'Mawasiliano',
			'common.photos' => 'Picha',
			'common.successfullySubmitted' => 'Imewasilishwa kwa ufanisi!',
			'common.editProperty' => 'Hariri Mali',
			'common.addNewProperty' => 'Ongeza Mali Mpya',
			'common.propertyManageRequestSuccess' => 'Tangazo lako limewasilishwa kwa ajili ya ukaguzi.',
			'common.postAnotherProperty' => 'Tuma Mali Nyingine',
			'common.browseYourProperty' => 'Vinjari Mali Yako',
			'common.stepIndicator' => ({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [ const TextSpan(text: 'Hatua '), step, const TextSpan(text: ' kati ya '), totalSteps, ]), 
			'common.whatWouldYouLikeToPost' => 'Ungependa Kutuma Nini?',
			'common.category' => 'Kategoria',
			'common.invalidCategory' => 'Kategoria Batili',
			'common.unitNumber' => 'Namba ya Sehemu',
			'common.sqft' => 'sq.ft.',
			'common.propertySizeMustBeGreaterThan0' => 'Ukubwa wa mali unapaswa kuwa mkubwa kuliko sifuri',
			'common.whatAreTheFacility' => 'Ni vifaa gani vipo?',
			'common.whatAreTheAmenity' => 'Ni huduma gani zipo?',
			'common.parkingLot' => 'Eneo la Kuegesha Magari',
			'common.houseType' => 'Aina ya Nyumba',
			'common.value' => 'Thamani',
			'common.unitLotSize' => 'Ukubwa wa Sehemu / Kiwanja',
			'common.landSize' => 'Ukubwa wa Ardhi',
			'common.acres' => 'ekari',
			'common.roomSize' => 'Ukubwa wa Chumba',
			'common.askTenantPreference' => 'Upendeleo wako wa mpangaji ni upi?',
			'common.couple' => 'Wanandoa',
			'common.describeTheProperty' => ({required String propertyType}) => 'Elezea ${propertyType}',
			'common.adTitle' => 'Kichwa cha Tangazo',
			'common.minimumRentalPeriod' => 'Kipindi cha Chini cha Kodi',
			'common.whatsappNumber' => '${_root.common.whatsapp} Namba',
			'common.hideOrDisplayEmail' => 'Ficha au onyesha anwani ya barua pepe',
			'common.thankYouForPostingProperty' => ({required String appName}) => 'Asante kwa kutuma kwenye ${appName}!',
			'common.propertyList' => 'Orodha ya Mali',
			'common.newInviteRent' => 'Mwaliko Mpya wa Kodi',
			'common.rentAgreement' => 'Mkataba wa Kodi',
			'common.rentDetails' => 'Maelezo ya Kodi',
			'common.landlordRentInvitationPendingNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Kumbuka: '), note('Tafadhali subiri mpangaji akubali mwaliko.'), ]), 
			'common.rent' => 'Kodi',
			'common.editTenant' => 'Hariri Mpangaji',
			'common.addNewTenant' => 'Ongeza Mpangaji Mpya',
			'common.shareInstallLink' => 'Shiriki Kiungo cha Kusakinisha',
			'common.tenantList' => 'Orodha ya Wapangaji',
			'common.editMaintenanceRequest' => 'Hariri Ombi la Matengenezo',
			'common.addNewMaintenance' => 'Ongeza Matengenezo Mapya',
			'common.landlordId' => 'Kitambulisho cha Mwenye Nyumba',
			'common.tenantAgrementUnderReviewNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Kumbuka '), note('Mkataba wako unakaguliwa. Tafadhali subiri hadi mwenye nyumba aruhusu kodi yako.'), ]), 
			'common.editReview' => 'Hariri Tathmini',
			'common.writeAReview' => 'Andika tathmini',
			'common.selectRating' => 'Chagua Ukadiriaji',
			'common.enterYourOpinion' => 'Weka Maoni Yako',
			'common.askToEnterReviewMsg' => 'Tafadhali weka ujumbe wa tathmini',
			'common.pressBackAgainToExit' => 'Bonyeza tena kurudi nyuma ili kutoka.',
			'common.selectPaymentMethod' => 'Chagua Njia ya Malipo',
			'common.filter' => 'Chuja',
			'common.perMonth' => '/Mwezi 1',
			'common.searchHintWithAppName' => ({required String appName}) => 'Tafuta chochote katika ${appName}...',
			'common.propertyInfo' => 'Taarifa za Mali',
			'common.units' => 'Sehemu',
			'common.depositPeriod' => 'Kipindi cha Amana',
			'common.facilitiesList' => 'Orodha ya Vifaa',
			'common.facility' => 'Kifaa',
			'common.amenity' => 'Huduma',
			'common.amenitiesList' => 'Orodha ya Huduma',
			'common.addNewFacility' => 'Ongeza Kifaa Kipya',
			'common.editFacility' => 'Hariri Kifaa',
			'common.facilityName' => 'Jina la Kifaa',
			'common.amenityName' => 'Jina la Huduma',
			'common.addNewAmenity' => 'Ongeza Huduma Mpya',
			'common.editAmenity' => 'Hariri Huduma',
			'common.family' => 'Familia',
			'common.lateFee' => 'Ada ya Kuchelewa',
			'common.lateFeeAfterDays' => '${_root.common.lateFee} Baada ya (Siku)',
			'common.propertyPricing' => ({required String propertyType}) => 'Bei ya ${propertyType}',
			'common.thankYouSoMuchYouHaveJustPublishedYourProperty' => 'Asante sana umemaliza kuchapisha mali yako',
			'common.titleAndDescription' => 'Kichwa na Maelezo',
			'common.rentPricing' => 'Bei ya Kodi',
			'common.step' => 'Hatua',
			'common.of' => 'KATI YA',
			'common.pricing' => 'Bei',
			'common.sameRentForAllUnit' => 'Kodi sawa kwa sehemu zote',
			'common.unit' => 'sehemu',
			'common.pleaseSelectAnUnitFirst' => 'Tafadhali chagua sehemu kwanza.',
			'common.saleAmount' => 'Kiasi cha Uuzaji',
			'common.selectCategory' => 'Chagua Kategoria',
			'common.pleaseSelectACategory' => 'Tafadhali chagua kategoria',
			'common.pleaseEnterAdTitle' => 'Tafadhali weka kichwa cha tangazo',
			'common.addCoverPhoto' => 'Ongeza Picha ya Jalada',
			'common.findAProperty' => 'Tafuta mali',
			'common.categories' => 'Kategoria',
			'common.recmmendedProperties' => 'Mali Zinazopendekezwa',
			'common.recentSearch' => 'Utafutaji wa Hivi Karibuni',
			'common.pleaseEnterYourAccountNumber' => 'Tafadhali weka namba ya akaunti yako.',
			'common.pleaseSelectALanguageToContinue' => 'Tafadhali chagua lugha ili kuendelea.',
			'common.subscribe' => 'Jisajili',
			'common.noFacilitiesFound' => 'Hakuna vifaa vilivyopatikana!',
			'common.invalidLaborDetailsPleaseTryAgain' => 'Maelezo ya kazi si sahihi, tafadhali jaribu tena',
			'common.maintenanceWork' => 'Kazi ya matengenezo',
			'common.selectLabor' => 'Chagua Kazi',
			'common.enterMaintenanceCost' => 'Weka gharama ya matengenezo',
			'common.pleaseEnterMaintenanceCost' => 'Tafadhali weka gharama ya matengenezo',
			'common.writeComment' => 'Andika maoni',
			'common.maintenancePending' => 'Matengenezo Yanayosubiri',
			'common.yourEarnings' => 'Mapato Yako',
			'common.totalPaid' => 'Jumla Iliyolipwa',
			'common.linkANewBankAccount' => 'Unganisha akaunti mpya ya benki',
			'common.payoutRequest' => 'Ombi la Malipo',
			'exceptions.somethingWentWrong' => 'Kuna kitu kimekosea, tafadhali jaribu tena',
			'exceptions.noNidPassport' => 'Hakuna picha ya NID/Pasipoti iliyotolewa.',
			'exceptions.noRentPropertyFound' => 'Hakuna mali ya kukodi iliyopatikana kwa mpangaji huyu.',
			'exceptions.noPropertyFoundWithKeyWord' => 'Hakuna mali iliyopatikana!\nTafadhali jaribu na maneno tofauti',
			'exceptions.noSubscriptionFoundRefreshPage' => 'Hakuna mpango wa usajili uliopatikana!\nTafadhali onyesha upya ukurasa na ujaribu tena.',
			'exceptions.invalidApiDataRefreshPage' => ({required String dataType}) => 'Maelezo ya ${dataType} si sahihi! Tafadhali onyesha upya ukurasa na ujaribu tena.',
			'exceptions.invalidDownloadUrl' => 'Kiungo cha kupakua si sahihi!',
			'exceptions.failedToSaveFile' => ({required String error}) => 'Imeshindwa kuhifadhi faili! ${error}',
			'exceptions.errorOpeningFile' => ({required String error}) => 'Kuna kosa katika kufungua faili! ${error}',
			'exceptions.noVehicleInfoProvided' => 'Hakuna taarifa za gari zilizotolewa.',
			'exceptions.yourApplicationRejected' => 'Ombi Lako limekataliwa',
			'exceptions.noApplicationFoundHint.template' => ({required String subject}) => 'Hakuna ombi lililopatikana!\n${subject} itaonyeshwa hapa itakapopatikana.',
			'exceptions.noApplicationFoundHint.subjects.tenant' => 'Ombi lako',
			'exceptions.noApplicationFoundHint.subjects.landlord' => 'Ombi la mpangaji',
			'exceptions.noPropertyFoundHint.landlordHome' => 'Hakuna mali iliyopatikana!\nTafadhali jaribu kuongeza mali ili kuona hapa.',
			'exceptions.noPropertyFoundHint.tenantRecommended' => 'Hakuna Mali Zilizopendekezwa zilizopatikana\nTafadhali jaribu tena baadaye.',
			'exceptions.noPropertyFoundHint.tenantAllProperty' => 'Mali hazipatikani\nTafadhali jaribu tena baadaye.',
			'exceptions.noImageProvided' => 'Hakuna Picha Iliyotolewa',
			'exceptions.noStatusMaintenantFound.landlord' => ({required Object status}) => 'Hakuna matengenezo ya ${status} yaliyopatikana.',
			'exceptions.noStatusMaintenantFound.tenant' => 'Hakuna matengenezo yaliyopatikana! Unaweza kuunda ombi la matengenezo ili kuona hapa.',
			'exceptions.noDepositFound' => 'Hakuna amana ya usalama iliyopatikana!\nUnaweza kuona amana za usalama zitakapopatikana',
			'exceptions.noRentPaymentFound' => 'Hakuna malipo ya kodi yaliyopatikana!\nUnaweza kuona malipo ya kodi yanapopatikana',
			'exceptions.transactionSummaryApiException' => 'Imeshindwa kupata muhtasari wa muamala.',
			'exceptions.noWithdrawRequestFound' => 'Hakuna ombi lililopatikana!\nTafadhali jaribu kuunda ombi la kutoa pesa ili kuona hapa.',
			'exceptions.withdrawRequestNotApproved' => 'Ombi hili la kutoa pesa halijaidhinishwa!.',
			'exceptions.nonZeroError' => 'Tafadhali weka kiasi halali zaidi ya sifuri.',
			'exceptions.minAmountError' => ({required String minValue}) => 'Kiasi lazima kiwe angalau ${minValue}.',
			'exceptions.maxAmountError' => ({required String maxValue}) => 'Kiasi lazima kisizidi ${maxValue}.',
			'exceptions.selectPaymentMethodHint' => 'Tafadhali chagua njia ya malipo kwanza.',
			'exceptions.noStatusRefundReqFound.landlord' => ({required Object status}) => 'Hakuna ombi la marejesho ya ${status} lililopatikana!\nUnaweza kuona ombi la marejesho hapa litakapopatikana.',
			'exceptions.noStatusRefundReqFound.tenant' => 'Hakuna ombi la marejesho lililopatikana!\nUnaweza kuunda ombi la marejesho ili kuona hapa.',
			'exceptions.refundRequestHint.inTenantList' => 'Mpangaji ataidhinisha marejesho atakapopata pesa kurudi',
			'exceptions.refundRequestHint.tenantReqSuccess' => 'Tutakagua ombi la Marejesho & kulidhinisha ndani ya masaa 24.',
			'exceptions.oneToTenRequiredField' => ({required String value}) => 'Tafadhali chagua idadi ya ${value}',
			'exceptions.invalidDateRange' => 'Kiwango cha tarehe si sahihi.',
			'exceptions.valueMustBeGreaterThanZero' => ({required String value}) => '${value} lazima iwe kubwa kuliko sifuri.',
			'exceptions.editProperty.rentalChange' => 'Mali ya kukodisha inabadilika. Lazima iwe halali (inayofaa) kwa malipo ya kodi ya mwezi ujao tu.',
			'exceptions.editProperty.deleteOnRent' => 'Mali yako tayari imekodiwa na mpangaji. Haiwezi kufutwa hadi umwondoe mpangaji kwanza',
			'exceptions.editProperty.alreayRented' => 'Mali hii tayari imekodiwa. Tafadhali jaribu tena baadaye.\nAu unaweza kuwasiliana na mwenye nyumba kwa maelezo zaidi.',
			'exceptions.rentInvitation.landlordNoRentInvitation' => 'Hakuna mwaliko wa kodi uliopatikana!\nTafadhali jaribu kuunda mwaliko wa kodi ili kuona hapa.',
			'exceptions.rentInvitation.tenantNoRentInvitation' => 'Hakuna mwaliko wa kodi uliopatikana!\nUnaweza kuona mwaliko wa kodi hapa utakapopatikana.',
			'exceptions.notenantFoundList' => 'Hakuna wapangaji!\nTafadhali jaribu kuongeza mpangaji ili kuona hapa.',
			'exceptions.noFeaturesProvided' => 'Hakuna vipengele vilivyotolewa.',
			'exceptions.noNotificationFound' => 'Hakuna arifa inayopatikana.\nUnaweza kuona arifa yako hapa itakapopatikana.',
			'exceptions.noFacilitiesFound' => 'Hakuna vifaa vilivyopatikana.',
			'exceptions.noAmenitiesFound' => 'Hakuna huduma zilizopatikana!',
			'exceptions.noLaborFound' => 'Hakuna kazi iliyopatikana\nTafadhali jaribu tena baadaye.',
			'exceptions.areYouSureYouWantToRemoveThisUnit' => 'Una uhakika unataka kuondoa sehemu hii?',
			'prompt.logout.title' => _root.common.logout,
			'prompt.logout.message' => 'Una uhakika wa kutoka?',
			'prompt.application.rejectTitle' => 'Kwa nini unakataa ombi hili?',
			'prompt.application.applicationSent.successfully' => 'Ombi limetumwa kwa ufanisi!',
			'prompt.application.applicationSent.sucessDescription' => 'Unaweza kuona ombi hili katika orodha yako ya maombi',
			'prompt.labor.delete.title' => 'Futa Kazi?',
			'prompt.labor.delete.description' => 'Una uhakika wa kufuta kazi hii?',
			'prompt.maintenanceRequest.rejectTitle' => 'Kwa nini ombi hili linakataliwa?',
			'prompt.maintenanceRequest.processTitle' => 'Una uhakika wa Kushughulikia ombi hili la Matengenezo?',
			'prompt.maintenanceRequest.completeTitle' => 'Kazi imekamilika?',
			'prompt.withdrawMethod.deleteTitle' => 'Futa Njia ya Kutoa Pesa?',
			'prompt.withdrawMethod.deleteDescription' => 'Una uhakika wa kufuta njia hii ya kutoa pesa?',
			'prompt.unsavedChanges.title' => 'Una uhakika wa kurudi nyuma?',
			'prompt.unsavedChanges.message' => 'Sehemu ambazo zimebadilishwa hazitahifadhiwa!',
			'prompt.property.delete.title' => 'Futa Mali?',
			'prompt.property.delete.message' => 'Una uhakika wa kufuta mali hii?',
			'prompt.rentInvitation.landlordApprove.title' => 'Una uhakika wa kuidhinisha kodi hii?',
			'prompt.rentInvitation.landlordApprove.description' => 'Hakikisha umepitia mkataba uliosainiwa na mpangaji.',
			'prompt.rentInvitation.tenantAccept.title' => 'Una uhakika wa kukubali mwaliko huu?',
			'prompt.rentInvitation.tenantAccept.description' => 'Hakikisha umepakua faili ya mkataba ya pdf!',
			'prompt.sessionExpired.title' => 'Kikao kimeisha muda wake',
			'prompt.sessionExpired.message' => 'Kikao chako kimeisha muda wake. Tafadhali ingia tena',
			'prompt.sessionExpired.action' => 'Ingia',
			'prompt.noInternet.title' => 'Hakuna Muunganisho wa Mtandao',
			'prompt.noInternet.message' => 'Tafadhali angalia muunganisho wako wa Wi-Fi au mtandao wa simu na ujaribu tena',
			'prompt.noInternet.action' => 'Jaribu Tena',
			'prompt.permissionHandler.title' => 'Ruhusa inahitajika!',
			'prompt.permissionHandler.message' => 'Unahitaji kutoa ruhusa katika mipangilio ya programu. Ungependa kufungua mipangilio sasa?',
			'prompt.imagePicker.title' => 'Chagua Chaguo',
			'prompt.imagePicker.gallery' => 'Matunzio',
			'prompt.imagePicker.camera' => 'Kamera',
			'prompt.verificationDialog.title' => 'Thibitisha Barua Pepe Yako',
			'prompt.verificationDialog.message' => 'Tumetuma barua pepe ya msimbo wa uthibitisho',
			'prompt.verificationDialog.messageWithEmail' => ({required String? email}) => '${_root.prompt.verificationDialog.message} kwa ${email}',
			'prompt.notification.clearTitle' => 'Futa arifa?',
			'prompt.notification.clearMessage' => 'Una uhakika wa kufuta arifa zote?',
			'prompt.genericDeletePrompt.title' => ({required String item}) => 'Je, unataka kufuta ${item} hii',
			'prompt.subscriptionModal.title' => 'Usajili umeisha muda!',
			'prompt.subscriptionModal.message' => 'Tafadhali jisajili ili kuendelea.',
			'form.fullName.label' => _root.common.fullName,
			'form.fullName.hint' => 'Weka ${_root.common.fullName}',
			'form.fullName.errors.required' => 'Tafadhali weka ${_root.common.fullName} yako',
			'form.email.label' => _root.common.email,
			'form.email.hint' => 'Weka ${_root.common.email} yako',
			'form.email.errors.required' => 'Tafadhali weka anwani yako ya ${_root.common.email}',
			'form.email.errors.invalid' => '⦸ Barua Pepe Si Sahihi, Tafadhali Jaribu Tena',
			'form.password.label' => _root.common.password,
			'form.password.hint' => '* * * * * * * *',
			'form.password.errors.required' => 'Tafadhali weka ${_root.common.password} yako',
			'form.password.errors.minLength' => ({required Object count}) => 'Nenosiri lazima liwe na angalau herufi ${count}!',
			'form.confirmPassword.label' => 'Thibitisha ${_root.common.password}',
			'form.confirmPassword.hint' => '* * * * * * * *',
			'form.confirmPassword.errors.required' => 'Tafadhali weka ${_root.common.password} yako',
			'form.confirmPassword.errors.notMatched' => 'Thibitisha nenosiri hailingani!',
			'form.mobileNumber.label' => _root.common.mobileNumber,
			'form.mobileNumber.hint' => '(+60) 555-0123',
			'form.mobileNumber.errors.required' => 'Tafadhali weka ${_root.common.mobileNumber} yako',
			'form.address1.label' => '${_root.common.address} 1',
			'form.address1.hint' => 'Namba ya nyumba na jina la barabara',
			'form.address1.errors.required' => 'Tafadhali weka ${_root.form.address1.label} yako',
			'form.address2.label' => '${_root.common.address} 2',
			'form.address2.hint' => 'Ghorofa, seti, kitengo, n.k.',
			'form.address2.errors.required' => 'Tafadhali weka ${_root.form.address2.label} yako',
			'form.postalCode.label' => _root.common.postalCode,
			'form.postalCode.hint' => 'Weka ${_root.common.postalCode}',
			'form.postalCode.errors.required' => 'Tafadhali weka ${_root.common.postalCode} yako',
			'form.city.label' => _root.common.city,
			'form.city.hint' => 'Weka jina la ${_root.common.city}.',
			'form.city.errors.required' => 'Tafadhali weka jina la ${_root.common.city} yako.',
			'form.state.label' => _root.common.state,
			'form.state.hint' => 'Weka jina la ${_root.common.state}.',
			'form.state.errors.required' => 'Tafadhali weka jina la ${_root.common.state} yako.',
			'form.country.label' => _root.common.country,
			'form.country.hint' => 'Chagua ${_root.common.country}.',
			'form.country.errors.required' => 'Tafadhali chagua ${_root.common.country} yako',
			'form.otp.errors.required' => 'Tafadhali weka otp.',
			'form.otp.errors.invalid' => 'Tafadhali weka otp sahihi.',
			'form.title.label' => 'Kichwa',
			'form.title.hint' => 'Weka kichwa',
			'form.title.errors.required' => 'Tafadhali weka kichwa',
			'form.date.label' => ({required String label}) => '${label}',
			'form.date.hint' => ({required String label}) => 'Chagua ${_root.form.date.label(label: label)}',
			'form.date.errors.required' => ({required String label}) => 'Tafadhali chagua ${_root.form.date.label(label: label)}',
			'form.reason.label' => 'Sababu',
			'form.reason.hint' => 'Weka sababu',
			'form.reason.errors.required' => 'Tafadhali weka sababu',
			'form.withdrawMethod.label' => _root.common.withdrawMethod,
			'form.withdrawMethod.hint' => 'Chagua ${_root.common.withdrawMethod}',
			'form.withdrawMethod.errors.required' => 'Tafadhali chagua ${_root.common.withdrawMethod}',
			'form.fileField.label' => ({required String label}) => '${label}',
			'form.fileField.hint' => ({required String label}) => 'Pakia ${label}',
			'form.fileField.errors.required' => ({required String label}) => 'Tafadhali chagua ${label}',
			'form.note.label' => ({required String note}) => '${note}',
			'form.note.hint' => ({required String note}) => 'Weka ${_root.form.note.label(note: note)}',
			'form.note.errors.required' => ({required String note}) => 'Tafadhali weka ${_root.form.note.label(note: note)}',
			'form.gender.label' => _root.common.gender,
			'form.gender.hint' => 'Chagua ${_root.common.gender}',
			'form.gender.errors.required' => 'Tafadhali chagua ${_root.common.gender}',
			'form.anyField.label' => ({required String label}) => '${label}',
			'form.anyField.hint' => ({required String label}) => 'Weka ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.required' => ({required String label}) => 'Tafadhali weka ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.invalid' => ({required String label}) => 'Tafadhali weka ${_root.form.anyField.label(label: label)} sahihi',
			'form.anyDropdown.label' => ({required String label}) => '${label}',
			'form.anyDropdown.hint' => ({required String label}) => 'Chagua ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.required' => ({required String label}) => 'Tafadhali chagua ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.invalid' => ({required String label}) => 'Tafadhali chagua ${_root.form.anyDropdown.label(label: label)} sahihi',
			'action.next' => 'Inayofuata',
			'action.getStarted' => 'Anza',
			'action.skip' => 'Ruka',
			'action.select' => 'Chagua',
			'action.save' => 'Hifadhi',
			'action.signIn' => 'Ingia',
			'action.signUp' => 'Jisajili',
			'action.kContinue' => 'Endelea',
			'action.clearAll' => 'Futa Zote',
			'action.cancelRenting' => _root.common.cancelRenting,
			'action.send' => 'Tuma',
			'action.pay' => 'Lipa',
			'action.remove' => 'Ondoa',
			'action.goBack' => 'Rudi Nyuma',
			'action.buyNow' => 'Nunua Sasa',
			_ => null,
		} ?? switch (path) {
			'action.no' => 'Hapana',
			'action.open' => 'Fungua',
			'action.addProperty' => 'Ongeza Mali',
			'action.process' => 'Shughulikia',
			'action.approve' => 'Idhinisha',
			'action.reject' => 'Kataa',
			'action.viewRent' => 'Angalia Kodi',
			'action.openNavigationMenu' => 'Fungua menyu ya kusogeza',
			'action.seeAll' => 'Angalia Zote',
			'action.update' => 'Sasisha',
			'action.printTransaction' => 'Chapisha Muamala',
			'action.payoutRequest' => 'Ombi la Malipo',
			'action.addNew' => '+ Ongeza Mpya',
			'action.sendRequest' => 'Tuma Ombi',
			'action.print' => 'Chapisha',
			'action.requestForRefund' => 'Ombi la Marejesho',
			'action.previous' => 'Iliyotangulia',
			'action.delete' => 'Futa',
			'action.applyProperty' => 'Ombea Mali',
			'action.viewApplication' => 'Angalia Maombi',
			'action.inviteTenant' => 'Mwaliko wa Mpangaji',
			'action.inviteRent' => 'Mwaliko wa Kodi',
			'action.cancel' => 'Ghairi',
			'action.accept' => 'Kubali',
			'action.submit' => 'Wasilisha',
			'action.yes' => 'Ndio',
			'action.okay' => 'Sawa',
			'action.confirm' => 'Thibitisha',
			'action.apply' => 'Tuma',
			'action.reset' => 'Weka Upya',
			'action.retry' => 'Jaribu Tena',
			'action.viewAll' => 'Angalia Zote',
			'action.addMore' => 'Ongeza Zaidi',
			'action.done' => 'Kamilika',
			'pages.language.appbarTitle' => '${_root.action.select} ${_root.common.language}',
			'pages.onboard.onboardData.data1.title' => 'Tafuta Mali Yako',
			'pages.onboard.onboardData.data1.description' => 'Tumefanya iwe rahisi kupata mahali panapofaa maisha yako — iwe ni chumba, ghorofa, au nyumba.',
			'pages.onboard.onboardData.data2.title' => 'Ghorofa Mjini',
			'pages.onboard.onboardData.data2.description' => 'Tunakuokoa wakati kwa kulinganisha haraka na mali inayofaa kabla haijaondoka ili uweze kufurahia nyumba yako mpya, au uorodheshe yako mwenyewe bure.',
			'pages.onboard.onboardData.data3.title' => 'Nyumba Yako ya Starehe',
			'pages.onboard.onboardData.data3.description' => 'Ikiwa unatafuta mahali pa kuishi basi angalia nyumba zetu za kukodi. Tuna aina mbalimbali za nyumba za kuchagua kutoka nchi nzima.',
			'pages.signIn.title' => 'Karibu Tena',
			'pages.signIn.subtitle' => 'Ingia sasa ili uanze safari ya kushangaza.',
			'pages.signIn.extra.rememberMe' => 'Nikumbuke',
			'pages.signIn.extra.signUpNavigator' => ({required InlineSpanBuilder getStarted}) => TextSpan(children: [ const TextSpan(text: 'Huna akaunti? '), getStarted(_root.action.getStarted), ]), 
			'pages.signIn.extra.forgotPassword' => '${_root.common.forgotPassword}?',
			'pages.forgotPassword.title' => 'Umesahau nenosiri',
			'pages.forgotPassword.subtitle' => 'Weka anwani yako ya Barua Pepe ili kurejesha nenosiri lako.',
			'pages.otpVerification.title' => 'Uthibitisho',
			'pages.otpVerification.subtitle' => ({required String email}) => 'Pini ya tarakimu 6 imetumwa kwa anwani yako ya barua pepe. ${email}',
			'pages.otpVerification.extra.codeResend.codeSendIn' => ({required Object minutes, required Object seconds}) => 'Msimbo utatumwa baada ya ${minutes}:${seconds}',
			'pages.otpVerification.extra.codeResend.resendCode' => ({required InlineSpanBuilder resendCode}) => TextSpan(children: [ const TextSpan(text: ' '), resendCode('Tuma msimbo tena'), const TextSpan(text: ' '), ]), 
			'pages.resetPassword.title' => 'Weka upya nenosiri',
			'pages.resetPassword.subtitle' => 'Weka upya nenosiri lako ili kurejesha na kuingia katika akaunti yako',
			'pages.resetPassword.extra.dialog.title' => 'Imefanywa kwa ufanisi!',
			'pages.resetPassword.extra.dialog.subtitle' => 'Ingia kwa nenosiri lako jipya.\n Inakuelekeza kwenye Ingia...',
			'pages.signUp.title' => 'Fungua Akaunti',
			'pages.signUp.subtitle' => 'Jisajili sasa ili uanze safari ya kushangaza',
			'pages.signUp.extra.signInNavigator' => ({required InlineSpanBuilder signIn}) => TextSpan(children: [ const TextSpan(text: 'Una akaunti? '), signIn(_root.action.signIn), ]), 
			'pages.welcome.title' => 'Wewe ni nani?',
			'pages.welcome.subtitle' => 'Tafadhali chagua chaguo hapa chini.',
			'pages.welcome.extra.landlordTag' => 'Dhibiti mali zako mwenyewe',
			'pages.welcome.extra.tenantTag' => 'Ingia katika akaunti yako ya kodi',
			'pages.aboutUs.appbarTitle' => _root.common.aboutUs,
			'pages.termsAndConditions.appbarTitle' => _root.common.termsAndConditions,
			'pages.notificationList.appbarTitle' => 'Arifa',
			'pages.contactUs.appbarTitle' => _root.common.contactUs,
			'pages.contactUs.extra.messageHint' => 'Ujumbe...',
			'pages.cancelRenting.appbarTitle' => _root.common.cancelRenting,
			'pages.cancelRenting.title' => 'Kwa nini una ${_root.common.cancelRenting}?',
			'pages.cancelRenting.form.reason.hint' => 'Andika sababu',
			'pages.cancelRenting.form.reason.errors.required' => 'Tafadhali weka sababu ya kughairi kodi',
			'pages.invoiceDetails.appbarTitle' => _root.common.viewDetails,
			'pages.offlinePayment.appbarTitle' => 'Malipo ya Nje ya Mtandao',
			'pages.offlinePayment.form.paymentNote.label' => 'Kumbuka Malipo (${_root.common.optional})',
			'pages.offlinePayment.form.paymentNote.hint' => 'Weka maandishi fulani...',
			'pages.offlinePayment.extra.payAmount' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Kiasi cha Kulipa: '), amount, ]), 
			'pages.offlinePayment.extra.accountHolderName' => 'Jina la Mwenye Akaunti',
			'pages.offlinePayment.extra.accountNumber' => 'Namba ya Akaunti',
			'pages.offlinePayment.extra.swiftCode' => 'Msimbo wa Swift',
			'pages.offlinePayment.extra.branch' => 'Tawi',
			'pages.offlinePayment.extra.fileTypeHint' => ({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [ const TextSpan(text: 'Chagua '), fileType('JPG, PNG,PDF'), const TextSpan(text: ' Au faili za fomati '), fileType('DOC'), const TextSpan(text: ' pekee. Ukubwa wa faili '), fileSize('2000 KB'), ]), 
			'pages.paymentStatus.success.actionButton' => 'Angalia Ankara',
			'pages.paymentStatus.success.title' => _root.common.thankYou,
			'pages.paymentStatus.success.description' => 'Tutakagua malipo & kuyidhinisha ndani ya masaa 24.',
			'pages.paymentStatus.fail.actionButton' => 'Jaribu Tena',
			'pages.paymentStatus.fail.title' => 'Loo! Malipo Yameshindwa',
			'pages.paymentStatus.fail.description' => 'Muamala wako umeshindwa kwa sababu ya hitilafu ya kiufundi.',
			'pages.propertyDetails.extra.landlord' => ({required InlineSpan landlordName}) => TextSpan(children: [ TextSpan(text: '${_root.common.landlord}: '), landlordName, ]), 
			'pages.propertyDetails.extra.ratingReviews' => ({required InlineSpan rating, required InlineSpanBuilder reviews}) => TextSpan(children: [ rating, const TextSpan(text: ' '), reviews(_root.common.reviews), ]), 
			'pages.propertyDetails.extra.features' => ({required InlineSpanBuilder fa}) => TextSpan(children: [ const TextSpan(text: 'Vipengele '), fa('(Vifaa & Huduma)'), ]), 
			'pages.propertyDetails.extra.selectRentalPeriod' => 'Chagua Kipindi cha Kodi',
			'pages.propertyDetails.extra.writeAReview' => '+ Andika tathmini',
			'pages.search.appbarTitle' => 'Tafuta',
			'pages.search.extra.hint' => 'Tafuta viwanja, vyumba, vyumba vya kulala...',
			'pages.search.extra.noRecentSearch' => 'Huna utafutaji wa hivi karibuni.',
			'pages.subscriptionPlan.appbarTitle' => 'Chagua Mpango Wako',
			'pages.subscriptionPlan.extra.subscriptionPaymentSuccess' => 'Malipo ya usajili yamefanikiwa.\nUnaweza kufikia vipengele vilivyojisajili sasa.',
			'pages.landlordMaintenanceReport.totalMaintenanceCost' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Jumla ya Gharama ya Matengenezo: '), amount, ]), 
			'pages.landlordMaintenanceReport.maintenancePending' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}',
			'pages.landlordMaintenanceReport.maintenanceProcessing' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}',
			'pages.landlordMaintenanceReport.maintenanceCompleted' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}',
			'pages.landlordMaintenanceReport.maintenanceRejected' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}',
			'enums.propertyStatus.allProperty' => 'Mali Zote',
			'enums.propertyStatus.pending' => 'Inasubiri',
			'enums.propertyStatus.active' => 'Inatumika',
			'enums.propertyStatus.inactive' => 'Haifanyi kazi',
			'enums.propertyStatus.rejected' => 'Imekataliwa',
			'enums.propertyType.rent' => 'Kodi',
			'enums.propertyType.sale' => 'Uuzaji',
			'enums.propertyCategory.apartment' => 'Ghorofa',
			'enums.propertyCategory.house' => 'Nyumba',
			'enums.propertyCategory.commercial' => 'Biashara',
			'enums.propertyCategory.land' => 'Ardhi',
			'enums.propertyCategory.room' => 'Chumba',
			'enums.propertyCategory.unitOrFlat' => 'Sehemu / Fleti',
			'enums.propertyCategory.bungalow' => 'Bungalow',
			'enums.propertyCategory.plot' => 'Kiwanja',
			'enums.applicationStatus.all' => 'Zote',
			'enums.applicationStatus.pending' => 'Inasubiri',
			'enums.applicationStatus.processing' => 'Inashughulikiwa',
			'enums.applicationStatus.approved' => 'Imeidhinishwa',
			'enums.applicationStatus.rejected' => 'Imekataliwa',
			'enums.myRentStatus.pending' => 'Inasubiri',
			'enums.myRentStatus.processing' => 'Inashughulikiwa',
			'enums.myRentStatus.active' => 'Inatumika',
			'enums.myRentStatus.expired' => 'Imeisha Muda',
			'enums.myRentStatus.cancelled' => 'Imeghairiwa',
			'enums.maintenanceStatus.pending' => 'Inasubiri',
			'enums.maintenanceStatus.processing' => 'Inashughulikiwa',
			'enums.maintenanceStatus.rejected' => 'Imekataliwa',
			'enums.maintenanceStatus.completed' => 'Imekamilika',
			'enums.tenantProfileType.privateIndividual' => 'Binafsi (Mtu Mmoja)',
			'enums.tenantProfileType.company' => 'Kampuni',
			'enums.tenantType.newTenant' => 'Mpangaji Mpya',
			'enums.tenantType.activeTenant' => 'Mpangaji Anayefanya Kazi',
			'enums.tenantType.expiredTenant' => 'Mpangaji Aliyeisha Muda',
			'enums.paymentStatus.all' => 'Zote',
			'enums.paymentStatus.pending' => 'Inasubiri',
			'enums.paymentStatus.paid' => 'Imelipwa',
			'enums.paymentStatus.unpaid' => 'Haijalipwa',
			'enums.paymentStatus.rejected' => 'Imekataliwa',
			'enums.paymentStatus.refund' => 'Marejesho',
			'enums.paymentOptions.onlinePayment' => 'Malipo ya Mtandaoni',
			'enums.paymentOptions.offlinePayment' => 'Malipo ya Nje ya Mtandao',
			'enums.paymentType.securityDeposit' => 'Amana ya Usalama',
			'enums.paymentType.rentPayment' => 'Malipo ya Kodi',
			'enums.paymentType.subscription' => 'Usajili',
			'enums.gender.male' => 'Mwanamume',
			'enums.gender.female' => 'Mwanamke',
			'enums.gender.other' => 'Nyingine',
			'enums.ecRelation.wife' => 'Mke',
			'enums.ecRelation.parent' => 'Mzazi',
			'enums.ecRelation.friend' => 'Rafiki',
			'enums.ecRelation.brother' => 'Kaka',
			'enums.ecRelation.sister' => 'Dada',
			'enums.ecRelation.child' => 'Mtoto',
			'enums.vehicleType.car' => 'Gari',
			'enums.vehicleType.motorcycles' => 'Pikipiki',
			'enums.vehicleType.lorry' => 'Lori',
			'enums.sortBy.lowToHigh' => 'Chini kwenda Juu',
			'enums.sortBy.highToLow' => 'Juu kwenda Chini',
			'enums.residentialType.flat' => 'Fleti',
			'enums.residentialType.apartment' => 'Ghorofa',
			'enums.residentialType.condominium' => 'Kondominiamu',
			'enums.residentialType.serviceResidence' => 'Makazi ya Huduma',
			'enums.residentialType.studio' => 'Studio',
			'enums.residentialType.duplex' => 'Duplex',
			'enums.residentialType.townhouseCondo' => 'Nyumba ya Mjini Kondomu',
			'enums.residentialType.condo' => 'Kondomu / Makazi ya Huduma / Penthouse',
			'enums.residentialType.house' => 'Nyumba',
			'enums.residentialType.shoplot' => 'Sehemu ya Duka',
			'enums.residentialType.sharing' => 'Kushiriki nyumba / Fleti',
			'enums.residentialType.others' => 'Nyingine',
			'enums.floorRange.high' => 'Juu',
			'enums.floorRange.medium' => 'Kati',
			'enums.floorRange.low' => 'Chini',
			'enums.furnishings.fullyFurnished' => 'Samani Kamili',
			'enums.furnishings.partiallyFurnished' => 'Samani Kiasi',
			'enums.furnishings.notFurnished' => 'Bila Samani',
			'enums.commercialPropertyType.officeSpace' => 'Eneo la Ofisi',
			'enums.commercialPropertyType.retailSpace' => 'Eneo la Rejareja',
			'enums.commercialPropertyType.shopLot' => 'Sehemu ya Duka',
			'enums.commercialPropertyType.warehouseFactory' => 'Ghala / Kiwanda',
			'enums.commercialPropertyType.hotelResort' => 'Hoteli / Mapumziko',
			'enums.commercialPropertyType.sofo' => 'Sofo',
			'enums.commercialPropertyType.soho' => 'Soho',
			'enums.commercialPropertyType.sovo' => 'Sovo',
			'enums.commercialPropertyType.others' => 'Nyingine',
			'enums.landPropertyType.residential' => 'Makazi',
			'enums.landPropertyType.industrial' => 'Viwanda',
			'enums.landPropertyType.agricultural' => 'Kilimo',
			'enums.landPropertyType.commercial' => 'Biashara',
			'enums.landPropertyType.mixedDevelopment' => 'Maendeleo Mchanganyiko',
			'enums.landPropertyType.others' => 'Nyingine',
			'enums.minimumRentalPeriod.sixMonths' => 'Miezi 6',
			'enums.minimumRentalPeriod.oneYear' => 'Mwaka 1',
			'enums.minimumRentalPeriod.oneAndHalfYears' => 'Miaka 1.5',
			'enums.minimumRentalPeriod.twoYears' => 'Miaka 2',
			'enums.minimumRentalPeriod.twoAndHalfYears' => 'Miaka 2.5',
			'enums.dropdownDateFilter.daily' => 'Kila Siku',
			'enums.dropdownDateFilter.weekly' => 'Kila Wiki',
			'enums.dropdownDateFilter.monthly' => 'Kila Mwezi',
			'enums.dropdownDateFilter.yearly' => 'Kila Mwaka',
			'enums.dropdownDateFilter.custom' => 'Maalum',
			'enums.bungalowType.modern' => 'Ya Kisasa',
			'enums.bungalowType.cottage' => 'Kijumba',
			'enums.bungalowType.luxury' => 'Anasa',
			'enums.bungalowType.ecoSmart' => 'Eco / Smart',
			'enums.bungalowType.beachSide' => 'Kando ya Pwani',
			'enums.bungalowType.others' => 'Nyingine',
			_ => null,
		};
	}
}
