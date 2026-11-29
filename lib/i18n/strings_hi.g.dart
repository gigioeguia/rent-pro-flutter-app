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
class TranslationsHi with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsHi({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.hi,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <hi>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsHi _root = this; // ignore: unused_field

	@override 
	TranslationsHi $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsHi(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$hi common = _Translations$common$hi._(_root);
	@override late final _Translations$exceptions$hi exceptions = _Translations$exceptions$hi._(_root);
	@override late final _Translations$prompt$hi prompt = _Translations$prompt$hi._(_root);
	@override late final _Translations$form$hi form = _Translations$form$hi._(_root);
	@override late final _Translations$action$hi action = _Translations$action$hi._(_root);
	@override late final _Translations$pages$hi pages = _Translations$pages$hi._(_root);
	@override late final _Translations$enums$hi enums = _Translations$enums$hi._(_root);
}

// Path: common
class _Translations$common$hi implements Translations$common$en {
	_Translations$common$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get profile => 'प्रोफ़ाइल';
	@override String get language => 'भाषा';
	@override String get subscriptionPlan => 'सदस्यता योजना';
	@override String get contactUs => 'हमसे संपर्क करें';
	@override String get termsAndConditions => 'नियम और शर्तें';
	@override String get aboutUs => 'हमारे बारे में';
	@override String get logout => 'लॉग आउट';
	@override String get editProfile => 'प्रोफ़ाइल संपादित करें';
	@override String get fullName => 'पूरा नाम';
	@override String get email => 'ईमेल';
	@override String get mobileNumber => 'मोबाइल नंबर';
	@override String get address => 'पता';
	@override String get postalCode => 'पिन कोड';
	@override String get city => 'शहर';
	@override String get country => 'देश';
	@override String get state => 'राज्य';
	@override String get password => 'पासवर्ड';
	@override String get forgotPassword => 'पासवर्ड भूल गए';
	@override String get tenant => 'किरायेदार';
	@override String get landlord => 'मकान मालिक';
	@override String get cancelRenting => 'किराया रद्द करें';
	@override String get startDate => 'प्रारंभ तिथि';
	@override String get endDate => 'समाप्ति तिथि';
	@override String get fromDate => 'से तारीख';
	@override String get toDate => 'तक तारीख';
	@override String get online => 'ऑनलाइन';
	@override String get bankList => 'बैंक सूची';
	@override String get withdrawMethod => 'निकासी विधि';
	@override String get uploadPaymentReceipt => 'भुगतान रसीद अपलोड करें';
	@override TextSpan offlinePaymentNote({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [
		const TextSpan(text: 'नोट: '),
		note('भुगतान के लिए व्यवस्थापक द्वारा मैन्युअल स्वीकृति की आवश्यकता है'),
		const TextSpan(text: ' '),
		duraion('24~48 घंटे के भीतर।'),
	]);
	@override String get reviews => 'समीक्षाएं';
	@override String get description => 'विवरण';
	@override String get about => 'के बारे में';
	@override String get propertyTypes => 'संपत्ति के प्रकार';
	@override String get features => 'विशेषताएं';
	@override String get floorPlans => 'फ़्लोर प्लान';
	@override String get buildingDetails => 'भवन विवरण';
	@override String get buildingName => 'भवन का नाम';
	@override String get propertyAddress => 'संपत्ति का पता';
	@override String get completionYear => 'पूरा होने का वर्ष';
	@override String get lotNumber => 'लॉट संख्या';
	@override String get residentialType => 'आवासीय प्रकार';
	@override String get furnishings => 'फर्नीचर';
	@override String get floorRange => 'फ़्लोर रेंज';
	@override String get bedrooms => 'बेडरूम';
	@override String get bathrooms => 'बाथरूम';
	@override String get propertySize => 'संपत्ति का आकार';
	@override String get rentalPeriod => 'किराये की अवधि';
	@override String get securityDeposit => 'सुरक्षा जमा';
	@override String get utilityBill => 'उपयोगिता बिल';
	@override String get facilities => 'सुविधाएँ';
	@override String get amenities => 'आरामदायक वस्तुएं';
	@override String get expiringReason => 'समाप्त होने का कारण';
	@override String get tenantDetails => 'किरायेदार विवरण';
	@override String get typeOfTenant => 'किरायेदार का प्रकार';
	@override String get tenantName => 'किरायेदार का नाम';
	@override String get nidPassport => 'एनआईडी/पासपोर्ट';
	@override String get nidPassportId => '${_root.common.nidPassport} आईडी';
	@override String get tenantId => 'किरायेदार आईडी';
	@override String get dateOfBirth => 'जन्म तिथि';
	@override String get gender => 'लिंग';
	@override String get nominee => 'नामांकित व्यक्ति';
	@override String get name => 'नाम';
	@override String get optional => 'वैकल्पिक';
	@override String get nomineeName => '${_root.common.nominee} ${_root.common.name}';
	@override String get nomineeEmail => '${_root.common.nominee} ${_root.common.email}';
	@override late final _Translations$common$nomineeMobile$hi nomineeMobile = _Translations$common$nomineeMobile$hi._(_root);
	@override String get emergencyContact => 'आपातकालीन संपर्क';
	@override String get relation => 'संबंध';
	@override String get relationWith => '${_root.common.relation} के साथ';
	@override String get relationWithYou => '${_root.common.relationWith} आप';
	@override String get company => 'कंपनी';
	@override String get companyName => '${_root.common.company} ${_root.common.name}';
	@override String get companySSMNo => '${_root.common.company} एसएसएम नंबर';
	@override String get workplace => 'कार्यस्थल';
	@override String get officePhoneNo => 'कार्यालय फ़ोन नंबर';
	@override String get officeMobileNo => 'कार्यालय ${_root.common.mobileNumber}';
	@override String get vehicle => 'वाहन';
	@override late final _Translations$common$vehiclesInfo$hi vehiclesInfo = _Translations$common$vehiclesInfo$hi._(_root);
	@override String get vehiclesType => '${_root.common.vehicle} प्रकार';
	@override late final _Translations$common$vehicleRegistrationNo$hi vehicleRegistrationNo = _Translations$common$vehicleRegistrationNo$hi._(_root);
	@override String get vehicleBrand => '${_root.common.vehicle} ब्रांड';
	@override String get rentProperty => 'संपत्ति किराए पर लें';
	@override String get propertyDetails => 'संपत्ति विवरण';
	@override String get propertyId => 'संपत्ति आईडी';
	@override String get propertyType => 'संपत्ति का प्रकार';
	@override String get propertyName => 'संपत्ति का नाम';
	@override String get paymentDetails => 'भुगतान विवरण';
	@override String get monthlyRent => 'मासिक किराया';
	@override String get thisMonthPayment => 'इस माह का भुगतान';
	@override String get totalPaidRent => 'कुल चुकाया गया किराया';
	@override String get dueRent => 'देय किराया';
	@override String get rentStartDate => 'किराया ${_root.common.startDate}';
	@override String get rentEndDate => 'किराया ${_root.common.endDate}';
	@override String get status => 'स्थिति';
	@override String get rentAgreementPdf => 'किराया समझौता पीडीएफ';
	@override String get noFile => 'कोई फ़ाइल नहीं';
	@override String get tenantImageOp => 'किरायेदार की छवि ${_root.common.optional}';
	@override String get addNewVechicle => 'नए वाहन जोड़ें';
	@override String get uploadNidPassport => 'एनआईडी/पासपोर्ट अपलोड करें';
	@override String get nidPassportUploadNote => 'केवल छवि फ़ाइल प्रकार ही स्वीकार किए जाएंगे। फ़ाइल सीमा 2.5 एमबी तक।';
	@override String get search => 'खोज';
	@override String get sortBy => 'इसके द्वारा क्रमबद्ध करें';
	@override String get subscription => 'सदस्यता';
	@override String get downloading => 'डाउनलोड हो रहा है...';
	@override String get downloadSuccess => 'फ़ाइल सफलतापूर्वक डाउनलोड हो गई!';
	@override String get addPropertyBannerTitle => 'क्या आप अपनी संपत्ति किराए पर देना चाहते हैं?';
	@override String get application => 'आवेदन';
	@override String get tenantHasPaidDeposit => 'किरायेदार ने जमा राशि का भुगतान कर दिया है।';
	@override String get askProcessingRentApplication => 'क्या आप संपत्ति किराए पर लेने के लिए इस अनुरोध को संसाधित करना सुनिश्चित हैं?';
	@override String get dateAndTime => 'दिनांक और समय';
	@override String get applicationDetails => 'आवेदन विवरण';
	@override String get depositStatus => 'जमा स्थिति';
	@override String get uploadRentAgreement => 'किराया समझौता अपलोड करें';
	@override String get uploadFilePDF => 'फ़ाइल अपलोड करें (पीडीएफ)';
	@override String get askSelectRentAgreement => 'कृपया एक समझौता दस्तावेज़ फ़ाइल चुनें।';
	@override String get landlordRentAgreementPDF => 'मकान मालिक किराया समझौता पीडीएफ';
	@override String get tenantRentAgreementPDF => 'किरायेदार किराया समझौता पीडीएफ';
	@override TextSpan landlordApplicationApproveNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'नोट: '),
		note('किरायेदार द्वारा जमा भुगतान करने के बाद ही आवेदन को मंजूरी दें।'),
	]);
	@override String get reasonOfRejection => 'अस्वीकृति का कारण';
	@override String get youveRejectedThisApplication => 'आपने इस आवेदन को अस्वीकार कर दिया है';
	@override String get landlordDetails => 'मकान मालिक विवरण';
	@override String get landlordName => 'मकान मालिक का नाम';
	@override String get downloadRentAgreement => 'किराया समझौता डाउनलोड करें';
	@override TextSpan acceptTermsConditions({required InlineSpanBuilder toc}) => TextSpan(children: [
		toc('नियम और शर्तें'),
		const TextSpan(text: ' स्वीकार करें'),
	]);
	@override TextSpan tenantAgreementSignNote1({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'नोट: '),
		note('कृपया समझौता डाउनलोड करें और पढ़ें। कृपया हस्ताक्षरित समझौता मकान मालिक को व्हाट्सएप या ईमेल के माध्यम से भेजें।'),
	]);
	@override TextSpan tenantAgreementSignNote2({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'नोट: '),
		note('किरायेदार द्वारा सुरक्षा, उपयोगिता और एक महीने का अग्रिम किराया भुगतान करने पर मकान मालिक आवेदन को मंजूरी देता है।'),
	]);
	@override TextSpan completeRentAgreementPdf({required InlineSpanBuilder complete}) => TextSpan(children: [
		const TextSpan(text: 'किराया समझौता (पीडीएफ) '),
		complete('पूर्ण समझौता'),
	]);
	@override TextSpan tenantApplicationDepositNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'नोट: '),
		note('किरायेदार द्वारा सुरक्षा, उपयोगिता और एक महीने का अग्रिम किराया भुगतान करने पर मकान मालिक आवेदन को मंजूरी देता है।'),
	]);
	@override String get whatsapp => 'व्हाट्सएप';
	@override String get applicationList => 'आवेदन सूची';
	@override String get viewDetails => 'विवरण देखें';
	@override String get searchHint => '${_root.common.search}...';
	@override String get home => 'होम';
	@override String get dashboard => 'डैशबोर्ड';
	@override String get tenants => 'किरायेदार';
	@override String get maintenance => 'रखरखाव';
	@override String get maintenanceList => 'रखरखाव सूची';
	@override String get maintenanceReport => 'रखरखाव रिपोर्ट';
	@override String get labor => 'लेबर';
	@override String get applications => 'आवेदन';
	@override String get rentInvitation => 'किराया आमंत्रण';
	@override String get payment => 'भुगतान';
	@override String get rentPayment => 'किराया भुगतान';
	@override String get depositUtilityPayment => 'जमा और उपयोगिता भुगतान';
	@override String get refundRequest => 'रिफंड अनुरोध';
	@override String get withdrawRequest => 'निकासी अनुरोध';
	@override String get myProperty => 'मेरी संपत्ति';
	@override String get myRent => 'मेरा किराया';
	@override String get wishlist => 'पसंदीदा सूची';
	@override String get properties => 'संपत्ति';
	@override String get allProperties => 'सभी संपत्ति';
	@override String get totalPropery => 'कुल संपत्ति';
	@override String get occupied => 'अधिकृत';
	@override String get vacant => 'खाली';
	@override String get accounting => 'लेखांकन';
	@override String get totalIncome => 'कुल आय';
	@override String get totalExpense => 'कुल व्यय';
	@override String get currentBalance => 'वर्तमान शेष';
	@override String get totalWithdrawal => 'कुल (निकासी)';
	@override String get totalProperties => 'कुल संपत्ति';
	@override String get totalTenant => 'कुल किरायेदार';
	@override String get totalRentPaid => 'कुल चुकाया गया किराया';
	@override String get totalRentDue => 'कुल देय किराया';
	@override String get totalApplication => 'कुल आवेदन';
	@override String get pendingApplication => 'लंबित आवेदन';
	@override String get processingApplication => 'संसाधित हो रहा आवेदन';
	@override String get approveApplication => 'आवेदन स्वीकृत करें';
	@override String get rejectApplication => 'आवेदन अस्वीकार करें';
	@override String get maintenanceCost => 'रखरखाव लागत';
	@override String get transactionSummary => 'लेन-देन का सारांश';
	@override String get maintenanceRequest => 'रखरखाव अनुरोध';
	@override String get notifications => 'सूचनाएं';
	@override String get myProperties => 'मेरी संपत्ति';
	@override String get recommendationProperties => 'सिफारिश की गई संपत्ति';
	@override String get laborList => 'लेबर सूची';
	@override String get addLabor => 'लेबर जोड़ें';
	@override String get laborDetails => 'लेबर विवरण';
	@override String get laborSalary => 'लेबर वेतन';
	@override String get editLabor => 'लेबर संपादित करें';
	@override String get addNewLabor => 'नया लेबर जोड़ें';
	@override String get enterAmount => 'राशि दर्ज करें';
	@override String get maintenanceDetails => 'रखरखाव विवरण';
	@override String get laborName => 'लेबर का नाम';
	@override String get comment => 'टिप्पणी';
	@override String get image => 'छवि';
	@override String get complete => 'पूरा';
	@override String get details => 'विवरण';
	@override String get title => 'शीर्षक';
	@override String get date => 'दिनांक';
	@override String get reason => 'कारण';
	@override String get edit => 'संपादित करें';
	@override String get property => 'संपत्ति';
	@override String get completeYourProfile => 'अपनी प्रोफ़ाइल पूरी करें';
	@override String get profileImage => 'प्रोफ़ाइल छवि';
	@override String get imagePickHint => 'अधिकतम 120x120 पिक्सल आकार के साथ केवल जेपीईजी और पीएनजी छवि।';
	@override String get invoiceId => 'चालान आईडी';
	@override String get depositAmount => 'जमा राशि';
	@override String get landlordPhone => 'मकान मालिक का फ़ोन';
	@override String get rentalAdvance => 'किराया (अग्रिम)';
	@override String get totalAmount => 'कुल राशि';
	@override String get rentAmount => 'किराया राशि';
	@override String get adminCharge => 'व्यवस्थापक शुल्क';
	@override String get editAccount => 'खाता संपादित करें';
	@override String get addNewAccount => 'नया खाता जोड़ें';
	@override String get transactionId => 'लेन-देन आईडी';
	@override String get transactionType => 'लेन-देन का प्रकार';
	@override String get requestDate => 'अनुरोध तिथि';
	@override String get amount => 'राशि';
	@override String get fee => 'शुल्क';
	@override String get paymentStatus => 'भुगतान स्थिति';
	@override String get generatedTime => 'जनरेट किया गया समय';
	@override TextSpan systemGeneratedReportHint({required InlineSpan appName}) => TextSpan(children: [
		const TextSpan(text: 'यह '),
		appName,
		const TextSpan(text: ' की एक सिस्टम जनरेटेड रिपोर्ट है'),
	]);
	@override String get withdrawHistory => 'निकासी इतिहास';
	@override String get history => 'इतिहास';
	@override String get withdrawAmount => 'निकासी राशि';
	@override String get availableBalance => 'उपलब्ध शेष';
	@override String get withdrawCharge => 'निकासी शुल्क';
	@override String get paymentMethod => 'भुगतान विधि';
	@override String get requestSendSuccess => 'अनुरोध सफलतापूर्वक भेजा गया!';
	@override String get paymentReceiptSubmitSuccess => 'भुगतान रसीद सफलतापूर्वक जमा की गई।';
	@override String get refundReason => 'रिफंड का कारण';
	@override String get note => 'नोट';
	@override String get refundReceiveSuccess => 'रिफंड सफलतापूर्वक प्राप्त हुआ।';
	@override String get downloadPaymentReceipt => 'भुगतान रसीद डाउनलोड करें';
	@override String get invoice => 'चालान';
	@override String get selectPropertyToSeeInvoice => 'चालान संख्या देखने के लिए संपत्ति का चयन करें...';
	@override String get bankAccName => 'बैंक खाता नाम';
	@override String get bankName => 'बैंक का नाम';
	@override String get bankAccNum => 'बैंक खाता संख्या';
	@override String get thankYou => 'धन्यवाद!';
	@override String get basicInfo => 'मूल जानकारी';
	@override String get descriptionPricing => 'विवरण और मूल्य निर्धारण';
	@override String get contact => 'संपर्क';
	@override String get photos => 'तस्वीरें';
	@override String get successfullySubmitted => 'सफलतापूर्वक जमा किया गया!';
	@override String get editProperty => 'संपत्ति संपादित करें';
	@override String get addNewProperty => 'नई संपत्ति जोड़ें';
	@override String get propertyManageRequestSuccess => 'आपका विज्ञापन समीक्षा के लिए जमा कर दिया गया है।';
	@override String get postAnotherProperty => 'एक और संपत्ति पोस्ट करें';
	@override String get browseYourProperty => 'अपनी संपत्ति ब्राउज़ करें';
	@override TextSpan stepIndicator({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [
		const TextSpan(text: 'चरण '),
		step,
		const TextSpan(text: ' में से '),
		totalSteps,
	]);
	@override String get whatWouldYouLikeToPost => 'आप क्या पोस्ट करना चाहेंगे?';
	@override String get category => 'श्रेणी';
	@override String get invalidCategory => 'अमान्य श्रेणी';
	@override String get unitNumber => 'यूनिट संख्या';
	@override String get sqft => 'वर्ग फुट';
	@override String get propertySizeMustBeGreaterThan0 => 'संपत्ति का आकार शून्य से अधिक होना चाहिए';
	@override String get whatAreTheFacility => 'सुविधाएं क्या हैं?';
	@override String get whatAreTheAmenity => 'आरामदायक वस्तुएं क्या हैं?';
	@override String get parkingLot => 'पार्किंग स्थल';
	@override String get houseType => 'घर का प्रकार';
	@override String get value => 'मूल्य';
	@override String get unitLotSize => 'यूनिट / लॉट का आकार';
	@override String get landSize => 'जमीन का आकार';
	@override String get acres => 'एकड़';
	@override String get roomSize => 'कमरे का आकार';
	@override String get askTenantPreference => 'आपकी किरायेदार प्राथमिकता क्या है?';
	@override String get couple => 'युगल';
	@override String describeTheProperty({required String propertyType}) => '${propertyType} का वर्णन करें';
	@override String get adTitle => 'विज्ञापन शीर्षक';
	@override String get minimumRentalPeriod => 'न्यूनतम किराये की अवधि';
	@override String get whatsappNumber => '${_root.common.whatsapp} नंबर';
	@override String get hideOrDisplayEmail => 'ईमेल पता छिपाएं या प्रदर्शित करें';
	@override String thankYouForPostingProperty({required String appName}) => '${appName} पर पोस्ट करने के लिए धन्यवाद!';
	@override String get propertyList => 'संपत्ति सूची';
	@override String get newInviteRent => 'नया किराया आमंत्रण';
	@override String get rentAgreement => 'किराया समझौता';
	@override String get rentDetails => 'किराया विवरण';
	@override TextSpan landlordRentInvitationPendingNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'नोट: '),
		note('कृपया किरायेदार द्वारा आमंत्रण स्वीकार करने की प्रतीक्षा करें।'),
	]);
	@override String get rent => 'किराया';
	@override String get editTenant => 'किरायेदार संपादित करें';
	@override String get addNewTenant => 'नया किरायेदार जोड़ें';
	@override String get shareInstallLink => 'इंस्टॉल लिंक साझा करें';
	@override String get tenantList => 'किरायेदार सूची';
	@override String get editMaintenanceRequest => 'रखरखाव अनुरोध संपादित करें';
	@override String get addNewMaintenance => 'नया रखरखाव जोड़ें';
	@override String get landlordId => 'मकान मालिक आईडी';
	@override TextSpan tenantAgrementUnderReviewNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'नोट '),
		note('आपका समझौता समीक्षाधीन है। कृपया मकान मालिक द्वारा आपके किराये को स्वीकृत करने तक प्रतीक्षा करें।'),
	]);
	@override String get editReview => 'समीक्षा संपादित करें';
	@override String get writeAReview => 'एक समीक्षा लिखें';
	@override String get selectRating => 'रेटिंग चुनें';
	@override String get enterYourOpinion => 'अपनी राय दर्ज करें';
	@override String get askToEnterReviewMsg => 'कृपया एक समीक्षा संदेश दर्ज करें';
	@override String get pressBackAgainToExit => 'बाहर निकलने के लिए फिर से बैक दबाएं।';
	@override String get selectPaymentMethod => 'भुगतान विधि चुनें';
	@override String get filter => 'फ़िल्टर';
	@override String get perMonth => '/1 महीना';
	@override String searchHintWithAppName({required String appName}) => '${appName} में कुछ भी खोजें...';
	@override String get propertyInfo => 'संपत्ति जानकारी';
	@override String get units => 'इकाइयाँ';
	@override String get depositPeriod => 'जमा अवधि';
	@override String get facilitiesList => 'सुविधाओं की सूची';
	@override String get facility => 'सुविधा';
	@override String get amenity => 'आरामदायक वस्तु';
	@override String get amenitiesList => 'आरामदायक वस्तुओं की सूची';
	@override String get addNewFacility => 'नई सुविधा जोड़ें';
	@override String get editFacility => 'सुविधा संपादित करें';
	@override String get facilityName => 'सुविधा का नाम';
	@override String get amenityName => 'आरामदायक वस्तु का नाम';
	@override String get addNewAmenity => 'नई आरामदायक वस्तु जोड़ें';
	@override String get editAmenity => 'आरामदायक वस्तु संपादित करें';
	@override String get family => 'परिवार';
	@override String get lateFee => 'विलंब शुल्क';
	@override String get lateFeeAfterDays => '${_root.common.lateFee} के बाद (दिन)';
	@override String propertyPricing({required String propertyType}) => '${propertyType} मूल्य निर्धारण';
	@override String get thankYouSoMuchYouHaveJustPublishedYourProperty => 'बहुत-बहुत धन्यवाद आपने अभी अपनी संपत्ति प्रकाशित की है';
	@override String get titleAndDescription => 'शीर्षक और विवरण';
	@override String get rentPricing => 'किराया मूल्य निर्धारण';
	@override String get step => 'चरण';
	@override String get of => 'का';
	@override String get pricing => 'मूल्य निर्धारण';
	@override String get sameRentForAllUnit => 'सभी यूनिट के लिए समान किराया';
	@override String get unit => 'यूनिट';
	@override String get pleaseSelectAnUnitFirst => 'कृपया पहले एक यूनिट चुनें।';
	@override String get saleAmount => 'बिक्री राशि';
	@override String get selectCategory => 'एक श्रेणी चुनें';
	@override String get pleaseSelectACategory => 'कृपया एक श्रेणी चुनें';
	@override String get pleaseEnterAdTitle => 'कृपया विज्ञापन शीर्षक दर्ज करें';
	@override String get addCoverPhoto => 'कवर फोटो जोड़ें';
	@override String get findAProperty => 'एक संपत्ति खोजें';
	@override String get categories => 'श्रेणियाँ';
	@override String get recmmendedProperties => 'सिफारिश की गई संपत्ति';
	@override String get recentSearch => 'हाल की खोज';
	@override String get pleaseEnterYourAccountNumber => 'कृपया अपना खाता संख्या दर्ज करें।';
	@override String get pleaseSelectALanguageToContinue => 'जारी रखने के लिए कृपया एक भाषा चुनें।';
	@override String get subscribe => 'सदस्यता लें';
	@override String get noFacilitiesFound => 'कोई सुविधा नहीं मिली!';
	@override String get invalidLaborDetailsPleaseTryAgain => 'अमान्य लेबर विवरण, कृपया पुनः प्रयास करें';
	@override String get maintenanceWork => 'रखरखाव कार्य';
	@override String get selectLabor => 'लेबर चुनें';
	@override String get enterMaintenanceCost => 'रखरखाव लागत दर्ज करें';
	@override String get pleaseEnterMaintenanceCost => 'कृपया रखरखाव लागत दर्ज करें';
	@override String get writeComment => 'टिप्पणी लिखें';
	@override String get maintenancePending => 'रखरखाव लंबित';
	@override String get yourEarnings => 'आपकी कमाई';
	@override String get totalPaid => 'कुल भुगतान किया गया';
	@override String get linkANewBankAccount => 'एक नया बैंक खाता लिंक करें';
	@override String get payoutRequest => 'भुगतान अनुरोध';
}

// Path: exceptions
class _Translations$exceptions$hi implements Translations$exceptions$en {
	_Translations$exceptions$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get somethingWentWrong => 'कुछ गलत हो गया, कृपया पुनः प्रयास करें';
	@override String get noNidPassport => 'कोई एनआईडी/पासपोर्ट छवि प्रदान नहीं की गई।';
	@override String get noRentPropertyFound => 'इस किरायेदार के लिए कोई किराए की संपत्ति नहीं मिली।';
	@override String get noPropertyFoundWithKeyWord => 'कोई संपत्ति नहीं मिली!\nकृपया अलग कीवर्ड के साथ प्रयास करें';
	@override String get noSubscriptionFoundRefreshPage => 'कोई सदस्यता योजना नहीं मिली!\nकृपया पेज को रीफ़्रेश करें और पुनः प्रयास करें।';
	@override String invalidApiDataRefreshPage({required String dataType}) => 'अमान्य ${dataType} जानकारी! कृपया पेज को रीफ़्रेश करें और पुनः प्रयास करें।';
	@override String get invalidDownloadUrl => 'अमान्य डाउनलोड यूआरएल!';
	@override String failedToSaveFile({required String error}) => 'फ़ाइल सहेजने में विफल रहा! ${error}';
	@override String errorOpeningFile({required String error}) => 'फ़ाइल खोलने में त्रुटि! ${error}';
	@override String get noVehicleInfoProvided => 'कोई वाहन जानकारी प्रदान नहीं की गई।';
	@override String get yourApplicationRejected => 'आपका आवेदन अस्वीकार कर दिया गया है';
	@override late final _Translations$exceptions$noApplicationFoundHint$hi noApplicationFoundHint = _Translations$exceptions$noApplicationFoundHint$hi._(_root);
	@override late final _Translations$exceptions$noPropertyFoundHint$hi noPropertyFoundHint = _Translations$exceptions$noPropertyFoundHint$hi._(_root);
	@override String get noImageProvided => 'कोई छवि प्रदान नहीं की गई';
	@override late final _Translations$exceptions$noStatusMaintenantFound$hi noStatusMaintenantFound = _Translations$exceptions$noStatusMaintenantFound$hi._(_root);
	@override String get noDepositFound => 'कोई सुरक्षा जमा नहीं मिली!\nउपलब्ध होने पर कृपया सुरक्षा जमा देखें';
	@override String get noRentPaymentFound => 'कोई किराया भुगतान नहीं मिला!\nउपलब्ध होने पर कृपया किराया भुगतान देखें';
	@override String get transactionSummaryApiException => 'लेन-देन का सारांश प्राप्त करने में विफल।';
	@override String get noWithdrawRequestFound => 'कोई अनुरोध नहीं मिला!\nयहां देखने के लिए कृपया एक निकासी अनुरोध बनाने का प्रयास करें।';
	@override String get withdrawRequestNotApproved => 'यह निकासी अनुरोध स्वीकृत नहीं हुआ है!.';
	@override String get nonZeroError => 'कृपया शून्य से अधिक एक वैध राशि दर्ज करें।';
	@override String minAmountError({required String minValue}) => 'राशि कम से कम ${minValue} होनी चाहिए।';
	@override String maxAmountError({required String maxValue}) => 'राशि ${maxValue} से अधिक नहीं होनी चाहिए।';
	@override String get selectPaymentMethodHint => 'कृपया पहले एक भुगतान विधि चुनें।';
	@override late final _Translations$exceptions$noStatusRefundReqFound$hi noStatusRefundReqFound = _Translations$exceptions$noStatusRefundReqFound$hi._(_root);
	@override late final _Translations$exceptions$refundRequestHint$hi refundRequestHint = _Translations$exceptions$refundRequestHint$hi._(_root);
	@override String oneToTenRequiredField({required String value}) => 'कृपया ${value} की संख्या चुनें';
	@override String get invalidDateRange => 'अमान्य तिथि सीमा।';
	@override String valueMustBeGreaterThanZero({required String value}) => '${value} शून्य से अधिक होना चाहिए।';
	@override late final _Translations$exceptions$editProperty$hi editProperty = _Translations$exceptions$editProperty$hi._(_root);
	@override late final _Translations$exceptions$rentInvitation$hi rentInvitation = _Translations$exceptions$rentInvitation$hi._(_root);
	@override String get notenantFoundList => 'कोई किरायेदार नहीं!\nयहां देखने के लिए कृपया एक किरायेदार जोड़ने का प्रयास करें।';
	@override String get noFeaturesProvided => 'कोई सुविधाएँ प्रदान नहीं की गईं।';
	@override String get noNotificationFound => 'कोई सूचना उपलब्ध नहीं है।\nउपलब्ध होने पर आप यहां अपनी सूचना देख सकते हैं।';
	@override String get noFacilitiesFound => 'कोई सुविधा नहीं मिली।';
	@override String get noAmenitiesFound => 'कोई आरामदायक वस्तु नहीं मिली!';
	@override String get noLaborFound => 'कोई लेबर नहीं मिला\nकृपया बाद में पुनः प्रयास करें।';
	@override String get areYouSureYouWantToRemoveThisUnit => 'क्या आप वाकई इस यूनिट को हटाना चाहते हैं?';
}

// Path: prompt
class _Translations$prompt$hi implements Translations$prompt$en {
	_Translations$prompt$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$logout$hi logout = _Translations$prompt$logout$hi._(_root);
	@override late final _Translations$prompt$application$hi application = _Translations$prompt$application$hi._(_root);
	@override late final _Translations$prompt$labor$hi labor = _Translations$prompt$labor$hi._(_root);
	@override late final _Translations$prompt$maintenanceRequest$hi maintenanceRequest = _Translations$prompt$maintenanceRequest$hi._(_root);
	@override late final _Translations$prompt$withdrawMethod$hi withdrawMethod = _Translations$prompt$withdrawMethod$hi._(_root);
	@override late final _Translations$prompt$unsavedChanges$hi unsavedChanges = _Translations$prompt$unsavedChanges$hi._(_root);
	@override late final _Translations$prompt$property$hi property = _Translations$prompt$property$hi._(_root);
	@override late final _Translations$prompt$rentInvitation$hi rentInvitation = _Translations$prompt$rentInvitation$hi._(_root);
	@override late final _Translations$prompt$sessionExpired$hi sessionExpired = _Translations$prompt$sessionExpired$hi._(_root);
	@override late final _Translations$prompt$noInternet$hi noInternet = _Translations$prompt$noInternet$hi._(_root);
	@override late final _Translations$prompt$permissionHandler$hi permissionHandler = _Translations$prompt$permissionHandler$hi._(_root);
	@override late final _Translations$prompt$imagePicker$hi imagePicker = _Translations$prompt$imagePicker$hi._(_root);
	@override late final _Translations$prompt$verificationDialog$hi verificationDialog = _Translations$prompt$verificationDialog$hi._(_root);
	@override late final _Translations$prompt$notification$hi notification = _Translations$prompt$notification$hi._(_root);
	@override late final _Translations$prompt$genericDeletePrompt$hi genericDeletePrompt = _Translations$prompt$genericDeletePrompt$hi._(_root);
	@override late final _Translations$prompt$subscriptionModal$hi subscriptionModal = _Translations$prompt$subscriptionModal$hi._(_root);
}

// Path: form
class _Translations$form$hi implements Translations$form$en {
	_Translations$form$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$fullName$hi fullName = _Translations$form$fullName$hi._(_root);
	@override late final _Translations$form$email$hi email = _Translations$form$email$hi._(_root);
	@override late final _Translations$form$password$hi password = _Translations$form$password$hi._(_root);
	@override late final _Translations$form$confirmPassword$hi confirmPassword = _Translations$form$confirmPassword$hi._(_root);
	@override late final _Translations$form$mobileNumber$hi mobileNumber = _Translations$form$mobileNumber$hi._(_root);
	@override late final _Translations$form$address1$hi address1 = _Translations$form$address1$hi._(_root);
	@override late final _Translations$form$address2$hi address2 = _Translations$form$address2$hi._(_root);
	@override late final _Translations$form$postalCode$hi postalCode = _Translations$form$postalCode$hi._(_root);
	@override late final _Translations$form$city$hi city = _Translations$form$city$hi._(_root);
	@override late final _Translations$form$state$hi state = _Translations$form$state$hi._(_root);
	@override late final _Translations$form$country$hi country = _Translations$form$country$hi._(_root);
	@override late final _Translations$form$otp$hi otp = _Translations$form$otp$hi._(_root);
	@override late final _Translations$form$title$hi title = _Translations$form$title$hi._(_root);
	@override late final _Translations$form$date$hi date = _Translations$form$date$hi._(_root);
	@override late final _Translations$form$reason$hi reason = _Translations$form$reason$hi._(_root);
	@override late final _Translations$form$withdrawMethod$hi withdrawMethod = _Translations$form$withdrawMethod$hi._(_root);
	@override late final _Translations$form$fileField$hi fileField = _Translations$form$fileField$hi._(_root);
	@override late final _Translations$form$note$hi note = _Translations$form$note$hi._(_root);
	@override late final _Translations$form$gender$hi gender = _Translations$form$gender$hi._(_root);
	@override late final _Translations$form$anyField$hi anyField = _Translations$form$anyField$hi._(_root);
	@override late final _Translations$form$anyDropdown$hi anyDropdown = _Translations$form$anyDropdown$hi._(_root);
}

// Path: action
class _Translations$action$hi implements Translations$action$en {
	_Translations$action$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get next => 'अगला';
	@override String get getStarted => 'शुरू करें';
	@override String get skip => 'छोड़ें';
	@override String get select => 'चुनें';
	@override String get save => 'सहेजें';
	@override String get signIn => 'साइन इन करें';
	@override String get signUp => 'साइन अप करें';
	@override String get kContinue => 'जारी रखें';
	@override String get clearAll => 'सभी साफ़ करें';
	@override String get cancelRenting => _root.common.cancelRenting;
	@override String get send => 'भेजें';
	@override String get pay => 'भुगतान करें';
	@override String get remove => 'हटाएं';
	@override String get goBack => 'वापस जाएं';
	@override String get buyNow => 'अभी खरीदें';
	@override String get no => 'नहीं';
	@override String get open => 'खोलें';
	@override String get addProperty => 'संपत्ति जोड़ें';
	@override String get process => 'संसाधित करें';
	@override String get approve => 'स्वीकृत करें';
	@override String get reject => 'अस्वीकार करें';
	@override String get viewRent => 'किराया देखें';
	@override String get openNavigationMenu => 'नेविगेशन मेनू खोलें';
	@override String get seeAll => 'सभी देखें';
	@override String get update => 'अपडेट करें';
	@override String get printTransaction => 'लेन-देन प्रिंट करें';
	@override String get payoutRequest => 'भुगतान अनुरोध';
	@override String get addNew => '+ नया जोड़ें';
	@override String get sendRequest => 'अनुरोध भेजें';
	@override String get print => 'प्रिंट करें';
	@override String get requestForRefund => 'रिफंड के लिए अनुरोध';
	@override String get previous => 'पिछला';
	@override String get delete => 'हटाएँ';
	@override String get applyProperty => 'संपत्ति के लिए आवेदन करें';
	@override String get viewApplication => 'आवेदन देखें';
	@override String get inviteTenant => 'किरायेदार को आमंत्रित करें';
	@override String get inviteRent => 'किराये के लिए आमंत्रित करें';
	@override String get cancel => 'रद्द करें';
	@override String get accept => 'स्वीकार करें';
	@override String get submit => 'जमा करें';
	@override String get yes => 'हाँ';
	@override String get okay => 'ठीक है';
	@override String get confirm => 'पुष्टि करें';
	@override String get apply => 'लागू करें';
	@override String get reset => 'रीसेट करें';
	@override String get retry => 'पुनः प्रयास करें';
	@override String get viewAll => 'सभी देखें';
	@override String get addMore => 'और जोड़ें';
	@override String get done => 'हो गया';
}

// Path: pages
class _Translations$pages$hi implements Translations$pages$en {
	_Translations$pages$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$language$hi language = _Translations$pages$language$hi._(_root);
	@override late final _Translations$pages$onboard$hi onboard = _Translations$pages$onboard$hi._(_root);
	@override late final _Translations$pages$signIn$hi signIn = _Translations$pages$signIn$hi._(_root);
	@override late final _Translations$pages$forgotPassword$hi forgotPassword = _Translations$pages$forgotPassword$hi._(_root);
	@override late final _Translations$pages$otpVerification$hi otpVerification = _Translations$pages$otpVerification$hi._(_root);
	@override late final _Translations$pages$resetPassword$hi resetPassword = _Translations$pages$resetPassword$hi._(_root);
	@override late final _Translations$pages$signUp$hi signUp = _Translations$pages$signUp$hi._(_root);
	@override late final _Translations$pages$welcome$hi welcome = _Translations$pages$welcome$hi._(_root);
	@override late final _Translations$pages$aboutUs$hi aboutUs = _Translations$pages$aboutUs$hi._(_root);
	@override late final _Translations$pages$termsAndConditions$hi termsAndConditions = _Translations$pages$termsAndConditions$hi._(_root);
	@override late final _Translations$pages$notificationList$hi notificationList = _Translations$pages$notificationList$hi._(_root);
	@override late final _Translations$pages$contactUs$hi contactUs = _Translations$pages$contactUs$hi._(_root);
	@override late final _Translations$pages$cancelRenting$hi cancelRenting = _Translations$pages$cancelRenting$hi._(_root);
	@override late final _Translations$pages$invoiceDetails$hi invoiceDetails = _Translations$pages$invoiceDetails$hi._(_root);
	@override late final _Translations$pages$offlinePayment$hi offlinePayment = _Translations$pages$offlinePayment$hi._(_root);
	@override late final _Translations$pages$paymentStatus$hi paymentStatus = _Translations$pages$paymentStatus$hi._(_root);
	@override late final _Translations$pages$propertyDetails$hi propertyDetails = _Translations$pages$propertyDetails$hi._(_root);
	@override late final _Translations$pages$search$hi search = _Translations$pages$search$hi._(_root);
	@override late final _Translations$pages$subscriptionPlan$hi subscriptionPlan = _Translations$pages$subscriptionPlan$hi._(_root);
	@override late final _Translations$pages$landlordMaintenanceReport$hi landlordMaintenanceReport = _Translations$pages$landlordMaintenanceReport$hi._(_root);
}

// Path: enums
class _Translations$enums$hi implements Translations$enums$en {
	_Translations$enums$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$enums$propertyStatus$hi propertyStatus = _Translations$enums$propertyStatus$hi._(_root);
	@override late final _Translations$enums$propertyType$hi propertyType = _Translations$enums$propertyType$hi._(_root);
	@override late final _Translations$enums$propertyCategory$hi propertyCategory = _Translations$enums$propertyCategory$hi._(_root);
	@override late final _Translations$enums$applicationStatus$hi applicationStatus = _Translations$enums$applicationStatus$hi._(_root);
	@override late final _Translations$enums$myRentStatus$hi myRentStatus = _Translations$enums$myRentStatus$hi._(_root);
	@override late final _Translations$enums$maintenanceStatus$hi maintenanceStatus = _Translations$enums$maintenanceStatus$hi._(_root);
	@override late final _Translations$enums$tenantProfileType$hi tenantProfileType = _Translations$enums$tenantProfileType$hi._(_root);
	@override late final _Translations$enums$tenantType$hi tenantType = _Translations$enums$tenantType$hi._(_root);
	@override late final _Translations$enums$paymentStatus$hi paymentStatus = _Translations$enums$paymentStatus$hi._(_root);
	@override late final _Translations$enums$paymentOptions$hi paymentOptions = _Translations$enums$paymentOptions$hi._(_root);
	@override late final _Translations$enums$paymentType$hi paymentType = _Translations$enums$paymentType$hi._(_root);
	@override late final _Translations$enums$gender$hi gender = _Translations$enums$gender$hi._(_root);
	@override late final _Translations$enums$ecRelation$hi ecRelation = _Translations$enums$ecRelation$hi._(_root);
	@override late final _Translations$enums$vehicleType$hi vehicleType = _Translations$enums$vehicleType$hi._(_root);
	@override late final _Translations$enums$sortBy$hi sortBy = _Translations$enums$sortBy$hi._(_root);
	@override late final _Translations$enums$residentialType$hi residentialType = _Translations$enums$residentialType$hi._(_root);
	@override late final _Translations$enums$floorRange$hi floorRange = _Translations$enums$floorRange$hi._(_root);
	@override late final _Translations$enums$furnishings$hi furnishings = _Translations$enums$furnishings$hi._(_root);
	@override late final _Translations$enums$commercialPropertyType$hi commercialPropertyType = _Translations$enums$commercialPropertyType$hi._(_root);
	@override late final _Translations$enums$landPropertyType$hi landPropertyType = _Translations$enums$landPropertyType$hi._(_root);
	@override late final _Translations$enums$minimumRentalPeriod$hi minimumRentalPeriod = _Translations$enums$minimumRentalPeriod$hi._(_root);
	@override late final _Translations$enums$dropdownDateFilter$hi dropdownDateFilter = _Translations$enums$dropdownDateFilter$hi._(_root);
	@override late final _Translations$enums$bungalowType$hi bungalowType = _Translations$enums$bungalowType$hi._(_root);
}

// Path: common.nomineeMobile
class _Translations$common$nomineeMobile$hi implements Translations$common$nomineeMobile$en {
	_Translations$common$nomineeMobile$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get short => '${_root.common.nominee} मो. नं.';
	@override String get full => '${_root.common.nominee} ${_root.common.mobileNumber}';
}

// Path: common.vehiclesInfo
class _Translations$common$vehiclesInfo$hi implements Translations$common$vehiclesInfo$en {
	_Translations$common$vehiclesInfo$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get plain => 'वाहन जानकारी';
	@override String get optional => 'वाहन जानकारी (${_root.common.optional})';
}

// Path: common.vehicleRegistrationNo
class _Translations$common$vehicleRegistrationNo$hi implements Translations$common$vehicleRegistrationNo$en {
	_Translations$common$vehicleRegistrationNo$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get normal => 'वाहन पंजीकरण संख्या';
	@override String get short => 'पंजीकरण संख्या';
	@override String get alt => 'प्लेट नंबर';
}

// Path: exceptions.noApplicationFoundHint
class _Translations$exceptions$noApplicationFoundHint$hi implements Translations$exceptions$noApplicationFoundHint$en {
	_Translations$exceptions$noApplicationFoundHint$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String template({required String subject}) => 'कोई आवेदन नहीं मिला!\n${subject} उपलब्ध होने पर यहाँ प्रदर्शित किया जाएगा।';
	@override late final _Translations$exceptions$noApplicationFoundHint$subjects$hi subjects = _Translations$exceptions$noApplicationFoundHint$subjects$hi._(_root);
}

// Path: exceptions.noPropertyFoundHint
class _Translations$exceptions$noPropertyFoundHint$hi implements Translations$exceptions$noPropertyFoundHint$en {
	_Translations$exceptions$noPropertyFoundHint$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get landlordHome => 'कोई संपत्ति नहीं मिली!\nकृपया यहां देखने के लिए एक संपत्ति जोड़ने का प्रयास करें।';
	@override String get tenantRecommended => 'कोई सिफारिश की गई संपत्ति नहीं मिली\nकृपया बाद में पुनः प्रयास करें।';
	@override String get tenantAllProperty => 'संपत्ति उपलब्ध नहीं है\nकृपया बाद में पुनः प्रयास करें।';
}

// Path: exceptions.noStatusMaintenantFound
class _Translations$exceptions$noStatusMaintenantFound$hi implements Translations$exceptions$noStatusMaintenantFound$en {
	_Translations$exceptions$noStatusMaintenantFound$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'कोई ${status} रखरखाव नहीं मिला।';
	@override String get tenant => 'कोई रखरखाव नहीं मिला! आप यहां देखने के लिए रखरखाव अनुरोध बना सकते हैं।';
}

// Path: exceptions.noStatusRefundReqFound
class _Translations$exceptions$noStatusRefundReqFound$hi implements Translations$exceptions$noStatusRefundReqFound$en {
	_Translations$exceptions$noStatusRefundReqFound$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'कोई ${status} रिफंड अनुरोध नहीं मिला!\nउपलब्ध होने पर आप यहां रिफंड अनुरोध देख सकते हैं।';
	@override String get tenant => 'कोई रिफंड अनुरोध नहीं मिला!\nआप यहां देखने के लिए रिफंड अनुरोध बना सकते हैं।';
}

// Path: exceptions.refundRequestHint
class _Translations$exceptions$refundRequestHint$hi implements Translations$exceptions$refundRequestHint$en {
	_Translations$exceptions$refundRequestHint$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get inTenantList => 'किरायेदार रिफंड को तब मंजूरी देगा जब उसे पैसे वापस मिल जाएंगे';
	@override String get tenantReqSuccess => 'हम रिफंड अनुरोध की समीक्षा करेंगे और 24 घंटे के भीतर इसे मंजूरी देंगे।';
}

// Path: exceptions.editProperty
class _Translations$exceptions$editProperty$hi implements Translations$exceptions$editProperty$en {
	_Translations$exceptions$editProperty$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get rentalChange => 'किराये की संपत्ति बदल रही है। यह केवल अगले महीने के किराये के भुगतान के लिए वैध (प्रभावी) होना चाहिए।';
	@override String get deleteOnRent => 'आपकी संपत्ति पहले से ही किरायेदार द्वारा किराए पर ली गई है। किरायेदार को पहले हटाए बिना इसे हटाया नहीं जा सकता';
	@override String get alreayRented => 'यह संपत्ति पहले से ही किराए पर ली गई है। कृपया बाद में पुनः प्रयास करें।\nया आप अधिक जानकारी के लिए मकान मालिक से संपर्क कर सकते हैं।';
}

// Path: exceptions.rentInvitation
class _Translations$exceptions$rentInvitation$hi implements Translations$exceptions$rentInvitation$en {
	_Translations$exceptions$rentInvitation$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get landlordNoRentInvitation => 'कोई किराया आमंत्रण नहीं मिला!\nयहां देखने के लिए कृपया एक किराया आमंत्रण बनाने का प्रयास करें।';
	@override String get tenantNoRentInvitation => 'कोई किराया आमंत्रण नहीं मिला!\nउपलब्ध होने पर आप यहां किराया आमंत्रण देख सकते हैं।';
}

// Path: prompt.logout
class _Translations$prompt$logout$hi implements Translations$prompt$logout$en {
	_Translations$prompt$logout$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => _root.common.logout;
	@override String get message => 'क्या आप लॉग आउट करना सुनिश्चित हैं?';
}

// Path: prompt.application
class _Translations$prompt$application$hi implements Translations$prompt$application$en {
	_Translations$prompt$application$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'आप इस आवेदन को क्यों अस्वीकार कर रहे हैं?';
	@override late final _Translations$prompt$application$applicationSent$hi applicationSent = _Translations$prompt$application$applicationSent$hi._(_root);
}

// Path: prompt.labor
class _Translations$prompt$labor$hi implements Translations$prompt$labor$en {
	_Translations$prompt$labor$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$labor$delete$hi delete = _Translations$prompt$labor$delete$hi._(_root);
}

// Path: prompt.maintenanceRequest
class _Translations$prompt$maintenanceRequest$hi implements Translations$prompt$maintenanceRequest$en {
	_Translations$prompt$maintenanceRequest$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'यह अनुरोध क्यों अस्वीकार किया जा रहा है?';
	@override String get processTitle => 'क्या आप इस रखरखाव अनुरोध को संसाधित करना सुनिश्चित हैं?';
	@override String get completeTitle => 'काम पूरा हो गया?';
}

// Path: prompt.withdrawMethod
class _Translations$prompt$withdrawMethod$hi implements Translations$prompt$withdrawMethod$en {
	_Translations$prompt$withdrawMethod$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get deleteTitle => 'निकासी विधि हटाएँ?';
	@override String get deleteDescription => 'क्या आप वाकई इस निकासी विधि को हटाना सुनिश्चित हैं?';
}

// Path: prompt.unsavedChanges
class _Translations$prompt$unsavedChanges$hi implements Translations$prompt$unsavedChanges$en {
	_Translations$prompt$unsavedChanges$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'क्या आप वापस जाना सुनिश्चित हैं?';
	@override String get message => 'बदले गए फ़ील्ड सहेजे नहीं जाएंगे!';
}

// Path: prompt.property
class _Translations$prompt$property$hi implements Translations$prompt$property$en {
	_Translations$prompt$property$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$property$delete$hi delete = _Translations$prompt$property$delete$hi._(_root);
}

// Path: prompt.rentInvitation
class _Translations$prompt$rentInvitation$hi implements Translations$prompt$rentInvitation$en {
	_Translations$prompt$rentInvitation$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$rentInvitation$landlordApprove$hi landlordApprove = _Translations$prompt$rentInvitation$landlordApprove$hi._(_root);
	@override late final _Translations$prompt$rentInvitation$tenantAccept$hi tenantAccept = _Translations$prompt$rentInvitation$tenantAccept$hi._(_root);
}

// Path: prompt.sessionExpired
class _Translations$prompt$sessionExpired$hi implements Translations$prompt$sessionExpired$en {
	_Translations$prompt$sessionExpired$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'सत्र समाप्त हो गया';
	@override String get message => 'आपका सत्र समाप्त हो गया है। कृपया फिर से साइन इन करें';
	@override String get action => 'साइन इन करें';
}

// Path: prompt.noInternet
class _Translations$prompt$noInternet$hi implements Translations$prompt$noInternet$en {
	_Translations$prompt$noInternet$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'कोई इंटरनेट कनेक्शन नहीं';
	@override String get message => 'कृपया अपना वाई-फाई मोबाइल नेटवर्क कनेक्शन जांचें और पुनः प्रयास करें';
	@override String get action => 'पुनः प्रयास करें';
}

// Path: prompt.permissionHandler
class _Translations$prompt$permissionHandler$hi implements Translations$prompt$permissionHandler$en {
	_Translations$prompt$permissionHandler$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'अनुमति आवश्यक है!';
	@override String get message => 'आपको ऐप सेटिंग्स में अनुमतियां देनी होंगी। क्या आप अब सेटिंग्स खोलना चाहेंगे?';
}

// Path: prompt.imagePicker
class _Translations$prompt$imagePicker$hi implements Translations$prompt$imagePicker$en {
	_Translations$prompt$imagePicker$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'विकल्प चुनें';
	@override String get gallery => 'गैलरी';
	@override String get camera => 'कैमरा';
}

// Path: prompt.verificationDialog
class _Translations$prompt$verificationDialog$hi implements Translations$prompt$verificationDialog$en {
	_Translations$prompt$verificationDialog$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'अपना ईमेल सत्यापित करें';
	@override String get message => 'हमने एक सत्यापन कोड ईमेल भेजा है';
	@override String messageWithEmail({required String? email}) => '${_root.prompt.verificationDialog.message} ${email} पर';
}

// Path: prompt.notification
class _Translations$prompt$notification$hi implements Translations$prompt$notification$en {
	_Translations$prompt$notification$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get clearTitle => 'सूचनाएं साफ़ करें?';
	@override String get clearMessage => 'क्या आप वाकई सभी सूचनाएं साफ़ करना सुनिश्चित हैं?';
}

// Path: prompt.genericDeletePrompt
class _Translations$prompt$genericDeletePrompt$hi implements Translations$prompt$genericDeletePrompt$en {
	_Translations$prompt$genericDeletePrompt$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String title({required String item}) => 'क्या आप इस ${item} को हटाना चाहते हैं';
}

// Path: prompt.subscriptionModal
class _Translations$prompt$subscriptionModal$hi implements Translations$prompt$subscriptionModal$en {
	_Translations$prompt$subscriptionModal$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'सदस्यता समाप्त हो गई!';
	@override String get message => 'जारी रखने के लिए कृपया सदस्यता लें।';
}

// Path: form.fullName
class _Translations$form$fullName$hi implements Translations$form$fullName$en {
	_Translations$form$fullName$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.fullName;
	@override String get hint => '${_root.common.fullName} दर्ज करें';
	@override late final _Translations$form$fullName$errors$hi errors = _Translations$form$fullName$errors$hi._(_root);
}

// Path: form.email
class _Translations$form$email$hi implements Translations$form$email$en {
	_Translations$form$email$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.email;
	@override String get hint => 'अपना ${_root.common.email} दर्ज करें';
	@override late final _Translations$form$email$errors$hi errors = _Translations$form$email$errors$hi._(_root);
}

// Path: form.password
class _Translations$form$password$hi implements Translations$form$password$en {
	_Translations$form$password$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.password;
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$password$errors$hi errors = _Translations$form$password$errors$hi._(_root);
}

// Path: form.confirmPassword
class _Translations$form$confirmPassword$hi implements Translations$form$confirmPassword$en {
	_Translations$form$confirmPassword$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.password} की पुष्टि करें';
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$confirmPassword$errors$hi errors = _Translations$form$confirmPassword$errors$hi._(_root);
}

// Path: form.mobileNumber
class _Translations$form$mobileNumber$hi implements Translations$form$mobileNumber$en {
	_Translations$form$mobileNumber$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.mobileNumber;
	@override String get hint => '(+60) 555-0123';
	@override late final _Translations$form$mobileNumber$errors$hi errors = _Translations$form$mobileNumber$errors$hi._(_root);
}

// Path: form.address1
class _Translations$form$address1$hi implements Translations$form$address1$en {
	_Translations$form$address1$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 1';
	@override String get hint => 'मकान संख्या और गली का नाम';
	@override late final _Translations$form$address1$errors$hi errors = _Translations$form$address1$errors$hi._(_root);
}

// Path: form.address2
class _Translations$form$address2$hi implements Translations$form$address2$en {
	_Translations$form$address2$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 2';
	@override String get hint => 'अपार्टमेंट, सुइट, यूनिट, आदि';
	@override late final _Translations$form$address2$errors$hi errors = _Translations$form$address2$errors$hi._(_root);
}

// Path: form.postalCode
class _Translations$form$postalCode$hi implements Translations$form$postalCode$en {
	_Translations$form$postalCode$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.postalCode;
	@override String get hint => '${_root.common.postalCode} दर्ज करें';
	@override late final _Translations$form$postalCode$errors$hi errors = _Translations$form$postalCode$errors$hi._(_root);
}

// Path: form.city
class _Translations$form$city$hi implements Translations$form$city$en {
	_Translations$form$city$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.city;
	@override String get hint => '${_root.common.city} नाम दर्ज करें।';
	@override late final _Translations$form$city$errors$hi errors = _Translations$form$city$errors$hi._(_root);
}

// Path: form.state
class _Translations$form$state$hi implements Translations$form$state$en {
	_Translations$form$state$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.state;
	@override String get hint => '${_root.common.state} नाम दर्ज करें।';
	@override late final _Translations$form$state$errors$hi errors = _Translations$form$state$errors$hi._(_root);
}

// Path: form.country
class _Translations$form$country$hi implements Translations$form$country$en {
	_Translations$form$country$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.country;
	@override String get hint => '${_root.common.country} चुनें।';
	@override late final _Translations$form$country$errors$hi errors = _Translations$form$country$errors$hi._(_root);
}

// Path: form.otp
class _Translations$form$otp$hi implements Translations$form$otp$en {
	_Translations$form$otp$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$otp$errors$hi errors = _Translations$form$otp$errors$hi._(_root);
}

// Path: form.title
class _Translations$form$title$hi implements Translations$form$title$en {
	_Translations$form$title$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => 'शीर्षक';
	@override String get hint => 'शीर्षक दर्ज करें';
	@override late final _Translations$form$title$errors$hi errors = _Translations$form$title$errors$hi._(_root);
}

// Path: form.date
class _Translations$form$date$hi implements Translations$form$date$en {
	_Translations$form$date$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${_root.form.date.label(label: label)} चुनें';
	@override late final _Translations$form$date$errors$hi errors = _Translations$form$date$errors$hi._(_root);
}

// Path: form.reason
class _Translations$form$reason$hi implements Translations$form$reason$en {
	_Translations$form$reason$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => 'कारण';
	@override String get hint => 'कारण दर्ज करें';
	@override late final _Translations$form$reason$errors$hi errors = _Translations$form$reason$errors$hi._(_root);
}

// Path: form.withdrawMethod
class _Translations$form$withdrawMethod$hi implements Translations$form$withdrawMethod$en {
	_Translations$form$withdrawMethod$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.withdrawMethod;
	@override String get hint => '${_root.common.withdrawMethod} चुनें';
	@override late final _Translations$form$withdrawMethod$errors$hi errors = _Translations$form$withdrawMethod$errors$hi._(_root);
}

// Path: form.fileField
class _Translations$form$fileField$hi implements Translations$form$fileField$en {
	_Translations$form$fileField$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${label} अपलोड करें';
	@override late final _Translations$form$fileField$errors$hi errors = _Translations$form$fileField$errors$hi._(_root);
}

// Path: form.note
class _Translations$form$note$hi implements Translations$form$note$en {
	_Translations$form$note$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String label({required String note}) => '${note}';
	@override String hint({required String note}) => '${_root.form.note.label(note: note)} दर्ज करें';
	@override late final _Translations$form$note$errors$hi errors = _Translations$form$note$errors$hi._(_root);
}

// Path: form.gender
class _Translations$form$gender$hi implements Translations$form$gender$en {
	_Translations$form$gender$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.gender;
	@override String get hint => '${_root.common.gender} चुनें';
	@override late final _Translations$form$gender$errors$hi errors = _Translations$form$gender$errors$hi._(_root);
}

// Path: form.anyField
class _Translations$form$anyField$hi implements Translations$form$anyField$en {
	_Translations$form$anyField$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${_root.form.anyField.label(label: label)} दर्ज करें';
	@override late final _Translations$form$anyField$errors$hi errors = _Translations$form$anyField$errors$hi._(_root);
}

// Path: form.anyDropdown
class _Translations$form$anyDropdown$hi implements Translations$form$anyDropdown$en {
	_Translations$form$anyDropdown$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${_root.form.anyDropdown.label(label: label)} चुनें';
	@override late final _Translations$form$anyDropdown$errors$hi errors = _Translations$form$anyDropdown$errors$hi._(_root);
}

// Path: pages.language
class _Translations$pages$language$hi implements Translations$pages$language$en {
	_Translations$pages$language$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => '${_root.action.select} ${_root.common.language}';
}

// Path: pages.onboard
class _Translations$pages$onboard$hi implements Translations$pages$onboard$en {
	_Translations$pages$onboard$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$hi onboardData = _Translations$pages$onboard$onboardData$hi._(_root);
}

// Path: pages.signIn
class _Translations$pages$signIn$hi implements Translations$pages$signIn$en {
	_Translations$pages$signIn$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'वापस स्वागत है';
	@override String get subtitle => 'एक अद्भुत यात्रा शुरू करने के लिए अभी साइन इन करें।';
	@override late final _Translations$pages$signIn$extra$hi extra = _Translations$pages$signIn$extra$hi._(_root);
}

// Path: pages.forgotPassword
class _Translations$pages$forgotPassword$hi implements Translations$pages$forgotPassword$en {
	_Translations$pages$forgotPassword$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'पासवर्ड भूल गए';
	@override String get subtitle => 'अपना पासवर्ड पुनर्प्राप्त करने के लिए अपना ईमेल पता दर्ज करें।';
}

// Path: pages.otpVerification
class _Translations$pages$otpVerification$hi implements Translations$pages$otpVerification$en {
	_Translations$pages$otpVerification$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'सत्यापन';
	@override String subtitle({required String email}) => 'आपके ईमेल पते पर 6 अंकों का पिन भेजा गया है। ${email}';
	@override late final _Translations$pages$otpVerification$extra$hi extra = _Translations$pages$otpVerification$extra$hi._(_root);
}

// Path: pages.resetPassword
class _Translations$pages$resetPassword$hi implements Translations$pages$resetPassword$en {
	_Translations$pages$resetPassword$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'पासवर्ड रीसेट करें';
	@override String get subtitle => 'पुनर्प्राप्ति के लिए अपना पासवर्ड रीसेट करें और अपने खाते में लॉग इन करें';
	@override late final _Translations$pages$resetPassword$extra$hi extra = _Translations$pages$resetPassword$extra$hi._(_root);
}

// Path: pages.signUp
class _Translations$pages$signUp$hi implements Translations$pages$signUp$en {
	_Translations$pages$signUp$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'एक खाता बनाएं';
	@override String get subtitle => 'एक अद्भुत यात्रा शुरू करने के लिए अभी साइन अप करें';
	@override late final _Translations$pages$signUp$extra$hi extra = _Translations$pages$signUp$extra$hi._(_root);
}

// Path: pages.welcome
class _Translations$pages$welcome$hi implements Translations$pages$welcome$en {
	_Translations$pages$welcome$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'आप कौन हैं?';
	@override String get subtitle => 'कृपया नीचे दिए गए विकल्प का चयन करें।';
	@override late final _Translations$pages$welcome$extra$hi extra = _Translations$pages$welcome$extra$hi._(_root);
}

// Path: pages.aboutUs
class _Translations$pages$aboutUs$hi implements Translations$pages$aboutUs$en {
	_Translations$pages$aboutUs$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.aboutUs;
}

// Path: pages.termsAndConditions
class _Translations$pages$termsAndConditions$hi implements Translations$pages$termsAndConditions$en {
	_Translations$pages$termsAndConditions$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.termsAndConditions;
}

// Path: pages.notificationList
class _Translations$pages$notificationList$hi implements Translations$pages$notificationList$en {
	_Translations$pages$notificationList$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'सूचनाएं';
}

// Path: pages.contactUs
class _Translations$pages$contactUs$hi implements Translations$pages$contactUs$en {
	_Translations$pages$contactUs$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.contactUs;
	@override late final _Translations$pages$contactUs$extra$hi extra = _Translations$pages$contactUs$extra$hi._(_root);
}

// Path: pages.cancelRenting
class _Translations$pages$cancelRenting$hi implements Translations$pages$cancelRenting$en {
	_Translations$pages$cancelRenting$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.cancelRenting;
	@override String get title => 'आप ${_root.common.cancelRenting} क्यों कर रहे हैं?';
	@override late final _Translations$pages$cancelRenting$form$hi form = _Translations$pages$cancelRenting$form$hi._(_root);
}

// Path: pages.invoiceDetails
class _Translations$pages$invoiceDetails$hi implements Translations$pages$invoiceDetails$en {
	_Translations$pages$invoiceDetails$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.viewDetails;
}

// Path: pages.offlinePayment
class _Translations$pages$offlinePayment$hi implements Translations$pages$offlinePayment$en {
	_Translations$pages$offlinePayment$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'ऑफ़लाइन भुगतान';
	@override late final _Translations$pages$offlinePayment$form$hi form = _Translations$pages$offlinePayment$form$hi._(_root);
	@override late final _Translations$pages$offlinePayment$extra$hi extra = _Translations$pages$offlinePayment$extra$hi._(_root);
}

// Path: pages.paymentStatus
class _Translations$pages$paymentStatus$hi implements Translations$pages$paymentStatus$en {
	_Translations$pages$paymentStatus$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$paymentStatus$success$hi success = _Translations$pages$paymentStatus$success$hi._(_root);
	@override late final _Translations$pages$paymentStatus$fail$hi fail = _Translations$pages$paymentStatus$fail$hi._(_root);
}

// Path: pages.propertyDetails
class _Translations$pages$propertyDetails$hi implements Translations$pages$propertyDetails$en {
	_Translations$pages$propertyDetails$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$propertyDetails$extra$hi extra = _Translations$pages$propertyDetails$extra$hi._(_root);
}

// Path: pages.search
class _Translations$pages$search$hi implements Translations$pages$search$en {
	_Translations$pages$search$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'खोज';
	@override late final _Translations$pages$search$extra$hi extra = _Translations$pages$search$extra$hi._(_root);
}

// Path: pages.subscriptionPlan
class _Translations$pages$subscriptionPlan$hi implements Translations$pages$subscriptionPlan$en {
	_Translations$pages$subscriptionPlan$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'अपनी योजना चुनें';
	@override late final _Translations$pages$subscriptionPlan$extra$hi extra = _Translations$pages$subscriptionPlan$extra$hi._(_root);
}

// Path: pages.landlordMaintenanceReport
class _Translations$pages$landlordMaintenanceReport$hi implements Translations$pages$landlordMaintenanceReport$en {
	_Translations$pages$landlordMaintenanceReport$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override TextSpan totalMaintenanceCost({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'कुल रखरखाव लागत: '),
		amount,
	]);
	@override String get maintenancePending => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}';
	@override String get maintenanceProcessing => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}';
	@override String get maintenanceCompleted => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}';
	@override String get maintenanceRejected => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}';
}

// Path: enums.propertyStatus
class _Translations$enums$propertyStatus$hi implements Translations$enums$propertyStatus$en {
	_Translations$enums$propertyStatus$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get allProperty => 'सभी संपत्ति';
	@override String get pending => 'लंबित';
	@override String get active => 'सक्रिय';
	@override String get inactive => 'निष्क्रिय';
	@override String get rejected => 'अस्वीकृत';
}

// Path: enums.propertyType
class _Translations$enums$propertyType$hi implements Translations$enums$propertyType$en {
	_Translations$enums$propertyType$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get rent => 'किराया';
	@override String get sale => 'बिक्री';
}

// Path: enums.propertyCategory
class _Translations$enums$propertyCategory$hi implements Translations$enums$propertyCategory$en {
	_Translations$enums$propertyCategory$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get apartment => 'अपार्टमेंट';
	@override String get house => 'घर';
	@override String get commercial => 'वाणिज्यिक';
	@override String get land => 'भूमि';
	@override String get room => 'कमरा';
	@override String get unitOrFlat => 'यूनिट / फ्लैट';
	@override String get bungalow => 'बंगला';
	@override String get plot => 'प्लॉट';
}

// Path: enums.applicationStatus
class _Translations$enums$applicationStatus$hi implements Translations$enums$applicationStatus$en {
	_Translations$enums$applicationStatus$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get all => 'सभी';
	@override String get pending => 'लंबित';
	@override String get processing => 'प्रसंस्करण';
	@override String get approved => 'स्वीकृत';
	@override String get rejected => 'अस्वीकृत';
}

// Path: enums.myRentStatus
class _Translations$enums$myRentStatus$hi implements Translations$enums$myRentStatus$en {
	_Translations$enums$myRentStatus$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get pending => 'लंबित';
	@override String get processing => 'प्रसंस्करण';
	@override String get active => 'सक्रिय';
	@override String get expired => 'समाप्त';
	@override String get cancelled => 'रद्द';
}

// Path: enums.maintenanceStatus
class _Translations$enums$maintenanceStatus$hi implements Translations$enums$maintenanceStatus$en {
	_Translations$enums$maintenanceStatus$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get pending => 'लंबित';
	@override String get processing => 'प्रसंस्करण';
	@override String get rejected => 'अस्वीकृत';
	@override String get completed => 'पूरा';
}

// Path: enums.tenantProfileType
class _Translations$enums$tenantProfileType$hi implements Translations$enums$tenantProfileType$en {
	_Translations$enums$tenantProfileType$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get privateIndividual => 'निजी (व्यक्तिगत)';
	@override String get company => 'कंपनी';
}

// Path: enums.tenantType
class _Translations$enums$tenantType$hi implements Translations$enums$tenantType$en {
	_Translations$enums$tenantType$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get newTenant => 'नया किरायेदार';
	@override String get activeTenant => 'सक्रिय किरायेदार';
	@override String get expiredTenant => 'समाप्त किरायेदार';
}

// Path: enums.paymentStatus
class _Translations$enums$paymentStatus$hi implements Translations$enums$paymentStatus$en {
	_Translations$enums$paymentStatus$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get all => 'सभी';
	@override String get pending => 'लंबित';
	@override String get paid => 'भुगतान किया गया';
	@override String get unpaid => 'अदत्त';
	@override String get rejected => 'अस्वीकृत';
	@override String get refund => 'वापसी';
}

// Path: enums.paymentOptions
class _Translations$enums$paymentOptions$hi implements Translations$enums$paymentOptions$en {
	_Translations$enums$paymentOptions$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get onlinePayment => 'ऑनलाइन भुगतान';
	@override String get offlinePayment => 'ऑफ़लाइन भुगतान';
}

// Path: enums.paymentType
class _Translations$enums$paymentType$hi implements Translations$enums$paymentType$en {
	_Translations$enums$paymentType$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get securityDeposit => 'सुरक्षा जमा';
	@override String get rentPayment => 'किराया भुगतान';
	@override String get subscription => 'सदस्यता';
}

// Path: enums.gender
class _Translations$enums$gender$hi implements Translations$enums$gender$en {
	_Translations$enums$gender$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get male => 'पुरुष';
	@override String get female => 'महिला';
	@override String get other => 'अन्य';
}

// Path: enums.ecRelation
class _Translations$enums$ecRelation$hi implements Translations$enums$ecRelation$en {
	_Translations$enums$ecRelation$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get wife => 'पत्नी';
	@override String get parent => 'माता-पिता';
	@override String get friend => 'दोस्त';
	@override String get brother => 'भाई';
	@override String get sister => 'बहन';
	@override String get child => 'बच्चा';
}

// Path: enums.vehicleType
class _Translations$enums$vehicleType$hi implements Translations$enums$vehicleType$en {
	_Translations$enums$vehicleType$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get car => 'कार';
	@override String get motorcycles => 'मोटरसाइकिलें';
	@override String get lorry => 'लॉरी';
}

// Path: enums.sortBy
class _Translations$enums$sortBy$hi implements Translations$enums$sortBy$en {
	_Translations$enums$sortBy$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get lowToHigh => 'कम से अधिक';
	@override String get highToLow => 'अधिक से कम';
}

// Path: enums.residentialType
class _Translations$enums$residentialType$hi implements Translations$enums$residentialType$en {
	_Translations$enums$residentialType$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get flat => 'फ्लैट';
	@override String get apartment => 'अपार्टमेंट';
	@override String get condominium => 'कंडोमिनियम';
	@override String get serviceResidence => 'सर्विस रेजिडेंस';
	@override String get studio => 'स्टूडियो';
	@override String get duplex => 'डुप्लेक्स';
	@override String get townhouseCondo => 'टाउनहाउस कंडोमिनियम';
	@override String get condo => 'कंडोमिनियम / सर्विस रेजिडेंस / पेंटहाउस';
	@override String get house => 'घर';
	@override String get shoplot => 'दुकान/प्लॉट';
	@override String get sharing => 'घर / फ्लैट साझा करना';
	@override String get others => 'अन्य';
}

// Path: enums.floorRange
class _Translations$enums$floorRange$hi implements Translations$enums$floorRange$en {
	_Translations$enums$floorRange$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get high => 'उच्च';
	@override String get medium => 'मध्यम';
	@override String get low => 'निम्न';
}

// Path: enums.furnishings
class _Translations$enums$furnishings$hi implements Translations$enums$furnishings$en {
	_Translations$enums$furnishings$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get fullyFurnished => 'पूरी तरह से सुसज्जित';
	@override String get partiallyFurnished => 'आंशिक रूप से सुसज्जित';
	@override String get notFurnished => 'सुसज्जित नहीं';
}

// Path: enums.commercialPropertyType
class _Translations$enums$commercialPropertyType$hi implements Translations$enums$commercialPropertyType$en {
	_Translations$enums$commercialPropertyType$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get officeSpace => 'कार्यालय स्थान';
	@override String get retailSpace => 'खुदरा स्थान';
	@override String get shopLot => 'दुकान/प्लॉट';
	@override String get warehouseFactory => 'गोदाम / कारखाना';
	@override String get hotelResort => 'होटल / रिसॉर्ट';
	@override String get sofo => 'सोफो (Sofo)';
	@override String get soho => 'सोहो (Soho)';
	@override String get sovo => 'सोवो (Sovo)';
	@override String get others => 'अन्य';
}

// Path: enums.landPropertyType
class _Translations$enums$landPropertyType$hi implements Translations$enums$landPropertyType$en {
	_Translations$enums$landPropertyType$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get residential => 'आवासीय';
	@override String get industrial => 'औद्योगिक';
	@override String get agricultural => 'कृषि';
	@override String get commercial => 'वाणिज्यिक';
	@override String get mixedDevelopment => 'मिश्रित विकास';
	@override String get others => 'अन्य';
}

// Path: enums.minimumRentalPeriod
class _Translations$enums$minimumRentalPeriod$hi implements Translations$enums$minimumRentalPeriod$en {
	_Translations$enums$minimumRentalPeriod$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get sixMonths => '6 महीने';
	@override String get oneYear => '1 वर्ष';
	@override String get oneAndHalfYears => '1.5 वर्ष';
	@override String get twoYears => '2 वर्ष';
	@override String get twoAndHalfYears => '2.5 वर्ष';
}

// Path: enums.dropdownDateFilter
class _Translations$enums$dropdownDateFilter$hi implements Translations$enums$dropdownDateFilter$en {
	_Translations$enums$dropdownDateFilter$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get daily => 'दैनिक';
	@override String get weekly => 'साप्ताहिक';
	@override String get monthly => 'मासिक';
	@override String get yearly => 'वार्षिक';
	@override String get custom => 'कस्टम';
}

// Path: enums.bungalowType
class _Translations$enums$bungalowType$hi implements Translations$enums$bungalowType$en {
	_Translations$enums$bungalowType$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get modern => 'आधुनिक';
	@override String get cottage => 'कॉटेज';
	@override String get luxury => 'विलासिता';
	@override String get ecoSmart => 'इको / स्मार्ट';
	@override String get beachSide => 'समुद्र तट के किनारे';
	@override String get others => 'अन्य';
}

// Path: exceptions.noApplicationFoundHint.subjects
class _Translations$exceptions$noApplicationFoundHint$subjects$hi implements Translations$exceptions$noApplicationFoundHint$subjects$en {
	_Translations$exceptions$noApplicationFoundHint$subjects$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get tenant => 'आपका आवेदन';
	@override String get landlord => 'किरायेदार का आवेदन';
}

// Path: prompt.application.applicationSent
class _Translations$prompt$application$applicationSent$hi implements Translations$prompt$application$applicationSent$en {
	_Translations$prompt$application$applicationSent$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get successfully => 'आवेदन सफलतापूर्वक भेजा गया!';
	@override String get sucessDescription => 'आप इस आवेदन को अपनी आवेदन सूची में देख सकते हैं';
}

// Path: prompt.labor.delete
class _Translations$prompt$labor$delete$hi implements Translations$prompt$labor$delete$en {
	_Translations$prompt$labor$delete$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'लेबर हटाएँ?';
	@override String get description => 'क्या आप वाकई इस लेबर को हटाना सुनिश्चित हैं?';
}

// Path: prompt.property.delete
class _Translations$prompt$property$delete$hi implements Translations$prompt$property$delete$en {
	_Translations$prompt$property$delete$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'संपत्ति हटाएँ?';
	@override String get message => 'क्या आप वाकई इस संपत्ति को हटाना सुनिश्चित हैं?';
}

// Path: prompt.rentInvitation.landlordApprove
class _Translations$prompt$rentInvitation$landlordApprove$hi implements Translations$prompt$rentInvitation$landlordApprove$en {
	_Translations$prompt$rentInvitation$landlordApprove$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'क्या आप इस किराये को स्वीकृत करना सुनिश्चित हैं?';
	@override String get description => 'सुनिश्चित करें कि आपने किरायेदार द्वारा हस्ताक्षरित समझौते की समीक्षा कर ली है।';
}

// Path: prompt.rentInvitation.tenantAccept
class _Translations$prompt$rentInvitation$tenantAccept$hi implements Translations$prompt$rentInvitation$tenantAccept$en {
	_Translations$prompt$rentInvitation$tenantAccept$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'क्या आप इस आमंत्रण को स्वीकार करना सुनिश्चित हैं?';
	@override String get description => 'सुनिश्चित करें कि आपने समझौते की पीडीएफ फ़ाइल डाउनलोड कर ली है!';
}

// Path: form.fullName.errors
class _Translations$form$fullName$errors$hi implements Translations$form$fullName$errors$en {
	_Translations$form$fullName$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया अपना ${_root.common.fullName} दर्ज करें';
}

// Path: form.email.errors
class _Translations$form$email$errors$hi implements Translations$form$email$errors$en {
	_Translations$form$email$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया अपना ${_root.common.email} पता दर्ज करें';
	@override String get invalid => '⦸ अमान्य ईमेल, कृपया पुनः प्रयास करें';
}

// Path: form.password.errors
class _Translations$form$password$errors$hi implements Translations$form$password$errors$en {
	_Translations$form$password$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया अपना ${_root.common.password} दर्ज करें';
	@override String minLength({required Object count}) => 'पासवर्ड कम से कम ${count} वर्णों का होना चाहिए!';
}

// Path: form.confirmPassword.errors
class _Translations$form$confirmPassword$errors$hi implements Translations$form$confirmPassword$errors$en {
	_Translations$form$confirmPassword$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया अपना ${_root.common.password} दर्ज करें';
	@override String get notMatched => 'पासवर्ड की पुष्टि मेल नहीं खाती!';
}

// Path: form.mobileNumber.errors
class _Translations$form$mobileNumber$errors$hi implements Translations$form$mobileNumber$errors$en {
	_Translations$form$mobileNumber$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया अपना ${_root.common.mobileNumber} दर्ज करें';
}

// Path: form.address1.errors
class _Translations$form$address1$errors$hi implements Translations$form$address1$errors$en {
	_Translations$form$address1$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया अपना ${_root.form.address1.label} दर्ज करें';
}

// Path: form.address2.errors
class _Translations$form$address2$errors$hi implements Translations$form$address2$errors$en {
	_Translations$form$address2$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया अपना ${_root.form.address2.label} दर्ज करें';
}

// Path: form.postalCode.errors
class _Translations$form$postalCode$errors$hi implements Translations$form$postalCode$errors$en {
	_Translations$form$postalCode$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया अपना ${_root.common.postalCode} दर्ज करें';
}

// Path: form.city.errors
class _Translations$form$city$errors$hi implements Translations$form$city$errors$en {
	_Translations$form$city$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया अपना ${_root.common.city} नाम दर्ज करें।';
}

// Path: form.state.errors
class _Translations$form$state$errors$hi implements Translations$form$state$errors$en {
	_Translations$form$state$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया अपना ${_root.common.state} नाम दर्ज करें।';
}

// Path: form.country.errors
class _Translations$form$country$errors$hi implements Translations$form$country$errors$en {
	_Translations$form$country$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया अपना ${_root.common.country} चुनें';
}

// Path: form.otp.errors
class _Translations$form$otp$errors$hi implements Translations$form$otp$errors$en {
	_Translations$form$otp$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया ओटीपी दर्ज करें।';
	@override String get invalid => 'कृपया सही ओटीपी दर्ज करें।';
}

// Path: form.title.errors
class _Translations$form$title$errors$hi implements Translations$form$title$errors$en {
	_Translations$form$title$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया शीर्षक दर्ज करें';
}

// Path: form.date.errors
class _Translations$form$date$errors$hi implements Translations$form$date$errors$en {
	_Translations$form$date$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'कृपया ${_root.form.date.label(label: label)} चुनें';
}

// Path: form.reason.errors
class _Translations$form$reason$errors$hi implements Translations$form$reason$errors$en {
	_Translations$form$reason$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया कारण दर्ज करें';
}

// Path: form.withdrawMethod.errors
class _Translations$form$withdrawMethod$errors$hi implements Translations$form$withdrawMethod$errors$en {
	_Translations$form$withdrawMethod$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया ${_root.common.withdrawMethod} चुनें';
}

// Path: form.fileField.errors
class _Translations$form$fileField$errors$hi implements Translations$form$fileField$errors$en {
	_Translations$form$fileField$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'कृपया ${label} चुनें';
}

// Path: form.note.errors
class _Translations$form$note$errors$hi implements Translations$form$note$errors$en {
	_Translations$form$note$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String required({required String note}) => 'कृपया ${_root.form.note.label(note: note)} दर्ज करें';
}

// Path: form.gender.errors
class _Translations$form$gender$errors$hi implements Translations$form$gender$errors$en {
	_Translations$form$gender$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया ${_root.common.gender} चुनें';
}

// Path: form.anyField.errors
class _Translations$form$anyField$errors$hi implements Translations$form$anyField$errors$en {
	_Translations$form$anyField$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'कृपया ${_root.form.anyField.label(label: label)} दर्ज करें';
	@override String invalid({required String label}) => 'कृपया वैध ${_root.form.anyField.label(label: label)} दर्ज करें';
}

// Path: form.anyDropdown.errors
class _Translations$form$anyDropdown$errors$hi implements Translations$form$anyDropdown$errors$en {
	_Translations$form$anyDropdown$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'कृपया ${_root.form.anyDropdown.label(label: label)} चुनें';
	@override String invalid({required String label}) => 'कृपया वैध ${_root.form.anyDropdown.label(label: label)} चुनें';
}

// Path: pages.onboard.onboardData
class _Translations$pages$onboard$onboardData$hi implements Translations$pages$onboard$onboardData$en {
	_Translations$pages$onboard$onboardData$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$data1$hi data1 = _Translations$pages$onboard$onboardData$data1$hi._(_root);
	@override late final _Translations$pages$onboard$onboardData$data2$hi data2 = _Translations$pages$onboard$onboardData$data2$hi._(_root);
	@override late final _Translations$pages$onboard$onboardData$data3$hi data3 = _Translations$pages$onboard$onboardData$data3$hi._(_root);
}

// Path: pages.signIn.extra
class _Translations$pages$signIn$extra$hi implements Translations$pages$signIn$extra$en {
	_Translations$pages$signIn$extra$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get rememberMe => 'मुझे याद रखें';
	@override TextSpan signUpNavigator({required InlineSpanBuilder getStarted}) => TextSpan(children: [
		const TextSpan(text: 'खाता नहीं है? '),
		getStarted(_root.action.getStarted),
	]);
	@override String get forgotPassword => '${_root.common.forgotPassword}?';
}

// Path: pages.otpVerification.extra
class _Translations$pages$otpVerification$extra$hi implements Translations$pages$otpVerification$extra$en {
	_Translations$pages$otpVerification$extra$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$otpVerification$extra$codeResend$hi codeResend = _Translations$pages$otpVerification$extra$codeResend$hi._(_root);
}

// Path: pages.resetPassword.extra
class _Translations$pages$resetPassword$extra$hi implements Translations$pages$resetPassword$extra$en {
	_Translations$pages$resetPassword$extra$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$resetPassword$extra$dialog$hi dialog = _Translations$pages$resetPassword$extra$dialog$hi._(_root);
}

// Path: pages.signUp.extra
class _Translations$pages$signUp$extra$hi implements Translations$pages$signUp$extra$en {
	_Translations$pages$signUp$extra$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override TextSpan signInNavigator({required InlineSpanBuilder signIn}) => TextSpan(children: [
		const TextSpan(text: 'खाता है? '),
		signIn(_root.action.signIn),
	]);
}

// Path: pages.welcome.extra
class _Translations$pages$welcome$extra$hi implements Translations$pages$welcome$extra$en {
	_Translations$pages$welcome$extra$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get landlordTag => 'अपनी संपत्तियों का प्रबंधन करें';
	@override String get tenantTag => 'अपने किराये खाते में लॉग इन करें';
}

// Path: pages.contactUs.extra
class _Translations$pages$contactUs$extra$hi implements Translations$pages$contactUs$extra$en {
	_Translations$pages$contactUs$extra$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get messageHint => 'संदेश...';
}

// Path: pages.cancelRenting.form
class _Translations$pages$cancelRenting$form$hi implements Translations$pages$cancelRenting$form$en {
	_Translations$pages$cancelRenting$form$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$cancelRenting$form$reason$hi reason = _Translations$pages$cancelRenting$form$reason$hi._(_root);
}

// Path: pages.offlinePayment.form
class _Translations$pages$offlinePayment$form$hi implements Translations$pages$offlinePayment$form$en {
	_Translations$pages$offlinePayment$form$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$offlinePayment$form$paymentNote$hi paymentNote = _Translations$pages$offlinePayment$form$paymentNote$hi._(_root);
}

// Path: pages.offlinePayment.extra
class _Translations$pages$offlinePayment$extra$hi implements Translations$pages$offlinePayment$extra$en {
	_Translations$pages$offlinePayment$extra$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override TextSpan payAmount({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'भुगतान राशि: '),
		amount,
	]);
	@override String get accountHolderName => 'खाताधारक का नाम';
	@override String get accountNumber => 'खाता संख्या';
	@override String get swiftCode => 'स्विफ्ट कोड';
	@override String get branch => 'शाखा';
	@override TextSpan fileTypeHint({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [
		const TextSpan(text: 'केवल '),
		fileType('JPG, PNG,PDF'),
		const TextSpan(text: ' या '),
		fileType('DOC'),
		const TextSpan(text: ' प्रारूप फ़ाइलें चुनें। फ़ाइल का आकार '),
		fileSize('2000 KB'),
	]);
}

// Path: pages.paymentStatus.success
class _Translations$pages$paymentStatus$success$hi implements Translations$pages$paymentStatus$success$en {
	_Translations$pages$paymentStatus$success$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'चालान देखें';
	@override String get title => _root.common.thankYou;
	@override String get description => 'हम भुगतान की समीक्षा करेंगे और 24 घंटे के भीतर इसे मंजूरी देंगे।';
}

// Path: pages.paymentStatus.fail
class _Translations$pages$paymentStatus$fail$hi implements Translations$pages$paymentStatus$fail$en {
	_Translations$pages$paymentStatus$fail$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'पुनः प्रयास करें';
	@override String get title => 'ओह! भुगतान विफल';
	@override String get description => 'कुछ तकनीकी त्रुटि के कारण आपका लेन-देन विफल हो गया है।';
}

// Path: pages.propertyDetails.extra
class _Translations$pages$propertyDetails$extra$hi implements Translations$pages$propertyDetails$extra$en {
	_Translations$pages$propertyDetails$extra$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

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
		const TextSpan(text: 'विशेषताएं '),
		fa('(सुविधाएं और आराम'),
	]);
	@override String get selectRentalPeriod => 'किराया अवधि चुनें';
	@override String get writeAReview => '+ एक समीक्षा लिखें';
}

// Path: pages.search.extra
class _Translations$pages$search$extra$hi implements Translations$pages$search$extra$en {
	_Translations$pages$search$extra$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get hint => 'प्लॉट, फ्लैट, कमरे खोजें...';
	@override String get noRecentSearch => 'आपके पास कोई हालिया खोज नहीं है।';
}

// Path: pages.subscriptionPlan.extra
class _Translations$pages$subscriptionPlan$extra$hi implements Translations$pages$subscriptionPlan$extra$en {
	_Translations$pages$subscriptionPlan$extra$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get subscriptionPaymentSuccess => 'सदस्यता भुगतान सफलतापूर्वक हो गया।\nअब आप सदस्यता ली गई सुविधाओं का उपयोग कर सकते हैं।';
}

// Path: pages.onboard.onboardData.data1
class _Translations$pages$onboard$onboardData$data1$hi implements Translations$pages$onboard$onboardData$data1$en {
	_Translations$pages$onboard$onboardData$data1$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'अपनी संपत्ति खोजें';
	@override String get description => 'हमने आपके जीवन के अनुकूल जगह ढूंढना आसान बना दिया है - चाहे वह एक कमरा हो, एक अपार्टमेंट हो, या एक घर हो।';
}

// Path: pages.onboard.onboardData.data2
class _Translations$pages$onboard$onboardData$data2$hi implements Translations$pages$onboard$onboardData$data2$en {
	_Translations$pages$onboard$onboardData$data2$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'शहर में अपार्टमेंट';
	@override String get description => 'हम आपके लिए समय बचाते हैं, परफेक्ट प्रॉपर्टी के खत्म होने से पहले ही उसका मिलान आपसे कर देते हैं ताकि आप अपने नए घर का आनंद ले सकें, या अपनी संपत्ति मुफ्त में सूचीबद्ध कर सकें।';
}

// Path: pages.onboard.onboardData.data3
class _Translations$pages$onboard$onboardData$data3$hi implements Translations$pages$onboard$onboardData$data3$en {
	_Translations$pages$onboard$onboardData$data3$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'आपका आरामदायक घर';
	@override String get description => 'यदि आप रहने के लिए जगह ढूंढ रहे हैं, तो किराए के लिए हमारे घरों पर एक नज़र डालें। हमारे पास पूरे देश में आपके लिए चुनने के लिए घरों की एक विस्तृत श्रृंखला है।';
}

// Path: pages.otpVerification.extra.codeResend
class _Translations$pages$otpVerification$extra$codeResend$hi implements Translations$pages$otpVerification$extra$codeResend$en {
	_Translations$pages$otpVerification$extra$codeResend$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String codeSendIn({required Object minutes, required Object seconds}) => 'कोड ${minutes}:${seconds} में भेजें';
	@override TextSpan resendCode({required InlineSpanBuilder resendCode}) => TextSpan(children: [
		const TextSpan(text: ' '),
		resendCode('कोड दोबारा भेजें'),
		const TextSpan(text: ' '),
	]);
}

// Path: pages.resetPassword.extra.dialog
class _Translations$pages$resetPassword$extra$dialog$hi implements Translations$pages$resetPassword$extra$dialog$en {
	_Translations$pages$resetPassword$extra$dialog$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'सफलतापूर्वक बदल गया!';
	@override String get subtitle => 'अपने नए पासवर्ड के साथ साइन इन करें।\n आपको साइन इन पर रीडायरेक्ट कर रहा है...';
}

// Path: pages.cancelRenting.form.reason
class _Translations$pages$cancelRenting$form$reason$hi implements Translations$pages$cancelRenting$form$reason$en {
	_Translations$pages$cancelRenting$form$reason$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get hint => 'कारण लिखें';
	@override late final _Translations$pages$cancelRenting$form$reason$errors$hi errors = _Translations$pages$cancelRenting$form$reason$errors$hi._(_root);
}

// Path: pages.offlinePayment.form.paymentNote
class _Translations$pages$offlinePayment$form$paymentNote$hi implements Translations$pages$offlinePayment$form$paymentNote$en {
	_Translations$pages$offlinePayment$form$paymentNote$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get label => 'भुगतान नोट (${_root.common.optional})';
	@override String get hint => 'कुछ पाठ दर्ज करें...';
}

// Path: pages.cancelRenting.form.reason.errors
class _Translations$pages$cancelRenting$form$reason$errors$hi implements Translations$pages$cancelRenting$form$reason$errors$en {
	_Translations$pages$cancelRenting$form$reason$errors$hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया किराया रद्द करने का कारण दर्ज करें';
}

/// The flat map containing all translations for locale <hi>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsHi {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.profile' => 'प्रोफ़ाइल',
			'common.language' => 'भाषा',
			'common.subscriptionPlan' => 'सदस्यता योजना',
			'common.contactUs' => 'हमसे संपर्क करें',
			'common.termsAndConditions' => 'नियम और शर्तें',
			'common.aboutUs' => 'हमारे बारे में',
			'common.logout' => 'लॉग आउट',
			'common.editProfile' => 'प्रोफ़ाइल संपादित करें',
			'common.fullName' => 'पूरा नाम',
			'common.email' => 'ईमेल',
			'common.mobileNumber' => 'मोबाइल नंबर',
			'common.address' => 'पता',
			'common.postalCode' => 'पिन कोड',
			'common.city' => 'शहर',
			'common.country' => 'देश',
			'common.state' => 'राज्य',
			'common.password' => 'पासवर्ड',
			'common.forgotPassword' => 'पासवर्ड भूल गए',
			'common.tenant' => 'किरायेदार',
			'common.landlord' => 'मकान मालिक',
			'common.cancelRenting' => 'किराया रद्द करें',
			'common.startDate' => 'प्रारंभ तिथि',
			'common.endDate' => 'समाप्ति तिथि',
			'common.fromDate' => 'से तारीख',
			'common.toDate' => 'तक तारीख',
			'common.online' => 'ऑनलाइन',
			'common.bankList' => 'बैंक सूची',
			'common.withdrawMethod' => 'निकासी विधि',
			'common.uploadPaymentReceipt' => 'भुगतान रसीद अपलोड करें',
			'common.offlinePaymentNote' => ({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [ const TextSpan(text: 'नोट: '), note('भुगतान के लिए व्यवस्थापक द्वारा मैन्युअल स्वीकृति की आवश्यकता है'), const TextSpan(text: ' '), duraion('24~48 घंटे के भीतर।'), ]), 
			'common.reviews' => 'समीक्षाएं',
			'common.description' => 'विवरण',
			'common.about' => 'के बारे में',
			'common.propertyTypes' => 'संपत्ति के प्रकार',
			'common.features' => 'विशेषताएं',
			'common.floorPlans' => 'फ़्लोर प्लान',
			'common.buildingDetails' => 'भवन विवरण',
			'common.buildingName' => 'भवन का नाम',
			'common.propertyAddress' => 'संपत्ति का पता',
			'common.completionYear' => 'पूरा होने का वर्ष',
			'common.lotNumber' => 'लॉट संख्या',
			'common.residentialType' => 'आवासीय प्रकार',
			'common.furnishings' => 'फर्नीचर',
			'common.floorRange' => 'फ़्लोर रेंज',
			'common.bedrooms' => 'बेडरूम',
			'common.bathrooms' => 'बाथरूम',
			'common.propertySize' => 'संपत्ति का आकार',
			'common.rentalPeriod' => 'किराये की अवधि',
			'common.securityDeposit' => 'सुरक्षा जमा',
			'common.utilityBill' => 'उपयोगिता बिल',
			'common.facilities' => 'सुविधाएँ',
			'common.amenities' => 'आरामदायक वस्तुएं',
			'common.expiringReason' => 'समाप्त होने का कारण',
			'common.tenantDetails' => 'किरायेदार विवरण',
			'common.typeOfTenant' => 'किरायेदार का प्रकार',
			'common.tenantName' => 'किरायेदार का नाम',
			'common.nidPassport' => 'एनआईडी/पासपोर्ट',
			'common.nidPassportId' => '${_root.common.nidPassport} आईडी',
			'common.tenantId' => 'किरायेदार आईडी',
			'common.dateOfBirth' => 'जन्म तिथि',
			'common.gender' => 'लिंग',
			'common.nominee' => 'नामांकित व्यक्ति',
			'common.name' => 'नाम',
			'common.optional' => 'वैकल्पिक',
			'common.nomineeName' => '${_root.common.nominee} ${_root.common.name}',
			'common.nomineeEmail' => '${_root.common.nominee} ${_root.common.email}',
			'common.nomineeMobile.short' => '${_root.common.nominee} मो. नं.',
			'common.nomineeMobile.full' => '${_root.common.nominee} ${_root.common.mobileNumber}',
			'common.emergencyContact' => 'आपातकालीन संपर्क',
			'common.relation' => 'संबंध',
			'common.relationWith' => '${_root.common.relation} के साथ',
			'common.relationWithYou' => '${_root.common.relationWith} आप',
			'common.company' => 'कंपनी',
			'common.companyName' => '${_root.common.company} ${_root.common.name}',
			'common.companySSMNo' => '${_root.common.company} एसएसएम नंबर',
			'common.workplace' => 'कार्यस्थल',
			'common.officePhoneNo' => 'कार्यालय फ़ोन नंबर',
			'common.officeMobileNo' => 'कार्यालय ${_root.common.mobileNumber}',
			'common.vehicle' => 'वाहन',
			'common.vehiclesInfo.plain' => 'वाहन जानकारी',
			'common.vehiclesInfo.optional' => 'वाहन जानकारी (${_root.common.optional})',
			'common.vehiclesType' => '${_root.common.vehicle} प्रकार',
			'common.vehicleRegistrationNo.normal' => 'वाहन पंजीकरण संख्या',
			'common.vehicleRegistrationNo.short' => 'पंजीकरण संख्या',
			'common.vehicleRegistrationNo.alt' => 'प्लेट नंबर',
			'common.vehicleBrand' => '${_root.common.vehicle} ब्रांड',
			'common.rentProperty' => 'संपत्ति किराए पर लें',
			'common.propertyDetails' => 'संपत्ति विवरण',
			'common.propertyId' => 'संपत्ति आईडी',
			'common.propertyType' => 'संपत्ति का प्रकार',
			'common.propertyName' => 'संपत्ति का नाम',
			'common.paymentDetails' => 'भुगतान विवरण',
			'common.monthlyRent' => 'मासिक किराया',
			'common.thisMonthPayment' => 'इस माह का भुगतान',
			'common.totalPaidRent' => 'कुल चुकाया गया किराया',
			'common.dueRent' => 'देय किराया',
			'common.rentStartDate' => 'किराया ${_root.common.startDate}',
			'common.rentEndDate' => 'किराया ${_root.common.endDate}',
			'common.status' => 'स्थिति',
			'common.rentAgreementPdf' => 'किराया समझौता पीडीएफ',
			'common.noFile' => 'कोई फ़ाइल नहीं',
			'common.tenantImageOp' => 'किरायेदार की छवि ${_root.common.optional}',
			'common.addNewVechicle' => 'नए वाहन जोड़ें',
			'common.uploadNidPassport' => 'एनआईडी/पासपोर्ट अपलोड करें',
			'common.nidPassportUploadNote' => 'केवल छवि फ़ाइल प्रकार ही स्वीकार किए जाएंगे। फ़ाइल सीमा 2.5 एमबी तक।',
			'common.search' => 'खोज',
			'common.sortBy' => 'इसके द्वारा क्रमबद्ध करें',
			'common.subscription' => 'सदस्यता',
			'common.downloading' => 'डाउनलोड हो रहा है...',
			'common.downloadSuccess' => 'फ़ाइल सफलतापूर्वक डाउनलोड हो गई!',
			'common.addPropertyBannerTitle' => 'क्या आप अपनी संपत्ति किराए पर देना चाहते हैं?',
			'common.application' => 'आवेदन',
			'common.tenantHasPaidDeposit' => 'किरायेदार ने जमा राशि का भुगतान कर दिया है।',
			'common.askProcessingRentApplication' => 'क्या आप संपत्ति किराए पर लेने के लिए इस अनुरोध को संसाधित करना सुनिश्चित हैं?',
			'common.dateAndTime' => 'दिनांक और समय',
			'common.applicationDetails' => 'आवेदन विवरण',
			'common.depositStatus' => 'जमा स्थिति',
			'common.uploadRentAgreement' => 'किराया समझौता अपलोड करें',
			'common.uploadFilePDF' => 'फ़ाइल अपलोड करें (पीडीएफ)',
			'common.askSelectRentAgreement' => 'कृपया एक समझौता दस्तावेज़ फ़ाइल चुनें।',
			'common.landlordRentAgreementPDF' => 'मकान मालिक किराया समझौता पीडीएफ',
			'common.tenantRentAgreementPDF' => 'किरायेदार किराया समझौता पीडीएफ',
			'common.landlordApplicationApproveNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'नोट: '), note('किरायेदार द्वारा जमा भुगतान करने के बाद ही आवेदन को मंजूरी दें।'), ]), 
			'common.reasonOfRejection' => 'अस्वीकृति का कारण',
			'common.youveRejectedThisApplication' => 'आपने इस आवेदन को अस्वीकार कर दिया है',
			'common.landlordDetails' => 'मकान मालिक विवरण',
			'common.landlordName' => 'मकान मालिक का नाम',
			'common.downloadRentAgreement' => 'किराया समझौता डाउनलोड करें',
			'common.acceptTermsConditions' => ({required InlineSpanBuilder toc}) => TextSpan(children: [ toc('नियम और शर्तें'), const TextSpan(text: ' स्वीकार करें'), ]), 
			'common.tenantAgreementSignNote1' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'नोट: '), note('कृपया समझौता डाउनलोड करें और पढ़ें। कृपया हस्ताक्षरित समझौता मकान मालिक को व्हाट्सएप या ईमेल के माध्यम से भेजें।'), ]), 
			'common.tenantAgreementSignNote2' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'नोट: '), note('किरायेदार द्वारा सुरक्षा, उपयोगिता और एक महीने का अग्रिम किराया भुगतान करने पर मकान मालिक आवेदन को मंजूरी देता है।'), ]), 
			'common.completeRentAgreementPdf' => ({required InlineSpanBuilder complete}) => TextSpan(children: [ const TextSpan(text: 'किराया समझौता (पीडीएफ) '), complete('पूर्ण समझौता'), ]), 
			'common.tenantApplicationDepositNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'नोट: '), note('किरायेदार द्वारा सुरक्षा, उपयोगिता और एक महीने का अग्रिम किराया भुगतान करने पर मकान मालिक आवेदन को मंजूरी देता है।'), ]), 
			'common.whatsapp' => 'व्हाट्सएप',
			'common.applicationList' => 'आवेदन सूची',
			'common.viewDetails' => 'विवरण देखें',
			'common.searchHint' => '${_root.common.search}...',
			'common.home' => 'होम',
			'common.dashboard' => 'डैशबोर्ड',
			'common.tenants' => 'किरायेदार',
			'common.maintenance' => 'रखरखाव',
			'common.maintenanceList' => 'रखरखाव सूची',
			'common.maintenanceReport' => 'रखरखाव रिपोर्ट',
			'common.labor' => 'लेबर',
			'common.applications' => 'आवेदन',
			'common.rentInvitation' => 'किराया आमंत्रण',
			'common.payment' => 'भुगतान',
			'common.rentPayment' => 'किराया भुगतान',
			'common.depositUtilityPayment' => 'जमा और उपयोगिता भुगतान',
			'common.refundRequest' => 'रिफंड अनुरोध',
			'common.withdrawRequest' => 'निकासी अनुरोध',
			'common.myProperty' => 'मेरी संपत्ति',
			'common.myRent' => 'मेरा किराया',
			'common.wishlist' => 'पसंदीदा सूची',
			'common.properties' => 'संपत्ति',
			'common.allProperties' => 'सभी संपत्ति',
			'common.totalPropery' => 'कुल संपत्ति',
			'common.occupied' => 'अधिकृत',
			'common.vacant' => 'खाली',
			'common.accounting' => 'लेखांकन',
			'common.totalIncome' => 'कुल आय',
			'common.totalExpense' => 'कुल व्यय',
			'common.currentBalance' => 'वर्तमान शेष',
			'common.totalWithdrawal' => 'कुल (निकासी)',
			'common.totalProperties' => 'कुल संपत्ति',
			'common.totalTenant' => 'कुल किरायेदार',
			'common.totalRentPaid' => 'कुल चुकाया गया किराया',
			'common.totalRentDue' => 'कुल देय किराया',
			'common.totalApplication' => 'कुल आवेदन',
			'common.pendingApplication' => 'लंबित आवेदन',
			'common.processingApplication' => 'संसाधित हो रहा आवेदन',
			'common.approveApplication' => 'आवेदन स्वीकृत करें',
			'common.rejectApplication' => 'आवेदन अस्वीकार करें',
			'common.maintenanceCost' => 'रखरखाव लागत',
			'common.transactionSummary' => 'लेन-देन का सारांश',
			'common.maintenanceRequest' => 'रखरखाव अनुरोध',
			'common.notifications' => 'सूचनाएं',
			'common.myProperties' => 'मेरी संपत्ति',
			'common.recommendationProperties' => 'सिफारिश की गई संपत्ति',
			'common.laborList' => 'लेबर सूची',
			'common.addLabor' => 'लेबर जोड़ें',
			'common.laborDetails' => 'लेबर विवरण',
			'common.laborSalary' => 'लेबर वेतन',
			'common.editLabor' => 'लेबर संपादित करें',
			'common.addNewLabor' => 'नया लेबर जोड़ें',
			'common.enterAmount' => 'राशि दर्ज करें',
			'common.maintenanceDetails' => 'रखरखाव विवरण',
			'common.laborName' => 'लेबर का नाम',
			'common.comment' => 'टिप्पणी',
			'common.image' => 'छवि',
			'common.complete' => 'पूरा',
			'common.details' => 'विवरण',
			'common.title' => 'शीर्षक',
			'common.date' => 'दिनांक',
			'common.reason' => 'कारण',
			'common.edit' => 'संपादित करें',
			'common.property' => 'संपत्ति',
			'common.completeYourProfile' => 'अपनी प्रोफ़ाइल पूरी करें',
			'common.profileImage' => 'प्रोफ़ाइल छवि',
			'common.imagePickHint' => 'अधिकतम 120x120 पिक्सल आकार के साथ केवल जेपीईजी और पीएनजी छवि।',
			'common.invoiceId' => 'चालान आईडी',
			'common.depositAmount' => 'जमा राशि',
			'common.landlordPhone' => 'मकान मालिक का फ़ोन',
			'common.rentalAdvance' => 'किराया (अग्रिम)',
			'common.totalAmount' => 'कुल राशि',
			'common.rentAmount' => 'किराया राशि',
			'common.adminCharge' => 'व्यवस्थापक शुल्क',
			'common.editAccount' => 'खाता संपादित करें',
			'common.addNewAccount' => 'नया खाता जोड़ें',
			'common.transactionId' => 'लेन-देन आईडी',
			'common.transactionType' => 'लेन-देन का प्रकार',
			'common.requestDate' => 'अनुरोध तिथि',
			'common.amount' => 'राशि',
			'common.fee' => 'शुल्क',
			'common.paymentStatus' => 'भुगतान स्थिति',
			'common.generatedTime' => 'जनरेट किया गया समय',
			'common.systemGeneratedReportHint' => ({required InlineSpan appName}) => TextSpan(children: [ const TextSpan(text: 'यह '), appName, const TextSpan(text: ' की एक सिस्टम जनरेटेड रिपोर्ट है'), ]), 
			'common.withdrawHistory' => 'निकासी इतिहास',
			'common.history' => 'इतिहास',
			'common.withdrawAmount' => 'निकासी राशि',
			'common.availableBalance' => 'उपलब्ध शेष',
			'common.withdrawCharge' => 'निकासी शुल्क',
			'common.paymentMethod' => 'भुगतान विधि',
			'common.requestSendSuccess' => 'अनुरोध सफलतापूर्वक भेजा गया!',
			'common.paymentReceiptSubmitSuccess' => 'भुगतान रसीद सफलतापूर्वक जमा की गई।',
			'common.refundReason' => 'रिफंड का कारण',
			'common.note' => 'नोट',
			'common.refundReceiveSuccess' => 'रिफंड सफलतापूर्वक प्राप्त हुआ।',
			'common.downloadPaymentReceipt' => 'भुगतान रसीद डाउनलोड करें',
			'common.invoice' => 'चालान',
			'common.selectPropertyToSeeInvoice' => 'चालान संख्या देखने के लिए संपत्ति का चयन करें...',
			'common.bankAccName' => 'बैंक खाता नाम',
			'common.bankName' => 'बैंक का नाम',
			'common.bankAccNum' => 'बैंक खाता संख्या',
			'common.thankYou' => 'धन्यवाद!',
			'common.basicInfo' => 'मूल जानकारी',
			'common.descriptionPricing' => 'विवरण और मूल्य निर्धारण',
			'common.contact' => 'संपर्क',
			'common.photos' => 'तस्वीरें',
			'common.successfullySubmitted' => 'सफलतापूर्वक जमा किया गया!',
			'common.editProperty' => 'संपत्ति संपादित करें',
			'common.addNewProperty' => 'नई संपत्ति जोड़ें',
			'common.propertyManageRequestSuccess' => 'आपका विज्ञापन समीक्षा के लिए जमा कर दिया गया है।',
			'common.postAnotherProperty' => 'एक और संपत्ति पोस्ट करें',
			'common.browseYourProperty' => 'अपनी संपत्ति ब्राउज़ करें',
			'common.stepIndicator' => ({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [ const TextSpan(text: 'चरण '), step, const TextSpan(text: ' में से '), totalSteps, ]), 
			'common.whatWouldYouLikeToPost' => 'आप क्या पोस्ट करना चाहेंगे?',
			'common.category' => 'श्रेणी',
			'common.invalidCategory' => 'अमान्य श्रेणी',
			'common.unitNumber' => 'यूनिट संख्या',
			'common.sqft' => 'वर्ग फुट',
			'common.propertySizeMustBeGreaterThan0' => 'संपत्ति का आकार शून्य से अधिक होना चाहिए',
			'common.whatAreTheFacility' => 'सुविधाएं क्या हैं?',
			'common.whatAreTheAmenity' => 'आरामदायक वस्तुएं क्या हैं?',
			'common.parkingLot' => 'पार्किंग स्थल',
			'common.houseType' => 'घर का प्रकार',
			'common.value' => 'मूल्य',
			'common.unitLotSize' => 'यूनिट / लॉट का आकार',
			'common.landSize' => 'जमीन का आकार',
			'common.acres' => 'एकड़',
			'common.roomSize' => 'कमरे का आकार',
			'common.askTenantPreference' => 'आपकी किरायेदार प्राथमिकता क्या है?',
			'common.couple' => 'युगल',
			'common.describeTheProperty' => ({required String propertyType}) => '${propertyType} का वर्णन करें',
			'common.adTitle' => 'विज्ञापन शीर्षक',
			'common.minimumRentalPeriod' => 'न्यूनतम किराये की अवधि',
			'common.whatsappNumber' => '${_root.common.whatsapp} नंबर',
			'common.hideOrDisplayEmail' => 'ईमेल पता छिपाएं या प्रदर्शित करें',
			'common.thankYouForPostingProperty' => ({required String appName}) => '${appName} पर पोस्ट करने के लिए धन्यवाद!',
			'common.propertyList' => 'संपत्ति सूची',
			'common.newInviteRent' => 'नया किराया आमंत्रण',
			'common.rentAgreement' => 'किराया समझौता',
			'common.rentDetails' => 'किराया विवरण',
			'common.landlordRentInvitationPendingNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'नोट: '), note('कृपया किरायेदार द्वारा आमंत्रण स्वीकार करने की प्रतीक्षा करें।'), ]), 
			'common.rent' => 'किराया',
			'common.editTenant' => 'किरायेदार संपादित करें',
			'common.addNewTenant' => 'नया किरायेदार जोड़ें',
			'common.shareInstallLink' => 'इंस्टॉल लिंक साझा करें',
			'common.tenantList' => 'किरायेदार सूची',
			'common.editMaintenanceRequest' => 'रखरखाव अनुरोध संपादित करें',
			'common.addNewMaintenance' => 'नया रखरखाव जोड़ें',
			'common.landlordId' => 'मकान मालिक आईडी',
			'common.tenantAgrementUnderReviewNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'नोट '), note('आपका समझौता समीक्षाधीन है। कृपया मकान मालिक द्वारा आपके किराये को स्वीकृत करने तक प्रतीक्षा करें।'), ]), 
			'common.editReview' => 'समीक्षा संपादित करें',
			'common.writeAReview' => 'एक समीक्षा लिखें',
			'common.selectRating' => 'रेटिंग चुनें',
			'common.enterYourOpinion' => 'अपनी राय दर्ज करें',
			'common.askToEnterReviewMsg' => 'कृपया एक समीक्षा संदेश दर्ज करें',
			'common.pressBackAgainToExit' => 'बाहर निकलने के लिए फिर से बैक दबाएं।',
			'common.selectPaymentMethod' => 'भुगतान विधि चुनें',
			'common.filter' => 'फ़िल्टर',
			'common.perMonth' => '/1 महीना',
			'common.searchHintWithAppName' => ({required String appName}) => '${appName} में कुछ भी खोजें...',
			'common.propertyInfo' => 'संपत्ति जानकारी',
			'common.units' => 'इकाइयाँ',
			'common.depositPeriod' => 'जमा अवधि',
			'common.facilitiesList' => 'सुविधाओं की सूची',
			'common.facility' => 'सुविधा',
			'common.amenity' => 'आरामदायक वस्तु',
			'common.amenitiesList' => 'आरामदायक वस्तुओं की सूची',
			'common.addNewFacility' => 'नई सुविधा जोड़ें',
			'common.editFacility' => 'सुविधा संपादित करें',
			'common.facilityName' => 'सुविधा का नाम',
			'common.amenityName' => 'आरामदायक वस्तु का नाम',
			'common.addNewAmenity' => 'नई आरामदायक वस्तु जोड़ें',
			'common.editAmenity' => 'आरामदायक वस्तु संपादित करें',
			'common.family' => 'परिवार',
			'common.lateFee' => 'विलंब शुल्क',
			'common.lateFeeAfterDays' => '${_root.common.lateFee} के बाद (दिन)',
			'common.propertyPricing' => ({required String propertyType}) => '${propertyType} मूल्य निर्धारण',
			'common.thankYouSoMuchYouHaveJustPublishedYourProperty' => 'बहुत-बहुत धन्यवाद आपने अभी अपनी संपत्ति प्रकाशित की है',
			'common.titleAndDescription' => 'शीर्षक और विवरण',
			'common.rentPricing' => 'किराया मूल्य निर्धारण',
			'common.step' => 'चरण',
			'common.of' => 'का',
			'common.pricing' => 'मूल्य निर्धारण',
			'common.sameRentForAllUnit' => 'सभी यूनिट के लिए समान किराया',
			'common.unit' => 'यूनिट',
			'common.pleaseSelectAnUnitFirst' => 'कृपया पहले एक यूनिट चुनें।',
			'common.saleAmount' => 'बिक्री राशि',
			'common.selectCategory' => 'एक श्रेणी चुनें',
			'common.pleaseSelectACategory' => 'कृपया एक श्रेणी चुनें',
			'common.pleaseEnterAdTitle' => 'कृपया विज्ञापन शीर्षक दर्ज करें',
			'common.addCoverPhoto' => 'कवर फोटो जोड़ें',
			'common.findAProperty' => 'एक संपत्ति खोजें',
			'common.categories' => 'श्रेणियाँ',
			'common.recmmendedProperties' => 'सिफारिश की गई संपत्ति',
			'common.recentSearch' => 'हाल की खोज',
			'common.pleaseEnterYourAccountNumber' => 'कृपया अपना खाता संख्या दर्ज करें।',
			'common.pleaseSelectALanguageToContinue' => 'जारी रखने के लिए कृपया एक भाषा चुनें।',
			'common.subscribe' => 'सदस्यता लें',
			'common.noFacilitiesFound' => 'कोई सुविधा नहीं मिली!',
			'common.invalidLaborDetailsPleaseTryAgain' => 'अमान्य लेबर विवरण, कृपया पुनः प्रयास करें',
			'common.maintenanceWork' => 'रखरखाव कार्य',
			'common.selectLabor' => 'लेबर चुनें',
			'common.enterMaintenanceCost' => 'रखरखाव लागत दर्ज करें',
			'common.pleaseEnterMaintenanceCost' => 'कृपया रखरखाव लागत दर्ज करें',
			'common.writeComment' => 'टिप्पणी लिखें',
			'common.maintenancePending' => 'रखरखाव लंबित',
			'common.yourEarnings' => 'आपकी कमाई',
			'common.totalPaid' => 'कुल भुगतान किया गया',
			'common.linkANewBankAccount' => 'एक नया बैंक खाता लिंक करें',
			'common.payoutRequest' => 'भुगतान अनुरोध',
			'exceptions.somethingWentWrong' => 'कुछ गलत हो गया, कृपया पुनः प्रयास करें',
			'exceptions.noNidPassport' => 'कोई एनआईडी/पासपोर्ट छवि प्रदान नहीं की गई।',
			'exceptions.noRentPropertyFound' => 'इस किरायेदार के लिए कोई किराए की संपत्ति नहीं मिली।',
			'exceptions.noPropertyFoundWithKeyWord' => 'कोई संपत्ति नहीं मिली!\nकृपया अलग कीवर्ड के साथ प्रयास करें',
			'exceptions.noSubscriptionFoundRefreshPage' => 'कोई सदस्यता योजना नहीं मिली!\nकृपया पेज को रीफ़्रेश करें और पुनः प्रयास करें।',
			'exceptions.invalidApiDataRefreshPage' => ({required String dataType}) => 'अमान्य ${dataType} जानकारी! कृपया पेज को रीफ़्रेश करें और पुनः प्रयास करें।',
			'exceptions.invalidDownloadUrl' => 'अमान्य डाउनलोड यूआरएल!',
			'exceptions.failedToSaveFile' => ({required String error}) => 'फ़ाइल सहेजने में विफल रहा! ${error}',
			'exceptions.errorOpeningFile' => ({required String error}) => 'फ़ाइल खोलने में त्रुटि! ${error}',
			'exceptions.noVehicleInfoProvided' => 'कोई वाहन जानकारी प्रदान नहीं की गई।',
			'exceptions.yourApplicationRejected' => 'आपका आवेदन अस्वीकार कर दिया गया है',
			'exceptions.noApplicationFoundHint.template' => ({required String subject}) => 'कोई आवेदन नहीं मिला!\n${subject} उपलब्ध होने पर यहाँ प्रदर्शित किया जाएगा।',
			'exceptions.noApplicationFoundHint.subjects.tenant' => 'आपका आवेदन',
			'exceptions.noApplicationFoundHint.subjects.landlord' => 'किरायेदार का आवेदन',
			'exceptions.noPropertyFoundHint.landlordHome' => 'कोई संपत्ति नहीं मिली!\nकृपया यहां देखने के लिए एक संपत्ति जोड़ने का प्रयास करें।',
			'exceptions.noPropertyFoundHint.tenantRecommended' => 'कोई सिफारिश की गई संपत्ति नहीं मिली\nकृपया बाद में पुनः प्रयास करें।',
			'exceptions.noPropertyFoundHint.tenantAllProperty' => 'संपत्ति उपलब्ध नहीं है\nकृपया बाद में पुनः प्रयास करें।',
			'exceptions.noImageProvided' => 'कोई छवि प्रदान नहीं की गई',
			'exceptions.noStatusMaintenantFound.landlord' => ({required Object status}) => 'कोई ${status} रखरखाव नहीं मिला।',
			'exceptions.noStatusMaintenantFound.tenant' => 'कोई रखरखाव नहीं मिला! आप यहां देखने के लिए रखरखाव अनुरोध बना सकते हैं।',
			'exceptions.noDepositFound' => 'कोई सुरक्षा जमा नहीं मिली!\nउपलब्ध होने पर कृपया सुरक्षा जमा देखें',
			'exceptions.noRentPaymentFound' => 'कोई किराया भुगतान नहीं मिला!\nउपलब्ध होने पर कृपया किराया भुगतान देखें',
			'exceptions.transactionSummaryApiException' => 'लेन-देन का सारांश प्राप्त करने में विफल।',
			'exceptions.noWithdrawRequestFound' => 'कोई अनुरोध नहीं मिला!\nयहां देखने के लिए कृपया एक निकासी अनुरोध बनाने का प्रयास करें।',
			'exceptions.withdrawRequestNotApproved' => 'यह निकासी अनुरोध स्वीकृत नहीं हुआ है!.',
			'exceptions.nonZeroError' => 'कृपया शून्य से अधिक एक वैध राशि दर्ज करें।',
			'exceptions.minAmountError' => ({required String minValue}) => 'राशि कम से कम ${minValue} होनी चाहिए।',
			'exceptions.maxAmountError' => ({required String maxValue}) => 'राशि ${maxValue} से अधिक नहीं होनी चाहिए।',
			'exceptions.selectPaymentMethodHint' => 'कृपया पहले एक भुगतान विधि चुनें।',
			'exceptions.noStatusRefundReqFound.landlord' => ({required Object status}) => 'कोई ${status} रिफंड अनुरोध नहीं मिला!\nउपलब्ध होने पर आप यहां रिफंड अनुरोध देख सकते हैं।',
			'exceptions.noStatusRefundReqFound.tenant' => 'कोई रिफंड अनुरोध नहीं मिला!\nआप यहां देखने के लिए रिफंड अनुरोध बना सकते हैं।',
			'exceptions.refundRequestHint.inTenantList' => 'किरायेदार रिफंड को तब मंजूरी देगा जब उसे पैसे वापस मिल जाएंगे',
			'exceptions.refundRequestHint.tenantReqSuccess' => 'हम रिफंड अनुरोध की समीक्षा करेंगे और 24 घंटे के भीतर इसे मंजूरी देंगे।',
			'exceptions.oneToTenRequiredField' => ({required String value}) => 'कृपया ${value} की संख्या चुनें',
			'exceptions.invalidDateRange' => 'अमान्य तिथि सीमा।',
			'exceptions.valueMustBeGreaterThanZero' => ({required String value}) => '${value} शून्य से अधिक होना चाहिए।',
			'exceptions.editProperty.rentalChange' => 'किराये की संपत्ति बदल रही है। यह केवल अगले महीने के किराये के भुगतान के लिए वैध (प्रभावी) होना चाहिए।',
			'exceptions.editProperty.deleteOnRent' => 'आपकी संपत्ति पहले से ही किरायेदार द्वारा किराए पर ली गई है। किरायेदार को पहले हटाए बिना इसे हटाया नहीं जा सकता',
			'exceptions.editProperty.alreayRented' => 'यह संपत्ति पहले से ही किराए पर ली गई है। कृपया बाद में पुनः प्रयास करें।\nया आप अधिक जानकारी के लिए मकान मालिक से संपर्क कर सकते हैं।',
			'exceptions.rentInvitation.landlordNoRentInvitation' => 'कोई किराया आमंत्रण नहीं मिला!\nयहां देखने के लिए कृपया एक किराया आमंत्रण बनाने का प्रयास करें।',
			'exceptions.rentInvitation.tenantNoRentInvitation' => 'कोई किराया आमंत्रण नहीं मिला!\nउपलब्ध होने पर आप यहां किराया आमंत्रण देख सकते हैं।',
			'exceptions.notenantFoundList' => 'कोई किरायेदार नहीं!\nयहां देखने के लिए कृपया एक किरायेदार जोड़ने का प्रयास करें।',
			'exceptions.noFeaturesProvided' => 'कोई सुविधाएँ प्रदान नहीं की गईं।',
			'exceptions.noNotificationFound' => 'कोई सूचना उपलब्ध नहीं है।\nउपलब्ध होने पर आप यहां अपनी सूचना देख सकते हैं।',
			'exceptions.noFacilitiesFound' => 'कोई सुविधा नहीं मिली।',
			'exceptions.noAmenitiesFound' => 'कोई आरामदायक वस्तु नहीं मिली!',
			'exceptions.noLaborFound' => 'कोई लेबर नहीं मिला\nकृपया बाद में पुनः प्रयास करें।',
			'exceptions.areYouSureYouWantToRemoveThisUnit' => 'क्या आप वाकई इस यूनिट को हटाना चाहते हैं?',
			'prompt.logout.title' => _root.common.logout,
			'prompt.logout.message' => 'क्या आप लॉग आउट करना सुनिश्चित हैं?',
			'prompt.application.rejectTitle' => 'आप इस आवेदन को क्यों अस्वीकार कर रहे हैं?',
			'prompt.application.applicationSent.successfully' => 'आवेदन सफलतापूर्वक भेजा गया!',
			'prompt.application.applicationSent.sucessDescription' => 'आप इस आवेदन को अपनी आवेदन सूची में देख सकते हैं',
			'prompt.labor.delete.title' => 'लेबर हटाएँ?',
			'prompt.labor.delete.description' => 'क्या आप वाकई इस लेबर को हटाना सुनिश्चित हैं?',
			'prompt.maintenanceRequest.rejectTitle' => 'यह अनुरोध क्यों अस्वीकार किया जा रहा है?',
			'prompt.maintenanceRequest.processTitle' => 'क्या आप इस रखरखाव अनुरोध को संसाधित करना सुनिश्चित हैं?',
			'prompt.maintenanceRequest.completeTitle' => 'काम पूरा हो गया?',
			'prompt.withdrawMethod.deleteTitle' => 'निकासी विधि हटाएँ?',
			'prompt.withdrawMethod.deleteDescription' => 'क्या आप वाकई इस निकासी विधि को हटाना सुनिश्चित हैं?',
			'prompt.unsavedChanges.title' => 'क्या आप वापस जाना सुनिश्चित हैं?',
			'prompt.unsavedChanges.message' => 'बदले गए फ़ील्ड सहेजे नहीं जाएंगे!',
			'prompt.property.delete.title' => 'संपत्ति हटाएँ?',
			'prompt.property.delete.message' => 'क्या आप वाकई इस संपत्ति को हटाना सुनिश्चित हैं?',
			'prompt.rentInvitation.landlordApprove.title' => 'क्या आप इस किराये को स्वीकृत करना सुनिश्चित हैं?',
			'prompt.rentInvitation.landlordApprove.description' => 'सुनिश्चित करें कि आपने किरायेदार द्वारा हस्ताक्षरित समझौते की समीक्षा कर ली है।',
			'prompt.rentInvitation.tenantAccept.title' => 'क्या आप इस आमंत्रण को स्वीकार करना सुनिश्चित हैं?',
			'prompt.rentInvitation.tenantAccept.description' => 'सुनिश्चित करें कि आपने समझौते की पीडीएफ फ़ाइल डाउनलोड कर ली है!',
			'prompt.sessionExpired.title' => 'सत्र समाप्त हो गया',
			'prompt.sessionExpired.message' => 'आपका सत्र समाप्त हो गया है। कृपया फिर से साइन इन करें',
			'prompt.sessionExpired.action' => 'साइन इन करें',
			'prompt.noInternet.title' => 'कोई इंटरनेट कनेक्शन नहीं',
			'prompt.noInternet.message' => 'कृपया अपना वाई-फाई मोबाइल नेटवर्क कनेक्शन जांचें और पुनः प्रयास करें',
			'prompt.noInternet.action' => 'पुनः प्रयास करें',
			'prompt.permissionHandler.title' => 'अनुमति आवश्यक है!',
			'prompt.permissionHandler.message' => 'आपको ऐप सेटिंग्स में अनुमतियां देनी होंगी। क्या आप अब सेटिंग्स खोलना चाहेंगे?',
			'prompt.imagePicker.title' => 'विकल्प चुनें',
			'prompt.imagePicker.gallery' => 'गैलरी',
			'prompt.imagePicker.camera' => 'कैमरा',
			'prompt.verificationDialog.title' => 'अपना ईमेल सत्यापित करें',
			'prompt.verificationDialog.message' => 'हमने एक सत्यापन कोड ईमेल भेजा है',
			'prompt.verificationDialog.messageWithEmail' => ({required String? email}) => '${_root.prompt.verificationDialog.message} ${email} पर',
			'prompt.notification.clearTitle' => 'सूचनाएं साफ़ करें?',
			'prompt.notification.clearMessage' => 'क्या आप वाकई सभी सूचनाएं साफ़ करना सुनिश्चित हैं?',
			'prompt.genericDeletePrompt.title' => ({required String item}) => 'क्या आप इस ${item} को हटाना चाहते हैं',
			'prompt.subscriptionModal.title' => 'सदस्यता समाप्त हो गई!',
			'prompt.subscriptionModal.message' => 'जारी रखने के लिए कृपया सदस्यता लें।',
			'form.fullName.label' => _root.common.fullName,
			'form.fullName.hint' => '${_root.common.fullName} दर्ज करें',
			'form.fullName.errors.required' => 'कृपया अपना ${_root.common.fullName} दर्ज करें',
			'form.email.label' => _root.common.email,
			'form.email.hint' => 'अपना ${_root.common.email} दर्ज करें',
			'form.email.errors.required' => 'कृपया अपना ${_root.common.email} पता दर्ज करें',
			'form.email.errors.invalid' => '⦸ अमान्य ईमेल, कृपया पुनः प्रयास करें',
			'form.password.label' => _root.common.password,
			'form.password.hint' => '* * * * * * * *',
			'form.password.errors.required' => 'कृपया अपना ${_root.common.password} दर्ज करें',
			'form.password.errors.minLength' => ({required Object count}) => 'पासवर्ड कम से कम ${count} वर्णों का होना चाहिए!',
			'form.confirmPassword.label' => '${_root.common.password} की पुष्टि करें',
			'form.confirmPassword.hint' => '* * * * * * * *',
			'form.confirmPassword.errors.required' => 'कृपया अपना ${_root.common.password} दर्ज करें',
			'form.confirmPassword.errors.notMatched' => 'पासवर्ड की पुष्टि मेल नहीं खाती!',
			'form.mobileNumber.label' => _root.common.mobileNumber,
			'form.mobileNumber.hint' => '(+60) 555-0123',
			'form.mobileNumber.errors.required' => 'कृपया अपना ${_root.common.mobileNumber} दर्ज करें',
			'form.address1.label' => '${_root.common.address} 1',
			'form.address1.hint' => 'मकान संख्या और गली का नाम',
			'form.address1.errors.required' => 'कृपया अपना ${_root.form.address1.label} दर्ज करें',
			'form.address2.label' => '${_root.common.address} 2',
			'form.address2.hint' => 'अपार्टमेंट, सुइट, यूनिट, आदि',
			'form.address2.errors.required' => 'कृपया अपना ${_root.form.address2.label} दर्ज करें',
			'form.postalCode.label' => _root.common.postalCode,
			'form.postalCode.hint' => '${_root.common.postalCode} दर्ज करें',
			'form.postalCode.errors.required' => 'कृपया अपना ${_root.common.postalCode} दर्ज करें',
			'form.city.label' => _root.common.city,
			'form.city.hint' => '${_root.common.city} नाम दर्ज करें।',
			'form.city.errors.required' => 'कृपया अपना ${_root.common.city} नाम दर्ज करें।',
			'form.state.label' => _root.common.state,
			'form.state.hint' => '${_root.common.state} नाम दर्ज करें।',
			'form.state.errors.required' => 'कृपया अपना ${_root.common.state} नाम दर्ज करें।',
			'form.country.label' => _root.common.country,
			'form.country.hint' => '${_root.common.country} चुनें।',
			'form.country.errors.required' => 'कृपया अपना ${_root.common.country} चुनें',
			'form.otp.errors.required' => 'कृपया ओटीपी दर्ज करें।',
			'form.otp.errors.invalid' => 'कृपया सही ओटीपी दर्ज करें।',
			'form.title.label' => 'शीर्षक',
			'form.title.hint' => 'शीर्षक दर्ज करें',
			'form.title.errors.required' => 'कृपया शीर्षक दर्ज करें',
			'form.date.label' => ({required String label}) => '${label}',
			'form.date.hint' => ({required String label}) => '${_root.form.date.label(label: label)} चुनें',
			'form.date.errors.required' => ({required String label}) => 'कृपया ${_root.form.date.label(label: label)} चुनें',
			'form.reason.label' => 'कारण',
			'form.reason.hint' => 'कारण दर्ज करें',
			'form.reason.errors.required' => 'कृपया कारण दर्ज करें',
			'form.withdrawMethod.label' => _root.common.withdrawMethod,
			'form.withdrawMethod.hint' => '${_root.common.withdrawMethod} चुनें',
			'form.withdrawMethod.errors.required' => 'कृपया ${_root.common.withdrawMethod} चुनें',
			'form.fileField.label' => ({required String label}) => '${label}',
			'form.fileField.hint' => ({required String label}) => '${label} अपलोड करें',
			'form.fileField.errors.required' => ({required String label}) => 'कृपया ${label} चुनें',
			'form.note.label' => ({required String note}) => '${note}',
			'form.note.hint' => ({required String note}) => '${_root.form.note.label(note: note)} दर्ज करें',
			'form.note.errors.required' => ({required String note}) => 'कृपया ${_root.form.note.label(note: note)} दर्ज करें',
			'form.gender.label' => _root.common.gender,
			'form.gender.hint' => '${_root.common.gender} चुनें',
			'form.gender.errors.required' => 'कृपया ${_root.common.gender} चुनें',
			'form.anyField.label' => ({required String label}) => '${label}',
			'form.anyField.hint' => ({required String label}) => '${_root.form.anyField.label(label: label)} दर्ज करें',
			'form.anyField.errors.required' => ({required String label}) => 'कृपया ${_root.form.anyField.label(label: label)} दर्ज करें',
			'form.anyField.errors.invalid' => ({required String label}) => 'कृपया वैध ${_root.form.anyField.label(label: label)} दर्ज करें',
			'form.anyDropdown.label' => ({required String label}) => '${label}',
			'form.anyDropdown.hint' => ({required String label}) => '${_root.form.anyDropdown.label(label: label)} चुनें',
			'form.anyDropdown.errors.required' => ({required String label}) => 'कृपया ${_root.form.anyDropdown.label(label: label)} चुनें',
			'form.anyDropdown.errors.invalid' => ({required String label}) => 'कृपया वैध ${_root.form.anyDropdown.label(label: label)} चुनें',
			'action.next' => 'अगला',
			'action.getStarted' => 'शुरू करें',
			'action.skip' => 'छोड़ें',
			'action.select' => 'चुनें',
			'action.save' => 'सहेजें',
			'action.signIn' => 'साइन इन करें',
			'action.signUp' => 'साइन अप करें',
			'action.kContinue' => 'जारी रखें',
			'action.clearAll' => 'सभी साफ़ करें',
			'action.cancelRenting' => _root.common.cancelRenting,
			'action.send' => 'भेजें',
			'action.pay' => 'भुगतान करें',
			'action.remove' => 'हटाएं',
			'action.goBack' => 'वापस जाएं',
			'action.buyNow' => 'अभी खरीदें',
			_ => null,
		} ?? switch (path) {
			'action.no' => 'नहीं',
			'action.open' => 'खोलें',
			'action.addProperty' => 'संपत्ति जोड़ें',
			'action.process' => 'संसाधित करें',
			'action.approve' => 'स्वीकृत करें',
			'action.reject' => 'अस्वीकार करें',
			'action.viewRent' => 'किराया देखें',
			'action.openNavigationMenu' => 'नेविगेशन मेनू खोलें',
			'action.seeAll' => 'सभी देखें',
			'action.update' => 'अपडेट करें',
			'action.printTransaction' => 'लेन-देन प्रिंट करें',
			'action.payoutRequest' => 'भुगतान अनुरोध',
			'action.addNew' => '+ नया जोड़ें',
			'action.sendRequest' => 'अनुरोध भेजें',
			'action.print' => 'प्रिंट करें',
			'action.requestForRefund' => 'रिफंड के लिए अनुरोध',
			'action.previous' => 'पिछला',
			'action.delete' => 'हटाएँ',
			'action.applyProperty' => 'संपत्ति के लिए आवेदन करें',
			'action.viewApplication' => 'आवेदन देखें',
			'action.inviteTenant' => 'किरायेदार को आमंत्रित करें',
			'action.inviteRent' => 'किराये के लिए आमंत्रित करें',
			'action.cancel' => 'रद्द करें',
			'action.accept' => 'स्वीकार करें',
			'action.submit' => 'जमा करें',
			'action.yes' => 'हाँ',
			'action.okay' => 'ठीक है',
			'action.confirm' => 'पुष्टि करें',
			'action.apply' => 'लागू करें',
			'action.reset' => 'रीसेट करें',
			'action.retry' => 'पुनः प्रयास करें',
			'action.viewAll' => 'सभी देखें',
			'action.addMore' => 'और जोड़ें',
			'action.done' => 'हो गया',
			'pages.language.appbarTitle' => '${_root.action.select} ${_root.common.language}',
			'pages.onboard.onboardData.data1.title' => 'अपनी संपत्ति खोजें',
			'pages.onboard.onboardData.data1.description' => 'हमने आपके जीवन के अनुकूल जगह ढूंढना आसान बना दिया है - चाहे वह एक कमरा हो, एक अपार्टमेंट हो, या एक घर हो।',
			'pages.onboard.onboardData.data2.title' => 'शहर में अपार्टमेंट',
			'pages.onboard.onboardData.data2.description' => 'हम आपके लिए समय बचाते हैं, परफेक्ट प्रॉपर्टी के खत्म होने से पहले ही उसका मिलान आपसे कर देते हैं ताकि आप अपने नए घर का आनंद ले सकें, या अपनी संपत्ति मुफ्त में सूचीबद्ध कर सकें।',
			'pages.onboard.onboardData.data3.title' => 'आपका आरामदायक घर',
			'pages.onboard.onboardData.data3.description' => 'यदि आप रहने के लिए जगह ढूंढ रहे हैं, तो किराए के लिए हमारे घरों पर एक नज़र डालें। हमारे पास पूरे देश में आपके लिए चुनने के लिए घरों की एक विस्तृत श्रृंखला है।',
			'pages.signIn.title' => 'वापस स्वागत है',
			'pages.signIn.subtitle' => 'एक अद्भुत यात्रा शुरू करने के लिए अभी साइन इन करें।',
			'pages.signIn.extra.rememberMe' => 'मुझे याद रखें',
			'pages.signIn.extra.signUpNavigator' => ({required InlineSpanBuilder getStarted}) => TextSpan(children: [ const TextSpan(text: 'खाता नहीं है? '), getStarted(_root.action.getStarted), ]), 
			'pages.signIn.extra.forgotPassword' => '${_root.common.forgotPassword}?',
			'pages.forgotPassword.title' => 'पासवर्ड भूल गए',
			'pages.forgotPassword.subtitle' => 'अपना पासवर्ड पुनर्प्राप्त करने के लिए अपना ईमेल पता दर्ज करें।',
			'pages.otpVerification.title' => 'सत्यापन',
			'pages.otpVerification.subtitle' => ({required String email}) => 'आपके ईमेल पते पर 6 अंकों का पिन भेजा गया है। ${email}',
			'pages.otpVerification.extra.codeResend.codeSendIn' => ({required Object minutes, required Object seconds}) => 'कोड ${minutes}:${seconds} में भेजें',
			'pages.otpVerification.extra.codeResend.resendCode' => ({required InlineSpanBuilder resendCode}) => TextSpan(children: [ const TextSpan(text: ' '), resendCode('कोड दोबारा भेजें'), const TextSpan(text: ' '), ]), 
			'pages.resetPassword.title' => 'पासवर्ड रीसेट करें',
			'pages.resetPassword.subtitle' => 'पुनर्प्राप्ति के लिए अपना पासवर्ड रीसेट करें और अपने खाते में लॉग इन करें',
			'pages.resetPassword.extra.dialog.title' => 'सफलतापूर्वक बदल गया!',
			'pages.resetPassword.extra.dialog.subtitle' => 'अपने नए पासवर्ड के साथ साइन इन करें।\n आपको साइन इन पर रीडायरेक्ट कर रहा है...',
			'pages.signUp.title' => 'एक खाता बनाएं',
			'pages.signUp.subtitle' => 'एक अद्भुत यात्रा शुरू करने के लिए अभी साइन अप करें',
			'pages.signUp.extra.signInNavigator' => ({required InlineSpanBuilder signIn}) => TextSpan(children: [ const TextSpan(text: 'खाता है? '), signIn(_root.action.signIn), ]), 
			'pages.welcome.title' => 'आप कौन हैं?',
			'pages.welcome.subtitle' => 'कृपया नीचे दिए गए विकल्प का चयन करें।',
			'pages.welcome.extra.landlordTag' => 'अपनी संपत्तियों का प्रबंधन करें',
			'pages.welcome.extra.tenantTag' => 'अपने किराये खाते में लॉग इन करें',
			'pages.aboutUs.appbarTitle' => _root.common.aboutUs,
			'pages.termsAndConditions.appbarTitle' => _root.common.termsAndConditions,
			'pages.notificationList.appbarTitle' => 'सूचनाएं',
			'pages.contactUs.appbarTitle' => _root.common.contactUs,
			'pages.contactUs.extra.messageHint' => 'संदेश...',
			'pages.cancelRenting.appbarTitle' => _root.common.cancelRenting,
			'pages.cancelRenting.title' => 'आप ${_root.common.cancelRenting} क्यों कर रहे हैं?',
			'pages.cancelRenting.form.reason.hint' => 'कारण लिखें',
			'pages.cancelRenting.form.reason.errors.required' => 'कृपया किराया रद्द करने का कारण दर्ज करें',
			'pages.invoiceDetails.appbarTitle' => _root.common.viewDetails,
			'pages.offlinePayment.appbarTitle' => 'ऑफ़लाइन भुगतान',
			'pages.offlinePayment.form.paymentNote.label' => 'भुगतान नोट (${_root.common.optional})',
			'pages.offlinePayment.form.paymentNote.hint' => 'कुछ पाठ दर्ज करें...',
			'pages.offlinePayment.extra.payAmount' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'भुगतान राशि: '), amount, ]), 
			'pages.offlinePayment.extra.accountHolderName' => 'खाताधारक का नाम',
			'pages.offlinePayment.extra.accountNumber' => 'खाता संख्या',
			'pages.offlinePayment.extra.swiftCode' => 'स्विफ्ट कोड',
			'pages.offlinePayment.extra.branch' => 'शाखा',
			'pages.offlinePayment.extra.fileTypeHint' => ({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [ const TextSpan(text: 'केवल '), fileType('JPG, PNG,PDF'), const TextSpan(text: ' या '), fileType('DOC'), const TextSpan(text: ' प्रारूप फ़ाइलें चुनें। फ़ाइल का आकार '), fileSize('2000 KB'), ]), 
			'pages.paymentStatus.success.actionButton' => 'चालान देखें',
			'pages.paymentStatus.success.title' => _root.common.thankYou,
			'pages.paymentStatus.success.description' => 'हम भुगतान की समीक्षा करेंगे और 24 घंटे के भीतर इसे मंजूरी देंगे।',
			'pages.paymentStatus.fail.actionButton' => 'पुनः प्रयास करें',
			'pages.paymentStatus.fail.title' => 'ओह! भुगतान विफल',
			'pages.paymentStatus.fail.description' => 'कुछ तकनीकी त्रुटि के कारण आपका लेन-देन विफल हो गया है।',
			'pages.propertyDetails.extra.landlord' => ({required InlineSpan landlordName}) => TextSpan(children: [ TextSpan(text: '${_root.common.landlord}: '), landlordName, ]), 
			'pages.propertyDetails.extra.ratingReviews' => ({required InlineSpan rating, required InlineSpanBuilder reviews}) => TextSpan(children: [ rating, const TextSpan(text: ' '), reviews(_root.common.reviews), ]), 
			'pages.propertyDetails.extra.features' => ({required InlineSpanBuilder fa}) => TextSpan(children: [ const TextSpan(text: 'विशेषताएं '), fa('(सुविधाएं और आराम'), ]), 
			'pages.propertyDetails.extra.selectRentalPeriod' => 'किराया अवधि चुनें',
			'pages.propertyDetails.extra.writeAReview' => '+ एक समीक्षा लिखें',
			'pages.search.appbarTitle' => 'खोज',
			'pages.search.extra.hint' => 'प्लॉट, फ्लैट, कमरे खोजें...',
			'pages.search.extra.noRecentSearch' => 'आपके पास कोई हालिया खोज नहीं है।',
			'pages.subscriptionPlan.appbarTitle' => 'अपनी योजना चुनें',
			'pages.subscriptionPlan.extra.subscriptionPaymentSuccess' => 'सदस्यता भुगतान सफलतापूर्वक हो गया।\nअब आप सदस्यता ली गई सुविधाओं का उपयोग कर सकते हैं।',
			'pages.landlordMaintenanceReport.totalMaintenanceCost' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'कुल रखरखाव लागत: '), amount, ]), 
			'pages.landlordMaintenanceReport.maintenancePending' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}',
			'pages.landlordMaintenanceReport.maintenanceProcessing' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}',
			'pages.landlordMaintenanceReport.maintenanceCompleted' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}',
			'pages.landlordMaintenanceReport.maintenanceRejected' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}',
			'enums.propertyStatus.allProperty' => 'सभी संपत्ति',
			'enums.propertyStatus.pending' => 'लंबित',
			'enums.propertyStatus.active' => 'सक्रिय',
			'enums.propertyStatus.inactive' => 'निष्क्रिय',
			'enums.propertyStatus.rejected' => 'अस्वीकृत',
			'enums.propertyType.rent' => 'किराया',
			'enums.propertyType.sale' => 'बिक्री',
			'enums.propertyCategory.apartment' => 'अपार्टमेंट',
			'enums.propertyCategory.house' => 'घर',
			'enums.propertyCategory.commercial' => 'वाणिज्यिक',
			'enums.propertyCategory.land' => 'भूमि',
			'enums.propertyCategory.room' => 'कमरा',
			'enums.propertyCategory.unitOrFlat' => 'यूनिट / फ्लैट',
			'enums.propertyCategory.bungalow' => 'बंगला',
			'enums.propertyCategory.plot' => 'प्लॉट',
			'enums.applicationStatus.all' => 'सभी',
			'enums.applicationStatus.pending' => 'लंबित',
			'enums.applicationStatus.processing' => 'प्रसंस्करण',
			'enums.applicationStatus.approved' => 'स्वीकृत',
			'enums.applicationStatus.rejected' => 'अस्वीकृत',
			'enums.myRentStatus.pending' => 'लंबित',
			'enums.myRentStatus.processing' => 'प्रसंस्करण',
			'enums.myRentStatus.active' => 'सक्रिय',
			'enums.myRentStatus.expired' => 'समाप्त',
			'enums.myRentStatus.cancelled' => 'रद्द',
			'enums.maintenanceStatus.pending' => 'लंबित',
			'enums.maintenanceStatus.processing' => 'प्रसंस्करण',
			'enums.maintenanceStatus.rejected' => 'अस्वीकृत',
			'enums.maintenanceStatus.completed' => 'पूरा',
			'enums.tenantProfileType.privateIndividual' => 'निजी (व्यक्तिगत)',
			'enums.tenantProfileType.company' => 'कंपनी',
			'enums.tenantType.newTenant' => 'नया किरायेदार',
			'enums.tenantType.activeTenant' => 'सक्रिय किरायेदार',
			'enums.tenantType.expiredTenant' => 'समाप्त किरायेदार',
			'enums.paymentStatus.all' => 'सभी',
			'enums.paymentStatus.pending' => 'लंबित',
			'enums.paymentStatus.paid' => 'भुगतान किया गया',
			'enums.paymentStatus.unpaid' => 'अदत्त',
			'enums.paymentStatus.rejected' => 'अस्वीकृत',
			'enums.paymentStatus.refund' => 'वापसी',
			'enums.paymentOptions.onlinePayment' => 'ऑनलाइन भुगतान',
			'enums.paymentOptions.offlinePayment' => 'ऑफ़लाइन भुगतान',
			'enums.paymentType.securityDeposit' => 'सुरक्षा जमा',
			'enums.paymentType.rentPayment' => 'किराया भुगतान',
			'enums.paymentType.subscription' => 'सदस्यता',
			'enums.gender.male' => 'पुरुष',
			'enums.gender.female' => 'महिला',
			'enums.gender.other' => 'अन्य',
			'enums.ecRelation.wife' => 'पत्नी',
			'enums.ecRelation.parent' => 'माता-पिता',
			'enums.ecRelation.friend' => 'दोस्त',
			'enums.ecRelation.brother' => 'भाई',
			'enums.ecRelation.sister' => 'बहन',
			'enums.ecRelation.child' => 'बच्चा',
			'enums.vehicleType.car' => 'कार',
			'enums.vehicleType.motorcycles' => 'मोटरसाइकिलें',
			'enums.vehicleType.lorry' => 'लॉरी',
			'enums.sortBy.lowToHigh' => 'कम से अधिक',
			'enums.sortBy.highToLow' => 'अधिक से कम',
			'enums.residentialType.flat' => 'फ्लैट',
			'enums.residentialType.apartment' => 'अपार्टमेंट',
			'enums.residentialType.condominium' => 'कंडोमिनियम',
			'enums.residentialType.serviceResidence' => 'सर्विस रेजिडेंस',
			'enums.residentialType.studio' => 'स्टूडियो',
			'enums.residentialType.duplex' => 'डुप्लेक्स',
			'enums.residentialType.townhouseCondo' => 'टाउनहाउस कंडोमिनियम',
			'enums.residentialType.condo' => 'कंडोमिनियम / सर्विस रेजिडेंस / पेंटहाउस',
			'enums.residentialType.house' => 'घर',
			'enums.residentialType.shoplot' => 'दुकान/प्लॉट',
			'enums.residentialType.sharing' => 'घर / फ्लैट साझा करना',
			'enums.residentialType.others' => 'अन्य',
			'enums.floorRange.high' => 'उच्च',
			'enums.floorRange.medium' => 'मध्यम',
			'enums.floorRange.low' => 'निम्न',
			'enums.furnishings.fullyFurnished' => 'पूरी तरह से सुसज्जित',
			'enums.furnishings.partiallyFurnished' => 'आंशिक रूप से सुसज्जित',
			'enums.furnishings.notFurnished' => 'सुसज्जित नहीं',
			'enums.commercialPropertyType.officeSpace' => 'कार्यालय स्थान',
			'enums.commercialPropertyType.retailSpace' => 'खुदरा स्थान',
			'enums.commercialPropertyType.shopLot' => 'दुकान/प्लॉट',
			'enums.commercialPropertyType.warehouseFactory' => 'गोदाम / कारखाना',
			'enums.commercialPropertyType.hotelResort' => 'होटल / रिसॉर्ट',
			'enums.commercialPropertyType.sofo' => 'सोफो (Sofo)',
			'enums.commercialPropertyType.soho' => 'सोहो (Soho)',
			'enums.commercialPropertyType.sovo' => 'सोवो (Sovo)',
			'enums.commercialPropertyType.others' => 'अन्य',
			'enums.landPropertyType.residential' => 'आवासीय',
			'enums.landPropertyType.industrial' => 'औद्योगिक',
			'enums.landPropertyType.agricultural' => 'कृषि',
			'enums.landPropertyType.commercial' => 'वाणिज्यिक',
			'enums.landPropertyType.mixedDevelopment' => 'मिश्रित विकास',
			'enums.landPropertyType.others' => 'अन्य',
			'enums.minimumRentalPeriod.sixMonths' => '6 महीने',
			'enums.minimumRentalPeriod.oneYear' => '1 वर्ष',
			'enums.minimumRentalPeriod.oneAndHalfYears' => '1.5 वर्ष',
			'enums.minimumRentalPeriod.twoYears' => '2 वर्ष',
			'enums.minimumRentalPeriod.twoAndHalfYears' => '2.5 वर्ष',
			'enums.dropdownDateFilter.daily' => 'दैनिक',
			'enums.dropdownDateFilter.weekly' => 'साप्ताहिक',
			'enums.dropdownDateFilter.monthly' => 'मासिक',
			'enums.dropdownDateFilter.yearly' => 'वार्षिक',
			'enums.dropdownDateFilter.custom' => 'कस्टम',
			'enums.bungalowType.modern' => 'आधुनिक',
			'enums.bungalowType.cottage' => 'कॉटेज',
			'enums.bungalowType.luxury' => 'विलासिता',
			'enums.bungalowType.ecoSmart' => 'इको / स्मार्ट',
			'enums.bungalowType.beachSide' => 'समुद्र तट के किनारे',
			'enums.bungalowType.others' => 'अन्य',
			_ => null,
		};
	}
}
