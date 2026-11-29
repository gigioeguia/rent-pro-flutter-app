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
class TranslationsNe with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsNe({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ne,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ne>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsNe _root = this; // ignore: unused_field

	@override 
	TranslationsNe $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsNe(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$ne common = _Translations$common$ne._(_root);
	@override late final _Translations$exceptions$ne exceptions = _Translations$exceptions$ne._(_root);
	@override late final _Translations$prompt$ne prompt = _Translations$prompt$ne._(_root);
	@override late final _Translations$form$ne form = _Translations$form$ne._(_root);
	@override late final _Translations$action$ne action = _Translations$action$ne._(_root);
	@override late final _Translations$pages$ne pages = _Translations$pages$ne._(_root);
	@override late final _Translations$enums$ne enums = _Translations$enums$ne._(_root);
}

// Path: common
class _Translations$common$ne implements Translations$common$en {
	_Translations$common$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get profile => 'प्रोफाइल';
	@override String get language => 'भाषा';
	@override String get subscriptionPlan => 'सदस्यता योजना';
	@override String get contactUs => 'हामीलाई सम्पर्क गर्नुहोस्';
	@override String get termsAndConditions => 'नियम तथा शर्तहरू';
	@override String get aboutUs => 'हाम्रो बारेमा';
	@override String get logout => 'बाहिर निस्कनुहोस्';
	@override String get editProfile => 'प्रोफाइल सम्पादन गर्नुहोस्';
	@override String get fullName => 'पूरा नाम';
	@override String get email => 'इमेल';
	@override String get mobileNumber => 'मोबाइल नम्बर';
	@override String get address => 'ठेगाना';
	@override String get postalCode => 'पोस्टल कोड';
	@override String get city => 'सहर';
	@override String get country => 'देश';
	@override String get state => 'प्रदेश';
	@override String get password => 'पासवर्ड';
	@override String get forgotPassword => 'पासवर्ड बिर्सनुभयो';
	@override String get tenant => 'भाडावाल';
	@override String get landlord => 'घरधनी';
	@override String get cancelRenting => 'भाडा रद्द गर्नुहोस्';
	@override String get startDate => 'सुरु मिति';
	@override String get endDate => 'समाप्ति मिति';
	@override String get fromDate => 'देखि मिति';
	@override String get toDate => 'सम्म मिति';
	@override String get online => 'अनलाइन';
	@override String get bankList => 'बैंकको सूची';
	@override String get withdrawMethod => 'निकासी विधि';
	@override String get uploadPaymentReceipt => 'भुक्तानी रसिद अपलोड गर्नुहोस्';
	@override TextSpan offlinePaymentNote({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [
		const TextSpan(text: 'नोट: '),
		note('The payment require manual approve by the admin within'),
		const TextSpan(text: ' '),
		duraion('24~48 hours.'),
	]);
	@override String get reviews => 'समीक्षाहरू';
	@override String get description => 'विवरण';
	@override String get about => 'बारेमा';
	@override String get propertyTypes => 'सम्पत्तिको प्रकार';
	@override String get features => 'विशेषताहरू';
	@override String get floorPlans => 'फ्लोर योजनाहरू';
	@override String get buildingDetails => 'भवन विवरण';
	@override String get buildingName => 'भवनको नाम';
	@override String get propertyAddress => 'सम्पत्तिको ठेगाना';
	@override String get completionYear => 'सम्पन्न भएको वर्ष';
	@override String get lotNumber => 'लट नम्बर';
	@override String get residentialType => 'आवासीय प्रकार';
	@override String get furnishings => 'फर्निसिङ्गहरू';
	@override String get floorRange => 'फ्लोरको दायरा';
	@override String get bedrooms => 'सुत्ने कोठाहरू';
	@override String get bathrooms => 'बाथरुमहरू';
	@override String get propertySize => 'सम्पत्तिको आकार';
	@override String get rentalPeriod => 'भाडा अवधि';
	@override String get securityDeposit => 'सुरक्षा निक्षेप';
	@override String get utilityBill => 'उपयोगिता बिल';
	@override String get facilities => 'सुविधाहरू';
	@override String get amenities => 'मनोरञ्जनका सुविधाहरू';
	@override String get expiringReason => 'म्याद सकिने कारण';
	@override String get tenantDetails => 'भाडावालको विवरण';
	@override String get typeOfTenant => 'भाडावालको प्रकार';
	@override String get tenantName => 'भाडावालको नाम';
	@override String get nidPassport => 'नागरिकता/राहदानी';
	@override String get nidPassportId => '${_root.common.nidPassport} ID';
	@override String get tenantId => 'भाडावालको ID';
	@override String get dateOfBirth => 'जन्म मिति';
	@override String get gender => 'लिङ्ग';
	@override String get nominee => 'मनोनित व्यक्ति';
	@override String get name => 'नाम';
	@override String get optional => 'ऐच्छिक';
	@override String get nomineeName => '${_root.common.nominee} ${_root.common.name}';
	@override String get nomineeEmail => '${_root.common.nominee} ${_root.common.email}';
	@override late final _Translations$common$nomineeMobile$ne nomineeMobile = _Translations$common$nomineeMobile$ne._(_root);
	@override String get emergencyContact => 'आपतकालीन सम्पर्क';
	@override String get relation => 'सम्बन्ध';
	@override String get relationWith => '${_root.common.relation} सँग';
	@override String get relationWithYou => '${_root.common.relationWith} तपाईं';
	@override String get company => 'कम्पनी';
	@override String get companyName => '${_root.common.company} ${_root.common.name}';
	@override String get companySSMNo => '${_root.common.company} SSM नं.';
	@override String get workplace => 'कार्यस्थल';
	@override String get officePhoneNo => 'कार्यालय फोन नम्बर';
	@override String get officeMobileNo => 'कार्यालय ${_root.common.mobileNumber}';
	@override String get vehicle => 'वाहन';
	@override late final _Translations$common$vehiclesInfo$ne vehiclesInfo = _Translations$common$vehiclesInfo$ne._(_root);
	@override String get vehiclesType => '${_root.common.vehicle} को प्रकार';
	@override late final _Translations$common$vehicleRegistrationNo$ne vehicleRegistrationNo = _Translations$common$vehicleRegistrationNo$ne._(_root);
	@override String get vehicleBrand => '${_root.common.vehicle} ब्रान्ड';
	@override String get rentProperty => 'सम्पत्ति भाडामा लिनुहोस्';
	@override String get propertyDetails => 'सम्पत्तिको विवरण';
	@override String get propertyId => 'सम्पत्ति ID';
	@override String get propertyType => 'सम्पत्तिको प्रकार';
	@override String get propertyName => 'सम्पत्तिको नाम';
	@override String get paymentDetails => 'भुक्तानी विवरण';
	@override String get monthlyRent => 'मासिक भाडा';
	@override String get thisMonthPayment => 'यस महिनाको भुक्तानी';
	@override String get totalPaidRent => 'जम्मा भुक्तानी गरिएको भाडा';
	@override String get dueRent => 'तिर्न बाँकी भाडा';
	@override String get rentStartDate => 'भाडा ${_root.common.startDate}';
	@override String get rentEndDate => 'भाडा ${_root.common.endDate}';
	@override String get status => 'स्थिति';
	@override String get rentAgreementPdf => 'भाडा सम्झौता PDF';
	@override String get noFile => 'कुनै फाइल छैन';
	@override String get tenantImageOp => 'भाडावालको तस्विर ${_root.common.optional}';
	@override String get addNewVechicle => 'नयाँ वाहन थप्नुहोस्';
	@override String get uploadNidPassport => 'नागरिकता/राहदानी अपलोड गर्नुहोस्';
	@override String get nidPassportUploadNote => 'केवल तस्विर फाइल प्रकार स्वीकार गरिनेछ। फाइल सीमा २.५ MB सम्म।';
	@override String get search => 'खोज्नुहोस्';
	@override String get sortBy => 'क्रमबद्ध गर्नुहोस्';
	@override String get subscription => 'सदस्यता';
	@override String get downloading => 'डाउनलोड हुँदै...';
	@override String get downloadSuccess => 'फाइल सफलतापूर्वक डाउनलोड भयो!';
	@override String get addPropertyBannerTitle => 'आफ्नो सम्पत्ति भाडामा दिन खोज्दै हुनुहुन्छ?';
	@override String get application => 'आवेदन';
	@override String get tenantHasPaidDeposit => 'भाडावालले निक्षेप तिरेको छ।';
	@override String get askProcessingRentApplication => 'के तपाईं भाडा सम्पत्तिको लागि यो अनुरोध प्रक्रिया गर्न निश्चित हुनुहुन्छ?';
	@override String get dateAndTime => 'मिति र समय';
	@override String get applicationDetails => 'आवेदन विवरण';
	@override String get depositStatus => 'निक्षेपको स्थिति';
	@override String get uploadRentAgreement => 'भाडा सम्झौता अपलोड गर्नुहोस्';
	@override String get uploadFilePDF => 'फाइल अपलोड गर्नुहोस् (PDF)';
	@override String get askSelectRentAgreement => 'कृपया एउटा सम्झौता कागजात फाइल चयन गर्नुहोस्।';
	@override String get landlordRentAgreementPDF => 'घरधनीको भाडा सम्झौता PDF';
	@override String get tenantRentAgreementPDF => 'भाडावालको भाडा सम्झौता PDF';
	@override TextSpan landlordApplicationApproveNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'नोट: '),
		note('Only approve the application after tenant make a deposit payment.'),
	]);
	@override String get reasonOfRejection => 'अस्वीकारको कारण';
	@override String get youveRejectedThisApplication => 'तपाईंले यो आवेदन अस्वीकार गर्नुभयो';
	@override String get landlordDetails => 'घरधनीको विवरण';
	@override String get landlordName => 'घरधनीको नाम';
	@override String get downloadRentAgreement => 'भाडा सम्झौता डाउनलोड गर्नुहोस्';
	@override TextSpan acceptTermsConditions({required InlineSpanBuilder toc}) => TextSpan(children: [
		toc('नियम तथा शर्तहरू'),
		const TextSpan(text: ' स्वीकार गर्नुहोस्'),
	]);
	@override TextSpan tenantAgreementSignNote1({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'नोट: '),
		note('Please download and read the agreement. Please send the signed agreement to landlord via WhatsApp or email.'),
	]);
	@override TextSpan tenantAgreementSignNote2({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'नोट: '),
		note('Landlord approves the application, when the tenant pays the security, utility, and one-month advance rental payment.'),
	]);
	@override TextSpan completeRentAgreementPdf({required InlineSpanBuilder complete}) => TextSpan(children: [
		const TextSpan(text: 'भाडा सम्झौता (PDF) '),
		complete('Complete Agreement'),
	]);
	@override TextSpan tenantApplicationDepositNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'नोट : '),
		note('Landlord approves the application, when the tenant pays the security, utility, and one-month advance rental payment.'),
	]);
	@override String get whatsapp => 'व्हाट्सएप';
	@override String get applicationList => 'आवेदन सूची';
	@override String get viewDetails => 'विवरण हेर्नुहोस्';
	@override String get searchHint => '${_root.common.search}...';
	@override String get home => 'गृहपृष्ठ';
	@override String get dashboard => 'ड्यासबोर्ड';
	@override String get tenants => 'भाडावालहरू';
	@override String get maintenance => 'मर्मतसम्भार';
	@override String get maintenanceList => 'मर्मतसम्भार सूची';
	@override String get maintenanceReport => 'मर्मतसम्भार रिपोर्ट';
	@override String get labor => 'श्रमिक';
	@override String get applications => 'आवेदनहरू';
	@override String get rentInvitation => 'भाडाको निमन्त्रणा';
	@override String get payment => 'भुक्तानी';
	@override String get rentPayment => 'भाडा भुक्तानी';
	@override String get depositUtilityPayment => 'निक्षेप र उपयोगिता भुक्तानी';
	@override String get refundRequest => 'फिर्ता अनुरोध';
	@override String get withdrawRequest => 'निकासी अनुरोध';
	@override String get myProperty => 'मेरो सम्पत्ति';
	@override String get myRent => 'मेरो भाडा';
	@override String get wishlist => 'इच्छा सूची';
	@override String get properties => 'सम्पत्तिहरू';
	@override String get allProperties => 'सबै सम्पत्तिहरू';
	@override String get totalPropery => 'कुल सम्पत्ति';
	@override String get occupied => 'ओगटेको';
	@override String get vacant => 'खाली';
	@override String get accounting => 'लेखा';
	@override String get totalIncome => 'कुल आय';
	@override String get totalExpense => 'कुल खर्च';
	@override String get currentBalance => 'हालको ब्यालेन्स';
	@override String get totalWithdrawal => 'कुल (निकासी)';
	@override String get totalProperties => 'कुल सम्पत्तिहरू';
	@override String get totalTenant => 'कुल भाडावाल';
	@override String get totalRentPaid => 'जम्मा भाडा भुक्तानी';
	@override String get totalRentDue => 'जम्मा तिर्न बाँकी भाडा';
	@override String get totalApplication => 'कुल आवेदन';
	@override String get pendingApplication => 'विचाराधीन आवेदन';
	@override String get processingApplication => 'प्रशोधन भइरहेको आवेदन';
	@override String get approveApplication => 'स्वीकृत आवेदन';
	@override String get rejectApplication => 'अस्वीकृत आवेदन';
	@override String get maintenanceCost => 'मर्मतसम्भार खर्च';
	@override String get transactionSummary => 'कारोबार सारांश';
	@override String get maintenanceRequest => 'मर्मतसम्भार अनुरोध';
	@override String get notifications => 'सूचनाहरू';
	@override String get myProperties => 'मेरा सम्पत्तिहरू';
	@override String get recommendationProperties => 'सिफारिस गरिएका सम्पत्तिहरू';
	@override String get laborList => 'श्रमिक सूची';
	@override String get addLabor => 'श्रमिक थप्नुहोस्';
	@override String get laborDetails => 'श्रमिक विवरण';
	@override String get laborSalary => 'श्रमिकको तलब';
	@override String get editLabor => 'श्रमिक सम्पादन गर्नुहोस्';
	@override String get addNewLabor => 'नयाँ श्रमिक थप्नुहोस्';
	@override String get enterAmount => 'रकम प्रविष्ट गर्नुहोस्';
	@override String get maintenanceDetails => 'मर्मतसम्भार विवरण';
	@override String get laborName => 'श्रमिकको नाम';
	@override String get comment => 'टिप्पणी';
	@override String get image => 'तस्विर';
	@override String get complete => 'पूरा';
	@override String get details => 'विवरणहरू';
	@override String get title => 'शीर्षक';
	@override String get date => 'मिति';
	@override String get reason => 'कारण';
	@override String get edit => 'सम्पादन गर्नुहोस्';
	@override String get property => 'सम्पत्ति';
	@override String get completeYourProfile => 'आफ्नो प्रोफाइल पूरा गर्नुहोस्';
	@override String get profileImage => 'प्रोफाइल तस्विर';
	@override String get imagePickHint => 'केवल JPEG र PNG तस्विर १२८x१२८ पिक्सेलको अधिकतम आकार सहित।';
	@override String get invoiceId => 'बिजक ID';
	@override String get depositAmount => 'निक्षेप रकम';
	@override String get landlordPhone => 'घरधनीको फोन';
	@override String get rentalAdvance => 'भाडा (अग्रिम)';
	@override String get totalAmount => 'कुल रकम';
	@override String get rentAmount => 'भाडा रकम';
	@override String get adminCharge => 'व्यवस्थापक शुल्क';
	@override String get editAccount => 'खाता सम्पादन गर्नुहोस्';
	@override String get addNewAccount => 'नयाँ खाता थप्नुहोस्';
	@override String get transactionId => 'कारोबार ID';
	@override String get transactionType => 'कारोबारको प्रकार';
	@override String get requestDate => 'अनुरोध मिति';
	@override String get amount => 'रकम';
	@override String get fee => 'शुल्क';
	@override String get paymentStatus => 'भुक्तानीको स्थिति';
	@override String get generatedTime => 'उत्पन्न गरिएको समय';
	@override TextSpan systemGeneratedReportHint({required InlineSpan appName}) => TextSpan(children: [
		const TextSpan(text: 'यो '),
		appName,
		const TextSpan(text: ' को प्रणालीद्वारा उत्पन्न गरिएको रिपोर्ट हो'),
	]);
	@override String get withdrawHistory => 'निकासी इतिहास';
	@override String get history => 'इतिहास';
	@override String get withdrawAmount => 'निकासी रकम';
	@override String get availableBalance => 'उपलब्ध ब्यालेन्स';
	@override String get withdrawCharge => 'निकासी शुल्क';
	@override String get paymentMethod => 'भुक्तानी विधि';
	@override String get requestSendSuccess => 'अनुरोध सफलतापूर्वक पठाइयो!';
	@override String get paymentReceiptSubmitSuccess => 'भुक्तानी रसिद सफलतापूर्वक पेश गरियो।';
	@override String get refundReason => 'फिर्ताको कारण';
	@override String get note => 'नोट';
	@override String get refundReceiveSuccess => 'फिर्ता सफलतापूर्वक प्राप्त भयो।';
	@override String get downloadPaymentReceipt => 'भुक्तानी रसिद डाउनलोड गर्नुहोस्';
	@override String get invoice => 'बिजक';
	@override String get selectPropertyToSeeInvoice => 'बिजक नम्बर हेर्नको लागि सम्पत्ति चयन गर्नुहोस्...';
	@override String get bankAccName => 'बैंक खाता नाम';
	@override String get bankName => 'बैंकको नाम';
	@override String get bankAccNum => 'बैंक खाता नम्बर';
	@override String get thankYou => 'धन्यवाद!';
	@override String get basicInfo => 'आधारभूत जानकारी';
	@override String get descriptionPricing => 'विवरण र मूल्य निर्धारण';
	@override String get contact => 'सम्पर्क';
	@override String get photos => 'तस्विरहरू';
	@override String get successfullySubmitted => 'सफलतापूर्वक पेश गरियो!';
	@override String get editProperty => 'सम्पत्ति सम्पादन गर्नुहोस्';
	@override String get addNewProperty => 'नयाँ सम्पत्ति थप्नुहोस्';
	@override String get propertyManageRequestSuccess => 'तपाईंको विज्ञापन समीक्षाको लागि पेश गरिएको छ।';
	@override String get postAnotherProperty => 'अर्को सम्पत्ति पोस्ट गर्नुहोस्';
	@override String get browseYourProperty => 'आफ्नो सम्पत्ति ब्राउज गर्नुहोस्';
	@override TextSpan stepIndicator({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [
		const TextSpan(text: 'चरण '),
		step,
		const TextSpan(text: ' को '),
		totalSteps,
	]);
	@override String get whatWouldYouLikeToPost => 'तपाईं के पोस्ट गर्न चाहनुहुन्छ?';
	@override String get category => 'श्रेणी';
	@override String get invalidCategory => 'अवैध श्रेणी';
	@override String get unitNumber => 'इकाई नम्बर';
	@override String get sqft => 'वर्ग फुट';
	@override String get propertySizeMustBeGreaterThan0 => 'सम्पत्तिको आकार शून्य भन्दा ठूलो हुनुपर्छ';
	@override String get whatAreTheFacility => 'सुविधाहरू के हुन्?';
	@override String get whatAreTheAmenity => 'मनोरञ्जनका सुविधाहरू के हुन्?';
	@override String get parkingLot => 'पार्किङ स्थल';
	@override String get houseType => 'घरको प्रकार';
	@override String get value => 'मूल्य';
	@override String get unitLotSize => 'इकाई / लट आकार';
	@override String get landSize => 'जग्गाको आकार';
	@override String get acres => 'एकर';
	@override String get roomSize => 'कोठाको आकार';
	@override String get askTenantPreference => 'तपाईंको भाडावालको प्राथमिकता के हो?';
	@override String get couple => 'दम्पती';
	@override String describeTheProperty({required String propertyType}) => '${propertyType} को वर्णन गर्नुहोस्';
	@override String get adTitle => 'विज्ञापन शीर्षक';
	@override String get minimumRentalPeriod => 'न्यूनतम भाडा अवधि';
	@override String get whatsappNumber => '${_root.common.whatsapp} नम्बर';
	@override String get hideOrDisplayEmail => 'इमेल ठेगाना लुकाउनुहोस् वा देखाउनुहोस्';
	@override String thankYouForPostingProperty({required String appName}) => '${appName} मा पोस्ट गर्नुभएकोमा धन्यवाद!';
	@override String get propertyList => 'सम्पत्ति सूची';
	@override String get newInviteRent => 'नयाँ भाडा निमन्त्रणा';
	@override String get rentAgreement => 'भाडा सम्झौता';
	@override String get rentDetails => 'भाडा विवरण';
	@override TextSpan landlordRentInvitationPendingNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'नोट: '),
		note('Please wait for the tenant to accept the invitation.'),
	]);
	@override String get rent => 'भाडा';
	@override String get editTenant => 'भाडावाल सम्पादन गर्नुहोस्';
	@override String get addNewTenant => 'नयाँ भाडावाल थप्नुहोस्';
	@override String get shareInstallLink => 'स्थापना लिंक साझा गर्नुहोस्';
	@override String get tenantList => 'भाडावाल सूची';
	@override String get editMaintenanceRequest => 'मर्मतसम्भार अनुरोध सम्पादन गर्नुहोस्';
	@override String get addNewMaintenance => 'नयाँ मर्मतसम्भार थप्नुहोस्';
	@override String get landlordId => 'घरधनी ID';
	@override TextSpan tenantAgrementUnderReviewNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'नोट '),
		note('Your agreement is under review. Please wait until landlord apporves your rent.'),
	]);
	@override String get editReview => 'समीक्षा सम्पादन गर्नुहोस्';
	@override String get writeAReview => 'समीक्षा लेख्नुहोस्';
	@override String get selectRating => 'मूल्याङ्कन चयन गर्नुहोस्';
	@override String get enterYourOpinion => 'आफ्नो राय प्रविष्ट गर्नुहोस्';
	@override String get askToEnterReviewMsg => 'कृपया समीक्षा सन्देश प्रविष्ट गर्नुहोस्';
	@override String get pressBackAgainToExit => 'बाहिर निस्कन फेरि ब्याक थिच्नुहोस्।';
	@override String get selectPaymentMethod => 'भुक्तानी विधि चयन गर्नुहोस्';
	@override String get filter => 'फिल्टर';
	@override String get perMonth => '/१ महिना';
	@override String searchHintWithAppName({required String appName}) => '${appName} मा केहि पनि खोज्नुहोस्...';
	@override String get propertyInfo => 'सम्पत्ति जानकारी';
	@override String get units => 'इकाईहरू';
	@override String get depositPeriod => 'निक्षेप अवधि';
	@override String get facilitiesList => 'सुविधाहरूको सूची';
	@override String get facility => 'सुविधा';
	@override String get amenity => 'मनोरञ्जनको सुविधा';
	@override String get amenitiesList => 'मनोरञ्जनका सुविधाहरूको सूची';
	@override String get addNewFacility => 'नयाँ सुविधा थप्नुहोस्';
	@override String get editFacility => 'सुविधा सम्पादन गर्नुहोस्';
	@override String get facilityName => 'सुविधाको नाम';
	@override String get amenityName => 'मनोरञ्जनको सुविधाको नाम';
	@override String get addNewAmenity => 'नयाँ मनोरञ्जनको सुविधा थप्नुहोस्';
	@override String get editAmenity => 'मनोरञ्जनको सुविधा सम्पादन गर्नुहोस्';
	@override String get family => 'परिवार';
	@override String get lateFee => 'ढिलो शुल्क';
	@override String get lateFeeAfterDays => '${_root.common.lateFee} पछि (दिन)';
	@override String propertyPricing({required String propertyType}) => '${propertyType} मूल्य निर्धारण';
	@override String get thankYouSoMuchYouHaveJustPublishedYourProperty => 'तपाईंलाई धेरै धेरै धन्यवाद, तपाईंले भर्खर आफ्नो सम्पत्ति प्रकाशित गर्नुभयो';
	@override String get titleAndDescription => 'शीर्षक र विवरण';
	@override String get rentPricing => 'भाडा मूल्य निर्धारण';
	@override String get step => 'चरण';
	@override String get of => 'को';
	@override String get pricing => 'मूल्य निर्धारण';
	@override String get sameRentForAllUnit => 'सबै एकाइको लागि समान भाडा';
	@override String get unit => 'इकाई';
	@override String get pleaseSelectAnUnitFirst => 'कृपया पहिले एउटा एकाई चयन गर्नुहोस्।';
	@override String get saleAmount => 'बिक्री रकम';
	@override String get selectCategory => 'एउटा श्रेणी चयन गर्नुहोस्';
	@override String get pleaseSelectACategory => 'कृपया एउटा श्रेणी चयन गर्नुहोस्';
	@override String get pleaseEnterAdTitle => 'कृपया विज्ञापन शीर्षक प्रविष्ट गर्नुहोस्';
	@override String get addCoverPhoto => 'कभर फोटो थप्नुहोस्';
	@override String get findAProperty => 'सम्पत्ति खोज्नुहोस्';
	@override String get categories => 'श्रेणीहरू';
	@override String get recmmendedProperties => 'सिफारिस गरिएका सम्पत्तिहरू';
	@override String get recentSearch => 'भर्खरको खोजी';
	@override String get pleaseEnterYourAccountNumber => 'कृपया आफ्नो खाता नम्बर प्रविष्ट गर्नुहोस्।';
	@override String get pleaseSelectALanguageToContinue => 'जारी राख्न कृपया एउटा भाषा चयन गर्नुहोस्।';
	@override String get subscribe => 'सदस्यता लिनुहोस्';
	@override String get noFacilitiesFound => 'कुनै सुविधा फेला परेन!';
	@override String get invalidLaborDetailsPleaseTryAgain => 'अवैध श्रमिक विवरण, कृपया फेरि प्रयास गर्नुहोस्';
	@override String get maintenanceWork => 'मर्मतसम्भार कार्य';
	@override String get selectLabor => 'श्रमिक चयन गर्नुहोस्';
	@override String get enterMaintenanceCost => 'मर्मतसम्भार खर्च प्रविष्ट गर्नुहोस्';
	@override String get pleaseEnterMaintenanceCost => 'कृपया मर्मतसम्भार खर्च प्रविष्ट गर्नुहोस्';
	@override String get writeComment => 'टिप्पणी लेख्नुहोस्';
	@override String get maintenancePending => 'मर्मतसम्भार विचाराधीन';
	@override String get yourEarnings => 'तपाईंको आम्दानी';
	@override String get totalPaid => 'कुल भुक्तानी';
	@override String get linkANewBankAccount => 'नयाँ बैंक खाता लिंक गर्नुहोस्';
	@override String get payoutRequest => 'भुक्तानी अनुरोध';
}

// Path: exceptions
class _Translations$exceptions$ne implements Translations$exceptions$en {
	_Translations$exceptions$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get somethingWentWrong => 'केही गल्ती भयो, कृपया फेरि प्रयास गर्नुहोस्';
	@override String get noNidPassport => 'नागरिकता/राहदानीको तस्विर उपलब्ध छैन।';
	@override String get noRentPropertyFound => 'यस भाडावालको लागि कुनै भाडा सम्पत्ति फेला परेन।';
	@override String get noPropertyFoundWithKeyWord => 'कुनै सम्पत्ति फेला परेन!\nकृपया फरक किवर्डहरू प्रयोग गरी प्रयास गर्नुहोस्';
	@override String get noSubscriptionFoundRefreshPage => 'कुनै सदस्यता योजना फेला परेन!\nकृपया पृष्ठ रिफ्रेस गरी फेरि प्रयास गर्नुहोस्।';
	@override String invalidApiDataRefreshPage({required String dataType}) => 'अवैध ${dataType} जानकारी! कृपया पृष्ठ रिफ्रेस गरी फेरि प्रयास गर्नुहोस्।';
	@override String get invalidDownloadUrl => 'अवैध डाउनलोड url!';
	@override String failedToSaveFile({required String error}) => 'फाइल बचत गर्न असफल भयो! ${error}';
	@override String errorOpeningFile({required String error}) => 'फाइल खोल्दा त्रुटि! ${error}';
	@override String get noVehicleInfoProvided => 'कुनै वाहन जानकारी उपलब्ध छैन।';
	@override String get yourApplicationRejected => 'तपाईंको आवेदन अस्वीकृत भएको छ';
	@override late final _Translations$exceptions$noApplicationFoundHint$ne noApplicationFoundHint = _Translations$exceptions$noApplicationFoundHint$ne._(_root);
	@override late final _Translations$exceptions$noPropertyFoundHint$ne noPropertyFoundHint = _Translations$exceptions$noPropertyFoundHint$ne._(_root);
	@override String get noImageProvided => 'कुनै तस्विर उपलब्ध छैन';
	@override late final _Translations$exceptions$noStatusMaintenantFound$ne noStatusMaintenantFound = _Translations$exceptions$noStatusMaintenantFound$ne._(_root);
	@override String get noDepositFound => 'कुनै सुरक्षा निक्षेप फेला परेन!\nउपलब्ध भएपछि तपाईंले सुरक्षा निक्षेपहरू हेर्न सक्नुहुन्छ';
	@override String get noRentPaymentFound => 'कुनै भाडा भुक्तानी फेला परेन!\nउपलब्ध भएपछि तपाईंले भाडा भुक्तानीहरू हेर्न सक्नुहुन्छ';
	@override String get transactionSummaryApiException => 'कारोबार सारांश प्राप्त गर्न असफल भयो।';
	@override String get noWithdrawRequestFound => 'कुनै अनुरोध फेला परेन!\nयहाँ हेर्नको लागि कृपया निकासी अनुरोध सिर्जना गर्ने प्रयास गर्नुहोस्।';
	@override String get withdrawRequestNotApproved => 'यो निकासी अनुरोध स्वीकृत भएको छैन!.';
	@override String get nonZeroError => 'कृपया शून्य भन्दा ठूलो वैध रकम प्रविष्ट गर्नुहोस्।';
	@override String minAmountError({required String minValue}) => 'रकम कम्तिमा ${minValue} हुनुपर्छ।';
	@override String maxAmountError({required String maxValue}) => 'रकम ${maxValue} भन्दा बढी हुनु हुँदैन।';
	@override String get selectPaymentMethodHint => 'कृपया पहिले भुक्तानी विधि चयन गर्नुहोस्।';
	@override late final _Translations$exceptions$noStatusRefundReqFound$ne noStatusRefundReqFound = _Translations$exceptions$noStatusRefundReqFound$ne._(_root);
	@override late final _Translations$exceptions$refundRequestHint$ne refundRequestHint = _Translations$exceptions$refundRequestHint$ne._(_root);
	@override String oneToTenRequiredField({required String value}) => 'कृपया ${value} को संख्या चयन गर्नुहोस्';
	@override String get invalidDateRange => 'अवैध मिति दायरा।';
	@override String valueMustBeGreaterThanZero({required String value}) => '${value} शून्य भन्दा ठूलो हुनुपर्छ।';
	@override late final _Translations$exceptions$editProperty$ne editProperty = _Translations$exceptions$editProperty$ne._(_root);
	@override late final _Translations$exceptions$rentInvitation$ne rentInvitation = _Translations$exceptions$rentInvitation$ne._(_root);
	@override String get notenantFoundList => 'कुनै भाडावाल छैनन्!\nयहाँ हेर्नको लागि कृपया एउटा भाडावाल थप्ने प्रयास गर्नुहोस्।';
	@override String get noFeaturesProvided => 'कुनै विशेषताहरू उपलब्ध छैनन्।';
	@override String get noNotificationFound => 'कुनै सूचना उपलब्ध छैन।\nउपलब्ध भएपछि तपाईंले आफ्नो सूचना यहाँ हेर्न सक्नुहुन्छ।';
	@override String get noFacilitiesFound => 'कुनै सुविधा फेला परेन।';
	@override String get noAmenitiesFound => 'कुनै मनोरञ्जनको सुविधा फेला परेन!';
	@override String get noLaborFound => 'कुनै श्रमिक फेला परेन\nकृपया पछि फेरि प्रयास गर्नुहोस्।';
	@override String get areYouSureYouWantToRemoveThisUnit => 'के तपाईं यो एकाई हटाउन निश्चित हुनुहुन्छ?';
}

// Path: prompt
class _Translations$prompt$ne implements Translations$prompt$en {
	_Translations$prompt$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$logout$ne logout = _Translations$prompt$logout$ne._(_root);
	@override late final _Translations$prompt$application$ne application = _Translations$prompt$application$ne._(_root);
	@override late final _Translations$prompt$labor$ne labor = _Translations$prompt$labor$ne._(_root);
	@override late final _Translations$prompt$maintenanceRequest$ne maintenanceRequest = _Translations$prompt$maintenanceRequest$ne._(_root);
	@override late final _Translations$prompt$withdrawMethod$ne withdrawMethod = _Translations$prompt$withdrawMethod$ne._(_root);
	@override late final _Translations$prompt$unsavedChanges$ne unsavedChanges = _Translations$prompt$unsavedChanges$ne._(_root);
	@override late final _Translations$prompt$property$ne property = _Translations$prompt$property$ne._(_root);
	@override late final _Translations$prompt$rentInvitation$ne rentInvitation = _Translations$prompt$rentInvitation$ne._(_root);
	@override late final _Translations$prompt$sessionExpired$ne sessionExpired = _Translations$prompt$sessionExpired$ne._(_root);
	@override late final _Translations$prompt$noInternet$ne noInternet = _Translations$prompt$noInternet$ne._(_root);
	@override late final _Translations$prompt$permissionHandler$ne permissionHandler = _Translations$prompt$permissionHandler$ne._(_root);
	@override late final _Translations$prompt$imagePicker$ne imagePicker = _Translations$prompt$imagePicker$ne._(_root);
	@override late final _Translations$prompt$verificationDialog$ne verificationDialog = _Translations$prompt$verificationDialog$ne._(_root);
	@override late final _Translations$prompt$notification$ne notification = _Translations$prompt$notification$ne._(_root);
	@override late final _Translations$prompt$genericDeletePrompt$ne genericDeletePrompt = _Translations$prompt$genericDeletePrompt$ne._(_root);
	@override late final _Translations$prompt$subscriptionModal$ne subscriptionModal = _Translations$prompt$subscriptionModal$ne._(_root);
}

// Path: form
class _Translations$form$ne implements Translations$form$en {
	_Translations$form$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$fullName$ne fullName = _Translations$form$fullName$ne._(_root);
	@override late final _Translations$form$email$ne email = _Translations$form$email$ne._(_root);
	@override late final _Translations$form$password$ne password = _Translations$form$password$ne._(_root);
	@override late final _Translations$form$confirmPassword$ne confirmPassword = _Translations$form$confirmPassword$ne._(_root);
	@override late final _Translations$form$mobileNumber$ne mobileNumber = _Translations$form$mobileNumber$ne._(_root);
	@override late final _Translations$form$address1$ne address1 = _Translations$form$address1$ne._(_root);
	@override late final _Translations$form$address2$ne address2 = _Translations$form$address2$ne._(_root);
	@override late final _Translations$form$postalCode$ne postalCode = _Translations$form$postalCode$ne._(_root);
	@override late final _Translations$form$city$ne city = _Translations$form$city$ne._(_root);
	@override late final _Translations$form$state$ne state = _Translations$form$state$ne._(_root);
	@override late final _Translations$form$country$ne country = _Translations$form$country$ne._(_root);
	@override late final _Translations$form$otp$ne otp = _Translations$form$otp$ne._(_root);
	@override late final _Translations$form$title$ne title = _Translations$form$title$ne._(_root);
	@override late final _Translations$form$date$ne date = _Translations$form$date$ne._(_root);
	@override late final _Translations$form$reason$ne reason = _Translations$form$reason$ne._(_root);
	@override late final _Translations$form$withdrawMethod$ne withdrawMethod = _Translations$form$withdrawMethod$ne._(_root);
	@override late final _Translations$form$fileField$ne fileField = _Translations$form$fileField$ne._(_root);
	@override late final _Translations$form$note$ne note = _Translations$form$note$ne._(_root);
	@override late final _Translations$form$gender$ne gender = _Translations$form$gender$ne._(_root);
	@override late final _Translations$form$anyField$ne anyField = _Translations$form$anyField$ne._(_root);
	@override late final _Translations$form$anyDropdown$ne anyDropdown = _Translations$form$anyDropdown$ne._(_root);
}

// Path: action
class _Translations$action$ne implements Translations$action$en {
	_Translations$action$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get next => 'अर्को';
	@override String get getStarted => 'सुरु गर्नुहोस्';
	@override String get skip => 'छोड्नुहोस्';
	@override String get select => 'चयन गर्नुहोस्';
	@override String get save => 'बचत गर्नुहोस्';
	@override String get signIn => 'साइन इन गर्नुहोस्';
	@override String get signUp => 'साइन अप गर्नुहोस्';
	@override String get kContinue => 'जारी राख्नुहोस्';
	@override String get clearAll => 'सबै खाली गर्नुहोस्';
	@override String get cancelRenting => _root.common.cancelRenting;
	@override String get send => 'पठाउनुहोस्';
	@override String get pay => 'भुक्तानी गर्नुहोस्';
	@override String get remove => 'हटाउनुहोस्';
	@override String get goBack => 'पछाडि जानुहोस्';
	@override String get buyNow => 'अहिले नै किन्नुहोस्';
	@override String get no => 'होइन';
	@override String get open => 'खोल्नुहोस्';
	@override String get addProperty => 'सम्पत्ति थप्नुहोस्';
	@override String get process => 'प्रक्रिया';
	@override String get approve => 'अनुमोदन गर्नुहोस्';
	@override String get reject => 'अस्वीकार गर्नुहोस्';
	@override String get viewRent => 'भाडा हेर्नुहोस्';
	@override String get openNavigationMenu => 'नेभिगेसन मेनु खोल्नुहोस्';
	@override String get seeAll => 'सबै हेर्नुहोस्';
	@override String get update => 'अद्यावधिक गर्नुहोस्';
	@override String get printTransaction => 'कारोबार प्रिन्ट गर्नुहोस्';
	@override String get payoutRequest => 'भुक्तानी अनुरोध';
	@override String get addNew => '+ नयाँ थप्नुहोस्';
	@override String get sendRequest => 'अनुरोध पठाउनुहोस्';
	@override String get print => 'प्रिन्ट गर्नुहोस्';
	@override String get requestForRefund => 'फिर्ताको लागि अनुरोध';
	@override String get previous => 'अघिल्लो';
	@override String get delete => 'मेटाउनुहोस्';
	@override String get applyProperty => 'सम्पत्ति आवेदन गर्नुहोस्';
	@override String get viewApplication => 'आवेदन हेर्नुहोस्';
	@override String get inviteTenant => 'भाडावाललाई आमन्त्रित गर्नुहोस्';
	@override String get inviteRent => 'भाडा निमन्त्रणा';
	@override String get cancel => 'रद्द गर्नुहोस्';
	@override String get accept => 'स्वीकार गर्नुहोस्';
	@override String get submit => 'पेश गर्नुहोस्';
	@override String get yes => 'हो';
	@override String get okay => 'ठीक छ';
	@override String get confirm => 'पुष्टि गर्नुहोस्';
	@override String get apply => 'लागू गर्नुहोस्';
	@override String get reset => 'रिसेट गर्नुहोस्';
	@override String get retry => 'पुन: प्रयास गर्नुहोस्';
	@override String get viewAll => 'सबै हेर्नुहोस्';
	@override String get addMore => 'थप थप्नुहोस्';
	@override String get done => 'सम्पन्न भयो';
}

// Path: pages
class _Translations$pages$ne implements Translations$pages$en {
	_Translations$pages$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$language$ne language = _Translations$pages$language$ne._(_root);
	@override late final _Translations$pages$onboard$ne onboard = _Translations$pages$onboard$ne._(_root);
	@override late final _Translations$pages$signIn$ne signIn = _Translations$pages$signIn$ne._(_root);
	@override late final _Translations$pages$forgotPassword$ne forgotPassword = _Translations$pages$forgotPassword$ne._(_root);
	@override late final _Translations$pages$otpVerification$ne otpVerification = _Translations$pages$otpVerification$ne._(_root);
	@override late final _Translations$pages$resetPassword$ne resetPassword = _Translations$pages$resetPassword$ne._(_root);
	@override late final _Translations$pages$signUp$ne signUp = _Translations$pages$signUp$ne._(_root);
	@override late final _Translations$pages$welcome$ne welcome = _Translations$pages$welcome$ne._(_root);
	@override late final _Translations$pages$aboutUs$ne aboutUs = _Translations$pages$aboutUs$ne._(_root);
	@override late final _Translations$pages$termsAndConditions$ne termsAndConditions = _Translations$pages$termsAndConditions$ne._(_root);
	@override late final _Translations$pages$notificationList$ne notificationList = _Translations$pages$notificationList$ne._(_root);
	@override late final _Translations$pages$contactUs$ne contactUs = _Translations$pages$contactUs$ne._(_root);
	@override late final _Translations$pages$cancelRenting$ne cancelRenting = _Translations$pages$cancelRenting$ne._(_root);
	@override late final _Translations$pages$invoiceDetails$ne invoiceDetails = _Translations$pages$invoiceDetails$ne._(_root);
	@override late final _Translations$pages$offlinePayment$ne offlinePayment = _Translations$pages$offlinePayment$ne._(_root);
	@override late final _Translations$pages$paymentStatus$ne paymentStatus = _Translations$pages$paymentStatus$ne._(_root);
	@override late final _Translations$pages$propertyDetails$ne propertyDetails = _Translations$pages$propertyDetails$ne._(_root);
	@override late final _Translations$pages$search$ne search = _Translations$pages$search$ne._(_root);
	@override late final _Translations$pages$subscriptionPlan$ne subscriptionPlan = _Translations$pages$subscriptionPlan$ne._(_root);
	@override late final _Translations$pages$landlordMaintenanceReport$ne landlordMaintenanceReport = _Translations$pages$landlordMaintenanceReport$ne._(_root);
}

// Path: enums
class _Translations$enums$ne implements Translations$enums$en {
	_Translations$enums$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$enums$propertyStatus$ne propertyStatus = _Translations$enums$propertyStatus$ne._(_root);
	@override late final _Translations$enums$propertyType$ne propertyType = _Translations$enums$propertyType$ne._(_root);
	@override late final _Translations$enums$propertyCategory$ne propertyCategory = _Translations$enums$propertyCategory$ne._(_root);
	@override late final _Translations$enums$applicationStatus$ne applicationStatus = _Translations$enums$applicationStatus$ne._(_root);
	@override late final _Translations$enums$myRentStatus$ne myRentStatus = _Translations$enums$myRentStatus$ne._(_root);
	@override late final _Translations$enums$maintenanceStatus$ne maintenanceStatus = _Translations$enums$maintenanceStatus$ne._(_root);
	@override late final _Translations$enums$tenantProfileType$ne tenantProfileType = _Translations$enums$tenantProfileType$ne._(_root);
	@override late final _Translations$enums$tenantType$ne tenantType = _Translations$enums$tenantType$ne._(_root);
	@override late final _Translations$enums$paymentStatus$ne paymentStatus = _Translations$enums$paymentStatus$ne._(_root);
	@override late final _Translations$enums$paymentOptions$ne paymentOptions = _Translations$enums$paymentOptions$ne._(_root);
	@override late final _Translations$enums$paymentType$ne paymentType = _Translations$enums$paymentType$ne._(_root);
	@override late final _Translations$enums$gender$ne gender = _Translations$enums$gender$ne._(_root);
	@override late final _Translations$enums$ecRelation$ne ecRelation = _Translations$enums$ecRelation$ne._(_root);
	@override late final _Translations$enums$vehicleType$ne vehicleType = _Translations$enums$vehicleType$ne._(_root);
	@override late final _Translations$enums$sortBy$ne sortBy = _Translations$enums$sortBy$ne._(_root);
	@override late final _Translations$enums$residentialType$ne residentialType = _Translations$enums$residentialType$ne._(_root);
	@override late final _Translations$enums$floorRange$ne floorRange = _Translations$enums$floorRange$ne._(_root);
	@override late final _Translations$enums$furnishings$ne furnishings = _Translations$enums$furnishings$ne._(_root);
	@override late final _Translations$enums$commercialPropertyType$ne commercialPropertyType = _Translations$enums$commercialPropertyType$ne._(_root);
	@override late final _Translations$enums$landPropertyType$ne landPropertyType = _Translations$enums$landPropertyType$ne._(_root);
	@override late final _Translations$enums$minimumRentalPeriod$ne minimumRentalPeriod = _Translations$enums$minimumRentalPeriod$ne._(_root);
	@override late final _Translations$enums$dropdownDateFilter$ne dropdownDateFilter = _Translations$enums$dropdownDateFilter$ne._(_root);
	@override late final _Translations$enums$bungalowType$ne bungalowType = _Translations$enums$bungalowType$ne._(_root);
}

// Path: common.nomineeMobile
class _Translations$common$nomineeMobile$ne implements Translations$common$nomineeMobile$en {
	_Translations$common$nomineeMobile$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get short => '${_root.common.nominee} मो. नं.';
	@override String get full => '${_root.common.nominee} ${_root.common.mobileNumber}';
}

// Path: common.vehiclesInfo
class _Translations$common$vehiclesInfo$ne implements Translations$common$vehiclesInfo$en {
	_Translations$common$vehiclesInfo$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get plain => 'वाहनको जानकारी';
	@override String get optional => 'वाहनको जानकारी (${_root.common.optional})';
}

// Path: common.vehicleRegistrationNo
class _Translations$common$vehicleRegistrationNo$ne implements Translations$common$vehicleRegistrationNo$en {
	_Translations$common$vehicleRegistrationNo$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get normal => 'वाहन दर्ता नं.';
	@override String get short => 'दर्ता नं.';
	@override String get alt => 'प्लेट नं.';
}

// Path: exceptions.noApplicationFoundHint
class _Translations$exceptions$noApplicationFoundHint$ne implements Translations$exceptions$noApplicationFoundHint$en {
	_Translations$exceptions$noApplicationFoundHint$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String template({required String subject}) => 'कुनै आवेदन फेला परेन!\n${subject} उपलब्ध हुँदा यहाँ देखाइनेछ।';
	@override late final _Translations$exceptions$noApplicationFoundHint$subjects$ne subjects = _Translations$exceptions$noApplicationFoundHint$subjects$ne._(_root);
}

// Path: exceptions.noPropertyFoundHint
class _Translations$exceptions$noPropertyFoundHint$ne implements Translations$exceptions$noPropertyFoundHint$en {
	_Translations$exceptions$noPropertyFoundHint$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get landlordHome => 'कुनै सम्पत्ति फेला परेन!\nयहाँ हेर्नको लागि कृपया एउटा सम्पत्ति थप्ने प्रयास गर्नुहोस्।';
	@override String get tenantRecommended => 'कुनै सिफारिस गरिएका सम्पत्तिहरू फेला परेनन्\nकृपया पछि फेरि प्रयास गर्नुहोस्।';
	@override String get tenantAllProperty => 'सम्पत्तिहरू उपलब्ध छैनन्\nकृपया पछि फेरि प्रयास गर्नुहोस्।';
}

// Path: exceptions.noStatusMaintenantFound
class _Translations$exceptions$noStatusMaintenantFound$ne implements Translations$exceptions$noStatusMaintenantFound$en {
	_Translations$exceptions$noStatusMaintenantFound$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => '${status} मर्मतसम्भार फेला परेन।';
	@override String get tenant => 'कुनै मर्मतसम्भार फेला परेन! तपाईंले मर्मतसम्भार अनुरोध सिर्जना गरी यहाँ हेर्न सक्नुहुन्छ।';
}

// Path: exceptions.noStatusRefundReqFound
class _Translations$exceptions$noStatusRefundReqFound$ne implements Translations$exceptions$noStatusRefundReqFound$en {
	_Translations$exceptions$noStatusRefundReqFound$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => '${status} फिर्ता अनुरोध फेला परेन!\nउपलब्ध भएपछि तपाईंले फिर्ता अनुरोध यहाँ हेर्न सक्नुहुन्छ।';
	@override String get tenant => 'कुनै फिर्ता अनुरोध फेला परेन!\nतपाईंले फिर्ता अनुरोध सिर्जना गरी यहाँ हेर्न सक्नुहुन्छ।';
}

// Path: exceptions.refundRequestHint
class _Translations$exceptions$refundRequestHint$ne implements Translations$exceptions$refundRequestHint$en {
	_Translations$exceptions$refundRequestHint$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get inTenantList => 'भाडावालले पैसा फिर्ता पाएपछि फिर्ता अनुरोध अनुमोदन गर्नेछ';
	@override String get tenantReqSuccess => 'हामी फिर्ता अनुरोधको समीक्षा गरी २४ घण्टा भित्र अनुमोदन गर्नेछौं।';
}

// Path: exceptions.editProperty
class _Translations$exceptions$editProperty$ne implements Translations$exceptions$editProperty$en {
	_Translations$exceptions$editProperty$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get rentalChange => 'भाडा सम्पत्ति परिवर्तन हुँदैछ। यो केवल अर्को महिनाको भाडा भुक्तानीको लागि मात्र मान्य (प्रभावकारी) हुनुपर्छ।';
	@override String get deleteOnRent => 'तपाईंको सम्पत्ति भाडावालले भाडामा लिइसकेको छ। पहिले भाडावाललाई नहटाएसम्म यसलाई मेटाउन सकिँदैन';
	@override String get alreayRented => 'यो सम्पत्ति पहिले नै भाडामा लिइएको छ। कृपया पछि फेरि प्रयास गर्नुहोस्।\nवा तपाईं थप जानकारीको लागि घरधनीलाई सम्पर्क गर्न सक्नुहुन्छ।';
}

// Path: exceptions.rentInvitation
class _Translations$exceptions$rentInvitation$ne implements Translations$exceptions$rentInvitation$en {
	_Translations$exceptions$rentInvitation$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get landlordNoRentInvitation => 'कुनै भाडा निमन्त्रणा फेला परेन!\nयहाँ हेर्नको लागि कृपया भाडा निमन्त्रणा सिर्जना गर्ने प्रयास गर्नुहोस्।';
	@override String get tenantNoRentInvitation => 'कुनै भाडा निमन्त्रणा फेला परेन!\nउपलब्ध भएपछि तपाईंले भाडा निमन्त्रणा यहाँ हेर्न सक्नुहुन्छ।';
}

// Path: prompt.logout
class _Translations$prompt$logout$ne implements Translations$prompt$logout$en {
	_Translations$prompt$logout$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => _root.common.logout;
	@override String get message => 'तपाईं लगआउट गर्न निश्चित हुनुहुन्छ?';
}

// Path: prompt.application
class _Translations$prompt$application$ne implements Translations$prompt$application$en {
	_Translations$prompt$application$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'तपाईं किन यो आवेदन अस्वीकार गर्दै हुनुहुन्छ?';
	@override late final _Translations$prompt$application$applicationSent$ne applicationSent = _Translations$prompt$application$applicationSent$ne._(_root);
}

// Path: prompt.labor
class _Translations$prompt$labor$ne implements Translations$prompt$labor$en {
	_Translations$prompt$labor$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$labor$delete$ne delete = _Translations$prompt$labor$delete$ne._(_root);
}

// Path: prompt.maintenanceRequest
class _Translations$prompt$maintenanceRequest$ne implements Translations$prompt$maintenanceRequest$en {
	_Translations$prompt$maintenanceRequest$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'किन यो अनुरोध अस्वीकार भइरहेको छ?';
	@override String get processTitle => 'के तपाईं यो मर्मतसम्भार अनुरोध प्रोसेस गर्न निश्चित हुनुहुन्छ?';
	@override String get completeTitle => 'काम सम्पन्न भयो?';
}

// Path: prompt.withdrawMethod
class _Translations$prompt$withdrawMethod$ne implements Translations$prompt$withdrawMethod$en {
	_Translations$prompt$withdrawMethod$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get deleteTitle => 'निकासी विधि मेटाउने?';
	@override String get deleteDescription => 'के तपाईं यो निकासी विधिलाई मेटाउन निश्चित हुनुहुन्छ?';
}

// Path: prompt.unsavedChanges
class _Translations$prompt$unsavedChanges$ne implements Translations$prompt$unsavedChanges$en {
	_Translations$prompt$unsavedChanges$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'के तपाईं फिर्ता जान निश्चित हुनुहुन्छ?';
	@override String get message => 'परिवर्तन गरिएका फिल्डहरू बचत गरिने छैन!';
}

// Path: prompt.property
class _Translations$prompt$property$ne implements Translations$prompt$property$en {
	_Translations$prompt$property$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$property$delete$ne delete = _Translations$prompt$property$delete$ne._(_root);
}

// Path: prompt.rentInvitation
class _Translations$prompt$rentInvitation$ne implements Translations$prompt$rentInvitation$en {
	_Translations$prompt$rentInvitation$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$rentInvitation$landlordApprove$ne landlordApprove = _Translations$prompt$rentInvitation$landlordApprove$ne._(_root);
	@override late final _Translations$prompt$rentInvitation$tenantAccept$ne tenantAccept = _Translations$prompt$rentInvitation$tenantAccept$ne._(_root);
}

// Path: prompt.sessionExpired
class _Translations$prompt$sessionExpired$ne implements Translations$prompt$sessionExpired$en {
	_Translations$prompt$sessionExpired$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'सत्रको म्याद समाप्त भयो';
	@override String get message => 'तपाईंको सत्रको म्याद समाप्त भएको छ। कृपया फेरि साइन इन गर्नुहोस्';
	@override String get action => 'साइन इन गर्नुहोस्';
}

// Path: prompt.noInternet
class _Translations$prompt$noInternet$ne implements Translations$prompt$noInternet$en {
	_Translations$prompt$noInternet$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'इन्टरनेट जडान छैन';
	@override String get message => 'कृपया आफ्नो Wi-Fi मोबाइल नेटवर्क जडान जाँच गर्नुहोस् र फेरि प्रयास गर्नुहोस्';
	@override String get action => 'फेरि प्रयास गर्नुहोस्';
}

// Path: prompt.permissionHandler
class _Translations$prompt$permissionHandler$ne implements Translations$prompt$permissionHandler$en {
	_Translations$prompt$permissionHandler$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'अनुमति आवश्यक छ!';
	@override String get message => 'तपाईंले एप सेटिङहरूमा अनुमतिहरू प्रदान गर्नुपर्छ। के तपाईं अहिले सेटिङहरू खोल्न चाहनुहुन्छ?';
}

// Path: prompt.imagePicker
class _Translations$prompt$imagePicker$ne implements Translations$prompt$imagePicker$en {
	_Translations$prompt$imagePicker$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'विकल्प चयन गर्नुहोस्';
	@override String get gallery => 'ग्यालरी';
	@override String get camera => 'क्यामेरा';
}

// Path: prompt.verificationDialog
class _Translations$prompt$verificationDialog$ne implements Translations$prompt$verificationDialog$en {
	_Translations$prompt$verificationDialog$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'आफ्नो इमेल प्रमाणित गर्नुहोस्';
	@override String get message => 'हामीले प्रमाणीकरण कोड इमेल पठाएका छौं';
	@override String messageWithEmail({required String? email}) => '${_root.prompt.verificationDialog.message} ${email} मा';
}

// Path: prompt.notification
class _Translations$prompt$notification$ne implements Translations$prompt$notification$en {
	_Translations$prompt$notification$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get clearTitle => 'सूचनाहरू खाली गर्ने?';
	@override String get clearMessage => 'के तपाईं सबै सूचनाहरू खाली गर्न निश्चित हुनुहुन्छ?';
}

// Path: prompt.genericDeletePrompt
class _Translations$prompt$genericDeletePrompt$ne implements Translations$prompt$genericDeletePrompt$en {
	_Translations$prompt$genericDeletePrompt$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String title({required String item}) => 'के तपाईं यो ${item} मेटाउन चाहनुहुन्छ';
}

// Path: prompt.subscriptionModal
class _Translations$prompt$subscriptionModal$ne implements Translations$prompt$subscriptionModal$en {
	_Translations$prompt$subscriptionModal$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'सदस्यताको म्याद समाप्त भयो!';
	@override String get message => 'जारी राख्न कृपया सदस्यता लिनुहोस्।';
}

// Path: form.fullName
class _Translations$form$fullName$ne implements Translations$form$fullName$en {
	_Translations$form$fullName$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.fullName;
	@override String get hint => '${_root.common.fullName} प्रविष्ट गर्नुहोस्';
	@override late final _Translations$form$fullName$errors$ne errors = _Translations$form$fullName$errors$ne._(_root);
}

// Path: form.email
class _Translations$form$email$ne implements Translations$form$email$en {
	_Translations$form$email$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.email;
	@override String get hint => 'आफ्नो ${_root.common.email} प्रविष्ट गर्नुहोस्';
	@override late final _Translations$form$email$errors$ne errors = _Translations$form$email$errors$ne._(_root);
}

// Path: form.password
class _Translations$form$password$ne implements Translations$form$password$en {
	_Translations$form$password$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.password;
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$password$errors$ne errors = _Translations$form$password$errors$ne._(_root);
}

// Path: form.confirmPassword
class _Translations$form$confirmPassword$ne implements Translations$form$confirmPassword$en {
	_Translations$form$confirmPassword$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.password} पुष्टि गर्नुहोस्';
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$confirmPassword$errors$ne errors = _Translations$form$confirmPassword$errors$ne._(_root);
}

// Path: form.mobileNumber
class _Translations$form$mobileNumber$ne implements Translations$form$mobileNumber$en {
	_Translations$form$mobileNumber$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.mobileNumber;
	@override String get hint => '(+60) 555-0123';
	@override late final _Translations$form$mobileNumber$errors$ne errors = _Translations$form$mobileNumber$errors$ne._(_root);
}

// Path: form.address1
class _Translations$form$address1$ne implements Translations$form$address1$en {
	_Translations$form$address1$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 1';
	@override String get hint => 'घर नम्बर र सडकको नाम';
	@override late final _Translations$form$address1$errors$ne errors = _Translations$form$address1$errors$ne._(_root);
}

// Path: form.address2
class _Translations$form$address2$ne implements Translations$form$address2$en {
	_Translations$form$address2$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 2';
	@override String get hint => 'अपार्टमेन्ट, सुइट, एकाई, आदि';
	@override late final _Translations$form$address2$errors$ne errors = _Translations$form$address2$errors$ne._(_root);
}

// Path: form.postalCode
class _Translations$form$postalCode$ne implements Translations$form$postalCode$en {
	_Translations$form$postalCode$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.postalCode;
	@override String get hint => '${_root.common.postalCode} प्रविष्ट गर्नुहोस्';
	@override late final _Translations$form$postalCode$errors$ne errors = _Translations$form$postalCode$errors$ne._(_root);
}

// Path: form.city
class _Translations$form$city$ne implements Translations$form$city$en {
	_Translations$form$city$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.city;
	@override String get hint => '${_root.common.city} को नाम प्रविष्ट गर्नुहोस्।';
	@override late final _Translations$form$city$errors$ne errors = _Translations$form$city$errors$ne._(_root);
}

// Path: form.state
class _Translations$form$state$ne implements Translations$form$state$en {
	_Translations$form$state$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.state;
	@override String get hint => '${_root.common.state} को नाम प्रविष्ट गर्नुहोस्।';
	@override late final _Translations$form$state$errors$ne errors = _Translations$form$state$errors$ne._(_root);
}

// Path: form.country
class _Translations$form$country$ne implements Translations$form$country$en {
	_Translations$form$country$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.country;
	@override String get hint => '${_root.common.country} चयन गर्नुहोस्।';
	@override late final _Translations$form$country$errors$ne errors = _Translations$form$country$errors$ne._(_root);
}

// Path: form.otp
class _Translations$form$otp$ne implements Translations$form$otp$en {
	_Translations$form$otp$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$otp$errors$ne errors = _Translations$form$otp$errors$ne._(_root);
}

// Path: form.title
class _Translations$form$title$ne implements Translations$form$title$en {
	_Translations$form$title$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get label => 'शीर्षक';
	@override String get hint => 'शीर्षक प्रविष्ट गर्नुहोस्';
	@override late final _Translations$form$title$errors$ne errors = _Translations$form$title$errors$ne._(_root);
}

// Path: form.date
class _Translations$form$date$ne implements Translations$form$date$en {
	_Translations$form$date$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${_root.form.date.label(label: label)} चयन गर्नुहोस्';
	@override late final _Translations$form$date$errors$ne errors = _Translations$form$date$errors$ne._(_root);
}

// Path: form.reason
class _Translations$form$reason$ne implements Translations$form$reason$en {
	_Translations$form$reason$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get label => 'कारण';
	@override String get hint => 'कारण प्रविष्ट गर्नुहोस्';
	@override late final _Translations$form$reason$errors$ne errors = _Translations$form$reason$errors$ne._(_root);
}

// Path: form.withdrawMethod
class _Translations$form$withdrawMethod$ne implements Translations$form$withdrawMethod$en {
	_Translations$form$withdrawMethod$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.withdrawMethod;
	@override String get hint => '${_root.common.withdrawMethod} चयन गर्नुहोस्';
	@override late final _Translations$form$withdrawMethod$errors$ne errors = _Translations$form$withdrawMethod$errors$ne._(_root);
}

// Path: form.fileField
class _Translations$form$fileField$ne implements Translations$form$fileField$en {
	_Translations$form$fileField$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${label} अपलोड गर्नुहोस्';
	@override late final _Translations$form$fileField$errors$ne errors = _Translations$form$fileField$errors$ne._(_root);
}

// Path: form.note
class _Translations$form$note$ne implements Translations$form$note$en {
	_Translations$form$note$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String label({required String note}) => '${note}';
	@override String hint({required String note}) => '${_root.form.note.label(note: note)} प्रविष्ट गर्नुहोस्';
	@override late final _Translations$form$note$errors$ne errors = _Translations$form$note$errors$ne._(_root);
}

// Path: form.gender
class _Translations$form$gender$ne implements Translations$form$gender$en {
	_Translations$form$gender$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.gender;
	@override String get hint => '${_root.common.gender} चयन गर्नुहोस्';
	@override late final _Translations$form$gender$errors$ne errors = _Translations$form$gender$errors$ne._(_root);
}

// Path: form.anyField
class _Translations$form$anyField$ne implements Translations$form$anyField$en {
	_Translations$form$anyField$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${_root.form.anyField.label(label: label)} प्रविष्ट गर्नुहोस्';
	@override late final _Translations$form$anyField$errors$ne errors = _Translations$form$anyField$errors$ne._(_root);
}

// Path: form.anyDropdown
class _Translations$form$anyDropdown$ne implements Translations$form$anyDropdown$en {
	_Translations$form$anyDropdown$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${_root.form.anyDropdown.label(label: label)} चयन गर्नुहोस्';
	@override late final _Translations$form$anyDropdown$errors$ne errors = _Translations$form$anyDropdown$errors$ne._(_root);
}

// Path: pages.language
class _Translations$pages$language$ne implements Translations$pages$language$en {
	_Translations$pages$language$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => '${_root.action.select} ${_root.common.language}';
}

// Path: pages.onboard
class _Translations$pages$onboard$ne implements Translations$pages$onboard$en {
	_Translations$pages$onboard$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$ne onboardData = _Translations$pages$onboard$onboardData$ne._(_root);
}

// Path: pages.signIn
class _Translations$pages$signIn$ne implements Translations$pages$signIn$en {
	_Translations$pages$signIn$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'पुनः स्वागत छ';
	@override String get subtitle => 'एक अद्भुत यात्रा सुरु गर्न **अहिले नै साइन इन गर्नुहोस्**।';
	@override late final _Translations$pages$signIn$extra$ne extra = _Translations$pages$signIn$extra$ne._(_root);
}

// Path: pages.forgotPassword
class _Translations$pages$forgotPassword$ne implements Translations$pages$forgotPassword$en {
	_Translations$pages$forgotPassword$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'पासवर्ड बिर्सनुभयो';
	@override String get subtitle => 'आफ्नो पासवर्ड पुनः प्राप्त गर्न **आफ्नो इमेल ठेगाना प्रविष्ट गर्नुहोस्**।';
}

// Path: pages.otpVerification
class _Translations$pages$otpVerification$ne implements Translations$pages$otpVerification$en {
	_Translations$pages$otpVerification$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रमाणीकरण';
	@override String subtitle({required String email}) => 'तपाईंको इमेल ठेगानामा **६-अङ्कको पिन** पठाइएको छ। ${email}';
	@override late final _Translations$pages$otpVerification$extra$ne extra = _Translations$pages$otpVerification$extra$ne._(_root);
}

// Path: pages.resetPassword
class _Translations$pages$resetPassword$ne implements Translations$pages$resetPassword$en {
	_Translations$pages$resetPassword$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'पासवर्ड रिसेट गर्नुहोस्';
	@override String get subtitle => 'पुनःप्राप्तिको लागि आफ्नो **पासवर्ड रिसेट गर्नुहोस्** र आफ्नो खातामा लग इन गर्नुहोस्';
	@override late final _Translations$pages$resetPassword$extra$ne extra = _Translations$pages$resetPassword$extra$ne._(_root);
}

// Path: pages.signUp
class _Translations$pages$signUp$ne implements Translations$pages$signUp$en {
	_Translations$pages$signUp$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'खाता सिर्जना गर्नुहोस्';
	@override String get subtitle => 'एक अद्भुत यात्रा सुरु गर्न **अहिले नै साइन अप गर्नुहोस्**';
	@override late final _Translations$pages$signUp$extra$ne extra = _Translations$pages$signUp$extra$ne._(_root);
}

// Path: pages.welcome
class _Translations$pages$welcome$ne implements Translations$pages$welcome$en {
	_Translations$pages$welcome$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'तपाईं को हुनुहुन्छ?';
	@override String get subtitle => 'कृपया **तलको विकल्प चयन गर्नुहोस्**।';
	@override late final _Translations$pages$welcome$extra$ne extra = _Translations$pages$welcome$extra$ne._(_root);
}

// Path: pages.aboutUs
class _Translations$pages$aboutUs$ne implements Translations$pages$aboutUs$en {
	_Translations$pages$aboutUs$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.aboutUs;
}

// Path: pages.termsAndConditions
class _Translations$pages$termsAndConditions$ne implements Translations$pages$termsAndConditions$en {
	_Translations$pages$termsAndConditions$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.termsAndConditions;
}

// Path: pages.notificationList
class _Translations$pages$notificationList$ne implements Translations$pages$notificationList$en {
	_Translations$pages$notificationList$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'सूचनाहरू';
}

// Path: pages.contactUs
class _Translations$pages$contactUs$ne implements Translations$pages$contactUs$en {
	_Translations$pages$contactUs$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.contactUs;
	@override late final _Translations$pages$contactUs$extra$ne extra = _Translations$pages$contactUs$extra$ne._(_root);
}

// Path: pages.cancelRenting
class _Translations$pages$cancelRenting$ne implements Translations$pages$cancelRenting$en {
	_Translations$pages$cancelRenting$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.cancelRenting;
	@override String get title => 'तपाईं किन ${_root.common.cancelRenting} गर्दै हुनुहुन्छ?';
	@override late final _Translations$pages$cancelRenting$form$ne form = _Translations$pages$cancelRenting$form$ne._(_root);
}

// Path: pages.invoiceDetails
class _Translations$pages$invoiceDetails$ne implements Translations$pages$invoiceDetails$en {
	_Translations$pages$invoiceDetails$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.viewDetails;
}

// Path: pages.offlinePayment
class _Translations$pages$offlinePayment$ne implements Translations$pages$offlinePayment$en {
	_Translations$pages$offlinePayment$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'अफलाइन भुक्तानी';
	@override late final _Translations$pages$offlinePayment$form$ne form = _Translations$pages$offlinePayment$form$ne._(_root);
	@override late final _Translations$pages$offlinePayment$extra$ne extra = _Translations$pages$offlinePayment$extra$ne._(_root);
}

// Path: pages.paymentStatus
class _Translations$pages$paymentStatus$ne implements Translations$pages$paymentStatus$en {
	_Translations$pages$paymentStatus$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$paymentStatus$success$ne success = _Translations$pages$paymentStatus$success$ne._(_root);
	@override late final _Translations$pages$paymentStatus$fail$ne fail = _Translations$pages$paymentStatus$fail$ne._(_root);
}

// Path: pages.propertyDetails
class _Translations$pages$propertyDetails$ne implements Translations$pages$propertyDetails$en {
	_Translations$pages$propertyDetails$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$propertyDetails$extra$ne extra = _Translations$pages$propertyDetails$extra$ne._(_root);
}

// Path: pages.search
class _Translations$pages$search$ne implements Translations$pages$search$en {
	_Translations$pages$search$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'खोज्नुहोस्';
	@override late final _Translations$pages$search$extra$ne extra = _Translations$pages$search$extra$ne._(_root);
}

// Path: pages.subscriptionPlan
class _Translations$pages$subscriptionPlan$ne implements Translations$pages$subscriptionPlan$en {
	_Translations$pages$subscriptionPlan$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'आफ्नो योजना छान्नुहोस्';
	@override late final _Translations$pages$subscriptionPlan$extra$ne extra = _Translations$pages$subscriptionPlan$extra$ne._(_root);
}

// Path: pages.landlordMaintenanceReport
class _Translations$pages$landlordMaintenanceReport$ne implements Translations$pages$landlordMaintenanceReport$en {
	_Translations$pages$landlordMaintenanceReport$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override TextSpan totalMaintenanceCost({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'कुल मर्मतसम्भार खर्च: '),
		amount,
	]);
	@override String get maintenancePending => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}';
	@override String get maintenanceProcessing => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}';
	@override String get maintenanceCompleted => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}';
	@override String get maintenanceRejected => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}';
}

// Path: enums.propertyStatus
class _Translations$enums$propertyStatus$ne implements Translations$enums$propertyStatus$en {
	_Translations$enums$propertyStatus$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get allProperty => 'सबै सम्पत्ति';
	@override String get pending => 'विचाराधीन';
	@override String get active => 'सक्रिय';
	@override String get inactive => 'निष्क्रिय';
	@override String get rejected => 'अस्वीकृत';
}

// Path: enums.propertyType
class _Translations$enums$propertyType$ne implements Translations$enums$propertyType$en {
	_Translations$enums$propertyType$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get rent => 'भाडा';
	@override String get sale => 'बिक्री';
}

// Path: enums.propertyCategory
class _Translations$enums$propertyCategory$ne implements Translations$enums$propertyCategory$en {
	_Translations$enums$propertyCategory$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get apartment => 'अपार्टमेन्ट';
	@override String get house => 'घर';
	@override String get commercial => 'व्यावसायिक';
	@override String get land => 'जग्गा';
	@override String get room => 'कोठा';
	@override String get unitOrFlat => 'इकाई / फ्ल्याट';
	@override String get bungalow => 'बङ्गला (Bungalow)';
	@override String get plot => 'प्लॉट';
}

// Path: enums.applicationStatus
class _Translations$enums$applicationStatus$ne implements Translations$enums$applicationStatus$en {
	_Translations$enums$applicationStatus$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get all => 'सबै';
	@override String get pending => 'विचाराधीन';
	@override String get processing => 'प्रशोधन हुँदै';
	@override String get approved => 'अनुमोदित';
	@override String get rejected => 'अस्वीकृत';
}

// Path: enums.myRentStatus
class _Translations$enums$myRentStatus$ne implements Translations$enums$myRentStatus$en {
	_Translations$enums$myRentStatus$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get pending => 'विचाराधीन';
	@override String get processing => 'प्रशोधन हुँदै';
	@override String get active => 'सक्रिय';
	@override String get expired => 'म्याद सकिएको';
	@override String get cancelled => 'रद्द गरिएको';
}

// Path: enums.maintenanceStatus
class _Translations$enums$maintenanceStatus$ne implements Translations$enums$maintenanceStatus$en {
	_Translations$enums$maintenanceStatus$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get pending => 'विचाराधीन';
	@override String get processing => 'प्रशोधन हुँदै';
	@override String get rejected => 'अस्वीकृत';
	@override String get completed => 'सम्पन्न';
}

// Path: enums.tenantProfileType
class _Translations$enums$tenantProfileType$ne implements Translations$enums$tenantProfileType$en {
	_Translations$enums$tenantProfileType$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get privateIndividual => 'निजी (व्यक्तिगत)';
	@override String get company => 'कम्पनी';
}

// Path: enums.tenantType
class _Translations$enums$tenantType$ne implements Translations$enums$tenantType$en {
	_Translations$enums$tenantType$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get newTenant => 'नयाँ भाडावाल';
	@override String get activeTenant => 'सक्रिय भाडावाल';
	@override String get expiredTenant => 'म्याद सकिएको भाडावाल';
}

// Path: enums.paymentStatus
class _Translations$enums$paymentStatus$ne implements Translations$enums$paymentStatus$en {
	_Translations$enums$paymentStatus$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get all => 'सबै';
	@override String get pending => 'विचाराधीन';
	@override String get paid => 'भुक्तानी गरिएको';
	@override String get unpaid => 'भुक्तानी नगरिएको';
	@override String get rejected => 'अस्वीकृत';
	@override String get refund => 'फिर्ता';
}

// Path: enums.paymentOptions
class _Translations$enums$paymentOptions$ne implements Translations$enums$paymentOptions$en {
	_Translations$enums$paymentOptions$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get onlinePayment => 'अनलाइन भुक्तानी';
	@override String get offlinePayment => 'अफलाइन भुक्तानी';
}

// Path: enums.paymentType
class _Translations$enums$paymentType$ne implements Translations$enums$paymentType$en {
	_Translations$enums$paymentType$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get securityDeposit => 'सुरक्षा निक्षेप';
	@override String get rentPayment => 'भाडा भुक्तानी';
	@override String get subscription => 'सदस्यता';
}

// Path: enums.gender
class _Translations$enums$gender$ne implements Translations$enums$gender$en {
	_Translations$enums$gender$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get male => 'पुरुष';
	@override String get female => 'महिला';
	@override String get other => 'अन्य';
}

// Path: enums.ecRelation
class _Translations$enums$ecRelation$ne implements Translations$enums$ecRelation$en {
	_Translations$enums$ecRelation$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get wife => 'श्रीमती';
	@override String get parent => 'अभिभावक';
	@override String get friend => 'साथी';
	@override String get brother => 'दाजु/भाइ';
	@override String get sister => 'दिदी/बहिनी';
	@override String get child => 'बच्चा';
}

// Path: enums.vehicleType
class _Translations$enums$vehicleType$ne implements Translations$enums$vehicleType$en {
	_Translations$enums$vehicleType$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get car => 'कार';
	@override String get motorcycles => 'मोटरसाइकल';
	@override String get lorry => 'ट्रक';
}

// Path: enums.sortBy
class _Translations$enums$sortBy$ne implements Translations$enums$sortBy$en {
	_Translations$enums$sortBy$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get lowToHigh => 'न्यूनतम देखि अधिकतम';
	@override String get highToLow => 'अधिकतम देखि न्यूनतम';
}

// Path: enums.residentialType
class _Translations$enums$residentialType$ne implements Translations$enums$residentialType$en {
	_Translations$enums$residentialType$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get flat => 'फ्ल्याट';
	@override String get apartment => 'अपार्टमेन्ट';
	@override String get condominium => 'कन्डोमिनियम';
	@override String get serviceResidence => 'सेवा निवास';
	@override String get studio => 'स्टुडियो';
	@override String get duplex => 'डुप्लेक्स';
	@override String get townhouseCondo => 'टाउनहाउस कन्डो';
	@override String get condo => 'कन्डो / सेवा निवास / पेन्टहाउस';
	@override String get house => 'घरहरू';
	@override String get shoplot => 'शप लट';
	@override String get sharing => 'घर / फ्ल्याट साझेदारी';
	@override String get others => 'अन्य';
}

// Path: enums.floorRange
class _Translations$enums$floorRange$ne implements Translations$enums$floorRange$en {
	_Translations$enums$floorRange$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get high => 'उच्च';
	@override String get medium => 'मध्यम';
	@override String get low => 'न्यून';
}

// Path: enums.furnishings
class _Translations$enums$furnishings$ne implements Translations$enums$furnishings$en {
	_Translations$enums$furnishings$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get fullyFurnished => 'पूर्ण रूपमा सुसज्जित';
	@override String get partiallyFurnished => 'आंशिक रूपमा सुसज्जित';
	@override String get notFurnished => 'सुसज्जित नभएको';
}

// Path: enums.commercialPropertyType
class _Translations$enums$commercialPropertyType$ne implements Translations$enums$commercialPropertyType$en {
	_Translations$enums$commercialPropertyType$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get officeSpace => 'कार्यालय ठाउँ';
	@override String get retailSpace => 'खुद्रा ठाउँ';
	@override String get shopLot => 'शप लट';
	@override String get warehouseFactory => 'गोदाम / कारखाना';
	@override String get hotelResort => 'होटल / रिसोर्ट';
	@override String get sofo => 'सोफो (Sofo)';
	@override String get soho => 'सोहो (Soho)';
	@override String get sovo => 'सोभो (Sovo)';
	@override String get others => 'अन्य';
}

// Path: enums.landPropertyType
class _Translations$enums$landPropertyType$ne implements Translations$enums$landPropertyType$en {
	_Translations$enums$landPropertyType$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get residential => 'आवासीय';
	@override String get industrial => 'औद्योगिक';
	@override String get agricultural => 'कृषि';
	@override String get commercial => 'व्यावसायिक';
	@override String get mixedDevelopment => 'मिश्रित विकास';
	@override String get others => 'अन्य';
}

// Path: enums.minimumRentalPeriod
class _Translations$enums$minimumRentalPeriod$ne implements Translations$enums$minimumRentalPeriod$en {
	_Translations$enums$minimumRentalPeriod$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get sixMonths => '६ महिना';
	@override String get oneYear => '१ वर्ष';
	@override String get oneAndHalfYears => '१.५ वर्ष';
	@override String get twoYears => '२ वर्ष';
	@override String get twoAndHalfYears => '२.५ वर्ष';
}

// Path: enums.dropdownDateFilter
class _Translations$enums$dropdownDateFilter$ne implements Translations$enums$dropdownDateFilter$en {
	_Translations$enums$dropdownDateFilter$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get daily => 'दैनिक';
	@override String get weekly => 'साप्ताहिक';
	@override String get monthly => 'मासिक';
	@override String get yearly => 'वार्षिक';
	@override String get custom => 'अनुकूलित';
}

// Path: enums.bungalowType
class _Translations$enums$bungalowType$ne implements Translations$enums$bungalowType$en {
	_Translations$enums$bungalowType$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get modern => 'आधुनिक';
	@override String get cottage => 'कटेज';
	@override String get luxury => 'विलासी';
	@override String get ecoSmart => 'इको / स्मार्ट';
	@override String get beachSide => 'समुद्र तट छेउको';
	@override String get others => 'अन्य';
}

// Path: exceptions.noApplicationFoundHint.subjects
class _Translations$exceptions$noApplicationFoundHint$subjects$ne implements Translations$exceptions$noApplicationFoundHint$subjects$en {
	_Translations$exceptions$noApplicationFoundHint$subjects$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get tenant => 'तपाईंको आवेदन';
	@override String get landlord => 'भाडावालको आवेदन';
}

// Path: prompt.application.applicationSent
class _Translations$prompt$application$applicationSent$ne implements Translations$prompt$application$applicationSent$en {
	_Translations$prompt$application$applicationSent$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get successfully => 'आवेदन सफलतापूर्वक पठाइयो!';
	@override String get sucessDescription => 'तपाईंले यो आवेदन आफ्नो आवेदन सूचीमा हेर्न सक्नुहुन्छ';
}

// Path: prompt.labor.delete
class _Translations$prompt$labor$delete$ne implements Translations$prompt$labor$delete$en {
	_Translations$prompt$labor$delete$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'श्रमिक मेटाउने?';
	@override String get description => 'के तपाईं यो श्रमिकलाई मेटाउन निश्चित हुनुहुन्छ?';
}

// Path: prompt.property.delete
class _Translations$prompt$property$delete$ne implements Translations$prompt$property$delete$en {
	_Translations$prompt$property$delete$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'सम्पत्ति मेटाउने?';
	@override String get message => 'के तपाईं यो सम्पत्तिलाई मेटाउन निश्चित हुनुहुन्छ?';
}

// Path: prompt.rentInvitation.landlordApprove
class _Translations$prompt$rentInvitation$landlordApprove$ne implements Translations$prompt$rentInvitation$landlordApprove$en {
	_Translations$prompt$rentInvitation$landlordApprove$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'के तपाईं यो भाडा अनुमोदन गर्न निश्चित हुनुहुन्छ?';
	@override String get description => 'भाडावालले हस्ताक्षर गरेको सम्झौता तपाईंले समीक्षा गर्नुभएको निश्चित गर्नुहोस्।';
}

// Path: prompt.rentInvitation.tenantAccept
class _Translations$prompt$rentInvitation$tenantAccept$ne implements Translations$prompt$rentInvitation$tenantAccept$en {
	_Translations$prompt$rentInvitation$tenantAccept$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'के तपाईं यो निमन्त्रणा स्वीकार गर्न निश्चित हुनुहुन्छ?';
	@override String get description => 'भाडा सम्झौताको pdf फाइल डाउनलोड गर्नुभएको निश्चित गर्नुहोस्!';
}

// Path: form.fullName.errors
class _Translations$form$fullName$errors$ne implements Translations$form$fullName$errors$en {
	_Translations$form$fullName$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया आफ्नो ${_root.common.fullName} प्रविष्ट गर्नुहोस्';
}

// Path: form.email.errors
class _Translations$form$email$errors$ne implements Translations$form$email$errors$en {
	_Translations$form$email$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया आफ्नो ${_root.common.email} ठेगाना प्रविष्ट गर्नुहोस्';
	@override String get invalid => '⦸ अवैध इमेल, कृपया फेरि प्रयास गर्नुहोस्';
}

// Path: form.password.errors
class _Translations$form$password$errors$ne implements Translations$form$password$errors$en {
	_Translations$form$password$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया आफ्नो ${_root.common.password} प्रविष्ट गर्नुहोस्';
	@override String minLength({required Object count}) => 'पासवर्ड कम्तिमा ${count} अक्षरको हुनुपर्छ!';
}

// Path: form.confirmPassword.errors
class _Translations$form$confirmPassword$errors$ne implements Translations$form$confirmPassword$errors$en {
	_Translations$form$confirmPassword$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया आफ्नो ${_root.common.password} प्रविष्ट गर्नुहोस्';
	@override String get notMatched => 'पुष्टि गरिएको पासवर्ड मिलेन!';
}

// Path: form.mobileNumber.errors
class _Translations$form$mobileNumber$errors$ne implements Translations$form$mobileNumber$errors$en {
	_Translations$form$mobileNumber$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया आफ्नो ${_root.common.mobileNumber} प्रविष्ट गर्नुहोस्';
}

// Path: form.address1.errors
class _Translations$form$address1$errors$ne implements Translations$form$address1$errors$en {
	_Translations$form$address1$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया आफ्नो ${_root.form.address1.label} प्रविष्ट गर्नुहोस्';
}

// Path: form.address2.errors
class _Translations$form$address2$errors$ne implements Translations$form$address2$errors$en {
	_Translations$form$address2$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया आफ्नो ${_root.form.address2.label} प्रविष्ट गर्नुहोस्';
}

// Path: form.postalCode.errors
class _Translations$form$postalCode$errors$ne implements Translations$form$postalCode$errors$en {
	_Translations$form$postalCode$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया आफ्नो ${_root.common.postalCode} प्रविष्ट गर्नुहोस्';
}

// Path: form.city.errors
class _Translations$form$city$errors$ne implements Translations$form$city$errors$en {
	_Translations$form$city$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया आफ्नो ${_root.common.city} को नाम प्रविष्ट गर्नुहोस्।';
}

// Path: form.state.errors
class _Translations$form$state$errors$ne implements Translations$form$state$errors$en {
	_Translations$form$state$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया आफ्नो ${_root.common.state} को नाम प्रविष्ट गर्नुहोस्।';
}

// Path: form.country.errors
class _Translations$form$country$errors$ne implements Translations$form$country$errors$en {
	_Translations$form$country$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया आफ्नो ${_root.common.country} चयन गर्नुहोस्';
}

// Path: form.otp.errors
class _Translations$form$otp$errors$ne implements Translations$form$otp$errors$en {
	_Translations$form$otp$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया otp प्रविष्ट गर्नुहोस्।';
	@override String get invalid => 'कृपया सही otp प्रविष्ट गर्नुहोस्।';
}

// Path: form.title.errors
class _Translations$form$title$errors$ne implements Translations$form$title$errors$en {
	_Translations$form$title$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया शीर्षक प्रविष्ट गर्नुहोस्';
}

// Path: form.date.errors
class _Translations$form$date$errors$ne implements Translations$form$date$errors$en {
	_Translations$form$date$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'कृपया ${_root.form.date.label(label: label)} चयन गर्नुहोस्';
}

// Path: form.reason.errors
class _Translations$form$reason$errors$ne implements Translations$form$reason$errors$en {
	_Translations$form$reason$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया कारण प्रविष्ट गर्नुहोस्';
}

// Path: form.withdrawMethod.errors
class _Translations$form$withdrawMethod$errors$ne implements Translations$form$withdrawMethod$errors$en {
	_Translations$form$withdrawMethod$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया ${_root.common.withdrawMethod} चयन गर्नुहोस्';
}

// Path: form.fileField.errors
class _Translations$form$fileField$errors$ne implements Translations$form$fileField$errors$en {
	_Translations$form$fileField$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'कृपया ${label} चयन गर्नुहोस्';
}

// Path: form.note.errors
class _Translations$form$note$errors$ne implements Translations$form$note$errors$en {
	_Translations$form$note$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String required({required String note}) => 'कृपया ${_root.form.note.label(note: note)} प्रविष्ट गर्नुहोस्';
}

// Path: form.gender.errors
class _Translations$form$gender$errors$ne implements Translations$form$gender$errors$en {
	_Translations$form$gender$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया ${_root.common.gender} चयन गर्नुहोस्';
}

// Path: form.anyField.errors
class _Translations$form$anyField$errors$ne implements Translations$form$anyField$errors$en {
	_Translations$form$anyField$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'कृपया ${_root.form.anyField.label(label: label)} प्रविष्ट गर्नुहोस्';
	@override String invalid({required String label}) => 'कृपया वैध ${_root.form.anyField.label(label: label)} प्रविष्ट गर्नुहोस्';
}

// Path: form.anyDropdown.errors
class _Translations$form$anyDropdown$errors$ne implements Translations$form$anyDropdown$errors$en {
	_Translations$form$anyDropdown$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'कृपया ${_root.form.anyDropdown.label(label: label)} चयन गर्नुहोस्';
	@override String invalid({required String label}) => 'कृपया वैध ${_root.form.anyDropdown.label(label: label)} चयन गर्नुहोस्';
}

// Path: pages.onboard.onboardData
class _Translations$pages$onboard$onboardData$ne implements Translations$pages$onboard$onboardData$en {
	_Translations$pages$onboard$onboardData$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$data1$ne data1 = _Translations$pages$onboard$onboardData$data1$ne._(_root);
	@override late final _Translations$pages$onboard$onboardData$data2$ne data2 = _Translations$pages$onboard$onboardData$data2$ne._(_root);
	@override late final _Translations$pages$onboard$onboardData$data3$ne data3 = _Translations$pages$onboard$onboardData$data3$ne._(_root);
}

// Path: pages.signIn.extra
class _Translations$pages$signIn$extra$ne implements Translations$pages$signIn$extra$en {
	_Translations$pages$signIn$extra$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get rememberMe => 'मलाई सम्झनुहोस्';
	@override TextSpan signUpNavigator({required InlineSpanBuilder getStarted}) => TextSpan(children: [
		const TextSpan(text: 'खाता छैन? '),
		getStarted(_root.action.getStarted),
	]);
	@override String get forgotPassword => '${_root.common.forgotPassword}?';
}

// Path: pages.otpVerification.extra
class _Translations$pages$otpVerification$extra$ne implements Translations$pages$otpVerification$extra$en {
	_Translations$pages$otpVerification$extra$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$otpVerification$extra$codeResend$ne codeResend = _Translations$pages$otpVerification$extra$codeResend$ne._(_root);
}

// Path: pages.resetPassword.extra
class _Translations$pages$resetPassword$extra$ne implements Translations$pages$resetPassword$extra$en {
	_Translations$pages$resetPassword$extra$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$resetPassword$extra$dialog$ne dialog = _Translations$pages$resetPassword$extra$dialog$ne._(_root);
}

// Path: pages.signUp.extra
class _Translations$pages$signUp$extra$ne implements Translations$pages$signUp$extra$en {
	_Translations$pages$signUp$extra$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override TextSpan signInNavigator({required InlineSpanBuilder signIn}) => TextSpan(children: [
		const TextSpan(text: 'खाता छ? '),
		signIn(_root.action.signIn),
	]);
}

// Path: pages.welcome.extra
class _Translations$pages$welcome$extra$ne implements Translations$pages$welcome$extra$en {
	_Translations$pages$welcome$extra$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get landlordTag => 'आफ्नो सम्पत्तिहरू प्रबन्ध गर्नुहोस्';
	@override String get tenantTag => 'आफ्नो भाडा खातामा लग इन गर्नुहोस्';
}

// Path: pages.contactUs.extra
class _Translations$pages$contactUs$extra$ne implements Translations$pages$contactUs$extra$en {
	_Translations$pages$contactUs$extra$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get messageHint => 'सन्देश...';
}

// Path: pages.cancelRenting.form
class _Translations$pages$cancelRenting$form$ne implements Translations$pages$cancelRenting$form$en {
	_Translations$pages$cancelRenting$form$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$cancelRenting$form$reason$ne reason = _Translations$pages$cancelRenting$form$reason$ne._(_root);
}

// Path: pages.offlinePayment.form
class _Translations$pages$offlinePayment$form$ne implements Translations$pages$offlinePayment$form$en {
	_Translations$pages$offlinePayment$form$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$offlinePayment$form$paymentNote$ne paymentNote = _Translations$pages$offlinePayment$form$paymentNote$ne._(_root);
}

// Path: pages.offlinePayment.extra
class _Translations$pages$offlinePayment$extra$ne implements Translations$pages$offlinePayment$extra$en {
	_Translations$pages$offlinePayment$extra$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override TextSpan payAmount({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'भुक्तानी रकम: '),
		amount,
	]);
	@override String get accountHolderName => 'खाता धारकको नाम';
	@override String get accountNumber => 'खाता नम्बर';
	@override String get swiftCode => 'स्विफ्ट कोड';
	@override String get branch => 'शाखा';
	@override TextSpan fileTypeHint({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [
		const TextSpan(text: 'केवल '),
		fileType('JPG, PNG,PDF'),
		const TextSpan(text: ' वा '),
		fileType('DOC'),
		const TextSpan(text: ' ढाँचाका फाइलहरू चयन गर्नुहोस्। फाइलको आकार '),
		fileSize('2000 KB'),
	]);
}

// Path: pages.paymentStatus.success
class _Translations$pages$paymentStatus$success$ne implements Translations$pages$paymentStatus$success$en {
	_Translations$pages$paymentStatus$success$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'बिजक हेर्नुहोस्';
	@override String get title => _root.common.thankYou;
	@override String get description => 'हामी भुक्तानीको समीक्षा गर्नेछौं र **२४ घण्टाभित्र अनुमोदन गर्नेछौं**।';
}

// Path: pages.paymentStatus.fail
class _Translations$pages$paymentStatus$fail$ne implements Translations$pages$paymentStatus$fail$en {
	_Translations$pages$paymentStatus$fail$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'फेरि प्रयास गर्नुहोस्';
	@override String get title => 'ओहो! भुक्तानी असफल भयो';
	@override String get description => 'केही प्राविधिक त्रुटिका कारण तपाईंको कारोबार **असफल भएको छ**।';
}

// Path: pages.propertyDetails.extra
class _Translations$pages$propertyDetails$extra$ne implements Translations$pages$propertyDetails$extra$en {
	_Translations$pages$propertyDetails$extra$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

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
		const TextSpan(text: 'विशेषताहरू '),
		fa('(सुविधाहरू र मनोरञ्जनका सुविधाहरू)'),
	]);
	@override String get selectRentalPeriod => 'भाडा अवधि चयन गर्नुहोस्';
	@override String get writeAReview => '+ समीक्षा लेख्नुहोस्';
}

// Path: pages.search.extra
class _Translations$pages$search$extra$ne implements Translations$pages$search$extra$en {
	_Translations$pages$search$extra$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get hint => 'लट, फ्ल्याट, कोठा खोज्नुहोस्...';
	@override String get noRecentSearch => 'तपाईंको हालैको कुनै खोजी छैन।';
}

// Path: pages.subscriptionPlan.extra
class _Translations$pages$subscriptionPlan$extra$ne implements Translations$pages$subscriptionPlan$extra$en {
	_Translations$pages$subscriptionPlan$extra$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get subscriptionPaymentSuccess => 'सदस्यता भुक्तानी सफलतापूर्वक सम्पन्न भयो।\nतपाईं अब सदस्यता लिइएका सुविधाहरू पहुँच गर्न सक्नुहुन्छ।';
}

// Path: pages.onboard.onboardData.data1
class _Translations$pages$onboard$onboardData$data1$ne implements Translations$pages$onboard$onboardData$data1$en {
	_Translations$pages$onboard$onboardData$data1$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'आफ्नो सम्पत्ति खोज्नुहोस्';
	@override String get description => 'हामीले तपाईंको जीवनशैलीसँग मिल्ने ठाउँ—चाहे त्यो कोठा होस्, अपार्टमेन्ट होस् वा घर—खोज्न सजिलो बनाएका छौं।';
}

// Path: pages.onboard.onboardData.data2
class _Translations$pages$onboard$onboardData$data2$ne implements Translations$pages$onboard$onboardData$data2$en {
	_Translations$pages$onboard$onboardData$data2$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'सहरमा अपार्टमेन्ट';
	@override String get description => 'हामी तपाईंलाई यो गुमाउनु अघि नै **उत्तम सम्पत्तिसँग छिटो मिलाएर** तपाईंको समय बचाउँछौं, ताकि तपाईं आफ्नो नयाँ घरको आनन्द लिन सक्नुहुन्छ, वा आफ्नो सम्पत्ति निःशुल्क सूचीबद्ध गर्न सक्नुहुन्छ।';
}

// Path: pages.onboard.onboardData.data3
class _Translations$pages$onboard$onboardData$data3$ne implements Translations$pages$onboard$onboardData$data3$en {
	_Translations$pages$onboard$onboardData$data3$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'तपाईंको आरामदायी घर';
	@override String get description => 'यदि तपाईं बस्ने ठाउँ खोज्दै हुनुहुन्छ भने, हाम्रो **भाडामा उपलब्ध घरहरू** हेर्नुहोस्। हामीसँग तपाईंले देशभरिबाट छनौट गर्न सक्ने घरहरूको विस्तृत श्रृंखला छ।';
}

// Path: pages.otpVerification.extra.codeResend
class _Translations$pages$otpVerification$extra$codeResend$ne implements Translations$pages$otpVerification$extra$codeResend$en {
	_Translations$pages$otpVerification$extra$codeResend$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String codeSendIn({required Object minutes, required Object seconds}) => 'कोड ${minutes}:${seconds} मा पठाइन्छ';
	@override TextSpan resendCode({required InlineSpanBuilder resendCode}) => TextSpan(children: [
		const TextSpan(text: ' '),
		resendCode('कोड पुन: पठाउनुहोस्'),
		const TextSpan(text: ' '),
	]);
}

// Path: pages.resetPassword.extra.dialog
class _Translations$pages$resetPassword$extra$dialog$ne implements Translations$pages$resetPassword$extra$dialog$en {
	_Translations$pages$resetPassword$extra$dialog$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get title => 'सफलतापूर्वक परिवर्तन भयो!';
	@override String get subtitle => 'आफ्नो नयाँ पासवर्डको साथ साइन इन गर्नुहोस्।\n तपाईंलाई साइन इनमा रिडाइरेक्ट गरिँदैछ...';
}

// Path: pages.cancelRenting.form.reason
class _Translations$pages$cancelRenting$form$reason$ne implements Translations$pages$cancelRenting$form$reason$en {
	_Translations$pages$cancelRenting$form$reason$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get hint => 'कारण लेख्नुहोस्';
	@override late final _Translations$pages$cancelRenting$form$reason$errors$ne errors = _Translations$pages$cancelRenting$form$reason$errors$ne._(_root);
}

// Path: pages.offlinePayment.form.paymentNote
class _Translations$pages$offlinePayment$form$paymentNote$ne implements Translations$pages$offlinePayment$form$paymentNote$en {
	_Translations$pages$offlinePayment$form$paymentNote$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get label => 'भुक्तानी नोट (${_root.common.optional})';
	@override String get hint => 'केही पाठ प्रविष्ट गर्नुहोस्...';
}

// Path: pages.cancelRenting.form.reason.errors
class _Translations$pages$cancelRenting$form$reason$errors$ne implements Translations$pages$cancelRenting$form$reason$errors$en {
	_Translations$pages$cancelRenting$form$reason$errors$ne._(this._root);

	final TranslationsNe _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया भाडा रद्द गर्नुको **कारण प्रविष्ट गर्नुहोस्**';
}

/// The flat map containing all translations for locale <ne>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsNe {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.profile' => 'प्रोफाइल',
			'common.language' => 'भाषा',
			'common.subscriptionPlan' => 'सदस्यता योजना',
			'common.contactUs' => 'हामीलाई सम्पर्क गर्नुहोस्',
			'common.termsAndConditions' => 'नियम तथा शर्तहरू',
			'common.aboutUs' => 'हाम्रो बारेमा',
			'common.logout' => 'बाहिर निस्कनुहोस्',
			'common.editProfile' => 'प्रोफाइल सम्पादन गर्नुहोस्',
			'common.fullName' => 'पूरा नाम',
			'common.email' => 'इमेल',
			'common.mobileNumber' => 'मोबाइल नम्बर',
			'common.address' => 'ठेगाना',
			'common.postalCode' => 'पोस्टल कोड',
			'common.city' => 'सहर',
			'common.country' => 'देश',
			'common.state' => 'प्रदेश',
			'common.password' => 'पासवर्ड',
			'common.forgotPassword' => 'पासवर्ड बिर्सनुभयो',
			'common.tenant' => 'भाडावाल',
			'common.landlord' => 'घरधनी',
			'common.cancelRenting' => 'भाडा रद्द गर्नुहोस्',
			'common.startDate' => 'सुरु मिति',
			'common.endDate' => 'समाप्ति मिति',
			'common.fromDate' => 'देखि मिति',
			'common.toDate' => 'सम्म मिति',
			'common.online' => 'अनलाइन',
			'common.bankList' => 'बैंकको सूची',
			'common.withdrawMethod' => 'निकासी विधि',
			'common.uploadPaymentReceipt' => 'भुक्तानी रसिद अपलोड गर्नुहोस्',
			'common.offlinePaymentNote' => ({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [ const TextSpan(text: 'नोट: '), note('The payment require manual approve by the admin within'), const TextSpan(text: ' '), duraion('24~48 hours.'), ]), 
			'common.reviews' => 'समीक्षाहरू',
			'common.description' => 'विवरण',
			'common.about' => 'बारेमा',
			'common.propertyTypes' => 'सम्पत्तिको प्रकार',
			'common.features' => 'विशेषताहरू',
			'common.floorPlans' => 'फ्लोर योजनाहरू',
			'common.buildingDetails' => 'भवन विवरण',
			'common.buildingName' => 'भवनको नाम',
			'common.propertyAddress' => 'सम्पत्तिको ठेगाना',
			'common.completionYear' => 'सम्पन्न भएको वर्ष',
			'common.lotNumber' => 'लट नम्बर',
			'common.residentialType' => 'आवासीय प्रकार',
			'common.furnishings' => 'फर्निसिङ्गहरू',
			'common.floorRange' => 'फ्लोरको दायरा',
			'common.bedrooms' => 'सुत्ने कोठाहरू',
			'common.bathrooms' => 'बाथरुमहरू',
			'common.propertySize' => 'सम्पत्तिको आकार',
			'common.rentalPeriod' => 'भाडा अवधि',
			'common.securityDeposit' => 'सुरक्षा निक्षेप',
			'common.utilityBill' => 'उपयोगिता बिल',
			'common.facilities' => 'सुविधाहरू',
			'common.amenities' => 'मनोरञ्जनका सुविधाहरू',
			'common.expiringReason' => 'म्याद सकिने कारण',
			'common.tenantDetails' => 'भाडावालको विवरण',
			'common.typeOfTenant' => 'भाडावालको प्रकार',
			'common.tenantName' => 'भाडावालको नाम',
			'common.nidPassport' => 'नागरिकता/राहदानी',
			'common.nidPassportId' => '${_root.common.nidPassport} ID',
			'common.tenantId' => 'भाडावालको ID',
			'common.dateOfBirth' => 'जन्म मिति',
			'common.gender' => 'लिङ्ग',
			'common.nominee' => 'मनोनित व्यक्ति',
			'common.name' => 'नाम',
			'common.optional' => 'ऐच्छिक',
			'common.nomineeName' => '${_root.common.nominee} ${_root.common.name}',
			'common.nomineeEmail' => '${_root.common.nominee} ${_root.common.email}',
			'common.nomineeMobile.short' => '${_root.common.nominee} मो. नं.',
			'common.nomineeMobile.full' => '${_root.common.nominee} ${_root.common.mobileNumber}',
			'common.emergencyContact' => 'आपतकालीन सम्पर्क',
			'common.relation' => 'सम्बन्ध',
			'common.relationWith' => '${_root.common.relation} सँग',
			'common.relationWithYou' => '${_root.common.relationWith} तपाईं',
			'common.company' => 'कम्पनी',
			'common.companyName' => '${_root.common.company} ${_root.common.name}',
			'common.companySSMNo' => '${_root.common.company} SSM नं.',
			'common.workplace' => 'कार्यस्थल',
			'common.officePhoneNo' => 'कार्यालय फोन नम्बर',
			'common.officeMobileNo' => 'कार्यालय ${_root.common.mobileNumber}',
			'common.vehicle' => 'वाहन',
			'common.vehiclesInfo.plain' => 'वाहनको जानकारी',
			'common.vehiclesInfo.optional' => 'वाहनको जानकारी (${_root.common.optional})',
			'common.vehiclesType' => '${_root.common.vehicle} को प्रकार',
			'common.vehicleRegistrationNo.normal' => 'वाहन दर्ता नं.',
			'common.vehicleRegistrationNo.short' => 'दर्ता नं.',
			'common.vehicleRegistrationNo.alt' => 'प्लेट नं.',
			'common.vehicleBrand' => '${_root.common.vehicle} ब्रान्ड',
			'common.rentProperty' => 'सम्पत्ति भाडामा लिनुहोस्',
			'common.propertyDetails' => 'सम्पत्तिको विवरण',
			'common.propertyId' => 'सम्पत्ति ID',
			'common.propertyType' => 'सम्पत्तिको प्रकार',
			'common.propertyName' => 'सम्पत्तिको नाम',
			'common.paymentDetails' => 'भुक्तानी विवरण',
			'common.monthlyRent' => 'मासिक भाडा',
			'common.thisMonthPayment' => 'यस महिनाको भुक्तानी',
			'common.totalPaidRent' => 'जम्मा भुक्तानी गरिएको भाडा',
			'common.dueRent' => 'तिर्न बाँकी भाडा',
			'common.rentStartDate' => 'भाडा ${_root.common.startDate}',
			'common.rentEndDate' => 'भाडा ${_root.common.endDate}',
			'common.status' => 'स्थिति',
			'common.rentAgreementPdf' => 'भाडा सम्झौता PDF',
			'common.noFile' => 'कुनै फाइल छैन',
			'common.tenantImageOp' => 'भाडावालको तस्विर ${_root.common.optional}',
			'common.addNewVechicle' => 'नयाँ वाहन थप्नुहोस्',
			'common.uploadNidPassport' => 'नागरिकता/राहदानी अपलोड गर्नुहोस्',
			'common.nidPassportUploadNote' => 'केवल तस्विर फाइल प्रकार स्वीकार गरिनेछ। फाइल सीमा २.५ MB सम्म।',
			'common.search' => 'खोज्नुहोस्',
			'common.sortBy' => 'क्रमबद्ध गर्नुहोस्',
			'common.subscription' => 'सदस्यता',
			'common.downloading' => 'डाउनलोड हुँदै...',
			'common.downloadSuccess' => 'फाइल सफलतापूर्वक डाउनलोड भयो!',
			'common.addPropertyBannerTitle' => 'आफ्नो सम्पत्ति भाडामा दिन खोज्दै हुनुहुन्छ?',
			'common.application' => 'आवेदन',
			'common.tenantHasPaidDeposit' => 'भाडावालले निक्षेप तिरेको छ।',
			'common.askProcessingRentApplication' => 'के तपाईं भाडा सम्पत्तिको लागि यो अनुरोध प्रक्रिया गर्न निश्चित हुनुहुन्छ?',
			'common.dateAndTime' => 'मिति र समय',
			'common.applicationDetails' => 'आवेदन विवरण',
			'common.depositStatus' => 'निक्षेपको स्थिति',
			'common.uploadRentAgreement' => 'भाडा सम्झौता अपलोड गर्नुहोस्',
			'common.uploadFilePDF' => 'फाइल अपलोड गर्नुहोस् (PDF)',
			'common.askSelectRentAgreement' => 'कृपया एउटा सम्झौता कागजात फाइल चयन गर्नुहोस्।',
			'common.landlordRentAgreementPDF' => 'घरधनीको भाडा सम्झौता PDF',
			'common.tenantRentAgreementPDF' => 'भाडावालको भाडा सम्झौता PDF',
			'common.landlordApplicationApproveNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'नोट: '), note('Only approve the application after tenant make a deposit payment.'), ]), 
			'common.reasonOfRejection' => 'अस्वीकारको कारण',
			'common.youveRejectedThisApplication' => 'तपाईंले यो आवेदन अस्वीकार गर्नुभयो',
			'common.landlordDetails' => 'घरधनीको विवरण',
			'common.landlordName' => 'घरधनीको नाम',
			'common.downloadRentAgreement' => 'भाडा सम्झौता डाउनलोड गर्नुहोस्',
			'common.acceptTermsConditions' => ({required InlineSpanBuilder toc}) => TextSpan(children: [ toc('नियम तथा शर्तहरू'), const TextSpan(text: ' स्वीकार गर्नुहोस्'), ]), 
			'common.tenantAgreementSignNote1' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'नोट: '), note('Please download and read the agreement. Please send the signed agreement to landlord via WhatsApp or email.'), ]), 
			'common.tenantAgreementSignNote2' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'नोट: '), note('Landlord approves the application, when the tenant pays the security, utility, and one-month advance rental payment.'), ]), 
			'common.completeRentAgreementPdf' => ({required InlineSpanBuilder complete}) => TextSpan(children: [ const TextSpan(text: 'भाडा सम्झौता (PDF) '), complete('Complete Agreement'), ]), 
			'common.tenantApplicationDepositNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'नोट : '), note('Landlord approves the application, when the tenant pays the security, utility, and one-month advance rental payment.'), ]), 
			'common.whatsapp' => 'व्हाट्सएप',
			'common.applicationList' => 'आवेदन सूची',
			'common.viewDetails' => 'विवरण हेर्नुहोस्',
			'common.searchHint' => '${_root.common.search}...',
			'common.home' => 'गृहपृष्ठ',
			'common.dashboard' => 'ड्यासबोर्ड',
			'common.tenants' => 'भाडावालहरू',
			'common.maintenance' => 'मर्मतसम्भार',
			'common.maintenanceList' => 'मर्मतसम्भार सूची',
			'common.maintenanceReport' => 'मर्मतसम्भार रिपोर्ट',
			'common.labor' => 'श्रमिक',
			'common.applications' => 'आवेदनहरू',
			'common.rentInvitation' => 'भाडाको निमन्त्रणा',
			'common.payment' => 'भुक्तानी',
			'common.rentPayment' => 'भाडा भुक्तानी',
			'common.depositUtilityPayment' => 'निक्षेप र उपयोगिता भुक्तानी',
			'common.refundRequest' => 'फिर्ता अनुरोध',
			'common.withdrawRequest' => 'निकासी अनुरोध',
			'common.myProperty' => 'मेरो सम्पत्ति',
			'common.myRent' => 'मेरो भाडा',
			'common.wishlist' => 'इच्छा सूची',
			'common.properties' => 'सम्पत्तिहरू',
			'common.allProperties' => 'सबै सम्पत्तिहरू',
			'common.totalPropery' => 'कुल सम्पत्ति',
			'common.occupied' => 'ओगटेको',
			'common.vacant' => 'खाली',
			'common.accounting' => 'लेखा',
			'common.totalIncome' => 'कुल आय',
			'common.totalExpense' => 'कुल खर्च',
			'common.currentBalance' => 'हालको ब्यालेन्स',
			'common.totalWithdrawal' => 'कुल (निकासी)',
			'common.totalProperties' => 'कुल सम्पत्तिहरू',
			'common.totalTenant' => 'कुल भाडावाल',
			'common.totalRentPaid' => 'जम्मा भाडा भुक्तानी',
			'common.totalRentDue' => 'जम्मा तिर्न बाँकी भाडा',
			'common.totalApplication' => 'कुल आवेदन',
			'common.pendingApplication' => 'विचाराधीन आवेदन',
			'common.processingApplication' => 'प्रशोधन भइरहेको आवेदन',
			'common.approveApplication' => 'स्वीकृत आवेदन',
			'common.rejectApplication' => 'अस्वीकृत आवेदन',
			'common.maintenanceCost' => 'मर्मतसम्भार खर्च',
			'common.transactionSummary' => 'कारोबार सारांश',
			'common.maintenanceRequest' => 'मर्मतसम्भार अनुरोध',
			'common.notifications' => 'सूचनाहरू',
			'common.myProperties' => 'मेरा सम्पत्तिहरू',
			'common.recommendationProperties' => 'सिफारिस गरिएका सम्पत्तिहरू',
			'common.laborList' => 'श्रमिक सूची',
			'common.addLabor' => 'श्रमिक थप्नुहोस्',
			'common.laborDetails' => 'श्रमिक विवरण',
			'common.laborSalary' => 'श्रमिकको तलब',
			'common.editLabor' => 'श्रमिक सम्पादन गर्नुहोस्',
			'common.addNewLabor' => 'नयाँ श्रमिक थप्नुहोस्',
			'common.enterAmount' => 'रकम प्रविष्ट गर्नुहोस्',
			'common.maintenanceDetails' => 'मर्मतसम्भार विवरण',
			'common.laborName' => 'श्रमिकको नाम',
			'common.comment' => 'टिप्पणी',
			'common.image' => 'तस्विर',
			'common.complete' => 'पूरा',
			'common.details' => 'विवरणहरू',
			'common.title' => 'शीर्षक',
			'common.date' => 'मिति',
			'common.reason' => 'कारण',
			'common.edit' => 'सम्पादन गर्नुहोस्',
			'common.property' => 'सम्पत्ति',
			'common.completeYourProfile' => 'आफ्नो प्रोफाइल पूरा गर्नुहोस्',
			'common.profileImage' => 'प्रोफाइल तस्विर',
			'common.imagePickHint' => 'केवल JPEG र PNG तस्विर १२८x१२८ पिक्सेलको अधिकतम आकार सहित।',
			'common.invoiceId' => 'बिजक ID',
			'common.depositAmount' => 'निक्षेप रकम',
			'common.landlordPhone' => 'घरधनीको फोन',
			'common.rentalAdvance' => 'भाडा (अग्रिम)',
			'common.totalAmount' => 'कुल रकम',
			'common.rentAmount' => 'भाडा रकम',
			'common.adminCharge' => 'व्यवस्थापक शुल्क',
			'common.editAccount' => 'खाता सम्पादन गर्नुहोस्',
			'common.addNewAccount' => 'नयाँ खाता थप्नुहोस्',
			'common.transactionId' => 'कारोबार ID',
			'common.transactionType' => 'कारोबारको प्रकार',
			'common.requestDate' => 'अनुरोध मिति',
			'common.amount' => 'रकम',
			'common.fee' => 'शुल्क',
			'common.paymentStatus' => 'भुक्तानीको स्थिति',
			'common.generatedTime' => 'उत्पन्न गरिएको समय',
			'common.systemGeneratedReportHint' => ({required InlineSpan appName}) => TextSpan(children: [ const TextSpan(text: 'यो '), appName, const TextSpan(text: ' को प्रणालीद्वारा उत्पन्न गरिएको रिपोर्ट हो'), ]), 
			'common.withdrawHistory' => 'निकासी इतिहास',
			'common.history' => 'इतिहास',
			'common.withdrawAmount' => 'निकासी रकम',
			'common.availableBalance' => 'उपलब्ध ब्यालेन्स',
			'common.withdrawCharge' => 'निकासी शुल्क',
			'common.paymentMethod' => 'भुक्तानी विधि',
			'common.requestSendSuccess' => 'अनुरोध सफलतापूर्वक पठाइयो!',
			'common.paymentReceiptSubmitSuccess' => 'भुक्तानी रसिद सफलतापूर्वक पेश गरियो।',
			'common.refundReason' => 'फिर्ताको कारण',
			'common.note' => 'नोट',
			'common.refundReceiveSuccess' => 'फिर्ता सफलतापूर्वक प्राप्त भयो।',
			'common.downloadPaymentReceipt' => 'भुक्तानी रसिद डाउनलोड गर्नुहोस्',
			'common.invoice' => 'बिजक',
			'common.selectPropertyToSeeInvoice' => 'बिजक नम्बर हेर्नको लागि सम्पत्ति चयन गर्नुहोस्...',
			'common.bankAccName' => 'बैंक खाता नाम',
			'common.bankName' => 'बैंकको नाम',
			'common.bankAccNum' => 'बैंक खाता नम्बर',
			'common.thankYou' => 'धन्यवाद!',
			'common.basicInfo' => 'आधारभूत जानकारी',
			'common.descriptionPricing' => 'विवरण र मूल्य निर्धारण',
			'common.contact' => 'सम्पर्क',
			'common.photos' => 'तस्विरहरू',
			'common.successfullySubmitted' => 'सफलतापूर्वक पेश गरियो!',
			'common.editProperty' => 'सम्पत्ति सम्पादन गर्नुहोस्',
			'common.addNewProperty' => 'नयाँ सम्पत्ति थप्नुहोस्',
			'common.propertyManageRequestSuccess' => 'तपाईंको विज्ञापन समीक्षाको लागि पेश गरिएको छ।',
			'common.postAnotherProperty' => 'अर्को सम्पत्ति पोस्ट गर्नुहोस्',
			'common.browseYourProperty' => 'आफ्नो सम्पत्ति ब्राउज गर्नुहोस्',
			'common.stepIndicator' => ({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [ const TextSpan(text: 'चरण '), step, const TextSpan(text: ' को '), totalSteps, ]), 
			'common.whatWouldYouLikeToPost' => 'तपाईं के पोस्ट गर्न चाहनुहुन्छ?',
			'common.category' => 'श्रेणी',
			'common.invalidCategory' => 'अवैध श्रेणी',
			'common.unitNumber' => 'इकाई नम्बर',
			'common.sqft' => 'वर्ग फुट',
			'common.propertySizeMustBeGreaterThan0' => 'सम्पत्तिको आकार शून्य भन्दा ठूलो हुनुपर्छ',
			'common.whatAreTheFacility' => 'सुविधाहरू के हुन्?',
			'common.whatAreTheAmenity' => 'मनोरञ्जनका सुविधाहरू के हुन्?',
			'common.parkingLot' => 'पार्किङ स्थल',
			'common.houseType' => 'घरको प्रकार',
			'common.value' => 'मूल्य',
			'common.unitLotSize' => 'इकाई / लट आकार',
			'common.landSize' => 'जग्गाको आकार',
			'common.acres' => 'एकर',
			'common.roomSize' => 'कोठाको आकार',
			'common.askTenantPreference' => 'तपाईंको भाडावालको प्राथमिकता के हो?',
			'common.couple' => 'दम्पती',
			'common.describeTheProperty' => ({required String propertyType}) => '${propertyType} को वर्णन गर्नुहोस्',
			'common.adTitle' => 'विज्ञापन शीर्षक',
			'common.minimumRentalPeriod' => 'न्यूनतम भाडा अवधि',
			'common.whatsappNumber' => '${_root.common.whatsapp} नम्बर',
			'common.hideOrDisplayEmail' => 'इमेल ठेगाना लुकाउनुहोस् वा देखाउनुहोस्',
			'common.thankYouForPostingProperty' => ({required String appName}) => '${appName} मा पोस्ट गर्नुभएकोमा धन्यवाद!',
			'common.propertyList' => 'सम्पत्ति सूची',
			'common.newInviteRent' => 'नयाँ भाडा निमन्त्रणा',
			'common.rentAgreement' => 'भाडा सम्झौता',
			'common.rentDetails' => 'भाडा विवरण',
			'common.landlordRentInvitationPendingNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'नोट: '), note('Please wait for the tenant to accept the invitation.'), ]), 
			'common.rent' => 'भाडा',
			'common.editTenant' => 'भाडावाल सम्पादन गर्नुहोस्',
			'common.addNewTenant' => 'नयाँ भाडावाल थप्नुहोस्',
			'common.shareInstallLink' => 'स्थापना लिंक साझा गर्नुहोस्',
			'common.tenantList' => 'भाडावाल सूची',
			'common.editMaintenanceRequest' => 'मर्मतसम्भार अनुरोध सम्पादन गर्नुहोस्',
			'common.addNewMaintenance' => 'नयाँ मर्मतसम्भार थप्नुहोस्',
			'common.landlordId' => 'घरधनी ID',
			'common.tenantAgrementUnderReviewNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'नोट '), note('Your agreement is under review. Please wait until landlord apporves your rent.'), ]), 
			'common.editReview' => 'समीक्षा सम्पादन गर्नुहोस्',
			'common.writeAReview' => 'समीक्षा लेख्नुहोस्',
			'common.selectRating' => 'मूल्याङ्कन चयन गर्नुहोस्',
			'common.enterYourOpinion' => 'आफ्नो राय प्रविष्ट गर्नुहोस्',
			'common.askToEnterReviewMsg' => 'कृपया समीक्षा सन्देश प्रविष्ट गर्नुहोस्',
			'common.pressBackAgainToExit' => 'बाहिर निस्कन फेरि ब्याक थिच्नुहोस्।',
			'common.selectPaymentMethod' => 'भुक्तानी विधि चयन गर्नुहोस्',
			'common.filter' => 'फिल्टर',
			'common.perMonth' => '/१ महिना',
			'common.searchHintWithAppName' => ({required String appName}) => '${appName} मा केहि पनि खोज्नुहोस्...',
			'common.propertyInfo' => 'सम्पत्ति जानकारी',
			'common.units' => 'इकाईहरू',
			'common.depositPeriod' => 'निक्षेप अवधि',
			'common.facilitiesList' => 'सुविधाहरूको सूची',
			'common.facility' => 'सुविधा',
			'common.amenity' => 'मनोरञ्जनको सुविधा',
			'common.amenitiesList' => 'मनोरञ्जनका सुविधाहरूको सूची',
			'common.addNewFacility' => 'नयाँ सुविधा थप्नुहोस्',
			'common.editFacility' => 'सुविधा सम्पादन गर्नुहोस्',
			'common.facilityName' => 'सुविधाको नाम',
			'common.amenityName' => 'मनोरञ्जनको सुविधाको नाम',
			'common.addNewAmenity' => 'नयाँ मनोरञ्जनको सुविधा थप्नुहोस्',
			'common.editAmenity' => 'मनोरञ्जनको सुविधा सम्पादन गर्नुहोस्',
			'common.family' => 'परिवार',
			'common.lateFee' => 'ढिलो शुल्क',
			'common.lateFeeAfterDays' => '${_root.common.lateFee} पछि (दिन)',
			'common.propertyPricing' => ({required String propertyType}) => '${propertyType} मूल्य निर्धारण',
			'common.thankYouSoMuchYouHaveJustPublishedYourProperty' => 'तपाईंलाई धेरै धेरै धन्यवाद, तपाईंले भर्खर आफ्नो सम्पत्ति प्रकाशित गर्नुभयो',
			'common.titleAndDescription' => 'शीर्षक र विवरण',
			'common.rentPricing' => 'भाडा मूल्य निर्धारण',
			'common.step' => 'चरण',
			'common.of' => 'को',
			'common.pricing' => 'मूल्य निर्धारण',
			'common.sameRentForAllUnit' => 'सबै एकाइको लागि समान भाडा',
			'common.unit' => 'इकाई',
			'common.pleaseSelectAnUnitFirst' => 'कृपया पहिले एउटा एकाई चयन गर्नुहोस्।',
			'common.saleAmount' => 'बिक्री रकम',
			'common.selectCategory' => 'एउटा श्रेणी चयन गर्नुहोस्',
			'common.pleaseSelectACategory' => 'कृपया एउटा श्रेणी चयन गर्नुहोस्',
			'common.pleaseEnterAdTitle' => 'कृपया विज्ञापन शीर्षक प्रविष्ट गर्नुहोस्',
			'common.addCoverPhoto' => 'कभर फोटो थप्नुहोस्',
			'common.findAProperty' => 'सम्पत्ति खोज्नुहोस्',
			'common.categories' => 'श्रेणीहरू',
			'common.recmmendedProperties' => 'सिफारिस गरिएका सम्पत्तिहरू',
			'common.recentSearch' => 'भर्खरको खोजी',
			'common.pleaseEnterYourAccountNumber' => 'कृपया आफ्नो खाता नम्बर प्रविष्ट गर्नुहोस्।',
			'common.pleaseSelectALanguageToContinue' => 'जारी राख्न कृपया एउटा भाषा चयन गर्नुहोस्।',
			'common.subscribe' => 'सदस्यता लिनुहोस्',
			'common.noFacilitiesFound' => 'कुनै सुविधा फेला परेन!',
			'common.invalidLaborDetailsPleaseTryAgain' => 'अवैध श्रमिक विवरण, कृपया फेरि प्रयास गर्नुहोस्',
			'common.maintenanceWork' => 'मर्मतसम्भार कार्य',
			'common.selectLabor' => 'श्रमिक चयन गर्नुहोस्',
			'common.enterMaintenanceCost' => 'मर्मतसम्भार खर्च प्रविष्ट गर्नुहोस्',
			'common.pleaseEnterMaintenanceCost' => 'कृपया मर्मतसम्भार खर्च प्रविष्ट गर्नुहोस्',
			'common.writeComment' => 'टिप्पणी लेख्नुहोस्',
			'common.maintenancePending' => 'मर्मतसम्भार विचाराधीन',
			'common.yourEarnings' => 'तपाईंको आम्दानी',
			'common.totalPaid' => 'कुल भुक्तानी',
			'common.linkANewBankAccount' => 'नयाँ बैंक खाता लिंक गर्नुहोस्',
			'common.payoutRequest' => 'भुक्तानी अनुरोध',
			'exceptions.somethingWentWrong' => 'केही गल्ती भयो, कृपया फेरि प्रयास गर्नुहोस्',
			'exceptions.noNidPassport' => 'नागरिकता/राहदानीको तस्विर उपलब्ध छैन।',
			'exceptions.noRentPropertyFound' => 'यस भाडावालको लागि कुनै भाडा सम्पत्ति फेला परेन।',
			'exceptions.noPropertyFoundWithKeyWord' => 'कुनै सम्पत्ति फेला परेन!\nकृपया फरक किवर्डहरू प्रयोग गरी प्रयास गर्नुहोस्',
			'exceptions.noSubscriptionFoundRefreshPage' => 'कुनै सदस्यता योजना फेला परेन!\nकृपया पृष्ठ रिफ्रेस गरी फेरि प्रयास गर्नुहोस्।',
			'exceptions.invalidApiDataRefreshPage' => ({required String dataType}) => 'अवैध ${dataType} जानकारी! कृपया पृष्ठ रिफ्रेस गरी फेरि प्रयास गर्नुहोस्।',
			'exceptions.invalidDownloadUrl' => 'अवैध डाउनलोड url!',
			'exceptions.failedToSaveFile' => ({required String error}) => 'फाइल बचत गर्न असफल भयो! ${error}',
			'exceptions.errorOpeningFile' => ({required String error}) => 'फाइल खोल्दा त्रुटि! ${error}',
			'exceptions.noVehicleInfoProvided' => 'कुनै वाहन जानकारी उपलब्ध छैन।',
			'exceptions.yourApplicationRejected' => 'तपाईंको आवेदन अस्वीकृत भएको छ',
			'exceptions.noApplicationFoundHint.template' => ({required String subject}) => 'कुनै आवेदन फेला परेन!\n${subject} उपलब्ध हुँदा यहाँ देखाइनेछ।',
			'exceptions.noApplicationFoundHint.subjects.tenant' => 'तपाईंको आवेदन',
			'exceptions.noApplicationFoundHint.subjects.landlord' => 'भाडावालको आवेदन',
			'exceptions.noPropertyFoundHint.landlordHome' => 'कुनै सम्पत्ति फेला परेन!\nयहाँ हेर्नको लागि कृपया एउटा सम्पत्ति थप्ने प्रयास गर्नुहोस्।',
			'exceptions.noPropertyFoundHint.tenantRecommended' => 'कुनै सिफारिस गरिएका सम्पत्तिहरू फेला परेनन्\nकृपया पछि फेरि प्रयास गर्नुहोस्।',
			'exceptions.noPropertyFoundHint.tenantAllProperty' => 'सम्पत्तिहरू उपलब्ध छैनन्\nकृपया पछि फेरि प्रयास गर्नुहोस्।',
			'exceptions.noImageProvided' => 'कुनै तस्विर उपलब्ध छैन',
			'exceptions.noStatusMaintenantFound.landlord' => ({required Object status}) => '${status} मर्मतसम्भार फेला परेन।',
			'exceptions.noStatusMaintenantFound.tenant' => 'कुनै मर्मतसम्भार फेला परेन! तपाईंले मर्मतसम्भार अनुरोध सिर्जना गरी यहाँ हेर्न सक्नुहुन्छ।',
			'exceptions.noDepositFound' => 'कुनै सुरक्षा निक्षेप फेला परेन!\nउपलब्ध भएपछि तपाईंले सुरक्षा निक्षेपहरू हेर्न सक्नुहुन्छ',
			'exceptions.noRentPaymentFound' => 'कुनै भाडा भुक्तानी फेला परेन!\nउपलब्ध भएपछि तपाईंले भाडा भुक्तानीहरू हेर्न सक्नुहुन्छ',
			'exceptions.transactionSummaryApiException' => 'कारोबार सारांश प्राप्त गर्न असफल भयो।',
			'exceptions.noWithdrawRequestFound' => 'कुनै अनुरोध फेला परेन!\nयहाँ हेर्नको लागि कृपया निकासी अनुरोध सिर्जना गर्ने प्रयास गर्नुहोस्।',
			'exceptions.withdrawRequestNotApproved' => 'यो निकासी अनुरोध स्वीकृत भएको छैन!.',
			'exceptions.nonZeroError' => 'कृपया शून्य भन्दा ठूलो वैध रकम प्रविष्ट गर्नुहोस्।',
			'exceptions.minAmountError' => ({required String minValue}) => 'रकम कम्तिमा ${minValue} हुनुपर्छ।',
			'exceptions.maxAmountError' => ({required String maxValue}) => 'रकम ${maxValue} भन्दा बढी हुनु हुँदैन।',
			'exceptions.selectPaymentMethodHint' => 'कृपया पहिले भुक्तानी विधि चयन गर्नुहोस्।',
			'exceptions.noStatusRefundReqFound.landlord' => ({required Object status}) => '${status} फिर्ता अनुरोध फेला परेन!\nउपलब्ध भएपछि तपाईंले फिर्ता अनुरोध यहाँ हेर्न सक्नुहुन्छ।',
			'exceptions.noStatusRefundReqFound.tenant' => 'कुनै फिर्ता अनुरोध फेला परेन!\nतपाईंले फिर्ता अनुरोध सिर्जना गरी यहाँ हेर्न सक्नुहुन्छ।',
			'exceptions.refundRequestHint.inTenantList' => 'भाडावालले पैसा फिर्ता पाएपछि फिर्ता अनुरोध अनुमोदन गर्नेछ',
			'exceptions.refundRequestHint.tenantReqSuccess' => 'हामी फिर्ता अनुरोधको समीक्षा गरी २४ घण्टा भित्र अनुमोदन गर्नेछौं।',
			'exceptions.oneToTenRequiredField' => ({required String value}) => 'कृपया ${value} को संख्या चयन गर्नुहोस्',
			'exceptions.invalidDateRange' => 'अवैध मिति दायरा।',
			'exceptions.valueMustBeGreaterThanZero' => ({required String value}) => '${value} शून्य भन्दा ठूलो हुनुपर्छ।',
			'exceptions.editProperty.rentalChange' => 'भाडा सम्पत्ति परिवर्तन हुँदैछ। यो केवल अर्को महिनाको भाडा भुक्तानीको लागि मात्र मान्य (प्रभावकारी) हुनुपर्छ।',
			'exceptions.editProperty.deleteOnRent' => 'तपाईंको सम्पत्ति भाडावालले भाडामा लिइसकेको छ। पहिले भाडावाललाई नहटाएसम्म यसलाई मेटाउन सकिँदैन',
			'exceptions.editProperty.alreayRented' => 'यो सम्पत्ति पहिले नै भाडामा लिइएको छ। कृपया पछि फेरि प्रयास गर्नुहोस्।\nवा तपाईं थप जानकारीको लागि घरधनीलाई सम्पर्क गर्न सक्नुहुन्छ।',
			'exceptions.rentInvitation.landlordNoRentInvitation' => 'कुनै भाडा निमन्त्रणा फेला परेन!\nयहाँ हेर्नको लागि कृपया भाडा निमन्त्रणा सिर्जना गर्ने प्रयास गर्नुहोस्।',
			'exceptions.rentInvitation.tenantNoRentInvitation' => 'कुनै भाडा निमन्त्रणा फेला परेन!\nउपलब्ध भएपछि तपाईंले भाडा निमन्त्रणा यहाँ हेर्न सक्नुहुन्छ।',
			'exceptions.notenantFoundList' => 'कुनै भाडावाल छैनन्!\nयहाँ हेर्नको लागि कृपया एउटा भाडावाल थप्ने प्रयास गर्नुहोस्।',
			'exceptions.noFeaturesProvided' => 'कुनै विशेषताहरू उपलब्ध छैनन्।',
			'exceptions.noNotificationFound' => 'कुनै सूचना उपलब्ध छैन।\nउपलब्ध भएपछि तपाईंले आफ्नो सूचना यहाँ हेर्न सक्नुहुन्छ।',
			'exceptions.noFacilitiesFound' => 'कुनै सुविधा फेला परेन।',
			'exceptions.noAmenitiesFound' => 'कुनै मनोरञ्जनको सुविधा फेला परेन!',
			'exceptions.noLaborFound' => 'कुनै श्रमिक फेला परेन\nकृपया पछि फेरि प्रयास गर्नुहोस्।',
			'exceptions.areYouSureYouWantToRemoveThisUnit' => 'के तपाईं यो एकाई हटाउन निश्चित हुनुहुन्छ?',
			'prompt.logout.title' => _root.common.logout,
			'prompt.logout.message' => 'तपाईं लगआउट गर्न निश्चित हुनुहुन्छ?',
			'prompt.application.rejectTitle' => 'तपाईं किन यो आवेदन अस्वीकार गर्दै हुनुहुन्छ?',
			'prompt.application.applicationSent.successfully' => 'आवेदन सफलतापूर्वक पठाइयो!',
			'prompt.application.applicationSent.sucessDescription' => 'तपाईंले यो आवेदन आफ्नो आवेदन सूचीमा हेर्न सक्नुहुन्छ',
			'prompt.labor.delete.title' => 'श्रमिक मेटाउने?',
			'prompt.labor.delete.description' => 'के तपाईं यो श्रमिकलाई मेटाउन निश्चित हुनुहुन्छ?',
			'prompt.maintenanceRequest.rejectTitle' => 'किन यो अनुरोध अस्वीकार भइरहेको छ?',
			'prompt.maintenanceRequest.processTitle' => 'के तपाईं यो मर्मतसम्भार अनुरोध प्रोसेस गर्न निश्चित हुनुहुन्छ?',
			'prompt.maintenanceRequest.completeTitle' => 'काम सम्पन्न भयो?',
			'prompt.withdrawMethod.deleteTitle' => 'निकासी विधि मेटाउने?',
			'prompt.withdrawMethod.deleteDescription' => 'के तपाईं यो निकासी विधिलाई मेटाउन निश्चित हुनुहुन्छ?',
			'prompt.unsavedChanges.title' => 'के तपाईं फिर्ता जान निश्चित हुनुहुन्छ?',
			'prompt.unsavedChanges.message' => 'परिवर्तन गरिएका फिल्डहरू बचत गरिने छैन!',
			'prompt.property.delete.title' => 'सम्पत्ति मेटाउने?',
			'prompt.property.delete.message' => 'के तपाईं यो सम्पत्तिलाई मेटाउन निश्चित हुनुहुन्छ?',
			'prompt.rentInvitation.landlordApprove.title' => 'के तपाईं यो भाडा अनुमोदन गर्न निश्चित हुनुहुन्छ?',
			'prompt.rentInvitation.landlordApprove.description' => 'भाडावालले हस्ताक्षर गरेको सम्झौता तपाईंले समीक्षा गर्नुभएको निश्चित गर्नुहोस्।',
			'prompt.rentInvitation.tenantAccept.title' => 'के तपाईं यो निमन्त्रणा स्वीकार गर्न निश्चित हुनुहुन्छ?',
			'prompt.rentInvitation.tenantAccept.description' => 'भाडा सम्झौताको pdf फाइल डाउनलोड गर्नुभएको निश्चित गर्नुहोस्!',
			'prompt.sessionExpired.title' => 'सत्रको म्याद समाप्त भयो',
			'prompt.sessionExpired.message' => 'तपाईंको सत्रको म्याद समाप्त भएको छ। कृपया फेरि साइन इन गर्नुहोस्',
			'prompt.sessionExpired.action' => 'साइन इन गर्नुहोस्',
			'prompt.noInternet.title' => 'इन्टरनेट जडान छैन',
			'prompt.noInternet.message' => 'कृपया आफ्नो Wi-Fi मोबाइल नेटवर्क जडान जाँच गर्नुहोस् र फेरि प्रयास गर्नुहोस्',
			'prompt.noInternet.action' => 'फेरि प्रयास गर्नुहोस्',
			'prompt.permissionHandler.title' => 'अनुमति आवश्यक छ!',
			'prompt.permissionHandler.message' => 'तपाईंले एप सेटिङहरूमा अनुमतिहरू प्रदान गर्नुपर्छ। के तपाईं अहिले सेटिङहरू खोल्न चाहनुहुन्छ?',
			'prompt.imagePicker.title' => 'विकल्प चयन गर्नुहोस्',
			'prompt.imagePicker.gallery' => 'ग्यालरी',
			'prompt.imagePicker.camera' => 'क्यामेरा',
			'prompt.verificationDialog.title' => 'आफ्नो इमेल प्रमाणित गर्नुहोस्',
			'prompt.verificationDialog.message' => 'हामीले प्रमाणीकरण कोड इमेल पठाएका छौं',
			'prompt.verificationDialog.messageWithEmail' => ({required String? email}) => '${_root.prompt.verificationDialog.message} ${email} मा',
			'prompt.notification.clearTitle' => 'सूचनाहरू खाली गर्ने?',
			'prompt.notification.clearMessage' => 'के तपाईं सबै सूचनाहरू खाली गर्न निश्चित हुनुहुन्छ?',
			'prompt.genericDeletePrompt.title' => ({required String item}) => 'के तपाईं यो ${item} मेटाउन चाहनुहुन्छ',
			'prompt.subscriptionModal.title' => 'सदस्यताको म्याद समाप्त भयो!',
			'prompt.subscriptionModal.message' => 'जारी राख्न कृपया सदस्यता लिनुहोस्।',
			'form.fullName.label' => _root.common.fullName,
			'form.fullName.hint' => '${_root.common.fullName} प्रविष्ट गर्नुहोस्',
			'form.fullName.errors.required' => 'कृपया आफ्नो ${_root.common.fullName} प्रविष्ट गर्नुहोस्',
			'form.email.label' => _root.common.email,
			'form.email.hint' => 'आफ्नो ${_root.common.email} प्रविष्ट गर्नुहोस्',
			'form.email.errors.required' => 'कृपया आफ्नो ${_root.common.email} ठेगाना प्रविष्ट गर्नुहोस्',
			'form.email.errors.invalid' => '⦸ अवैध इमेल, कृपया फेरि प्रयास गर्नुहोस्',
			'form.password.label' => _root.common.password,
			'form.password.hint' => '* * * * * * * *',
			'form.password.errors.required' => 'कृपया आफ्नो ${_root.common.password} प्रविष्ट गर्नुहोस्',
			'form.password.errors.minLength' => ({required Object count}) => 'पासवर्ड कम्तिमा ${count} अक्षरको हुनुपर्छ!',
			'form.confirmPassword.label' => '${_root.common.password} पुष्टि गर्नुहोस्',
			'form.confirmPassword.hint' => '* * * * * * * *',
			'form.confirmPassword.errors.required' => 'कृपया आफ्नो ${_root.common.password} प्रविष्ट गर्नुहोस्',
			'form.confirmPassword.errors.notMatched' => 'पुष्टि गरिएको पासवर्ड मिलेन!',
			'form.mobileNumber.label' => _root.common.mobileNumber,
			'form.mobileNumber.hint' => '(+60) 555-0123',
			'form.mobileNumber.errors.required' => 'कृपया आफ्नो ${_root.common.mobileNumber} प्रविष्ट गर्नुहोस्',
			'form.address1.label' => '${_root.common.address} 1',
			'form.address1.hint' => 'घर नम्बर र सडकको नाम',
			'form.address1.errors.required' => 'कृपया आफ्नो ${_root.form.address1.label} प्रविष्ट गर्नुहोस्',
			'form.address2.label' => '${_root.common.address} 2',
			'form.address2.hint' => 'अपार्टमेन्ट, सुइट, एकाई, आदि',
			'form.address2.errors.required' => 'कृपया आफ्नो ${_root.form.address2.label} प्रविष्ट गर्नुहोस्',
			'form.postalCode.label' => _root.common.postalCode,
			'form.postalCode.hint' => '${_root.common.postalCode} प्रविष्ट गर्नुहोस्',
			'form.postalCode.errors.required' => 'कृपया आफ्नो ${_root.common.postalCode} प्रविष्ट गर्नुहोस्',
			'form.city.label' => _root.common.city,
			'form.city.hint' => '${_root.common.city} को नाम प्रविष्ट गर्नुहोस्।',
			'form.city.errors.required' => 'कृपया आफ्नो ${_root.common.city} को नाम प्रविष्ट गर्नुहोस्।',
			'form.state.label' => _root.common.state,
			'form.state.hint' => '${_root.common.state} को नाम प्रविष्ट गर्नुहोस्।',
			'form.state.errors.required' => 'कृपया आफ्नो ${_root.common.state} को नाम प्रविष्ट गर्नुहोस्।',
			'form.country.label' => _root.common.country,
			'form.country.hint' => '${_root.common.country} चयन गर्नुहोस्।',
			'form.country.errors.required' => 'कृपया आफ्नो ${_root.common.country} चयन गर्नुहोस्',
			'form.otp.errors.required' => 'कृपया otp प्रविष्ट गर्नुहोस्।',
			'form.otp.errors.invalid' => 'कृपया सही otp प्रविष्ट गर्नुहोस्।',
			'form.title.label' => 'शीर्षक',
			'form.title.hint' => 'शीर्षक प्रविष्ट गर्नुहोस्',
			'form.title.errors.required' => 'कृपया शीर्षक प्रविष्ट गर्नुहोस्',
			'form.date.label' => ({required String label}) => '${label}',
			'form.date.hint' => ({required String label}) => '${_root.form.date.label(label: label)} चयन गर्नुहोस्',
			'form.date.errors.required' => ({required String label}) => 'कृपया ${_root.form.date.label(label: label)} चयन गर्नुहोस्',
			'form.reason.label' => 'कारण',
			'form.reason.hint' => 'कारण प्रविष्ट गर्नुहोस्',
			'form.reason.errors.required' => 'कृपया कारण प्रविष्ट गर्नुहोस्',
			'form.withdrawMethod.label' => _root.common.withdrawMethod,
			'form.withdrawMethod.hint' => '${_root.common.withdrawMethod} चयन गर्नुहोस्',
			'form.withdrawMethod.errors.required' => 'कृपया ${_root.common.withdrawMethod} चयन गर्नुहोस्',
			'form.fileField.label' => ({required String label}) => '${label}',
			'form.fileField.hint' => ({required String label}) => '${label} अपलोड गर्नुहोस्',
			'form.fileField.errors.required' => ({required String label}) => 'कृपया ${label} चयन गर्नुहोस्',
			'form.note.label' => ({required String note}) => '${note}',
			'form.note.hint' => ({required String note}) => '${_root.form.note.label(note: note)} प्रविष्ट गर्नुहोस्',
			'form.note.errors.required' => ({required String note}) => 'कृपया ${_root.form.note.label(note: note)} प्रविष्ट गर्नुहोस्',
			'form.gender.label' => _root.common.gender,
			'form.gender.hint' => '${_root.common.gender} चयन गर्नुहोस्',
			'form.gender.errors.required' => 'कृपया ${_root.common.gender} चयन गर्नुहोस्',
			'form.anyField.label' => ({required String label}) => '${label}',
			'form.anyField.hint' => ({required String label}) => '${_root.form.anyField.label(label: label)} प्रविष्ट गर्नुहोस्',
			'form.anyField.errors.required' => ({required String label}) => 'कृपया ${_root.form.anyField.label(label: label)} प्रविष्ट गर्नुहोस्',
			'form.anyField.errors.invalid' => ({required String label}) => 'कृपया वैध ${_root.form.anyField.label(label: label)} प्रविष्ट गर्नुहोस्',
			'form.anyDropdown.label' => ({required String label}) => '${label}',
			'form.anyDropdown.hint' => ({required String label}) => '${_root.form.anyDropdown.label(label: label)} चयन गर्नुहोस्',
			'form.anyDropdown.errors.required' => ({required String label}) => 'कृपया ${_root.form.anyDropdown.label(label: label)} चयन गर्नुहोस्',
			'form.anyDropdown.errors.invalid' => ({required String label}) => 'कृपया वैध ${_root.form.anyDropdown.label(label: label)} चयन गर्नुहोस्',
			'action.next' => 'अर्को',
			'action.getStarted' => 'सुरु गर्नुहोस्',
			'action.skip' => 'छोड्नुहोस्',
			'action.select' => 'चयन गर्नुहोस्',
			'action.save' => 'बचत गर्नुहोस्',
			'action.signIn' => 'साइन इन गर्नुहोस्',
			'action.signUp' => 'साइन अप गर्नुहोस्',
			'action.kContinue' => 'जारी राख्नुहोस्',
			'action.clearAll' => 'सबै खाली गर्नुहोस्',
			'action.cancelRenting' => _root.common.cancelRenting,
			'action.send' => 'पठाउनुहोस्',
			'action.pay' => 'भुक्तानी गर्नुहोस्',
			'action.remove' => 'हटाउनुहोस्',
			'action.goBack' => 'पछाडि जानुहोस्',
			'action.buyNow' => 'अहिले नै किन्नुहोस्',
			_ => null,
		} ?? switch (path) {
			'action.no' => 'होइन',
			'action.open' => 'खोल्नुहोस्',
			'action.addProperty' => 'सम्पत्ति थप्नुहोस्',
			'action.process' => 'प्रक्रिया',
			'action.approve' => 'अनुमोदन गर्नुहोस्',
			'action.reject' => 'अस्वीकार गर्नुहोस्',
			'action.viewRent' => 'भाडा हेर्नुहोस्',
			'action.openNavigationMenu' => 'नेभिगेसन मेनु खोल्नुहोस्',
			'action.seeAll' => 'सबै हेर्नुहोस्',
			'action.update' => 'अद्यावधिक गर्नुहोस्',
			'action.printTransaction' => 'कारोबार प्रिन्ट गर्नुहोस्',
			'action.payoutRequest' => 'भुक्तानी अनुरोध',
			'action.addNew' => '+ नयाँ थप्नुहोस्',
			'action.sendRequest' => 'अनुरोध पठाउनुहोस्',
			'action.print' => 'प्रिन्ट गर्नुहोस्',
			'action.requestForRefund' => 'फिर्ताको लागि अनुरोध',
			'action.previous' => 'अघिल्लो',
			'action.delete' => 'मेटाउनुहोस्',
			'action.applyProperty' => 'सम्पत्ति आवेदन गर्नुहोस्',
			'action.viewApplication' => 'आवेदन हेर्नुहोस्',
			'action.inviteTenant' => 'भाडावाललाई आमन्त्रित गर्नुहोस्',
			'action.inviteRent' => 'भाडा निमन्त्रणा',
			'action.cancel' => 'रद्द गर्नुहोस्',
			'action.accept' => 'स्वीकार गर्नुहोस्',
			'action.submit' => 'पेश गर्नुहोस्',
			'action.yes' => 'हो',
			'action.okay' => 'ठीक छ',
			'action.confirm' => 'पुष्टि गर्नुहोस्',
			'action.apply' => 'लागू गर्नुहोस्',
			'action.reset' => 'रिसेट गर्नुहोस्',
			'action.retry' => 'पुन: प्रयास गर्नुहोस्',
			'action.viewAll' => 'सबै हेर्नुहोस्',
			'action.addMore' => 'थप थप्नुहोस्',
			'action.done' => 'सम्पन्न भयो',
			'pages.language.appbarTitle' => '${_root.action.select} ${_root.common.language}',
			'pages.onboard.onboardData.data1.title' => 'आफ्नो सम्पत्ति खोज्नुहोस्',
			'pages.onboard.onboardData.data1.description' => 'हामीले तपाईंको जीवनशैलीसँग मिल्ने ठाउँ—चाहे त्यो कोठा होस्, अपार्टमेन्ट होस् वा घर—खोज्न सजिलो बनाएका छौं।',
			'pages.onboard.onboardData.data2.title' => 'सहरमा अपार्टमेन्ट',
			'pages.onboard.onboardData.data2.description' => 'हामी तपाईंलाई यो गुमाउनु अघि नै **उत्तम सम्पत्तिसँग छिटो मिलाएर** तपाईंको समय बचाउँछौं, ताकि तपाईं आफ्नो नयाँ घरको आनन्द लिन सक्नुहुन्छ, वा आफ्नो सम्पत्ति निःशुल्क सूचीबद्ध गर्न सक्नुहुन्छ।',
			'pages.onboard.onboardData.data3.title' => 'तपाईंको आरामदायी घर',
			'pages.onboard.onboardData.data3.description' => 'यदि तपाईं बस्ने ठाउँ खोज्दै हुनुहुन्छ भने, हाम्रो **भाडामा उपलब्ध घरहरू** हेर्नुहोस्। हामीसँग तपाईंले देशभरिबाट छनौट गर्न सक्ने घरहरूको विस्तृत श्रृंखला छ।',
			'pages.signIn.title' => 'पुनः स्वागत छ',
			'pages.signIn.subtitle' => 'एक अद्भुत यात्रा सुरु गर्न **अहिले नै साइन इन गर्नुहोस्**।',
			'pages.signIn.extra.rememberMe' => 'मलाई सम्झनुहोस्',
			'pages.signIn.extra.signUpNavigator' => ({required InlineSpanBuilder getStarted}) => TextSpan(children: [ const TextSpan(text: 'खाता छैन? '), getStarted(_root.action.getStarted), ]), 
			'pages.signIn.extra.forgotPassword' => '${_root.common.forgotPassword}?',
			'pages.forgotPassword.title' => 'पासवर्ड बिर्सनुभयो',
			'pages.forgotPassword.subtitle' => 'आफ्नो पासवर्ड पुनः प्राप्त गर्न **आफ्नो इमेल ठेगाना प्रविष्ट गर्नुहोस्**।',
			'pages.otpVerification.title' => 'प्रमाणीकरण',
			'pages.otpVerification.subtitle' => ({required String email}) => 'तपाईंको इमेल ठेगानामा **६-अङ्कको पिन** पठाइएको छ। ${email}',
			'pages.otpVerification.extra.codeResend.codeSendIn' => ({required Object minutes, required Object seconds}) => 'कोड ${minutes}:${seconds} मा पठाइन्छ',
			'pages.otpVerification.extra.codeResend.resendCode' => ({required InlineSpanBuilder resendCode}) => TextSpan(children: [ const TextSpan(text: ' '), resendCode('कोड पुन: पठाउनुहोस्'), const TextSpan(text: ' '), ]), 
			'pages.resetPassword.title' => 'पासवर्ड रिसेट गर्नुहोस्',
			'pages.resetPassword.subtitle' => 'पुनःप्राप्तिको लागि आफ्नो **पासवर्ड रिसेट गर्नुहोस्** र आफ्नो खातामा लग इन गर्नुहोस्',
			'pages.resetPassword.extra.dialog.title' => 'सफलतापूर्वक परिवर्तन भयो!',
			'pages.resetPassword.extra.dialog.subtitle' => 'आफ्नो नयाँ पासवर्डको साथ साइन इन गर्नुहोस्।\n तपाईंलाई साइन इनमा रिडाइरेक्ट गरिँदैछ...',
			'pages.signUp.title' => 'खाता सिर्जना गर्नुहोस्',
			'pages.signUp.subtitle' => 'एक अद्भुत यात्रा सुरु गर्न **अहिले नै साइन अप गर्नुहोस्**',
			'pages.signUp.extra.signInNavigator' => ({required InlineSpanBuilder signIn}) => TextSpan(children: [ const TextSpan(text: 'खाता छ? '), signIn(_root.action.signIn), ]), 
			'pages.welcome.title' => 'तपाईं को हुनुहुन्छ?',
			'pages.welcome.subtitle' => 'कृपया **तलको विकल्प चयन गर्नुहोस्**।',
			'pages.welcome.extra.landlordTag' => 'आफ्नो सम्पत्तिहरू प्रबन्ध गर्नुहोस्',
			'pages.welcome.extra.tenantTag' => 'आफ्नो भाडा खातामा लग इन गर्नुहोस्',
			'pages.aboutUs.appbarTitle' => _root.common.aboutUs,
			'pages.termsAndConditions.appbarTitle' => _root.common.termsAndConditions,
			'pages.notificationList.appbarTitle' => 'सूचनाहरू',
			'pages.contactUs.appbarTitle' => _root.common.contactUs,
			'pages.contactUs.extra.messageHint' => 'सन्देश...',
			'pages.cancelRenting.appbarTitle' => _root.common.cancelRenting,
			'pages.cancelRenting.title' => 'तपाईं किन ${_root.common.cancelRenting} गर्दै हुनुहुन्छ?',
			'pages.cancelRenting.form.reason.hint' => 'कारण लेख्नुहोस्',
			'pages.cancelRenting.form.reason.errors.required' => 'कृपया भाडा रद्द गर्नुको **कारण प्रविष्ट गर्नुहोस्**',
			'pages.invoiceDetails.appbarTitle' => _root.common.viewDetails,
			'pages.offlinePayment.appbarTitle' => 'अफलाइन भुक्तानी',
			'pages.offlinePayment.form.paymentNote.label' => 'भुक्तानी नोट (${_root.common.optional})',
			'pages.offlinePayment.form.paymentNote.hint' => 'केही पाठ प्रविष्ट गर्नुहोस्...',
			'pages.offlinePayment.extra.payAmount' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'भुक्तानी रकम: '), amount, ]), 
			'pages.offlinePayment.extra.accountHolderName' => 'खाता धारकको नाम',
			'pages.offlinePayment.extra.accountNumber' => 'खाता नम्बर',
			'pages.offlinePayment.extra.swiftCode' => 'स्विफ्ट कोड',
			'pages.offlinePayment.extra.branch' => 'शाखा',
			'pages.offlinePayment.extra.fileTypeHint' => ({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [ const TextSpan(text: 'केवल '), fileType('JPG, PNG,PDF'), const TextSpan(text: ' वा '), fileType('DOC'), const TextSpan(text: ' ढाँचाका फाइलहरू चयन गर्नुहोस्। फाइलको आकार '), fileSize('2000 KB'), ]), 
			'pages.paymentStatus.success.actionButton' => 'बिजक हेर्नुहोस्',
			'pages.paymentStatus.success.title' => _root.common.thankYou,
			'pages.paymentStatus.success.description' => 'हामी भुक्तानीको समीक्षा गर्नेछौं र **२४ घण्टाभित्र अनुमोदन गर्नेछौं**।',
			'pages.paymentStatus.fail.actionButton' => 'फेरि प्रयास गर्नुहोस्',
			'pages.paymentStatus.fail.title' => 'ओहो! भुक्तानी असफल भयो',
			'pages.paymentStatus.fail.description' => 'केही प्राविधिक त्रुटिका कारण तपाईंको कारोबार **असफल भएको छ**।',
			'pages.propertyDetails.extra.landlord' => ({required InlineSpan landlordName}) => TextSpan(children: [ TextSpan(text: '${_root.common.landlord}: '), landlordName, ]), 
			'pages.propertyDetails.extra.ratingReviews' => ({required InlineSpan rating, required InlineSpanBuilder reviews}) => TextSpan(children: [ rating, const TextSpan(text: ' '), reviews(_root.common.reviews), ]), 
			'pages.propertyDetails.extra.features' => ({required InlineSpanBuilder fa}) => TextSpan(children: [ const TextSpan(text: 'विशेषताहरू '), fa('(सुविधाहरू र मनोरञ्जनका सुविधाहरू)'), ]), 
			'pages.propertyDetails.extra.selectRentalPeriod' => 'भाडा अवधि चयन गर्नुहोस्',
			'pages.propertyDetails.extra.writeAReview' => '+ समीक्षा लेख्नुहोस्',
			'pages.search.appbarTitle' => 'खोज्नुहोस्',
			'pages.search.extra.hint' => 'लट, फ्ल्याट, कोठा खोज्नुहोस्...',
			'pages.search.extra.noRecentSearch' => 'तपाईंको हालैको कुनै खोजी छैन।',
			'pages.subscriptionPlan.appbarTitle' => 'आफ्नो योजना छान्नुहोस्',
			'pages.subscriptionPlan.extra.subscriptionPaymentSuccess' => 'सदस्यता भुक्तानी सफलतापूर्वक सम्पन्न भयो।\nतपाईं अब सदस्यता लिइएका सुविधाहरू पहुँच गर्न सक्नुहुन्छ।',
			'pages.landlordMaintenanceReport.totalMaintenanceCost' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'कुल मर्मतसम्भार खर्च: '), amount, ]), 
			'pages.landlordMaintenanceReport.maintenancePending' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}',
			'pages.landlordMaintenanceReport.maintenanceProcessing' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}',
			'pages.landlordMaintenanceReport.maintenanceCompleted' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}',
			'pages.landlordMaintenanceReport.maintenanceRejected' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}',
			'enums.propertyStatus.allProperty' => 'सबै सम्पत्ति',
			'enums.propertyStatus.pending' => 'विचाराधीन',
			'enums.propertyStatus.active' => 'सक्रिय',
			'enums.propertyStatus.inactive' => 'निष्क्रिय',
			'enums.propertyStatus.rejected' => 'अस्वीकृत',
			'enums.propertyType.rent' => 'भाडा',
			'enums.propertyType.sale' => 'बिक्री',
			'enums.propertyCategory.apartment' => 'अपार्टमेन्ट',
			'enums.propertyCategory.house' => 'घर',
			'enums.propertyCategory.commercial' => 'व्यावसायिक',
			'enums.propertyCategory.land' => 'जग्गा',
			'enums.propertyCategory.room' => 'कोठा',
			'enums.propertyCategory.unitOrFlat' => 'इकाई / फ्ल्याट',
			'enums.propertyCategory.bungalow' => 'बङ्गला (Bungalow)',
			'enums.propertyCategory.plot' => 'प्लॉट',
			'enums.applicationStatus.all' => 'सबै',
			'enums.applicationStatus.pending' => 'विचाराधीन',
			'enums.applicationStatus.processing' => 'प्रशोधन हुँदै',
			'enums.applicationStatus.approved' => 'अनुमोदित',
			'enums.applicationStatus.rejected' => 'अस्वीकृत',
			'enums.myRentStatus.pending' => 'विचाराधीन',
			'enums.myRentStatus.processing' => 'प्रशोधन हुँदै',
			'enums.myRentStatus.active' => 'सक्रिय',
			'enums.myRentStatus.expired' => 'म्याद सकिएको',
			'enums.myRentStatus.cancelled' => 'रद्द गरिएको',
			'enums.maintenanceStatus.pending' => 'विचाराधीन',
			'enums.maintenanceStatus.processing' => 'प्रशोधन हुँदै',
			'enums.maintenanceStatus.rejected' => 'अस्वीकृत',
			'enums.maintenanceStatus.completed' => 'सम्पन्न',
			'enums.tenantProfileType.privateIndividual' => 'निजी (व्यक्तिगत)',
			'enums.tenantProfileType.company' => 'कम्पनी',
			'enums.tenantType.newTenant' => 'नयाँ भाडावाल',
			'enums.tenantType.activeTenant' => 'सक्रिय भाडावाल',
			'enums.tenantType.expiredTenant' => 'म्याद सकिएको भाडावाल',
			'enums.paymentStatus.all' => 'सबै',
			'enums.paymentStatus.pending' => 'विचाराधीन',
			'enums.paymentStatus.paid' => 'भुक्तानी गरिएको',
			'enums.paymentStatus.unpaid' => 'भुक्तानी नगरिएको',
			'enums.paymentStatus.rejected' => 'अस्वीकृत',
			'enums.paymentStatus.refund' => 'फिर्ता',
			'enums.paymentOptions.onlinePayment' => 'अनलाइन भुक्तानी',
			'enums.paymentOptions.offlinePayment' => 'अफलाइन भुक्तानी',
			'enums.paymentType.securityDeposit' => 'सुरक्षा निक्षेप',
			'enums.paymentType.rentPayment' => 'भाडा भुक्तानी',
			'enums.paymentType.subscription' => 'सदस्यता',
			'enums.gender.male' => 'पुरुष',
			'enums.gender.female' => 'महिला',
			'enums.gender.other' => 'अन्य',
			'enums.ecRelation.wife' => 'श्रीमती',
			'enums.ecRelation.parent' => 'अभिभावक',
			'enums.ecRelation.friend' => 'साथी',
			'enums.ecRelation.brother' => 'दाजु/भाइ',
			'enums.ecRelation.sister' => 'दिदी/बहिनी',
			'enums.ecRelation.child' => 'बच्चा',
			'enums.vehicleType.car' => 'कार',
			'enums.vehicleType.motorcycles' => 'मोटरसाइकल',
			'enums.vehicleType.lorry' => 'ट्रक',
			'enums.sortBy.lowToHigh' => 'न्यूनतम देखि अधिकतम',
			'enums.sortBy.highToLow' => 'अधिकतम देखि न्यूनतम',
			'enums.residentialType.flat' => 'फ्ल्याट',
			'enums.residentialType.apartment' => 'अपार्टमेन्ट',
			'enums.residentialType.condominium' => 'कन्डोमिनियम',
			'enums.residentialType.serviceResidence' => 'सेवा निवास',
			'enums.residentialType.studio' => 'स्टुडियो',
			'enums.residentialType.duplex' => 'डुप्लेक्स',
			'enums.residentialType.townhouseCondo' => 'टाउनहाउस कन्डो',
			'enums.residentialType.condo' => 'कन्डो / सेवा निवास / पेन्टहाउस',
			'enums.residentialType.house' => 'घरहरू',
			'enums.residentialType.shoplot' => 'शप लट',
			'enums.residentialType.sharing' => 'घर / फ्ल्याट साझेदारी',
			'enums.residentialType.others' => 'अन्य',
			'enums.floorRange.high' => 'उच्च',
			'enums.floorRange.medium' => 'मध्यम',
			'enums.floorRange.low' => 'न्यून',
			'enums.furnishings.fullyFurnished' => 'पूर्ण रूपमा सुसज्जित',
			'enums.furnishings.partiallyFurnished' => 'आंशिक रूपमा सुसज्जित',
			'enums.furnishings.notFurnished' => 'सुसज्जित नभएको',
			'enums.commercialPropertyType.officeSpace' => 'कार्यालय ठाउँ',
			'enums.commercialPropertyType.retailSpace' => 'खुद्रा ठाउँ',
			'enums.commercialPropertyType.shopLot' => 'शप लट',
			'enums.commercialPropertyType.warehouseFactory' => 'गोदाम / कारखाना',
			'enums.commercialPropertyType.hotelResort' => 'होटल / रिसोर्ट',
			'enums.commercialPropertyType.sofo' => 'सोफो (Sofo)',
			'enums.commercialPropertyType.soho' => 'सोहो (Soho)',
			'enums.commercialPropertyType.sovo' => 'सोभो (Sovo)',
			'enums.commercialPropertyType.others' => 'अन्य',
			'enums.landPropertyType.residential' => 'आवासीय',
			'enums.landPropertyType.industrial' => 'औद्योगिक',
			'enums.landPropertyType.agricultural' => 'कृषि',
			'enums.landPropertyType.commercial' => 'व्यावसायिक',
			'enums.landPropertyType.mixedDevelopment' => 'मिश्रित विकास',
			'enums.landPropertyType.others' => 'अन्य',
			'enums.minimumRentalPeriod.sixMonths' => '६ महिना',
			'enums.minimumRentalPeriod.oneYear' => '१ वर्ष',
			'enums.minimumRentalPeriod.oneAndHalfYears' => '१.५ वर्ष',
			'enums.minimumRentalPeriod.twoYears' => '२ वर्ष',
			'enums.minimumRentalPeriod.twoAndHalfYears' => '२.५ वर्ष',
			'enums.dropdownDateFilter.daily' => 'दैनिक',
			'enums.dropdownDateFilter.weekly' => 'साप्ताहिक',
			'enums.dropdownDateFilter.monthly' => 'मासिक',
			'enums.dropdownDateFilter.yearly' => 'वार्षिक',
			'enums.dropdownDateFilter.custom' => 'अनुकूलित',
			'enums.bungalowType.modern' => 'आधुनिक',
			'enums.bungalowType.cottage' => 'कटेज',
			'enums.bungalowType.luxury' => 'विलासी',
			'enums.bungalowType.ecoSmart' => 'इको / स्मार्ट',
			'enums.bungalowType.beachSide' => 'समुद्र तट छेउको',
			'enums.bungalowType.others' => 'अन्य',
			_ => null,
		};
	}
}
