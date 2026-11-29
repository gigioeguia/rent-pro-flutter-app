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
class TranslationsTa with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsTa({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ta,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ta>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsTa _root = this; // ignore: unused_field

	@override 
	TranslationsTa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsTa(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$ta common = _Translations$common$ta._(_root);
	@override late final _Translations$exceptions$ta exceptions = _Translations$exceptions$ta._(_root);
	@override late final _Translations$prompt$ta prompt = _Translations$prompt$ta._(_root);
	@override late final _Translations$form$ta form = _Translations$form$ta._(_root);
	@override late final _Translations$action$ta action = _Translations$action$ta._(_root);
	@override late final _Translations$pages$ta pages = _Translations$pages$ta._(_root);
	@override late final _Translations$enums$ta enums = _Translations$enums$ta._(_root);
}

// Path: common
class _Translations$common$ta implements Translations$common$en {
	_Translations$common$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get profile => 'விவரம்';
	@override String get language => 'மொழி';
	@override String get subscriptionPlan => 'சந்தா திட்டம்';
	@override String get contactUs => 'எங்களைத் தொடர்புகொள்ளுங்கள்';
	@override String get termsAndConditions => 'விதிமுறைகள் மற்றும் நிபந்தனைகள்';
	@override String get aboutUs => 'எங்களைப் பற்றி';
	@override String get logout => 'வெளியேறு';
	@override String get editProfile => 'விவரத்தை திருத்து';
	@override String get fullName => 'முழுப் பெயர்';
	@override String get email => 'மின்னஞ்சல்';
	@override String get mobileNumber => 'கைபேசி எண்';
	@override String get address => 'முகவரி';
	@override String get postalCode => 'அஞ்சல் குறியீடு';
	@override String get city => 'நகரம்';
	@override String get country => 'நாடு';
	@override String get state => 'மாநிலம்';
	@override String get password => 'கடவுச்சொல்';
	@override String get forgotPassword => 'கடவுச்சொல்லை மறந்துவிட்டீர்களா';
	@override String get tenant => 'குத்தகைதாரர்';
	@override String get landlord => 'வீட்டு உரிமையாளர்';
	@override String get cancelRenting => 'வாடகையை ரத்துசெய்';
	@override String get startDate => 'தொடக்க தேதி';
	@override String get endDate => 'முடிவு தேதி';
	@override String get fromDate => 'தேதி முதல்';
	@override String get toDate => 'தேதி வரை';
	@override String get online => 'ஆன்லைன்';
	@override String get bankList => 'வங்கி பட்டியல்';
	@override String get withdrawMethod => 'பணம் எடுக்கும் முறை';
	@override String get uploadPaymentReceipt => 'பணம் செலுத்திய ரசீதை பதிவேற்றவும்';
	@override TextSpan offlinePaymentNote({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [
		const TextSpan(text: 'குறிப்பு: '),
		note('கட்டணத்துக்கு நிர்வாகியால் கைமுறை ஒப்புதல் தேவை'),
		const TextSpan(text: ' '),
		duraion('24~48 மணி நேரத்திற்குள்.'),
	]);
	@override String get reviews => 'விமர்சனங்கள்';
	@override String get description => 'விளக்கம்';
	@override String get about => 'பற்றி';
	@override String get propertyTypes => 'சொத்து வகைகள்';
	@override String get features => 'அம்சங்கள்';
	@override String get floorPlans => 'தள திட்டங்கள்';
	@override String get buildingDetails => 'கட்டிட விவரங்கள்';
	@override String get buildingName => 'கட்டிடத்தின் பெயர்';
	@override String get propertyAddress => 'சொத்தின் முகவரி';
	@override String get completionYear => 'பூர்த்தி செய்யப்பட்ட ஆண்டு';
	@override String get lotNumber => 'லாட் எண்';
	@override String get residentialType => 'குடியிருப்பு வகை';
	@override String get furnishings => 'தளபாடங்கள்';
	@override String get floorRange => 'தரை வரம்பு';
	@override String get bedrooms => 'படுக்கையறைகள்';
	@override String get bathrooms => 'குளியலறைகள்';
	@override String get propertySize => 'சொத்தின் அளவு';
	@override String get rentalPeriod => 'வாடகை காலம்';
	@override String get securityDeposit => 'பாதுகாப்பு வைப்பு';
	@override String get utilityBill => 'பயன்பாட்டு கட்டணம்';
	@override String get facilities => 'வசதிகள்';
	@override String get amenities => 'அடிப்படை வசதிகள்';
	@override String get expiringReason => 'காலாவதியாவதற்கான காரணம்';
	@override String get tenantDetails => 'குத்தகைதாரர் விவரங்கள்';
	@override String get typeOfTenant => 'குத்தகைதாரரின் வகை';
	@override String get tenantName => 'குத்தகைதாரர் பெயர்';
	@override String get nidPassport => 'NID/கடவுச்சீட்டு';
	@override String get nidPassportId => '${_root.common.nidPassport} ID';
	@override String get tenantId => 'குத்தகைதாரர் ID';
	@override String get dateOfBirth => 'பிறந்த தேதி';
	@override String get gender => 'பாலினம்';
	@override String get nominee => 'நியமனதாரர்';
	@override String get name => 'பெயர்';
	@override String get optional => 'விருப்பத்தேர்வு';
	@override String get nomineeName => '${_root.common.nominee} ${_root.common.name}';
	@override String get nomineeEmail => '${_root.common.nominee} ${_root.common.email}';
	@override late final _Translations$common$nomineeMobile$ta nomineeMobile = _Translations$common$nomineeMobile$ta._(_root);
	@override String get emergencyContact => 'அவசர தொடர்பு';
	@override String get relation => 'உறவு';
	@override String get relationWith => '${_root.common.relation} உடன்';
	@override String get relationWithYou => '${_root.common.relationWith} நீங்கள்';
	@override String get company => 'நிறுவனம்';
	@override String get companyName => '${_root.common.company} ${_root.common.name}';
	@override String get companySSMNo => '${_root.common.company} SSM எண்.';
	@override String get workplace => 'வேலை செய்யும் இடம்';
	@override String get officePhoneNo => 'அலுவலக தொலைபேசி எண்';
	@override String get officeMobileNo => 'அலுவலக ${_root.common.mobileNumber}';
	@override String get vehicle => 'வாகனம்';
	@override late final _Translations$common$vehiclesInfo$ta vehiclesInfo = _Translations$common$vehiclesInfo$ta._(_root);
	@override String get vehiclesType => '${_root.common.vehicle} வகை';
	@override late final _Translations$common$vehicleRegistrationNo$ta vehicleRegistrationNo = _Translations$common$vehicleRegistrationNo$ta._(_root);
	@override String get vehicleBrand => '${_root.common.vehicle} பிராண்ட்';
	@override String get rentProperty => 'வாடகைக்குச் சொத்து';
	@override String get propertyDetails => 'சொத்து விவரங்கள்';
	@override String get propertyId => 'சொத்து ID';
	@override String get propertyType => 'சொத்து வகை';
	@override String get propertyName => 'சொத்தின் பெயர்';
	@override String get paymentDetails => 'கட்டண விவரங்கள்';
	@override String get monthlyRent => 'மாத வாடகை';
	@override String get thisMonthPayment => 'இந்த மாத கட்டணம்';
	@override String get totalPaidRent => 'மொத்தம் செலுத்திய வாடகை';
	@override String get dueRent => 'செலுத்த வேண்டிய வாடகை';
	@override String get rentStartDate => 'வாடகை ${_root.common.startDate}';
	@override String get rentEndDate => 'வாடகை ${_root.common.endDate}';
	@override String get status => 'நிலை';
	@override String get rentAgreementPdf => 'வாடகை ஒப்பந்த PDF';
	@override String get noFile => 'கோப்பு இல்லை';
	@override String get tenantImageOp => 'குத்தகைதாரர் படம் ${_root.common.optional}';
	@override String get addNewVechicle => 'புதிய வாகனங்களைச் சேர்';
	@override String get uploadNidPassport => 'NID/கடவுச்சீட்டை பதிவேற்றவும்';
	@override String get nidPassportUploadNote => 'படக் கோப்பு வகை மட்டுமே ஏற்கப்படும். கோப்பு வரம்பு 2.5 MB வரை.';
	@override String get search => 'தேடல்';
	@override String get sortBy => 'இதன் மூலம் வரிசைப்படுத்து';
	@override String get subscription => 'சந்தா';
	@override String get downloading => 'பதிவிறக்கப்படுகிறது...';
	@override String get downloadSuccess => 'கோப்பு வெற்றிகரமாக பதிவிறக்கப்பட்டது!';
	@override String get addPropertyBannerTitle => 'உங்கள் சொத்தை வாடகைக்கு விட விரும்புகிறீர்களா?';
	@override String get application => 'விண்ணப்பம்';
	@override String get tenantHasPaidDeposit => 'குத்தகைதாரர் வைப்புத் தொகையை செலுத்திவிட்டார்.';
	@override String get askProcessingRentApplication => 'வாடகை சொத்துக்கான இந்தக் கோரிக்கையைச் செயல்படுத்த நீங்கள் உறுதியாக இருக்கிறீர்களா?';
	@override String get dateAndTime => 'தேதி மற்றும் நேரம்';
	@override String get applicationDetails => 'விண்ணப்ப விவரங்கள்';
	@override String get depositStatus => 'வைப்பு நிலை';
	@override String get uploadRentAgreement => 'வாடகை ஒப்பந்தத்தை பதிவேற்றவும்';
	@override String get uploadFilePDF => 'கோப்பை பதிவேற்றவும் (PDF)';
	@override String get askSelectRentAgreement => 'தயவுசெய்து ஒரு ஒப்பந்த ஆவணக் கோப்பைத் தேர்ந்தெடுக்கவும்.';
	@override String get landlordRentAgreementPDF => 'வீட்டு உரிமையாளர் வாடகை ஒப்பந்த PDF';
	@override String get tenantRentAgreementPDF => 'குத்தகைதாரர் வாடகை ஒப்பந்த PDF';
	@override TextSpan landlordApplicationApproveNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'குறிப்பு: '),
		note('குத்தகைதாரர் வைப்புத் தொகையை செலுத்திய பின்னரே விண்ணப்பத்தை அங்கீகரிக்கவும்.'),
	]);
	@override String get reasonOfRejection => 'நிராகரிப்புக்கான காரணம்';
	@override String get youveRejectedThisApplication => 'நீங்கள் இந்த விண்ணப்பத்தை நிராகரித்துவிட்டீர்கள்';
	@override String get landlordDetails => 'வீட்டு உரிமையாளர் விவரங்கள்';
	@override String get landlordName => 'வீட்டு உரிமையாளர் பெயர்';
	@override String get downloadRentAgreement => 'வாடகை ஒப்பந்தத்தை பதிவிறக்கம் செய்க';
	@override TextSpan acceptTermsConditions({required InlineSpanBuilder toc}) => TextSpan(children: [
		toc('விதிமுறைகள் மற்றும் நிபந்தனைகளை'),
	]);
	@override TextSpan tenantAgreementSignNote1({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'குறிப்பு: '),
		note('தயவுசெய்து ஒப்பந்தத்தை பதிவிறக்கம் செய்து படிக்கவும். கையொப்பமிட்ட ஒப்பந்தத்தை WhatsApp அல்லது மின்னஞ்சல் மூலம் வீட்டு உரிமையாளருக்கு அனுப்பவும்.'),
	]);
	@override TextSpan tenantAgreementSignNote2({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'குறிப்பு: '),
		note('குத்தகைதாரர் பாதுகாப்பு, பயன்பாடு மற்றும் ஒரு மாத முன்கூட்டிய வாடகை கட்டணத்தை செலுத்தும் போது வீட்டு உரிமையாளர் விண்ணப்பத்தை அங்கீகரிக்கிறார்.'),
	]);
	@override TextSpan completeRentAgreementPdf({required InlineSpanBuilder complete}) => TextSpan(children: [
		const TextSpan(text: 'வாடகை ஒப்பந்தம் (PDF) '),
		complete('முழுமையான ஒப்பந்தம்'),
	]);
	@override TextSpan tenantApplicationDepositNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'குறிப்பு : '),
		note('குத்தகைதாரர் பாதுகாப்பு, பயன்பாடு மற்றும் ஒரு மாத முன்கூட்டிய வாடகை கட்டணத்தை செலுத்தும் போது வீட்டு உரிமையாளர் விண்ணப்பத்தை அங்கீகரிக்கிறார்.'),
	]);
	@override String get whatsapp => 'வாட்ஸ்அப்';
	@override String get applicationList => 'விண்ணப்ப பட்டியல்';
	@override String get viewDetails => 'விவரங்களைக் காண்க';
	@override String get searchHint => '${_root.common.search}...';
	@override String get home => 'முகப்பு';
	@override String get dashboard => 'கட்டுப்பாட்டுப் பலகை';
	@override String get tenants => 'குத்தகைதாரர்கள்';
	@override String get maintenance => 'பராமரிப்பு';
	@override String get maintenanceList => 'பராமரிப்பு பட்டியல்';
	@override String get maintenanceReport => 'பராமரிப்பு அறிக்கை';
	@override String get labor => 'வேலை';
	@override String get applications => 'விண்ணப்பங்கள்';
	@override String get rentInvitation => 'வாடகை அழைப்பு';
	@override String get payment => 'கட்டணம்';
	@override String get rentPayment => 'வாடகை கட்டணம்';
	@override String get depositUtilityPayment => 'வைப்பு மற்றும் பயன்பாட்டு கட்டணம்';
	@override String get refundRequest => 'பணம் திரும்பக் கோரிக்கை';
	@override String get withdrawRequest => 'பணம் எடுக்கும் கோரிக்கை';
	@override String get myProperty => 'எனது சொத்து';
	@override String get myRent => 'எனது வாடகை';
	@override String get wishlist => 'விருப்பப்பட்டியல்';
	@override String get properties => 'சொத்துக்கள்';
	@override String get allProperties => 'அனைத்து சொத்துக்கள்';
	@override String get totalPropery => 'மொத்த சொத்து';
	@override String get occupied => 'அதிகரிக்கப்பட்டது';
	@override String get vacant => 'காலியானது';
	@override String get accounting => 'கணக்கியல்';
	@override String get totalIncome => 'மொத்த வருமானம்';
	@override String get totalExpense => 'மொத்த செலவு';
	@override String get currentBalance => 'தற்போதைய இருப்பு';
	@override String get totalWithdrawal => 'மொத்தம் (பணம் எடுத்தல்)';
	@override String get totalProperties => 'மொத்த சொத்துக்கள்';
	@override String get totalTenant => 'மொத்த குத்தகைதாரர்';
	@override String get totalRentPaid => 'மொத்தம் செலுத்திய வாடகை';
	@override String get totalRentDue => 'செலுத்த வேண்டிய மொத்த வாடகை';
	@override String get totalApplication => 'மொத்த விண்ணப்பம்';
	@override String get pendingApplication => 'நிலுவையிலுள்ள விண்ணப்பம்';
	@override String get processingApplication => 'செயல்படுத்தும் விண்ணப்பம்';
	@override String get approveApplication => 'விண்ணப்பத்தை அங்கீகரி';
	@override String get rejectApplication => 'விண்ணப்பத்தை நிராகரி';
	@override String get maintenanceCost => 'பராமரிப்பு செலவு';
	@override String get transactionSummary => 'பரிவர்த்தனை சுருக்கம்';
	@override String get maintenanceRequest => 'பராமரிப்பு கோரிக்கை';
	@override String get notifications => 'அறிவிப்புகள்';
	@override String get myProperties => 'எனது சொத்துக்கள்';
	@override String get recommendationProperties => 'பரிந்துரைக்கப்பட்ட சொத்துக்கள்';
	@override String get laborList => 'வேலை பட்டியல்';
	@override String get addLabor => 'வேலையைச் சேர்';
	@override String get laborDetails => 'வேலை விவரங்கள்';
	@override String get laborSalary => 'வேலை சம்பளம்';
	@override String get editLabor => 'வேலையை திருத்து';
	@override String get addNewLabor => 'புதிய வேலையைச் சேர்';
	@override String get enterAmount => 'தொகையை உள்ளிடுக';
	@override String get maintenanceDetails => 'பராமரிப்பு விவரங்கள்';
	@override String get laborName => 'வேலை பெயர்';
	@override String get comment => 'கருத்து';
	@override String get image => 'படம்';
	@override String get complete => 'முழுமையானது';
	@override String get details => 'விவரங்கள்';
	@override String get title => 'தலைப்பு';
	@override String get date => 'தேதி';
	@override String get reason => 'காரணம்';
	@override String get edit => 'திருத்து';
	@override String get property => 'சொத்து';
	@override String get completeYourProfile => 'உங்கள் விவரத்தை பூர்த்தி செய்க';
	@override String get profileImage => 'விவரப் படம்';
	@override String get imagePickHint => 'அதிகபட்சமாக 120x120 பிக்சல்கள் அளவுள்ள JPEG & PNG படம் மட்டுமே.';
	@override String get invoiceId => 'விலைப்பட்டியல் ID';
	@override String get depositAmount => 'வைப்புத் தொகை';
	@override String get landlordPhone => 'வீட்டு உரிமையாளர் தொலைபேசி';
	@override String get rentalAdvance => 'வாடகை (முன்கூட்டியே)';
	@override String get totalAmount => 'மொத்த தொகை';
	@override String get rentAmount => 'வாடகை தொகை';
	@override String get adminCharge => 'நிர்வாக கட்டணம்';
	@override String get editAccount => 'கணக்கை திருத்து';
	@override String get addNewAccount => 'புதிய கணக்கைச் சேர்';
	@override String get transactionId => 'பரிவர்த்தனை ID';
	@override String get transactionType => 'பரிவர்த்தனை வகை';
	@override String get requestDate => 'கோரிக்கை தேதி';
	@override String get amount => 'தொகை';
	@override String get fee => 'கட்டணம்';
	@override String get paymentStatus => 'கட்டண நிலை';
	@override String get generatedTime => 'உருவாக்கப்பட்ட நேரம்';
	@override TextSpan systemGeneratedReportHint({required InlineSpan appName}) => TextSpan(children: [
		const TextSpan(text: 'இது '),
		appName,
		const TextSpan(text: ' ஆல் சிஸ்டம் மூலம் உருவாக்கப்பட்ட அறிக்கை'),
	]);
	@override String get withdrawHistory => 'பணம் எடுக்கும் வரலாறு';
	@override String get history => 'வரலாறு';
	@override String get withdrawAmount => 'பணம் எடுக்கும் தொகை';
	@override String get availableBalance => 'கிடைக்கக்கூடிய இருப்பு';
	@override String get withdrawCharge => 'பணம் எடுக்கும் கட்டணம்';
	@override String get paymentMethod => 'பணம் செலுத்தும் முறை';
	@override String get requestSendSuccess => 'கோரிக்கை வெற்றிகரமாக அனுப்பப்பட்டது!';
	@override String get paymentReceiptSubmitSuccess => 'பணம் செலுத்திய ரசீது வெற்றிகரமாக சமர்ப்பிக்கப்பட்டது.';
	@override String get refundReason => 'பணம் திரும்பப் பெறும் காரணம்';
	@override String get note => 'குறிப்பு';
	@override String get refundReceiveSuccess => 'பணம் திரும்பப் பெறுதல் வெற்றிகரமாக பெறப்பட்டது.';
	@override String get downloadPaymentReceipt => 'பணம் செலுத்திய ரசீதை பதிவிறக்கம் செய்க';
	@override String get invoice => 'விலைப்பட்டியல்';
	@override String get selectPropertyToSeeInvoice => 'விலைப்பட்டியல் எண்ணைக் காண சொத்தைத் தேர்ந்தெடுக்கவும்...';
	@override String get bankAccName => 'வங்கி கணக்கு பெயர்';
	@override String get bankName => 'வங்கி பெயர்';
	@override String get bankAccNum => 'வங்கி கணக்கு எண்';
	@override String get thankYou => 'நன்றி!';
	@override String get basicInfo => 'அடிப்படை தகவல்';
	@override String get descriptionPricing => 'விளக்கம் மற்றும் விலை நிர்ணயம்';
	@override String get contact => 'தொடர்பு';
	@override String get photos => 'படங்கள்';
	@override String get successfullySubmitted => 'வெற்றிகரமாக சமர்ப்பிக்கப்பட்டது!';
	@override String get editProperty => 'சொத்தை திருத்து';
	@override String get addNewProperty => 'புதிய சொத்தைச் சேர்';
	@override String get propertyManageRequestSuccess => 'உங்கள் விளம்பரம் மதிப்பாய்வுக்காக சமர்ப்பிக்கப்பட்டுள்ளது.';
	@override String get postAnotherProperty => 'மற்றொரு சொத்தை இடுக';
	@override String get browseYourProperty => 'உங்கள் சொத்தை உலாவு';
	@override TextSpan stepIndicator({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [
		const TextSpan(text: 'படி '),
		step,
		const TextSpan(text: ' இன் '),
		totalSteps,
	]);
	@override String get whatWouldYouLikeToPost => 'நீங்கள் எதை இடுகையிட விரும்புகிறீர்கள்?';
	@override String get category => 'பிரிவு';
	@override String get invalidCategory => 'தவறான பிரிவு';
	@override String get unitNumber => 'அலகு எண்';
	@override String get sqft => 'ச.அடி.';
	@override String get propertySizeMustBeGreaterThan0 => 'சொத்தின் அளவு பூஜ்ஜியத்தை விட அதிகமாக இருக்க வேண்டும்';
	@override String get whatAreTheFacility => 'வசதிகள் என்னென்ன?';
	@override String get whatAreTheAmenity => 'அடிப்படை வசதிகள் என்னென்ன?';
	@override String get parkingLot => 'வாகனம் நிறுத்தும் இடம்';
	@override String get houseType => 'வீட்டு வகை';
	@override String get value => 'மதிப்பு';
	@override String get unitLotSize => 'அலகு / லாட் அளவு';
	@override String get landSize => 'நில அளவு';
	@override String get acres => 'ஏக்கர்(கள்)';
	@override String get roomSize => 'அறை அளவு';
	@override String get askTenantPreference => 'உங்கள் குத்தகைதாரர் விருப்பம் என்ன?';
	@override String get couple => 'தம்பதியர்';
	@override String describeTheProperty({required String propertyType}) => '${propertyType} ஐ விவரிக்கவும்';
	@override String get adTitle => 'விளம்பர தலைப்பு';
	@override String get minimumRentalPeriod => 'குறைந்தபட்ச வாடகை காலம்';
	@override String get whatsappNumber => '${_root.common.whatsapp} எண்';
	@override String get hideOrDisplayEmail => 'மின்னஞ்சல் முகவரியை மறைக்கவும் அல்லது காண்பிக்கவும்';
	@override String thankYouForPostingProperty({required String appName}) => '${appName} இல் இடுகையிட்டதற்கு நன்றி!';
	@override String get propertyList => 'சொத்து பட்டியல்';
	@override String get newInviteRent => 'புதிய வாடகை அழைப்பு';
	@override String get rentAgreement => 'வாடகை ஒப்பந்தம்';
	@override String get rentDetails => 'வாடகை விவரங்கள்';
	@override TextSpan landlordRentInvitationPendingNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'குறிப்பு: '),
		note('குத்தகைதாரர் அழைப்பை ஏற்கும் வரை காத்திருக்கவும்.'),
	]);
	@override String get rent => 'வாடகை';
	@override String get editTenant => 'குத்தகைதாரரை திருத்து';
	@override String get addNewTenant => 'புதிய குத்தகைதாரரைச் சேர்';
	@override String get shareInstallLink => 'நிறுவும் இணைப்பை பகிரவும்';
	@override String get tenantList => 'குத்தகைதாரர் பட்டியல்';
	@override String get editMaintenanceRequest => 'பராமரிப்பு கோரிக்கையை திருத்து';
	@override String get addNewMaintenance => 'புதிய பராமரிப்பைச் சேர்';
	@override String get landlordId => 'வீட்டு உரிமையாளர் ID';
	@override TextSpan tenantAgrementUnderReviewNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'குறிப்பு '),
		note('உங்கள் ஒப்பந்தம் மதிப்பாய்வில் உள்ளது. வீட்டு உரிமையாளர் உங்கள் வாடகையை அங்கீகரிக்கும் வரை காத்திருக்கவும்.'),
	]);
	@override String get editReview => 'மதிப்பாய்வை திருத்து';
	@override String get writeAReview => 'ஒரு மதிப்பாய்வை எழுது';
	@override String get selectRating => 'மதிப்பீட்டைத் தேர்ந்தெடுக்கவும்';
	@override String get enterYourOpinion => 'உங்கள் கருத்தை உள்ளிடுக';
	@override String get askToEnterReviewMsg => 'தயவுசெய்து ஒரு மதிப்பாய்வு செய்தியை உள்ளிடவும்';
	@override String get pressBackAgainToExit => 'வெளியேற மீண்டும் பின்செல்லவும்.';
	@override String get selectPaymentMethod => 'பணம் செலுத்தும் முறையைத் தேர்ந்தெடுக்கவும்';
	@override String get filter => 'வடிகட்டி';
	@override String get perMonth => '/1 மாதம்';
	@override String searchHintWithAppName({required String appName}) => '${appName} இல் எதையும் தேடவும்...';
	@override String get propertyInfo => 'சொத்து தகவல்';
	@override String get units => 'அலகுகள்';
	@override String get depositPeriod => 'வைப்பு காலம்';
	@override String get facilitiesList => 'வசதிகள் பட்டியல்';
	@override String get facility => 'வசதி';
	@override String get amenity => 'அடிப்படை வசதி';
	@override String get amenitiesList => 'அடிப்படை வசதிகள் பட்டியல்';
	@override String get addNewFacility => 'புதிய வசதியைச் சேர்';
	@override String get editFacility => 'வசதியை திருத்து';
	@override String get facilityName => 'வசதியின் பெயர்';
	@override String get amenityName => 'அடிப்படை வசதியின் பெயர்';
	@override String get addNewAmenity => 'புதிய அடிப்படை வசதியைச் சேர்';
	@override String get editAmenity => 'அடிப்படை வசதியை திருத்து';
	@override String get family => 'குடும்பம்';
	@override String get lateFee => 'தாமத கட்டணம்';
	@override String get lateFeeAfterDays => '${_root.common.lateFee} க்குப் பிறகு (நாட்கள்)';
	@override String propertyPricing({required String propertyType}) => '${propertyType} விலை நிர்ணயம்';
	@override String get thankYouSoMuchYouHaveJustPublishedYourProperty => 'மிக்க நன்றி, நீங்கள் உங்கள் சொத்தை இடுகையிட்டுள்ளீர்கள்';
	@override String get titleAndDescription => 'தலைப்பு மற்றும் விளக்கம்';
	@override String get rentPricing => 'வாடகை விலை நிர்ணயம்';
	@override String get step => 'படி';
	@override String get of => 'இல்';
	@override String get pricing => 'விலை நிர்ணயம்';
	@override String get sameRentForAllUnit => 'அனைத்து அலகுகளுக்கும் ஒரே வாடகை';
	@override String get unit => 'அலகு';
	@override String get pleaseSelectAnUnitFirst => 'தயவுசெய்து முதலில் ஒரு அலகைத் தேர்ந்தெடுக்கவும்.';
	@override String get saleAmount => 'விற்பனை தொகை';
	@override String get selectCategory => 'ஒரு பிரிவைத் தேர்ந்தெடுக்கவும்';
	@override String get pleaseSelectACategory => 'தயவுசெய்து ஒரு பிரிவைத் தேர்ந்தெடுக்கவும்';
	@override String get pleaseEnterAdTitle => 'தயவுசெய்து விளம்பர தலைப்பை உள்ளிடவும்';
	@override String get addCoverPhoto => 'அட்டைப் படத்தை சேர்';
	@override String get findAProperty => 'ஒரு சொத்தைக் கண்டுபிடி';
	@override String get categories => 'பிரிவுகள்';
	@override String get recmmendedProperties => 'பரிந்துரைக்கப்பட்ட சொத்துக்கள்';
	@override String get recentSearch => 'சமீபத்திய தேடல்';
	@override String get pleaseEnterYourAccountNumber => 'தயவுசெய்து உங்கள் கணக்கு எண்ணை உள்ளிடவும்.';
	@override String get pleaseSelectALanguageToContinue => 'தொடர ஒரு மொழியைத் தேர்ந்தெடுக்கவும்.';
	@override String get subscribe => 'சந்தா செலுத்துங்கள்';
	@override String get noFacilitiesFound => 'வசதிகள் எதுவும் காணப்படவில்லை!';
	@override String get invalidLaborDetailsPleaseTryAgain => 'தவறான வேலை விவரங்கள், தயவுசெய்து மீண்டும் முயற்சிக்கவும்';
	@override String get maintenanceWork => 'பராமரிப்பு வேலை';
	@override String get selectLabor => 'வேலையைத் தேர்ந்தெடுக்கவும்';
	@override String get enterMaintenanceCost => 'பராமரிப்பு செலவை உள்ளிடவும்';
	@override String get pleaseEnterMaintenanceCost => 'தயவுசெய்து பராமரிப்பு செலவை உள்ளிடவும்';
	@override String get writeComment => 'கருத்தை எழுதுங்கள்';
	@override String get maintenancePending => 'நிலுவையிலுள்ள பராமரிப்பு';
	@override String get yourEarnings => 'உங்கள் வருவாய்';
	@override String get totalPaid => 'மொத்தம் செலுத்தப்பட்டது';
	@override String get linkANewBankAccount => 'புதிய வங்கிக் கணக்கை இணைக்கவும்';
	@override String get payoutRequest => 'பணம் வழங்கல் கோரிக்கை';
}

// Path: exceptions
class _Translations$exceptions$ta implements Translations$exceptions$en {
	_Translations$exceptions$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get somethingWentWrong => 'ஏதோ தவறு நடந்தது, தயவுசெய்து மீண்டும் முயற்சிக்கவும்';
	@override String get noNidPassport => 'NID/கடவுச்சீட்டு படம் வழங்கப்படவில்லை.';
	@override String get noRentPropertyFound => 'இந்தக் குத்தகைதாரருக்கு வாடகைச் சொத்து எதுவும் காணப்படவில்லை.';
	@override String get noPropertyFoundWithKeyWord => 'சொத்து எதுவும் காணப்படவில்லை!\nதயவுசெய்து வேறு முக்கிய வார்த்தைகளைக் கொண்டு முயற்சிக்கவும்';
	@override String get noSubscriptionFoundRefreshPage => 'சந்தா திட்டம் எதுவும் காணப்படவில்லை!\nதயவுசெய்து பக்கத்தை புதுப்பித்து மீண்டும் முயற்சிக்கவும்.';
	@override String invalidApiDataRefreshPage({required String dataType}) => 'தவறான ${dataType} தகவல்! தயவுசெய்து பக்கத்தை புதுப்பித்து மீண்டும் முயற்சிக்கவும்.';
	@override String get invalidDownloadUrl => 'தவறான பதிவிறக்க URL!';
	@override String failedToSaveFile({required String error}) => 'கோப்பை சேமிக்க முடியவில்லை! ${error}';
	@override String errorOpeningFile({required String error}) => 'கோப்பை திறப்பதில் பிழை! ${error}';
	@override String get noVehicleInfoProvided => 'வாகனத் தகவல் எதுவும் வழங்கப்படவில்லை.';
	@override String get yourApplicationRejected => 'உங்கள் விண்ணப்பம் நிராகரிக்கப்பட்டுள்ளது';
	@override late final _Translations$exceptions$noApplicationFoundHint$ta noApplicationFoundHint = _Translations$exceptions$noApplicationFoundHint$ta._(_root);
	@override late final _Translations$exceptions$noPropertyFoundHint$ta noPropertyFoundHint = _Translations$exceptions$noPropertyFoundHint$ta._(_root);
	@override String get noImageProvided => 'படம் எதுவும் வழங்கப்படவில்லை';
	@override late final _Translations$exceptions$noStatusMaintenantFound$ta noStatusMaintenantFound = _Translations$exceptions$noStatusMaintenantFound$ta._(_root);
	@override String get noDepositFound => 'பாதுகாப்பு வைப்பு எதுவும் காணப்படவில்லை!\nகிடைக்கும்போது பாதுகாப்பு வைப்புகளை நீங்கள் பார்க்கலாம்';
	@override String get noRentPaymentFound => 'வாடகை கட்டணம் எதுவும் காணப்படவில்லை!\nகிடைக்கும்போது வாடகை கட்டணங்களை நீங்கள் பார்க்கலாம்';
	@override String get transactionSummaryApiException => 'பரிவர்த்தனை சுருக்கத்தைப் பெறத் தவறிவிட்டது.';
	@override String get noWithdrawRequestFound => 'கோரிக்கை எதுவும் காணப்படவில்லை!\nஇங்கே காண பணம் எடுக்கும் கோரிக்கையை உருவாக்க முயற்சிக்கவும்.';
	@override String get withdrawRequestNotApproved => 'இந்தப் பணம் எடுக்கும் கோரிக்கை அங்கீகரிக்கப்படவில்லை!.';
	@override String get nonZeroError => 'தயவுசெய்து பூஜ்ஜியத்தை விட அதிகமான சரியான தொகையை உள்ளிடவும்.';
	@override String minAmountError({required String minValue}) => 'தொகை குறைந்தது ${minValue} ஆக இருக்க வேண்டும்.';
	@override String maxAmountError({required String maxValue}) => 'தொகை ${maxValue} க்கு மேல் இருக்கக்கூடாது.';
	@override String get selectPaymentMethodHint => 'தயவுசெய்து முதலில் பணம் செலுத்தும் முறையைத் தேர்ந்தெடுக்கவும்.';
	@override late final _Translations$exceptions$noStatusRefundReqFound$ta noStatusRefundReqFound = _Translations$exceptions$noStatusRefundReqFound$ta._(_root);
	@override late final _Translations$exceptions$refundRequestHint$ta refundRequestHint = _Translations$exceptions$refundRequestHint$ta._(_root);
	@override String oneToTenRequiredField({required String value}) => 'தயவுசெய்து ${value} எண்ணைத் தேர்ந்தெடுக்கவும்';
	@override String get invalidDateRange => 'தவறான தேதி வரம்பு.';
	@override String valueMustBeGreaterThanZero({required String value}) => '${value} பூஜ்ஜியத்தை விட அதிகமாக இருக்க வேண்டும்.';
	@override late final _Translations$exceptions$editProperty$ta editProperty = _Translations$exceptions$editProperty$ta._(_root);
	@override late final _Translations$exceptions$rentInvitation$ta rentInvitation = _Translations$exceptions$rentInvitation$ta._(_root);
	@override String get notenantFoundList => 'குத்தகைதாரர்கள் இல்லை!\nஇங்கே காண ஒரு குத்தகைதாரரை சேர்த்து முயற்சிக்கவும்.';
	@override String get noFeaturesProvided => 'அம்சங்கள் எதுவும் வழங்கப்படவில்லை.';
	@override String get noNotificationFound => 'அறிவிப்பு எதுவும் கிடைக்கவில்லை.\nகிடைக்கும்போது உங்கள் அறிவிப்பை இங்கே நீங்கள் பார்க்கலாம்.';
	@override String get noFacilitiesFound => 'வசதிகள் எதுவும் காணப்படவில்லை.';
	@override String get noAmenitiesFound => 'அடிப்படை வசதிகள் எதுவும் காணப்படவில்லை!';
	@override String get noLaborFound => 'வேலை எதுவும் காணப்படவில்லை\nதயவுசெய்து பின்னர் முயற்சிக்கவும்.';
	@override String get areYouSureYouWantToRemoveThisUnit => 'இந்த அலகை நீங்கள் அகற்ற விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?';
}

// Path: prompt
class _Translations$prompt$ta implements Translations$prompt$en {
	_Translations$prompt$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$logout$ta logout = _Translations$prompt$logout$ta._(_root);
	@override late final _Translations$prompt$application$ta application = _Translations$prompt$application$ta._(_root);
	@override late final _Translations$prompt$labor$ta labor = _Translations$prompt$labor$ta._(_root);
	@override late final _Translations$prompt$maintenanceRequest$ta maintenanceRequest = _Translations$prompt$maintenanceRequest$ta._(_root);
	@override late final _Translations$prompt$withdrawMethod$ta withdrawMethod = _Translations$prompt$withdrawMethod$ta._(_root);
	@override late final _Translations$prompt$unsavedChanges$ta unsavedChanges = _Translations$prompt$unsavedChanges$ta._(_root);
	@override late final _Translations$prompt$property$ta property = _Translations$prompt$property$ta._(_root);
	@override late final _Translations$prompt$rentInvitation$ta rentInvitation = _Translations$prompt$rentInvitation$ta._(_root);
	@override late final _Translations$prompt$sessionExpired$ta sessionExpired = _Translations$prompt$sessionExpired$ta._(_root);
	@override late final _Translations$prompt$noInternet$ta noInternet = _Translations$prompt$noInternet$ta._(_root);
	@override late final _Translations$prompt$permissionHandler$ta permissionHandler = _Translations$prompt$permissionHandler$ta._(_root);
	@override late final _Translations$prompt$imagePicker$ta imagePicker = _Translations$prompt$imagePicker$ta._(_root);
	@override late final _Translations$prompt$verificationDialog$ta verificationDialog = _Translations$prompt$verificationDialog$ta._(_root);
	@override late final _Translations$prompt$notification$ta notification = _Translations$prompt$notification$ta._(_root);
	@override late final _Translations$prompt$genericDeletePrompt$ta genericDeletePrompt = _Translations$prompt$genericDeletePrompt$ta._(_root);
	@override late final _Translations$prompt$subscriptionModal$ta subscriptionModal = _Translations$prompt$subscriptionModal$ta._(_root);
}

// Path: form
class _Translations$form$ta implements Translations$form$en {
	_Translations$form$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$fullName$ta fullName = _Translations$form$fullName$ta._(_root);
	@override late final _Translations$form$email$ta email = _Translations$form$email$ta._(_root);
	@override late final _Translations$form$password$ta password = _Translations$form$password$ta._(_root);
	@override late final _Translations$form$confirmPassword$ta confirmPassword = _Translations$form$confirmPassword$ta._(_root);
	@override late final _Translations$form$mobileNumber$ta mobileNumber = _Translations$form$mobileNumber$ta._(_root);
	@override late final _Translations$form$address1$ta address1 = _Translations$form$address1$ta._(_root);
	@override late final _Translations$form$address2$ta address2 = _Translations$form$address2$ta._(_root);
	@override late final _Translations$form$postalCode$ta postalCode = _Translations$form$postalCode$ta._(_root);
	@override late final _Translations$form$city$ta city = _Translations$form$city$ta._(_root);
	@override late final _Translations$form$state$ta state = _Translations$form$state$ta._(_root);
	@override late final _Translations$form$country$ta country = _Translations$form$country$ta._(_root);
	@override late final _Translations$form$otp$ta otp = _Translations$form$otp$ta._(_root);
	@override late final _Translations$form$title$ta title = _Translations$form$title$ta._(_root);
	@override late final _Translations$form$date$ta date = _Translations$form$date$ta._(_root);
	@override late final _Translations$form$reason$ta reason = _Translations$form$reason$ta._(_root);
	@override late final _Translations$form$withdrawMethod$ta withdrawMethod = _Translations$form$withdrawMethod$ta._(_root);
	@override late final _Translations$form$fileField$ta fileField = _Translations$form$fileField$ta._(_root);
	@override late final _Translations$form$note$ta note = _Translations$form$note$ta._(_root);
	@override late final _Translations$form$gender$ta gender = _Translations$form$gender$ta._(_root);
	@override late final _Translations$form$anyField$ta anyField = _Translations$form$anyField$ta._(_root);
	@override late final _Translations$form$anyDropdown$ta anyDropdown = _Translations$form$anyDropdown$ta._(_root);
}

// Path: action
class _Translations$action$ta implements Translations$action$en {
	_Translations$action$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get next => 'அடுத்து';
	@override String get getStarted => 'தொடங்கவும்';
	@override String get skip => 'தவிர்';
	@override String get select => 'தேர்ந்தெடு';
	@override String get save => 'சேமி';
	@override String get signIn => 'உள்நுழைக';
	@override String get signUp => 'பதிவு செய்க';
	@override String get kContinue => 'தொடரவும்';
	@override String get clearAll => 'அனைத்தையும் அழி';
	@override String get cancelRenting => _root.common.cancelRenting;
	@override String get send => 'அனுப்பு';
	@override String get pay => 'செலுத்து';
	@override String get remove => 'அகற்று';
	@override String get goBack => 'பின்செல்லவும்';
	@override String get buyNow => 'இப்போது வாங்கு';
	@override String get no => 'இல்லை';
	@override String get open => 'திற';
	@override String get addProperty => 'சொத்தைச் சேர்';
	@override String get process => 'செயல்படுத்து';
	@override String get approve => 'அங்கீகரி';
	@override String get reject => 'நிராகரி';
	@override String get viewRent => 'வாடகையைக் காண்க';
	@override String get openNavigationMenu => 'வழிசெலுத்தல் மெனுவைத் திற';
	@override String get seeAll => 'அனைத்தையும் காண்க';
	@override String get update => 'புதுப்பி';
	@override String get printTransaction => 'பரிவர்த்தனையை அச்சிடு';
	@override String get payoutRequest => 'பணம் வழங்கல் கோரிக்கை';
	@override String get addNew => '+ புதியதைச் சேர்';
	@override String get sendRequest => 'கோரிக்கையை அனுப்பு';
	@override String get print => 'அச்சிடு';
	@override String get requestForRefund => 'பணம் திரும்பக் கோரிக்கை';
	@override String get previous => 'முந்தையது';
	@override String get delete => 'நீக்கு';
	@override String get applyProperty => 'சொத்துக்கு விண்ணப்பி';
	@override String get viewApplication => 'விண்ணப்பத்தைக் காண்க';
	@override String get inviteTenant => 'குத்தகைதாரரை அழை';
	@override String get inviteRent => 'வாடகைக்கு அழை';
	@override String get cancel => 'ரத்துசெய்';
	@override String get accept => 'ஏற்கவும்';
	@override String get submit => 'சமர்ப்பி';
	@override String get yes => 'ஆம்';
	@override String get okay => 'சரி';
	@override String get confirm => 'உறுதிப்படுத்து';
	@override String get apply => 'விண்ணப்பி';
	@override String get reset => 'மீட்டமை';
	@override String get retry => 'மீண்டும் முயற்சி';
	@override String get viewAll => 'அனைத்தையும் காண்க';
	@override String get addMore => 'மேலும் சேர்';
	@override String get done => 'முடிந்தது';
}

// Path: pages
class _Translations$pages$ta implements Translations$pages$en {
	_Translations$pages$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$language$ta language = _Translations$pages$language$ta._(_root);
	@override late final _Translations$pages$onboard$ta onboard = _Translations$pages$onboard$ta._(_root);
	@override late final _Translations$pages$signIn$ta signIn = _Translations$pages$signIn$ta._(_root);
	@override late final _Translations$pages$forgotPassword$ta forgotPassword = _Translations$pages$forgotPassword$ta._(_root);
	@override late final _Translations$pages$otpVerification$ta otpVerification = _Translations$pages$otpVerification$ta._(_root);
	@override late final _Translations$pages$resetPassword$ta resetPassword = _Translations$pages$resetPassword$ta._(_root);
	@override late final _Translations$pages$signUp$ta signUp = _Translations$pages$signUp$ta._(_root);
	@override late final _Translations$pages$welcome$ta welcome = _Translations$pages$welcome$ta._(_root);
	@override late final _Translations$pages$aboutUs$ta aboutUs = _Translations$pages$aboutUs$ta._(_root);
	@override late final _Translations$pages$termsAndConditions$ta termsAndConditions = _Translations$pages$termsAndConditions$ta._(_root);
	@override late final _Translations$pages$notificationList$ta notificationList = _Translations$pages$notificationList$ta._(_root);
	@override late final _Translations$pages$contactUs$ta contactUs = _Translations$pages$contactUs$ta._(_root);
	@override late final _Translations$pages$cancelRenting$ta cancelRenting = _Translations$pages$cancelRenting$ta._(_root);
	@override late final _Translations$pages$invoiceDetails$ta invoiceDetails = _Translations$pages$invoiceDetails$ta._(_root);
	@override late final _Translations$pages$offlinePayment$ta offlinePayment = _Translations$pages$offlinePayment$ta._(_root);
	@override late final _Translations$pages$paymentStatus$ta paymentStatus = _Translations$pages$paymentStatus$ta._(_root);
	@override late final _Translations$pages$propertyDetails$ta propertyDetails = _Translations$pages$propertyDetails$ta._(_root);
	@override late final _Translations$pages$search$ta search = _Translations$pages$search$ta._(_root);
	@override late final _Translations$pages$subscriptionPlan$ta subscriptionPlan = _Translations$pages$subscriptionPlan$ta._(_root);
	@override late final _Translations$pages$landlordMaintenanceReport$ta landlordMaintenanceReport = _Translations$pages$landlordMaintenanceReport$ta._(_root);
}

// Path: enums
class _Translations$enums$ta implements Translations$enums$en {
	_Translations$enums$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$enums$propertyStatus$ta propertyStatus = _Translations$enums$propertyStatus$ta._(_root);
	@override late final _Translations$enums$propertyType$ta propertyType = _Translations$enums$propertyType$ta._(_root);
	@override late final _Translations$enums$propertyCategory$ta propertyCategory = _Translations$enums$propertyCategory$ta._(_root);
	@override late final _Translations$enums$applicationStatus$ta applicationStatus = _Translations$enums$applicationStatus$ta._(_root);
	@override late final _Translations$enums$myRentStatus$ta myRentStatus = _Translations$enums$myRentStatus$ta._(_root);
	@override late final _Translations$enums$maintenanceStatus$ta maintenanceStatus = _Translations$enums$maintenanceStatus$ta._(_root);
	@override late final _Translations$enums$tenantProfileType$ta tenantProfileType = _Translations$enums$tenantProfileType$ta._(_root);
	@override late final _Translations$enums$tenantType$ta tenantType = _Translations$enums$tenantType$ta._(_root);
	@override late final _Translations$enums$paymentStatus$ta paymentStatus = _Translations$enums$paymentStatus$ta._(_root);
	@override late final _Translations$enums$paymentOptions$ta paymentOptions = _Translations$enums$paymentOptions$ta._(_root);
	@override late final _Translations$enums$paymentType$ta paymentType = _Translations$enums$paymentType$ta._(_root);
	@override late final _Translations$enums$gender$ta gender = _Translations$enums$gender$ta._(_root);
	@override late final _Translations$enums$ecRelation$ta ecRelation = _Translations$enums$ecRelation$ta._(_root);
	@override late final _Translations$enums$vehicleType$ta vehicleType = _Translations$enums$vehicleType$ta._(_root);
	@override late final _Translations$enums$sortBy$ta sortBy = _Translations$enums$sortBy$ta._(_root);
	@override late final _Translations$enums$residentialType$ta residentialType = _Translations$enums$residentialType$ta._(_root);
	@override late final _Translations$enums$floorRange$ta floorRange = _Translations$enums$floorRange$ta._(_root);
	@override late final _Translations$enums$furnishings$ta furnishings = _Translations$enums$furnishings$ta._(_root);
	@override late final _Translations$enums$commercialPropertyType$ta commercialPropertyType = _Translations$enums$commercialPropertyType$ta._(_root);
	@override late final _Translations$enums$landPropertyType$ta landPropertyType = _Translations$enums$landPropertyType$ta._(_root);
	@override late final _Translations$enums$minimumRentalPeriod$ta minimumRentalPeriod = _Translations$enums$minimumRentalPeriod$ta._(_root);
	@override late final _Translations$enums$dropdownDateFilter$ta dropdownDateFilter = _Translations$enums$dropdownDateFilter$ta._(_root);
	@override late final _Translations$enums$bungalowType$ta bungalowType = _Translations$enums$bungalowType$ta._(_root);
}

// Path: common.nomineeMobile
class _Translations$common$nomineeMobile$ta implements Translations$common$nomineeMobile$en {
	_Translations$common$nomineeMobile$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get short => '${_root.common.nominee} கை. எண்.';
	@override String get full => '${_root.common.nominee} ${_root.common.mobileNumber}';
}

// Path: common.vehiclesInfo
class _Translations$common$vehiclesInfo$ta implements Translations$common$vehiclesInfo$en {
	_Translations$common$vehiclesInfo$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get plain => 'வாகனங்கள் தகவல்';
	@override String get optional => 'வாகனங்கள் தகவல் (${_root.common.optional})';
}

// Path: common.vehicleRegistrationNo
class _Translations$common$vehicleRegistrationNo$ta implements Translations$common$vehicleRegistrationNo$en {
	_Translations$common$vehicleRegistrationNo$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get normal => 'வாகனப் பதிவு எண்.';
	@override String get short => 'பதிவு எண்.';
	@override String get alt => 'தகடு எண்.';
}

// Path: exceptions.noApplicationFoundHint
class _Translations$exceptions$noApplicationFoundHint$ta implements Translations$exceptions$noApplicationFoundHint$en {
	_Translations$exceptions$noApplicationFoundHint$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String template({required String subject}) => 'விண்ணப்பம் எதுவும் காணப்படவில்லை!\n${subject} கிடைக்கும்போது இங்கே காட்டப்படும்.';
	@override late final _Translations$exceptions$noApplicationFoundHint$subjects$ta subjects = _Translations$exceptions$noApplicationFoundHint$subjects$ta._(_root);
}

// Path: exceptions.noPropertyFoundHint
class _Translations$exceptions$noPropertyFoundHint$ta implements Translations$exceptions$noPropertyFoundHint$en {
	_Translations$exceptions$noPropertyFoundHint$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get landlordHome => 'சொத்து எதுவும் காணப்படவில்லை!\nஇங்கே காண சொத்தை சேர்த்து முயற்சிக்கவும்.';
	@override String get tenantRecommended => 'பரிந்துரைக்கப்பட்ட சொத்துக்கள் எதுவும் காணப்படவில்லை\nதயவுசெய்து பின்னர் முயற்சிக்கவும்.';
	@override String get tenantAllProperty => 'சொத்துக்கள் கிடைக்கவில்லை\nதயவுசெய்து பின்னர் முயற்சிக்கவும்.';
}

// Path: exceptions.noStatusMaintenantFound
class _Translations$exceptions$noStatusMaintenantFound$ta implements Translations$exceptions$noStatusMaintenantFound$en {
	_Translations$exceptions$noStatusMaintenantFound$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => '${status} பராமரிப்பு எதுவும் காணப்படவில்லை.';
	@override String get tenant => 'பராமரிப்பு எதுவும் காணப்படவில்லை! இங்கே பார்க்க நீங்கள் பராமரிப்பு கோரிக்கையை உருவாக்கலாம்.';
}

// Path: exceptions.noStatusRefundReqFound
class _Translations$exceptions$noStatusRefundReqFound$ta implements Translations$exceptions$noStatusRefundReqFound$en {
	_Translations$exceptions$noStatusRefundReqFound$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => '${status} பணம் திரும்பக் கோரிக்கை எதுவும் காணப்படவில்லை!\nகிடைக்கும்போது பணம் திரும்பக் கோரிக்கையை இங்கே நீங்கள் பார்க்கலாம்.';
	@override String get tenant => 'பணம் திரும்பக் கோரிக்கை எதுவும் காணப்படவில்லை!\nஇங்கே காண நீங்கள் பணம் திரும்பக் கோரிக்கையை உருவாக்கலாம்.';
}

// Path: exceptions.refundRequestHint
class _Translations$exceptions$refundRequestHint$ta implements Translations$exceptions$refundRequestHint$en {
	_Translations$exceptions$refundRequestHint$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get inTenantList => 'குத்தகைதாரர் பணத்தை திரும்பப் பெற்றவுடன் பணம் திரும்பப் பெறுதலை அங்கீகரிப்பார்';
	@override String get tenantReqSuccess => 'நாங்கள் பணம் திரும்பக் கோரிக்கையை மதிப்பாய்வு செய்து 24 மணி நேரத்திற்குள் அதை அங்கீகரிப்போம்.';
}

// Path: exceptions.editProperty
class _Translations$exceptions$editProperty$ta implements Translations$exceptions$editProperty$en {
	_Translations$exceptions$editProperty$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get rentalChange => 'வாடகை சொத்து மாறுகிறது. இது அடுத்த மாத வாடகை கட்டணத்துக்கு மட்டுமே செல்லுபடியாகும் (பயனுள்ள).';
	@override String get deleteOnRent => 'உங்கள் சொத்து ஏற்கனவே குத்தகைதாரரால் வாடகைக்கு எடுக்கப்பட்டுள்ளது. முதலில் குத்தகைதாரரை அகற்றும் வரை அதை நீக்க முடியாது';
	@override String get alreayRented => 'இந்த சொத்து ஏற்கனவே வாடகைக்கு விடப்பட்டுள்ளது. தயவுசெய்து பின்னர் முயற்சிக்கவும்.\nஅல்லது மேலும் தகவலுக்கு வீட்டு உரிமையாளரைத் தொடர்பு கொள்ளலாம்.';
}

// Path: exceptions.rentInvitation
class _Translations$exceptions$rentInvitation$ta implements Translations$exceptions$rentInvitation$en {
	_Translations$exceptions$rentInvitation$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get landlordNoRentInvitation => 'வாடகை அழைப்பு எதுவும் காணப்படவில்லை!\nஇங்கே காண வாடகை அழைப்பை உருவாக்க முயற்சிக்கவும்.';
	@override String get tenantNoRentInvitation => 'வாடகை அழைப்பு எதுவும் காணப்படவில்லை!\nகிடைக்கும்போது வாடகை அழைப்பை இங்கே நீங்கள் பார்க்கலாம்.';
}

// Path: prompt.logout
class _Translations$prompt$logout$ta implements Translations$prompt$logout$en {
	_Translations$prompt$logout$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => _root.common.logout;
	@override String get message => 'நீங்கள் வெளியேற விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?';
}

// Path: prompt.application
class _Translations$prompt$application$ta implements Translations$prompt$application$en {
	_Translations$prompt$application$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'இந்த விண்ணப்பத்தை நீங்கள் ஏன் நிராகரிக்கிறீர்கள்?';
	@override late final _Translations$prompt$application$applicationSent$ta applicationSent = _Translations$prompt$application$applicationSent$ta._(_root);
}

// Path: prompt.labor
class _Translations$prompt$labor$ta implements Translations$prompt$labor$en {
	_Translations$prompt$labor$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$labor$delete$ta delete = _Translations$prompt$labor$delete$ta._(_root);
}

// Path: prompt.maintenanceRequest
class _Translations$prompt$maintenanceRequest$ta implements Translations$prompt$maintenanceRequest$en {
	_Translations$prompt$maintenanceRequest$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'இந்தக் கோரிக்கை ஏன் நிராகரிக்கப்படுகிறது?';
	@override String get processTitle => 'இந்த பராமரிப்பு கோரிக்கையைச் செயல்படுத்த நீங்கள் உறுதியாக இருக்கிறீர்களா?';
	@override String get completeTitle => 'வேலை முடிவடைந்ததா?';
}

// Path: prompt.withdrawMethod
class _Translations$prompt$withdrawMethod$ta implements Translations$prompt$withdrawMethod$en {
	_Translations$prompt$withdrawMethod$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get deleteTitle => 'பணம் எடுக்கும் முறையை நீக்கவா?';
	@override String get deleteDescription => 'இந்த பணம் எடுக்கும் முறையை நீக்க விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?';
}

// Path: prompt.unsavedChanges
class _Translations$prompt$unsavedChanges$ta implements Translations$prompt$unsavedChanges$en {
	_Translations$prompt$unsavedChanges$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'நீங்கள் பின்செல்ல விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?';
	@override String get message => 'மாற்றப்பட்ட புலங்கள் சேமிக்கப்படாது!';
}

// Path: prompt.property
class _Translations$prompt$property$ta implements Translations$prompt$property$en {
	_Translations$prompt$property$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$property$delete$ta delete = _Translations$prompt$property$delete$ta._(_root);
}

// Path: prompt.rentInvitation
class _Translations$prompt$rentInvitation$ta implements Translations$prompt$rentInvitation$en {
	_Translations$prompt$rentInvitation$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$rentInvitation$landlordApprove$ta landlordApprove = _Translations$prompt$rentInvitation$landlordApprove$ta._(_root);
	@override late final _Translations$prompt$rentInvitation$tenantAccept$ta tenantAccept = _Translations$prompt$rentInvitation$tenantAccept$ta._(_root);
}

// Path: prompt.sessionExpired
class _Translations$prompt$sessionExpired$ta implements Translations$prompt$sessionExpired$en {
	_Translations$prompt$sessionExpired$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'அமர்வு காலாவதியானது';
	@override String get message => 'உங்கள் அமர்வு காலாவதியாகிவிட்டது. தயவுசெய்து மீண்டும் உள்நுழையவும்';
	@override String get action => 'உள்நுழைக';
}

// Path: prompt.noInternet
class _Translations$prompt$noInternet$ta implements Translations$prompt$noInternet$en {
	_Translations$prompt$noInternet$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'இணைய இணைப்பு இல்லை';
	@override String get message => 'தயவுசெய்து உங்கள் வைஃபை மொபைல் நெட்வொர்க் இணைப்பைச் சரிபார்த்து மீண்டும் முயற்சிக்கவும்';
	@override String get action => 'மீண்டும் முயற்சிக்கவும்';
}

// Path: prompt.permissionHandler
class _Translations$prompt$permissionHandler$ta implements Translations$prompt$permissionHandler$en {
	_Translations$prompt$permissionHandler$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'அனுமதி தேவை!';
	@override String get message => 'பயன்பாட்டு அமைப்புகளில் நீங்கள் அனுமதிகளை வழங்க வேண்டும். நீங்கள் இப்போது அமைப்புகளைத் திறக்க விரும்புகிறீர்களா?';
}

// Path: prompt.imagePicker
class _Translations$prompt$imagePicker$ta implements Translations$prompt$imagePicker$en {
	_Translations$prompt$imagePicker$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'விருப்பத்தைத் தேர்ந்தெடுக்கவும்';
	@override String get gallery => 'கேலரி';
	@override String get camera => 'கேமரா';
}

// Path: prompt.verificationDialog
class _Translations$prompt$verificationDialog$ta implements Translations$prompt$verificationDialog$en {
	_Translations$prompt$verificationDialog$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'உங்கள் மின்னஞ்சலை சரிபார்க்கவும்';
	@override String get message => 'நாங்கள் ஒரு சரிபார்ப்புக் குறியீடு மின்னஞ்சலை அனுப்பியுள்ளோம்';
	@override String messageWithEmail({required String? email}) => '${_root.prompt.verificationDialog.message} க்கு ${email}';
}

// Path: prompt.notification
class _Translations$prompt$notification$ta implements Translations$prompt$notification$en {
	_Translations$prompt$notification$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get clearTitle => 'அறிவிப்புகளை அழிக்கவா?';
	@override String get clearMessage => 'அனைத்து அறிவிப்புகளையும் அழிக்க விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?';
}

// Path: prompt.genericDeletePrompt
class _Translations$prompt$genericDeletePrompt$ta implements Translations$prompt$genericDeletePrompt$en {
	_Translations$prompt$genericDeletePrompt$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String title({required String item}) => 'நீங்கள் இந்த ${item} ஐ நீக்க விரும்புகிறீர்களா?';
}

// Path: prompt.subscriptionModal
class _Translations$prompt$subscriptionModal$ta implements Translations$prompt$subscriptionModal$en {
	_Translations$prompt$subscriptionModal$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'சந்தா காலாவதியானது!';
	@override String get message => 'தொடர சந்தா செலுத்துங்கள்.';
}

// Path: form.fullName
class _Translations$form$fullName$ta implements Translations$form$fullName$en {
	_Translations$form$fullName$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.fullName;
	@override String get hint => '${_root.common.fullName} ஐ உள்ளிடவும்';
	@override late final _Translations$form$fullName$errors$ta errors = _Translations$form$fullName$errors$ta._(_root);
}

// Path: form.email
class _Translations$form$email$ta implements Translations$form$email$en {
	_Translations$form$email$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.email;
	@override String get hint => 'உங்கள் ${_root.common.email} ஐ உள்ளிடவும்';
	@override late final _Translations$form$email$errors$ta errors = _Translations$form$email$errors$ta._(_root);
}

// Path: form.password
class _Translations$form$password$ta implements Translations$form$password$en {
	_Translations$form$password$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.password;
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$password$errors$ta errors = _Translations$form$password$errors$ta._(_root);
}

// Path: form.confirmPassword
class _Translations$form$confirmPassword$ta implements Translations$form$confirmPassword$en {
	_Translations$form$confirmPassword$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => 'உறுதிப்படுத்த ${_root.common.password}';
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$confirmPassword$errors$ta errors = _Translations$form$confirmPassword$errors$ta._(_root);
}

// Path: form.mobileNumber
class _Translations$form$mobileNumber$ta implements Translations$form$mobileNumber$en {
	_Translations$form$mobileNumber$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.mobileNumber;
	@override String get hint => '(+60) 555-0123';
	@override late final _Translations$form$mobileNumber$errors$ta errors = _Translations$form$mobileNumber$errors$ta._(_root);
}

// Path: form.address1
class _Translations$form$address1$ta implements Translations$form$address1$en {
	_Translations$form$address1$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 1';
	@override String get hint => 'வீட்டு எண் மற்றும் தெருப் பெயர்';
	@override late final _Translations$form$address1$errors$ta errors = _Translations$form$address1$errors$ta._(_root);
}

// Path: form.address2
class _Translations$form$address2$ta implements Translations$form$address2$en {
	_Translations$form$address2$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 2';
	@override String get hint => 'அபார்ட்மெண்ட், சூட், அலகு, முதலியன';
	@override late final _Translations$form$address2$errors$ta errors = _Translations$form$address2$errors$ta._(_root);
}

// Path: form.postalCode
class _Translations$form$postalCode$ta implements Translations$form$postalCode$en {
	_Translations$form$postalCode$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.postalCode;
	@override String get hint => '${_root.common.postalCode} ஐ உள்ளிடவும்';
	@override late final _Translations$form$postalCode$errors$ta errors = _Translations$form$postalCode$errors$ta._(_root);
}

// Path: form.city
class _Translations$form$city$ta implements Translations$form$city$en {
	_Translations$form$city$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.city;
	@override String get hint => '${_root.common.city} பெயரை உள்ளிடவும்.';
	@override late final _Translations$form$city$errors$ta errors = _Translations$form$city$errors$ta._(_root);
}

// Path: form.state
class _Translations$form$state$ta implements Translations$form$state$en {
	_Translations$form$state$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.state;
	@override String get hint => '${_root.common.state} பெயரை உள்ளிடவும்.';
	@override late final _Translations$form$state$errors$ta errors = _Translations$form$state$errors$ta._(_root);
}

// Path: form.country
class _Translations$form$country$ta implements Translations$form$country$en {
	_Translations$form$country$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.country;
	@override String get hint => '${_root.common.country} ஐ தேர்ந்தெடுக்கவும்.';
	@override late final _Translations$form$country$errors$ta errors = _Translations$form$country$errors$ta._(_root);
}

// Path: form.otp
class _Translations$form$otp$ta implements Translations$form$otp$en {
	_Translations$form$otp$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$otp$errors$ta errors = _Translations$form$otp$errors$ta._(_root);
}

// Path: form.title
class _Translations$form$title$ta implements Translations$form$title$en {
	_Translations$form$title$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => 'தலைப்பு';
	@override String get hint => 'தலைப்பை உள்ளிடவும்';
	@override late final _Translations$form$title$errors$ta errors = _Translations$form$title$errors$ta._(_root);
}

// Path: form.date
class _Translations$form$date$ta implements Translations$form$date$en {
	_Translations$form$date$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${_root.form.date.label(label: label)} ஐ தேர்ந்தெடுக்கவும்';
	@override late final _Translations$form$date$errors$ta errors = _Translations$form$date$errors$ta._(_root);
}

// Path: form.reason
class _Translations$form$reason$ta implements Translations$form$reason$en {
	_Translations$form$reason$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => 'காரணம்';
	@override String get hint => 'காரணத்தை உள்ளிடவும்';
	@override late final _Translations$form$reason$errors$ta errors = _Translations$form$reason$errors$ta._(_root);
}

// Path: form.withdrawMethod
class _Translations$form$withdrawMethod$ta implements Translations$form$withdrawMethod$en {
	_Translations$form$withdrawMethod$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.withdrawMethod;
	@override String get hint => '${_root.common.withdrawMethod} ஐ தேர்ந்தெடுக்கவும்';
	@override late final _Translations$form$withdrawMethod$errors$ta errors = _Translations$form$withdrawMethod$errors$ta._(_root);
}

// Path: form.fileField
class _Translations$form$fileField$ta implements Translations$form$fileField$en {
	_Translations$form$fileField$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${label} ஐ பதிவேற்றவும்';
	@override late final _Translations$form$fileField$errors$ta errors = _Translations$form$fileField$errors$ta._(_root);
}

// Path: form.note
class _Translations$form$note$ta implements Translations$form$note$en {
	_Translations$form$note$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String label({required String note}) => '${note}';
	@override String hint({required String note}) => '${_root.form.note.label(note: note)} ஐ உள்ளிடவும்';
	@override late final _Translations$form$note$errors$ta errors = _Translations$form$note$errors$ta._(_root);
}

// Path: form.gender
class _Translations$form$gender$ta implements Translations$form$gender$en {
	_Translations$form$gender$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.gender;
	@override String get hint => '${_root.common.gender} ஐ தேர்ந்தெடுக்கவும்';
	@override late final _Translations$form$gender$errors$ta errors = _Translations$form$gender$errors$ta._(_root);
}

// Path: form.anyField
class _Translations$form$anyField$ta implements Translations$form$anyField$en {
	_Translations$form$anyField$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${_root.form.anyField.label(label: label)} ஐ உள்ளிடவும்';
	@override late final _Translations$form$anyField$errors$ta errors = _Translations$form$anyField$errors$ta._(_root);
}

// Path: form.anyDropdown
class _Translations$form$anyDropdown$ta implements Translations$form$anyDropdown$en {
	_Translations$form$anyDropdown$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${_root.form.anyDropdown.label(label: label)} ஐ தேர்ந்தெடுக்கவும்';
	@override late final _Translations$form$anyDropdown$errors$ta errors = _Translations$form$anyDropdown$errors$ta._(_root);
}

// Path: pages.language
class _Translations$pages$language$ta implements Translations$pages$language$en {
	_Translations$pages$language$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => '${_root.action.select} ${_root.common.language} ஐத் தேர்ந்தெடுக்கவும்';
}

// Path: pages.onboard
class _Translations$pages$onboard$ta implements Translations$pages$onboard$en {
	_Translations$pages$onboard$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$ta onboardData = _Translations$pages$onboard$onboardData$ta._(_root);
}

// Path: pages.signIn
class _Translations$pages$signIn$ta implements Translations$pages$signIn$en {
	_Translations$pages$signIn$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'மீண்டும் வருக';
	@override String get subtitle => 'அற்புதமான பயணத்தைத் தொடங்க இப்போது உள்நுழையவும்.';
	@override late final _Translations$pages$signIn$extra$ta extra = _Translations$pages$signIn$extra$ta._(_root);
}

// Path: pages.forgotPassword
class _Translations$pages$forgotPassword$ta implements Translations$pages$forgotPassword$en {
	_Translations$pages$forgotPassword$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'கடவுச்சொல்லை மறந்துவிட்டீர்களா';
	@override String get subtitle => 'உங்கள் கடவுச்சொல்லை மீட்டெடுக்க உங்கள் மின்னஞ்சல் முகவரியை உள்ளிடவும்.';
}

// Path: pages.otpVerification
class _Translations$pages$otpVerification$ta implements Translations$pages$otpVerification$en {
	_Translations$pages$otpVerification$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'சரிபார்ப்பு';
	@override String subtitle({required String email}) => '6 இலக்க PIN உங்கள் மின்னஞ்சல் முகவரிக்கு அனுப்பப்பட்டுள்ளது. ${email}';
	@override late final _Translations$pages$otpVerification$extra$ta extra = _Translations$pages$otpVerification$extra$ta._(_root);
}

// Path: pages.resetPassword
class _Translations$pages$resetPassword$ta implements Translations$pages$resetPassword$en {
	_Translations$pages$resetPassword$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'கடவுச்சொல்லை மீட்டமை';
	@override String get subtitle => 'உங்கள் கடவுச்சொல்லை மீட்டமைத்து உங்கள் கணக்கில் உள்நுழையவும்';
	@override late final _Translations$pages$resetPassword$extra$ta extra = _Translations$pages$resetPassword$extra$ta._(_root);
}

// Path: pages.signUp
class _Translations$pages$signUp$ta implements Translations$pages$signUp$en {
	_Translations$pages$signUp$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ஒரு கணக்கை உருவாக்கவும்';
	@override String get subtitle => 'அற்புதமான பயணத்தைத் தொடங்க இப்போது பதிவு செய்க';
	@override late final _Translations$pages$signUp$extra$ta extra = _Translations$pages$signUp$extra$ta._(_root);
}

// Path: pages.welcome
class _Translations$pages$welcome$ta implements Translations$pages$welcome$en {
	_Translations$pages$welcome$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'நீங்கள் யார்?';
	@override String get subtitle => 'கீழே உள்ள விருப்பத்தைத் தேர்ந்தெடுக்கவும்.';
	@override late final _Translations$pages$welcome$extra$ta extra = _Translations$pages$welcome$extra$ta._(_root);
}

// Path: pages.aboutUs
class _Translations$pages$aboutUs$ta implements Translations$pages$aboutUs$en {
	_Translations$pages$aboutUs$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.aboutUs;
}

// Path: pages.termsAndConditions
class _Translations$pages$termsAndConditions$ta implements Translations$pages$termsAndConditions$en {
	_Translations$pages$termsAndConditions$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.termsAndConditions;
}

// Path: pages.notificationList
class _Translations$pages$notificationList$ta implements Translations$pages$notificationList$en {
	_Translations$pages$notificationList$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'அறிவிப்புகள்';
}

// Path: pages.contactUs
class _Translations$pages$contactUs$ta implements Translations$pages$contactUs$en {
	_Translations$pages$contactUs$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.contactUs;
	@override late final _Translations$pages$contactUs$extra$ta extra = _Translations$pages$contactUs$extra$ta._(_root);
}

// Path: pages.cancelRenting
class _Translations$pages$cancelRenting$ta implements Translations$pages$cancelRenting$en {
	_Translations$pages$cancelRenting$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.cancelRenting;
	@override String get title => 'நீங்கள் ஏன் ${_root.common.cancelRenting} செய்கிறீர்கள்?';
	@override late final _Translations$pages$cancelRenting$form$ta form = _Translations$pages$cancelRenting$form$ta._(_root);
}

// Path: pages.invoiceDetails
class _Translations$pages$invoiceDetails$ta implements Translations$pages$invoiceDetails$en {
	_Translations$pages$invoiceDetails$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.viewDetails;
}

// Path: pages.offlinePayment
class _Translations$pages$offlinePayment$ta implements Translations$pages$offlinePayment$en {
	_Translations$pages$offlinePayment$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'ஆஃப்லைன் கட்டணம்';
	@override late final _Translations$pages$offlinePayment$form$ta form = _Translations$pages$offlinePayment$form$ta._(_root);
	@override late final _Translations$pages$offlinePayment$extra$ta extra = _Translations$pages$offlinePayment$extra$ta._(_root);
}

// Path: pages.paymentStatus
class _Translations$pages$paymentStatus$ta implements Translations$pages$paymentStatus$en {
	_Translations$pages$paymentStatus$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$paymentStatus$success$ta success = _Translations$pages$paymentStatus$success$ta._(_root);
	@override late final _Translations$pages$paymentStatus$fail$ta fail = _Translations$pages$paymentStatus$fail$ta._(_root);
}

// Path: pages.propertyDetails
class _Translations$pages$propertyDetails$ta implements Translations$pages$propertyDetails$en {
	_Translations$pages$propertyDetails$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$propertyDetails$extra$ta extra = _Translations$pages$propertyDetails$extra$ta._(_root);
}

// Path: pages.search
class _Translations$pages$search$ta implements Translations$pages$search$en {
	_Translations$pages$search$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'தேடல்';
	@override late final _Translations$pages$search$extra$ta extra = _Translations$pages$search$extra$ta._(_root);
}

// Path: pages.subscriptionPlan
class _Translations$pages$subscriptionPlan$ta implements Translations$pages$subscriptionPlan$en {
	_Translations$pages$subscriptionPlan$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'உங்கள் திட்டத்தைத் தேர்ந்தெடுக்கவும்';
	@override late final _Translations$pages$subscriptionPlan$extra$ta extra = _Translations$pages$subscriptionPlan$extra$ta._(_root);
}

// Path: pages.landlordMaintenanceReport
class _Translations$pages$landlordMaintenanceReport$ta implements Translations$pages$landlordMaintenanceReport$en {
	_Translations$pages$landlordMaintenanceReport$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override TextSpan totalMaintenanceCost({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'மொத்த பராமரிப்பு செலவு: '),
		amount,
	]);
	@override String get maintenancePending => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}';
	@override String get maintenanceProcessing => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}';
	@override String get maintenanceCompleted => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}';
	@override String get maintenanceRejected => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}';
}

// Path: enums.propertyStatus
class _Translations$enums$propertyStatus$ta implements Translations$enums$propertyStatus$en {
	_Translations$enums$propertyStatus$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get allProperty => 'அனைத்து சொத்து';
	@override String get pending => 'நிலுவையில் உள்ளது';
	@override String get active => 'செயலில் உள்ளது';
	@override String get inactive => 'செயலில் இல்லை';
	@override String get rejected => 'நிராகரிக்கப்பட்டது';
}

// Path: enums.propertyType
class _Translations$enums$propertyType$ta implements Translations$enums$propertyType$en {
	_Translations$enums$propertyType$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get rent => 'வாடகை';
	@override String get sale => 'விற்பனை';
}

// Path: enums.propertyCategory
class _Translations$enums$propertyCategory$ta implements Translations$enums$propertyCategory$en {
	_Translations$enums$propertyCategory$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get apartment => 'அடுக்குமாடி குடியிருப்பு';
	@override String get house => 'வீடு';
	@override String get commercial => 'வணிகம்';
	@override String get land => 'நிலம்';
	@override String get room => 'அறை';
	@override String get unitOrFlat => 'அலகு / பிளாட்';
	@override String get bungalow => 'பங்களா';
	@override String get plot => 'மனை';
}

// Path: enums.applicationStatus
class _Translations$enums$applicationStatus$ta implements Translations$enums$applicationStatus$en {
	_Translations$enums$applicationStatus$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get all => 'அனைத்தும்';
	@override String get pending => 'நிலுவையில் உள்ளது';
	@override String get processing => 'செயலாக்கத்தில் உள்ளது';
	@override String get approved => 'அங்கீகரிக்கப்பட்டது';
	@override String get rejected => 'நிராகரிக்கப்பட்டது';
}

// Path: enums.myRentStatus
class _Translations$enums$myRentStatus$ta implements Translations$enums$myRentStatus$en {
	_Translations$enums$myRentStatus$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get pending => 'நிலுவையில் உள்ளது';
	@override String get processing => 'செயலாக்கத்தில் உள்ளது';
	@override String get active => 'செயலில் உள்ளது';
	@override String get expired => 'காலாவதியானது';
	@override String get cancelled => 'ரத்து செய்யப்பட்டது';
}

// Path: enums.maintenanceStatus
class _Translations$enums$maintenanceStatus$ta implements Translations$enums$maintenanceStatus$en {
	_Translations$enums$maintenanceStatus$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get pending => 'நிலுவையில் உள்ளது';
	@override String get processing => 'செயலாக்கத்தில் உள்ளது';
	@override String get rejected => 'நிராகரிக்கப்பட்டது';
	@override String get completed => 'பூர்த்தி செய்யப்பட்டது';
}

// Path: enums.tenantProfileType
class _Translations$enums$tenantProfileType$ta implements Translations$enums$tenantProfileType$en {
	_Translations$enums$tenantProfileType$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get privateIndividual => 'தனிநபர் (தனியார்)';
	@override String get company => 'நிறுவனம்';
}

// Path: enums.tenantType
class _Translations$enums$tenantType$ta implements Translations$enums$tenantType$en {
	_Translations$enums$tenantType$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get newTenant => 'புதிய குத்தகைதாரர்';
	@override String get activeTenant => 'செயலில் உள்ள குத்தகைதாரர்';
	@override String get expiredTenant => 'காலாவதியான குத்தகைதாரர்';
}

// Path: enums.paymentStatus
class _Translations$enums$paymentStatus$ta implements Translations$enums$paymentStatus$en {
	_Translations$enums$paymentStatus$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get all => 'அனைத்தும்';
	@override String get pending => 'நிலுவையில் உள்ளது';
	@override String get paid => 'செலுத்தியது';
	@override String get unpaid => 'செலுத்தாதது';
	@override String get rejected => 'நிராகரிக்கப்பட்டது';
	@override String get refund => 'பணம் திரும்பப்பெறுதல்';
}

// Path: enums.paymentOptions
class _Translations$enums$paymentOptions$ta implements Translations$enums$paymentOptions$en {
	_Translations$enums$paymentOptions$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get onlinePayment => 'ஆன்லைன் கட்டணம்';
	@override String get offlinePayment => 'ஆஃப்லைன் கட்டணம்';
}

// Path: enums.paymentType
class _Translations$enums$paymentType$ta implements Translations$enums$paymentType$en {
	_Translations$enums$paymentType$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get securityDeposit => 'பாதுகாப்பு வைப்பு';
	@override String get rentPayment => 'வாடகை கட்டணம்';
	@override String get subscription => 'சந்தா';
}

// Path: enums.gender
class _Translations$enums$gender$ta implements Translations$enums$gender$en {
	_Translations$enums$gender$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get male => 'ஆண்';
	@override String get female => 'பெண்';
	@override String get other => 'மற்றவை';
}

// Path: enums.ecRelation
class _Translations$enums$ecRelation$ta implements Translations$enums$ecRelation$en {
	_Translations$enums$ecRelation$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get wife => 'மனைவி';
	@override String get parent => 'பெற்றோர்';
	@override String get friend => 'நண்பர்';
	@override String get brother => 'சகோதரர்';
	@override String get sister => 'சகோதரி';
	@override String get child => 'குழந்தை';
}

// Path: enums.vehicleType
class _Translations$enums$vehicleType$ta implements Translations$enums$vehicleType$en {
	_Translations$enums$vehicleType$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get car => 'கார்';
	@override String get motorcycles => 'மோட்டார் சைக்கிள்கள்';
	@override String get lorry => 'லாரி';
}

// Path: enums.sortBy
class _Translations$enums$sortBy$ta implements Translations$enums$sortBy$en {
	_Translations$enums$sortBy$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get lowToHigh => 'குறைந்ததில் இருந்து அதிகமானது';
	@override String get highToLow => 'அதிகமானது முதல் குறைந்தது';
}

// Path: enums.residentialType
class _Translations$enums$residentialType$ta implements Translations$enums$residentialType$en {
	_Translations$enums$residentialType$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get flat => 'பிளாட்';
	@override String get apartment => 'அடுக்குமாடி குடியிருப்பு';
	@override String get condominium => 'கண்டோமினியம்';
	@override String get serviceResidence => 'சேவை குடியிருப்பு';
	@override String get studio => 'ஸ்டுடியோ';
	@override String get duplex => 'டூப்ளக்ஸ்';
	@override String get townhouseCondo => 'டவுன்ஹவுஸ் கண்டோ';
	@override String get condo => 'கண்டோ / சேவை குடியிருப்பு / பென்ட்ஹவுஸ்';
	@override String get house => 'வீடுகள்';
	@override String get shoplot => 'ஷாப்லாட்';
	@override String get sharing => 'வீடு / பிளாட்டைப் பகிர்ந்துகொள்வது';
	@override String get others => 'மற்றவை';
}

// Path: enums.floorRange
class _Translations$enums$floorRange$ta implements Translations$enums$floorRange$en {
	_Translations$enums$floorRange$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get high => 'உயரம்';
	@override String get medium => 'நடுத்தரம்';
	@override String get low => 'குறைவானது';
}

// Path: enums.furnishings
class _Translations$enums$furnishings$ta implements Translations$enums$furnishings$en {
	_Translations$enums$furnishings$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get fullyFurnished => 'முழுமையாக தளபாடங்களுடன்';
	@override String get partiallyFurnished => 'பகுதி தளபாடங்களுடன்';
	@override String get notFurnished => 'தளபாடங்கள் இல்லாதது';
}

// Path: enums.commercialPropertyType
class _Translations$enums$commercialPropertyType$ta implements Translations$enums$commercialPropertyType$en {
	_Translations$enums$commercialPropertyType$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get officeSpace => 'அலுவலக இடம்';
	@override String get retailSpace => 'சில்லறை வணிக இடம்';
	@override String get shopLot => 'கடை லாட்';
	@override String get warehouseFactory => 'கிடங்கு / தொழிற்சாலை';
	@override String get hotelResort => 'ஹோட்டல் / ரிசார்ட்';
	@override String get sofo => 'சோஃபோ';
	@override String get soho => 'சோஹோ';
	@override String get sovo => 'ஸோவோ';
	@override String get others => 'மற்றவை';
}

// Path: enums.landPropertyType
class _Translations$enums$landPropertyType$ta implements Translations$enums$landPropertyType$en {
	_Translations$enums$landPropertyType$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get residential => 'குடியிருப்பு';
	@override String get industrial => 'தொழில்துறை';
	@override String get agricultural => 'விவசாயம்';
	@override String get commercial => 'வணிகம்';
	@override String get mixedDevelopment => 'கலப்பு மேம்பாடு';
	@override String get others => 'மற்றவை';
}

// Path: enums.minimumRentalPeriod
class _Translations$enums$minimumRentalPeriod$ta implements Translations$enums$minimumRentalPeriod$en {
	_Translations$enums$minimumRentalPeriod$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get sixMonths => '6 மாதங்கள்';
	@override String get oneYear => '1 வருடம்';
	@override String get oneAndHalfYears => '1.5 வருடங்கள்';
	@override String get twoYears => '2 வருடங்கள்';
	@override String get twoAndHalfYears => '2.5 வருடங்கள்';
}

// Path: enums.dropdownDateFilter
class _Translations$enums$dropdownDateFilter$ta implements Translations$enums$dropdownDateFilter$en {
	_Translations$enums$dropdownDateFilter$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get daily => 'தினசரி';
	@override String get weekly => 'வாராந்திர';
	@override String get monthly => 'மாதாந்திர';
	@override String get yearly => 'ஆண்டுதோறும்';
	@override String get custom => 'விருப்பப்படி';
}

// Path: enums.bungalowType
class _Translations$enums$bungalowType$ta implements Translations$enums$bungalowType$en {
	_Translations$enums$bungalowType$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get modern => 'நவீன';
	@override String get cottage => 'குடிசை';
	@override String get luxury => 'ஆடம்பர';
	@override String get ecoSmart => 'சுற்றுச்சூழல் / ஸ்மார்ட்';
	@override String get beachSide => 'கடற்கரை ஓரம்';
	@override String get others => 'மற்றவை';
}

// Path: exceptions.noApplicationFoundHint.subjects
class _Translations$exceptions$noApplicationFoundHint$subjects$ta implements Translations$exceptions$noApplicationFoundHint$subjects$en {
	_Translations$exceptions$noApplicationFoundHint$subjects$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get tenant => 'உங்கள் விண்ணப்பம்';
	@override String get landlord => 'குத்தகைதாரரின் விண்ணப்பம்';
}

// Path: prompt.application.applicationSent
class _Translations$prompt$application$applicationSent$ta implements Translations$prompt$application$applicationSent$en {
	_Translations$prompt$application$applicationSent$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get successfully => 'விண்ணப்பம் வெற்றிகரமாக அனுப்பப்பட்டது!';
	@override String get sucessDescription => 'இந்த விண்ணப்பத்தை உங்கள் விண்ணப்பப் பட்டியலில் பார்க்கலாம்';
}

// Path: prompt.labor.delete
class _Translations$prompt$labor$delete$ta implements Translations$prompt$labor$delete$en {
	_Translations$prompt$labor$delete$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'வேலையை நீக்கவா?';
	@override String get description => 'இந்த வேலையை நீக்க விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?';
}

// Path: prompt.property.delete
class _Translations$prompt$property$delete$ta implements Translations$prompt$property$delete$en {
	_Translations$prompt$property$delete$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'சொத்தை நீக்கவா?';
	@override String get message => 'இந்தச் சொத்தை நீக்க விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?';
}

// Path: prompt.rentInvitation.landlordApprove
class _Translations$prompt$rentInvitation$landlordApprove$ta implements Translations$prompt$rentInvitation$landlordApprove$en {
	_Translations$prompt$rentInvitation$landlordApprove$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'இந்த வாடகையை அங்கீகரிக்க விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?';
	@override String get description => 'குத்தகைதாரரால் கையொப்பமிடப்பட்ட ஒப்பந்தத்தை நீங்கள் மதிப்பாய்வு செய்துள்ளீர்கள் என்பதை உறுதிப்படுத்தவும்.';
}

// Path: prompt.rentInvitation.tenantAccept
class _Translations$prompt$rentInvitation$tenantAccept$ta implements Translations$prompt$rentInvitation$tenantAccept$en {
	_Translations$prompt$rentInvitation$tenantAccept$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'இந்த அழைப்பை ஏற்க விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?';
	@override String get description => 'நீங்கள் ஒப்பந்த PDF கோப்பை பதிவிறக்கம் செய்துள்ளீர்கள் என்பதை உறுதிப்படுத்தவும்!';
}

// Path: form.fullName.errors
class _Translations$form$fullName$errors$ta implements Translations$form$fullName$errors$en {
	_Translations$form$fullName$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get required => 'தயவுசெய்து உங்கள் ${_root.common.fullName} ஐ உள்ளிடவும்';
}

// Path: form.email.errors
class _Translations$form$email$errors$ta implements Translations$form$email$errors$en {
	_Translations$form$email$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get required => 'தயவுசெய்து உங்கள் ${_root.common.email} முகவரியை உள்ளிடவும்';
	@override String get invalid => '⦸ தவறான மின்னஞ்சல், தயவுசெய்து மீண்டும் முயற்சிக்கவும்';
}

// Path: form.password.errors
class _Translations$form$password$errors$ta implements Translations$form$password$errors$en {
	_Translations$form$password$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get required => 'தயவுசெய்து உங்கள் ${_root.common.password} ஐ உள்ளிடவும்';
	@override String minLength({required Object count}) => 'கடவுச்சொல் குறைந்தது ${count} எழுத்துக்களைக் கொண்டிருக்க வேண்டும்!';
}

// Path: form.confirmPassword.errors
class _Translations$form$confirmPassword$errors$ta implements Translations$form$confirmPassword$errors$en {
	_Translations$form$confirmPassword$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get required => 'தயவுசெய்து உங்கள் ${_root.common.password} ஐ உள்ளிடவும்';
	@override String get notMatched => 'உறுதிப்படுத்திய கடவுச்சொல் பொருந்தவில்லை!';
}

// Path: form.mobileNumber.errors
class _Translations$form$mobileNumber$errors$ta implements Translations$form$mobileNumber$errors$en {
	_Translations$form$mobileNumber$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get required => 'தயவுசெய்து உங்கள் ${_root.common.mobileNumber} ஐ உள்ளிடவும்';
}

// Path: form.address1.errors
class _Translations$form$address1$errors$ta implements Translations$form$address1$errors$en {
	_Translations$form$address1$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get required => 'தயவுசெய்து உங்கள் ${_root.form.address1.label} ஐ உள்ளிடவும்';
}

// Path: form.address2.errors
class _Translations$form$address2$errors$ta implements Translations$form$address2$errors$en {
	_Translations$form$address2$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get required => 'தயவுசெய்து உங்கள் ${_root.form.address2.label} ஐ உள்ளிடவும்';
}

// Path: form.postalCode.errors
class _Translations$form$postalCode$errors$ta implements Translations$form$postalCode$errors$en {
	_Translations$form$postalCode$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get required => 'தயவுசெய்து உங்கள் ${_root.common.postalCode} ஐ உள்ளிடவும்';
}

// Path: form.city.errors
class _Translations$form$city$errors$ta implements Translations$form$city$errors$en {
	_Translations$form$city$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get required => 'தயவுசெய்து உங்கள் ${_root.common.city} பெயரை உள்ளிடவும்.';
}

// Path: form.state.errors
class _Translations$form$state$errors$ta implements Translations$form$state$errors$en {
	_Translations$form$state$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get required => 'தயவுசெய்து உங்கள் ${_root.common.state} பெயரை உள்ளிடவும்.';
}

// Path: form.country.errors
class _Translations$form$country$errors$ta implements Translations$form$country$errors$en {
	_Translations$form$country$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get required => 'தயவுசெய்து உங்கள் ${_root.common.country} ஐ தேர்ந்தெடுக்கவும்';
}

// Path: form.otp.errors
class _Translations$form$otp$errors$ta implements Translations$form$otp$errors$en {
	_Translations$form$otp$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get required => 'தயவுசெய்து OTP ஐ உள்ளிடவும்.';
	@override String get invalid => 'தயவுசெய்து சரியான OTP ஐ உள்ளிடவும்.';
}

// Path: form.title.errors
class _Translations$form$title$errors$ta implements Translations$form$title$errors$en {
	_Translations$form$title$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get required => 'தயவுசெய்து தலைப்பை உள்ளிடவும்';
}

// Path: form.date.errors
class _Translations$form$date$errors$ta implements Translations$form$date$errors$en {
	_Translations$form$date$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'தயவுசெய்து ${_root.form.date.label(label: label)} ஐ தேர்ந்தெடுக்கவும்';
}

// Path: form.reason.errors
class _Translations$form$reason$errors$ta implements Translations$form$reason$errors$en {
	_Translations$form$reason$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get required => 'தயவுசெய்து காரணத்தை உள்ளிடவும்';
}

// Path: form.withdrawMethod.errors
class _Translations$form$withdrawMethod$errors$ta implements Translations$form$withdrawMethod$errors$en {
	_Translations$form$withdrawMethod$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get required => 'தயவுசெய்து ${_root.common.withdrawMethod} ஐ தேர்ந்தெடுக்கவும்';
}

// Path: form.fileField.errors
class _Translations$form$fileField$errors$ta implements Translations$form$fileField$errors$en {
	_Translations$form$fileField$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'தயவுசெய்து ${label} ஐ தேர்ந்தெடுக்கவும்';
}

// Path: form.note.errors
class _Translations$form$note$errors$ta implements Translations$form$note$errors$en {
	_Translations$form$note$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String required({required String note}) => 'தயவுசெய்து ${_root.form.note.label(note: note)} ஐ உள்ளிடவும்';
}

// Path: form.gender.errors
class _Translations$form$gender$errors$ta implements Translations$form$gender$errors$en {
	_Translations$form$gender$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get required => 'தயவுசெய்து ${_root.common.gender} ஐ தேர்ந்தெடுக்கவும்';
}

// Path: form.anyField.errors
class _Translations$form$anyField$errors$ta implements Translations$form$anyField$errors$en {
	_Translations$form$anyField$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'தயவுசெய்து ${_root.form.anyField.label(label: label)} ஐ உள்ளிடவும்';
	@override String invalid({required String label}) => 'தயவுசெய்து சரியான ${_root.form.anyField.label(label: label)} ஐ உள்ளிடவும்';
}

// Path: form.anyDropdown.errors
class _Translations$form$anyDropdown$errors$ta implements Translations$form$anyDropdown$errors$en {
	_Translations$form$anyDropdown$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'தயவுசெய்து ${_root.form.anyDropdown.label(label: label)} ஐ தேர்ந்தெடுக்கவும்';
	@override String invalid({required String label}) => 'தயவுசெய்து சரியான ${_root.form.anyDropdown.label(label: label)} ஐ தேர்ந்தெடுக்கவும்';
}

// Path: pages.onboard.onboardData
class _Translations$pages$onboard$onboardData$ta implements Translations$pages$onboard$onboardData$en {
	_Translations$pages$onboard$onboardData$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$data1$ta data1 = _Translations$pages$onboard$onboardData$data1$ta._(_root);
	@override late final _Translations$pages$onboard$onboardData$data2$ta data2 = _Translations$pages$onboard$onboardData$data2$ta._(_root);
	@override late final _Translations$pages$onboard$onboardData$data3$ta data3 = _Translations$pages$onboard$onboardData$data3$ta._(_root);
}

// Path: pages.signIn.extra
class _Translations$pages$signIn$extra$ta implements Translations$pages$signIn$extra$en {
	_Translations$pages$signIn$extra$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get rememberMe => 'என்னை நினைவில் வைத்துக்கொள்';
	@override TextSpan signUpNavigator({required InlineSpanBuilder getStarted}) => TextSpan(children: [
		const TextSpan(text: 'கணக்கு இல்லையா? '),
		getStarted(_root.action.getStarted),
	]);
	@override String get forgotPassword => '${_root.common.forgotPassword}?';
}

// Path: pages.otpVerification.extra
class _Translations$pages$otpVerification$extra$ta implements Translations$pages$otpVerification$extra$en {
	_Translations$pages$otpVerification$extra$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$otpVerification$extra$codeResend$ta codeResend = _Translations$pages$otpVerification$extra$codeResend$ta._(_root);
}

// Path: pages.resetPassword.extra
class _Translations$pages$resetPassword$extra$ta implements Translations$pages$resetPassword$extra$en {
	_Translations$pages$resetPassword$extra$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$resetPassword$extra$dialog$ta dialog = _Translations$pages$resetPassword$extra$dialog$ta._(_root);
}

// Path: pages.signUp.extra
class _Translations$pages$signUp$extra$ta implements Translations$pages$signUp$extra$en {
	_Translations$pages$signUp$extra$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override TextSpan signInNavigator({required InlineSpanBuilder signIn}) => TextSpan(children: [
		const TextSpan(text: 'ஒரு கணக்கு உள்ளதா? '),
		signIn(_root.action.signIn),
	]);
}

// Path: pages.welcome.extra
class _Translations$pages$welcome$extra$ta implements Translations$pages$welcome$extra$en {
	_Translations$pages$welcome$extra$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get landlordTag => 'உங்கள் சொந்த சொத்துக்களை நிர்வகிக்கவும்';
	@override String get tenantTag => 'உங்கள் வாடகைக் கணக்கில் உள்நுழைக';
}

// Path: pages.contactUs.extra
class _Translations$pages$contactUs$extra$ta implements Translations$pages$contactUs$extra$en {
	_Translations$pages$contactUs$extra$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get messageHint => 'செய்தி...';
}

// Path: pages.cancelRenting.form
class _Translations$pages$cancelRenting$form$ta implements Translations$pages$cancelRenting$form$en {
	_Translations$pages$cancelRenting$form$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$cancelRenting$form$reason$ta reason = _Translations$pages$cancelRenting$form$reason$ta._(_root);
}

// Path: pages.offlinePayment.form
class _Translations$pages$offlinePayment$form$ta implements Translations$pages$offlinePayment$form$en {
	_Translations$pages$offlinePayment$form$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$offlinePayment$form$paymentNote$ta paymentNote = _Translations$pages$offlinePayment$form$paymentNote$ta._(_root);
}

// Path: pages.offlinePayment.extra
class _Translations$pages$offlinePayment$extra$ta implements Translations$pages$offlinePayment$extra$en {
	_Translations$pages$offlinePayment$extra$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override TextSpan payAmount({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'கட்டணத் தொகை: '),
		amount,
	]);
	@override String get accountHolderName => 'கணக்கு வைத்திருப்பவர் பெயர்';
	@override String get accountNumber => 'கணக்கு எண்';
	@override String get swiftCode => 'ஸ்விஃப்ட் குறியீடு';
	@override String get branch => 'கிளை';
	@override TextSpan fileTypeHint({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [
		fileType('JPG, PNG,PDF'),
		const TextSpan(text: ' அல்லது '),
		fileType('DOC'),
		const TextSpan(text: ' வடிவக் கோப்புகளை மட்டுமே தேர்ந்தெடுக்கவும். கோப்பு அளவு '),
		fileSize('2000 KB'),
	]);
}

// Path: pages.paymentStatus.success
class _Translations$pages$paymentStatus$success$ta implements Translations$pages$paymentStatus$success$en {
	_Translations$pages$paymentStatus$success$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'விலைப்பட்டியலைக் காண்க';
	@override String get title => _root.common.thankYou;
	@override String get description => 'நாங்கள் கட்டணத்தை மதிப்பாய்வு செய்து 24 மணி நேரத்திற்குள் அதை அங்கீகரிப்போம்.';
}

// Path: pages.paymentStatus.fail
class _Translations$pages$paymentStatus$fail$ta implements Translations$pages$paymentStatus$fail$en {
	_Translations$pages$paymentStatus$fail$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'மீண்டும் முயற்சி';
	@override String get title => 'ஐயோ! கட்டணம் தோல்வியடைந்தது';
	@override String get description => 'தொழில்நுட்ப பிழை காரணமாக உங்கள் பரிவர்த்தனை தோல்வியடைந்தது.';
}

// Path: pages.propertyDetails.extra
class _Translations$pages$propertyDetails$extra$ta implements Translations$pages$propertyDetails$extra$en {
	_Translations$pages$propertyDetails$extra$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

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
		const TextSpan(text: 'அம்சங்கள் '),
		fa('(வசதிகள் மற்றும் அடிப்படை வசதிகள்)'),
	]);
	@override String get selectRentalPeriod => 'வாடகை காலத்தைத் தேர்ந்தெடுக்கவும்';
	@override String get writeAReview => '+ ஒரு விமர்சனம் எழுது';
}

// Path: pages.search.extra
class _Translations$pages$search$extra$ta implements Translations$pages$search$extra$en {
	_Translations$pages$search$extra$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get hint => 'பகுதிகள், அடுக்குமாடி குடியிருப்புகள், அறைகள்...';
	@override String get noRecentSearch => 'சமீபத்திய தேடல்கள் எதுவும் உங்களிடம் இல்லை.';
}

// Path: pages.subscriptionPlan.extra
class _Translations$pages$subscriptionPlan$extra$ta implements Translations$pages$subscriptionPlan$extra$en {
	_Translations$pages$subscriptionPlan$extra$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get subscriptionPaymentSuccess => 'சந்தா கட்டணம் வெற்றிகரமாக முடிந்தது.\nசந்தா செலுத்திய அம்சங்களை இப்போது அணுகலாம்.';
}

// Path: pages.onboard.onboardData.data1
class _Translations$pages$onboard$onboardData$data1$ta implements Translations$pages$onboard$onboardData$data1$en {
	_Translations$pages$onboard$onboardData$data1$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'உங்கள் சொத்தைக் கண்டுபிடி';
	@override String get description => 'அது ஒரு அறையாக இருந்தாலும், ஒரு அடுக்குமாடி குடியிருப்பாக இருந்தாலும் அல்லது ஒரு வீடாக இருந்தாலும் – உங்கள் வாழ்க்கைக்குப் பொருந்தக்கூடிய இடத்தைக் கண்டுபிடிப்பதை நாங்கள் எளிதாக்கியுள்ளோம்.';
}

// Path: pages.onboard.onboardData.data2
class _Translations$pages$onboard$onboardData$data2$ta implements Translations$pages$onboard$onboardData$data2$en {
	_Translations$pages$onboard$onboardData$data2$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'நகரத்தில் அபார்ட்மெண்ட்';
	@override String get description => 'அது மறைந்து போவதற்கு முன், சரியான சொத்துடன் உங்களை விரைவாகப் பொருத்துவதன் மூலம் உங்கள் நேரத்தை நாங்கள் மிச்சப்படுத்துகிறோம், இதன் மூலம் நீங்கள் உங்கள் புதிய வீட்டை அனுபவிக்கலாம் அல்லது உங்கள் சொந்த சொத்தை இலவசமாகப் பட்டியலிடலாம்.';
}

// Path: pages.onboard.onboardData.data3
class _Translations$pages$onboard$onboardData$data3$ta implements Translations$pages$onboard$onboardData$data3$en {
	_Translations$pages$onboard$onboardData$data3$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'உங்கள் வசதியான வீடு';
	@override String get description => 'நீங்கள் வசிப்பதற்கு ஒரு இடத்தைத் தேடுகிறீர்களானால், எங்கள் வாடகை வீடுகளைப் பாருங்கள். நாடு முழுவதும் நீங்கள் தேர்ந்தெடுப்பதற்கு பரந்த அளவிலான வீடுகள் எங்களிடம் உள்ளன.';
}

// Path: pages.otpVerification.extra.codeResend
class _Translations$pages$otpVerification$extra$codeResend$ta implements Translations$pages$otpVerification$extra$codeResend$en {
	_Translations$pages$otpVerification$extra$codeResend$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String codeSendIn({required Object minutes, required Object seconds}) => 'குறியீடு ${minutes}:${seconds} இல் அனுப்பப்பட்டது';
	@override TextSpan resendCode({required InlineSpanBuilder resendCode}) => TextSpan(children: [
		const TextSpan(text: ' '),
		resendCode('மீண்டும் குறியீட்டை அனுப்பு'),
		const TextSpan(text: ' '),
	]);
}

// Path: pages.resetPassword.extra.dialog
class _Translations$pages$resetPassword$extra$dialog$ta implements Translations$pages$resetPassword$extra$dialog$en {
	_Translations$pages$resetPassword$extra$dialog$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'வெற்றிகரமாக மாற்றப்பட்டது!';
	@override String get subtitle => 'உங்கள் புதிய கடவுச்சொல்லுடன் உள்நுழையவும்.\n உள்நுழைவுக்கு திருப்பி விடுகிறது...';
}

// Path: pages.cancelRenting.form.reason
class _Translations$pages$cancelRenting$form$reason$ta implements Translations$pages$cancelRenting$form$reason$en {
	_Translations$pages$cancelRenting$form$reason$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get hint => 'காரணத்தை எழுது';
	@override late final _Translations$pages$cancelRenting$form$reason$errors$ta errors = _Translations$pages$cancelRenting$form$reason$errors$ta._(_root);
}

// Path: pages.offlinePayment.form.paymentNote
class _Translations$pages$offlinePayment$form$paymentNote$ta implements Translations$pages$offlinePayment$form$paymentNote$en {
	_Translations$pages$offlinePayment$form$paymentNote$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get label => 'கட்டணக் குறிப்பு (${_root.common.optional})';
	@override String get hint => 'சில உரையை உள்ளிடவும்...';
}

// Path: pages.cancelRenting.form.reason.errors
class _Translations$pages$cancelRenting$form$reason$errors$ta implements Translations$pages$cancelRenting$form$reason$errors$en {
	_Translations$pages$cancelRenting$form$reason$errors$ta._(this._root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get required => 'வாடகை ரத்துக்கான காரணத்தை உள்ளிடவும்';
}

/// The flat map containing all translations for locale <ta>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsTa {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.profile' => 'விவரம்',
			'common.language' => 'மொழி',
			'common.subscriptionPlan' => 'சந்தா திட்டம்',
			'common.contactUs' => 'எங்களைத் தொடர்புகொள்ளுங்கள்',
			'common.termsAndConditions' => 'விதிமுறைகள் மற்றும் நிபந்தனைகள்',
			'common.aboutUs' => 'எங்களைப் பற்றி',
			'common.logout' => 'வெளியேறு',
			'common.editProfile' => 'விவரத்தை திருத்து',
			'common.fullName' => 'முழுப் பெயர்',
			'common.email' => 'மின்னஞ்சல்',
			'common.mobileNumber' => 'கைபேசி எண்',
			'common.address' => 'முகவரி',
			'common.postalCode' => 'அஞ்சல் குறியீடு',
			'common.city' => 'நகரம்',
			'common.country' => 'நாடு',
			'common.state' => 'மாநிலம்',
			'common.password' => 'கடவுச்சொல்',
			'common.forgotPassword' => 'கடவுச்சொல்லை மறந்துவிட்டீர்களா',
			'common.tenant' => 'குத்தகைதாரர்',
			'common.landlord' => 'வீட்டு உரிமையாளர்',
			'common.cancelRenting' => 'வாடகையை ரத்துசெய்',
			'common.startDate' => 'தொடக்க தேதி',
			'common.endDate' => 'முடிவு தேதி',
			'common.fromDate' => 'தேதி முதல்',
			'common.toDate' => 'தேதி வரை',
			'common.online' => 'ஆன்லைன்',
			'common.bankList' => 'வங்கி பட்டியல்',
			'common.withdrawMethod' => 'பணம் எடுக்கும் முறை',
			'common.uploadPaymentReceipt' => 'பணம் செலுத்திய ரசீதை பதிவேற்றவும்',
			'common.offlinePaymentNote' => ({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [ const TextSpan(text: 'குறிப்பு: '), note('கட்டணத்துக்கு நிர்வாகியால் கைமுறை ஒப்புதல் தேவை'), const TextSpan(text: ' '), duraion('24~48 மணி நேரத்திற்குள்.'), ]), 
			'common.reviews' => 'விமர்சனங்கள்',
			'common.description' => 'விளக்கம்',
			'common.about' => 'பற்றி',
			'common.propertyTypes' => 'சொத்து வகைகள்',
			'common.features' => 'அம்சங்கள்',
			'common.floorPlans' => 'தள திட்டங்கள்',
			'common.buildingDetails' => 'கட்டிட விவரங்கள்',
			'common.buildingName' => 'கட்டிடத்தின் பெயர்',
			'common.propertyAddress' => 'சொத்தின் முகவரி',
			'common.completionYear' => 'பூர்த்தி செய்யப்பட்ட ஆண்டு',
			'common.lotNumber' => 'லாட் எண்',
			'common.residentialType' => 'குடியிருப்பு வகை',
			'common.furnishings' => 'தளபாடங்கள்',
			'common.floorRange' => 'தரை வரம்பு',
			'common.bedrooms' => 'படுக்கையறைகள்',
			'common.bathrooms' => 'குளியலறைகள்',
			'common.propertySize' => 'சொத்தின் அளவு',
			'common.rentalPeriod' => 'வாடகை காலம்',
			'common.securityDeposit' => 'பாதுகாப்பு வைப்பு',
			'common.utilityBill' => 'பயன்பாட்டு கட்டணம்',
			'common.facilities' => 'வசதிகள்',
			'common.amenities' => 'அடிப்படை வசதிகள்',
			'common.expiringReason' => 'காலாவதியாவதற்கான காரணம்',
			'common.tenantDetails' => 'குத்தகைதாரர் விவரங்கள்',
			'common.typeOfTenant' => 'குத்தகைதாரரின் வகை',
			'common.tenantName' => 'குத்தகைதாரர் பெயர்',
			'common.nidPassport' => 'NID/கடவுச்சீட்டு',
			'common.nidPassportId' => '${_root.common.nidPassport} ID',
			'common.tenantId' => 'குத்தகைதாரர் ID',
			'common.dateOfBirth' => 'பிறந்த தேதி',
			'common.gender' => 'பாலினம்',
			'common.nominee' => 'நியமனதாரர்',
			'common.name' => 'பெயர்',
			'common.optional' => 'விருப்பத்தேர்வு',
			'common.nomineeName' => '${_root.common.nominee} ${_root.common.name}',
			'common.nomineeEmail' => '${_root.common.nominee} ${_root.common.email}',
			'common.nomineeMobile.short' => '${_root.common.nominee} கை. எண்.',
			'common.nomineeMobile.full' => '${_root.common.nominee} ${_root.common.mobileNumber}',
			'common.emergencyContact' => 'அவசர தொடர்பு',
			'common.relation' => 'உறவு',
			'common.relationWith' => '${_root.common.relation} உடன்',
			'common.relationWithYou' => '${_root.common.relationWith} நீங்கள்',
			'common.company' => 'நிறுவனம்',
			'common.companyName' => '${_root.common.company} ${_root.common.name}',
			'common.companySSMNo' => '${_root.common.company} SSM எண்.',
			'common.workplace' => 'வேலை செய்யும் இடம்',
			'common.officePhoneNo' => 'அலுவலக தொலைபேசி எண்',
			'common.officeMobileNo' => 'அலுவலக ${_root.common.mobileNumber}',
			'common.vehicle' => 'வாகனம்',
			'common.vehiclesInfo.plain' => 'வாகனங்கள் தகவல்',
			'common.vehiclesInfo.optional' => 'வாகனங்கள் தகவல் (${_root.common.optional})',
			'common.vehiclesType' => '${_root.common.vehicle} வகை',
			'common.vehicleRegistrationNo.normal' => 'வாகனப் பதிவு எண்.',
			'common.vehicleRegistrationNo.short' => 'பதிவு எண்.',
			'common.vehicleRegistrationNo.alt' => 'தகடு எண்.',
			'common.vehicleBrand' => '${_root.common.vehicle} பிராண்ட்',
			'common.rentProperty' => 'வாடகைக்குச் சொத்து',
			'common.propertyDetails' => 'சொத்து விவரங்கள்',
			'common.propertyId' => 'சொத்து ID',
			'common.propertyType' => 'சொத்து வகை',
			'common.propertyName' => 'சொத்தின் பெயர்',
			'common.paymentDetails' => 'கட்டண விவரங்கள்',
			'common.monthlyRent' => 'மாத வாடகை',
			'common.thisMonthPayment' => 'இந்த மாத கட்டணம்',
			'common.totalPaidRent' => 'மொத்தம் செலுத்திய வாடகை',
			'common.dueRent' => 'செலுத்த வேண்டிய வாடகை',
			'common.rentStartDate' => 'வாடகை ${_root.common.startDate}',
			'common.rentEndDate' => 'வாடகை ${_root.common.endDate}',
			'common.status' => 'நிலை',
			'common.rentAgreementPdf' => 'வாடகை ஒப்பந்த PDF',
			'common.noFile' => 'கோப்பு இல்லை',
			'common.tenantImageOp' => 'குத்தகைதாரர் படம் ${_root.common.optional}',
			'common.addNewVechicle' => 'புதிய வாகனங்களைச் சேர்',
			'common.uploadNidPassport' => 'NID/கடவுச்சீட்டை பதிவேற்றவும்',
			'common.nidPassportUploadNote' => 'படக் கோப்பு வகை மட்டுமே ஏற்கப்படும். கோப்பு வரம்பு 2.5 MB வரை.',
			'common.search' => 'தேடல்',
			'common.sortBy' => 'இதன் மூலம் வரிசைப்படுத்து',
			'common.subscription' => 'சந்தா',
			'common.downloading' => 'பதிவிறக்கப்படுகிறது...',
			'common.downloadSuccess' => 'கோப்பு வெற்றிகரமாக பதிவிறக்கப்பட்டது!',
			'common.addPropertyBannerTitle' => 'உங்கள் சொத்தை வாடகைக்கு விட விரும்புகிறீர்களா?',
			'common.application' => 'விண்ணப்பம்',
			'common.tenantHasPaidDeposit' => 'குத்தகைதாரர் வைப்புத் தொகையை செலுத்திவிட்டார்.',
			'common.askProcessingRentApplication' => 'வாடகை சொத்துக்கான இந்தக் கோரிக்கையைச் செயல்படுத்த நீங்கள் உறுதியாக இருக்கிறீர்களா?',
			'common.dateAndTime' => 'தேதி மற்றும் நேரம்',
			'common.applicationDetails' => 'விண்ணப்ப விவரங்கள்',
			'common.depositStatus' => 'வைப்பு நிலை',
			'common.uploadRentAgreement' => 'வாடகை ஒப்பந்தத்தை பதிவேற்றவும்',
			'common.uploadFilePDF' => 'கோப்பை பதிவேற்றவும் (PDF)',
			'common.askSelectRentAgreement' => 'தயவுசெய்து ஒரு ஒப்பந்த ஆவணக் கோப்பைத் தேர்ந்தெடுக்கவும்.',
			'common.landlordRentAgreementPDF' => 'வீட்டு உரிமையாளர் வாடகை ஒப்பந்த PDF',
			'common.tenantRentAgreementPDF' => 'குத்தகைதாரர் வாடகை ஒப்பந்த PDF',
			'common.landlordApplicationApproveNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'குறிப்பு: '), note('குத்தகைதாரர் வைப்புத் தொகையை செலுத்திய பின்னரே விண்ணப்பத்தை அங்கீகரிக்கவும்.'), ]), 
			'common.reasonOfRejection' => 'நிராகரிப்புக்கான காரணம்',
			'common.youveRejectedThisApplication' => 'நீங்கள் இந்த விண்ணப்பத்தை நிராகரித்துவிட்டீர்கள்',
			'common.landlordDetails' => 'வீட்டு உரிமையாளர் விவரங்கள்',
			'common.landlordName' => 'வீட்டு உரிமையாளர் பெயர்',
			'common.downloadRentAgreement' => 'வாடகை ஒப்பந்தத்தை பதிவிறக்கம் செய்க',
			'common.acceptTermsConditions' => ({required InlineSpanBuilder toc}) => TextSpan(children: [ toc('விதிமுறைகள் மற்றும் நிபந்தனைகளை'), ]), 
			'common.tenantAgreementSignNote1' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'குறிப்பு: '), note('தயவுசெய்து ஒப்பந்தத்தை பதிவிறக்கம் செய்து படிக்கவும். கையொப்பமிட்ட ஒப்பந்தத்தை WhatsApp அல்லது மின்னஞ்சல் மூலம் வீட்டு உரிமையாளருக்கு அனுப்பவும்.'), ]), 
			'common.tenantAgreementSignNote2' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'குறிப்பு: '), note('குத்தகைதாரர் பாதுகாப்பு, பயன்பாடு மற்றும் ஒரு மாத முன்கூட்டிய வாடகை கட்டணத்தை செலுத்தும் போது வீட்டு உரிமையாளர் விண்ணப்பத்தை அங்கீகரிக்கிறார்.'), ]), 
			'common.completeRentAgreementPdf' => ({required InlineSpanBuilder complete}) => TextSpan(children: [ const TextSpan(text: 'வாடகை ஒப்பந்தம் (PDF) '), complete('முழுமையான ஒப்பந்தம்'), ]), 
			'common.tenantApplicationDepositNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'குறிப்பு : '), note('குத்தகைதாரர் பாதுகாப்பு, பயன்பாடு மற்றும் ஒரு மாத முன்கூட்டிய வாடகை கட்டணத்தை செலுத்தும் போது வீட்டு உரிமையாளர் விண்ணப்பத்தை அங்கீகரிக்கிறார்.'), ]), 
			'common.whatsapp' => 'வாட்ஸ்அப்',
			'common.applicationList' => 'விண்ணப்ப பட்டியல்',
			'common.viewDetails' => 'விவரங்களைக் காண்க',
			'common.searchHint' => '${_root.common.search}...',
			'common.home' => 'முகப்பு',
			'common.dashboard' => 'கட்டுப்பாட்டுப் பலகை',
			'common.tenants' => 'குத்தகைதாரர்கள்',
			'common.maintenance' => 'பராமரிப்பு',
			'common.maintenanceList' => 'பராமரிப்பு பட்டியல்',
			'common.maintenanceReport' => 'பராமரிப்பு அறிக்கை',
			'common.labor' => 'வேலை',
			'common.applications' => 'விண்ணப்பங்கள்',
			'common.rentInvitation' => 'வாடகை அழைப்பு',
			'common.payment' => 'கட்டணம்',
			'common.rentPayment' => 'வாடகை கட்டணம்',
			'common.depositUtilityPayment' => 'வைப்பு மற்றும் பயன்பாட்டு கட்டணம்',
			'common.refundRequest' => 'பணம் திரும்பக் கோரிக்கை',
			'common.withdrawRequest' => 'பணம் எடுக்கும் கோரிக்கை',
			'common.myProperty' => 'எனது சொத்து',
			'common.myRent' => 'எனது வாடகை',
			'common.wishlist' => 'விருப்பப்பட்டியல்',
			'common.properties' => 'சொத்துக்கள்',
			'common.allProperties' => 'அனைத்து சொத்துக்கள்',
			'common.totalPropery' => 'மொத்த சொத்து',
			'common.occupied' => 'அதிகரிக்கப்பட்டது',
			'common.vacant' => 'காலியானது',
			'common.accounting' => 'கணக்கியல்',
			'common.totalIncome' => 'மொத்த வருமானம்',
			'common.totalExpense' => 'மொத்த செலவு',
			'common.currentBalance' => 'தற்போதைய இருப்பு',
			'common.totalWithdrawal' => 'மொத்தம் (பணம் எடுத்தல்)',
			'common.totalProperties' => 'மொத்த சொத்துக்கள்',
			'common.totalTenant' => 'மொத்த குத்தகைதாரர்',
			'common.totalRentPaid' => 'மொத்தம் செலுத்திய வாடகை',
			'common.totalRentDue' => 'செலுத்த வேண்டிய மொத்த வாடகை',
			'common.totalApplication' => 'மொத்த விண்ணப்பம்',
			'common.pendingApplication' => 'நிலுவையிலுள்ள விண்ணப்பம்',
			'common.processingApplication' => 'செயல்படுத்தும் விண்ணப்பம்',
			'common.approveApplication' => 'விண்ணப்பத்தை அங்கீகரி',
			'common.rejectApplication' => 'விண்ணப்பத்தை நிராகரி',
			'common.maintenanceCost' => 'பராமரிப்பு செலவு',
			'common.transactionSummary' => 'பரிவர்த்தனை சுருக்கம்',
			'common.maintenanceRequest' => 'பராமரிப்பு கோரிக்கை',
			'common.notifications' => 'அறிவிப்புகள்',
			'common.myProperties' => 'எனது சொத்துக்கள்',
			'common.recommendationProperties' => 'பரிந்துரைக்கப்பட்ட சொத்துக்கள்',
			'common.laborList' => 'வேலை பட்டியல்',
			'common.addLabor' => 'வேலையைச் சேர்',
			'common.laborDetails' => 'வேலை விவரங்கள்',
			'common.laborSalary' => 'வேலை சம்பளம்',
			'common.editLabor' => 'வேலையை திருத்து',
			'common.addNewLabor' => 'புதிய வேலையைச் சேர்',
			'common.enterAmount' => 'தொகையை உள்ளிடுக',
			'common.maintenanceDetails' => 'பராமரிப்பு விவரங்கள்',
			'common.laborName' => 'வேலை பெயர்',
			'common.comment' => 'கருத்து',
			'common.image' => 'படம்',
			'common.complete' => 'முழுமையானது',
			'common.details' => 'விவரங்கள்',
			'common.title' => 'தலைப்பு',
			'common.date' => 'தேதி',
			'common.reason' => 'காரணம்',
			'common.edit' => 'திருத்து',
			'common.property' => 'சொத்து',
			'common.completeYourProfile' => 'உங்கள் விவரத்தை பூர்த்தி செய்க',
			'common.profileImage' => 'விவரப் படம்',
			'common.imagePickHint' => 'அதிகபட்சமாக 120x120 பிக்சல்கள் அளவுள்ள JPEG & PNG படம் மட்டுமே.',
			'common.invoiceId' => 'விலைப்பட்டியல் ID',
			'common.depositAmount' => 'வைப்புத் தொகை',
			'common.landlordPhone' => 'வீட்டு உரிமையாளர் தொலைபேசி',
			'common.rentalAdvance' => 'வாடகை (முன்கூட்டியே)',
			'common.totalAmount' => 'மொத்த தொகை',
			'common.rentAmount' => 'வாடகை தொகை',
			'common.adminCharge' => 'நிர்வாக கட்டணம்',
			'common.editAccount' => 'கணக்கை திருத்து',
			'common.addNewAccount' => 'புதிய கணக்கைச் சேர்',
			'common.transactionId' => 'பரிவர்த்தனை ID',
			'common.transactionType' => 'பரிவர்த்தனை வகை',
			'common.requestDate' => 'கோரிக்கை தேதி',
			'common.amount' => 'தொகை',
			'common.fee' => 'கட்டணம்',
			'common.paymentStatus' => 'கட்டண நிலை',
			'common.generatedTime' => 'உருவாக்கப்பட்ட நேரம்',
			'common.systemGeneratedReportHint' => ({required InlineSpan appName}) => TextSpan(children: [ const TextSpan(text: 'இது '), appName, const TextSpan(text: ' ஆல் சிஸ்டம் மூலம் உருவாக்கப்பட்ட அறிக்கை'), ]), 
			'common.withdrawHistory' => 'பணம் எடுக்கும் வரலாறு',
			'common.history' => 'வரலாறு',
			'common.withdrawAmount' => 'பணம் எடுக்கும் தொகை',
			'common.availableBalance' => 'கிடைக்கக்கூடிய இருப்பு',
			'common.withdrawCharge' => 'பணம் எடுக்கும் கட்டணம்',
			'common.paymentMethod' => 'பணம் செலுத்தும் முறை',
			'common.requestSendSuccess' => 'கோரிக்கை வெற்றிகரமாக அனுப்பப்பட்டது!',
			'common.paymentReceiptSubmitSuccess' => 'பணம் செலுத்திய ரசீது வெற்றிகரமாக சமர்ப்பிக்கப்பட்டது.',
			'common.refundReason' => 'பணம் திரும்பப் பெறும் காரணம்',
			'common.note' => 'குறிப்பு',
			'common.refundReceiveSuccess' => 'பணம் திரும்பப் பெறுதல் வெற்றிகரமாக பெறப்பட்டது.',
			'common.downloadPaymentReceipt' => 'பணம் செலுத்திய ரசீதை பதிவிறக்கம் செய்க',
			'common.invoice' => 'விலைப்பட்டியல்',
			'common.selectPropertyToSeeInvoice' => 'விலைப்பட்டியல் எண்ணைக் காண சொத்தைத் தேர்ந்தெடுக்கவும்...',
			'common.bankAccName' => 'வங்கி கணக்கு பெயர்',
			'common.bankName' => 'வங்கி பெயர்',
			'common.bankAccNum' => 'வங்கி கணக்கு எண்',
			'common.thankYou' => 'நன்றி!',
			'common.basicInfo' => 'அடிப்படை தகவல்',
			'common.descriptionPricing' => 'விளக்கம் மற்றும் விலை நிர்ணயம்',
			'common.contact' => 'தொடர்பு',
			'common.photos' => 'படங்கள்',
			'common.successfullySubmitted' => 'வெற்றிகரமாக சமர்ப்பிக்கப்பட்டது!',
			'common.editProperty' => 'சொத்தை திருத்து',
			'common.addNewProperty' => 'புதிய சொத்தைச் சேர்',
			'common.propertyManageRequestSuccess' => 'உங்கள் விளம்பரம் மதிப்பாய்வுக்காக சமர்ப்பிக்கப்பட்டுள்ளது.',
			'common.postAnotherProperty' => 'மற்றொரு சொத்தை இடுக',
			'common.browseYourProperty' => 'உங்கள் சொத்தை உலாவு',
			'common.stepIndicator' => ({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [ const TextSpan(text: 'படி '), step, const TextSpan(text: ' இன் '), totalSteps, ]), 
			'common.whatWouldYouLikeToPost' => 'நீங்கள் எதை இடுகையிட விரும்புகிறீர்கள்?',
			'common.category' => 'பிரிவு',
			'common.invalidCategory' => 'தவறான பிரிவு',
			'common.unitNumber' => 'அலகு எண்',
			'common.sqft' => 'ச.அடி.',
			'common.propertySizeMustBeGreaterThan0' => 'சொத்தின் அளவு பூஜ்ஜியத்தை விட அதிகமாக இருக்க வேண்டும்',
			'common.whatAreTheFacility' => 'வசதிகள் என்னென்ன?',
			'common.whatAreTheAmenity' => 'அடிப்படை வசதிகள் என்னென்ன?',
			'common.parkingLot' => 'வாகனம் நிறுத்தும் இடம்',
			'common.houseType' => 'வீட்டு வகை',
			'common.value' => 'மதிப்பு',
			'common.unitLotSize' => 'அலகு / லாட் அளவு',
			'common.landSize' => 'நில அளவு',
			'common.acres' => 'ஏக்கர்(கள்)',
			'common.roomSize' => 'அறை அளவு',
			'common.askTenantPreference' => 'உங்கள் குத்தகைதாரர் விருப்பம் என்ன?',
			'common.couple' => 'தம்பதியர்',
			'common.describeTheProperty' => ({required String propertyType}) => '${propertyType} ஐ விவரிக்கவும்',
			'common.adTitle' => 'விளம்பர தலைப்பு',
			'common.minimumRentalPeriod' => 'குறைந்தபட்ச வாடகை காலம்',
			'common.whatsappNumber' => '${_root.common.whatsapp} எண்',
			'common.hideOrDisplayEmail' => 'மின்னஞ்சல் முகவரியை மறைக்கவும் அல்லது காண்பிக்கவும்',
			'common.thankYouForPostingProperty' => ({required String appName}) => '${appName} இல் இடுகையிட்டதற்கு நன்றி!',
			'common.propertyList' => 'சொத்து பட்டியல்',
			'common.newInviteRent' => 'புதிய வாடகை அழைப்பு',
			'common.rentAgreement' => 'வாடகை ஒப்பந்தம்',
			'common.rentDetails' => 'வாடகை விவரங்கள்',
			'common.landlordRentInvitationPendingNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'குறிப்பு: '), note('குத்தகைதாரர் அழைப்பை ஏற்கும் வரை காத்திருக்கவும்.'), ]), 
			'common.rent' => 'வாடகை',
			'common.editTenant' => 'குத்தகைதாரரை திருத்து',
			'common.addNewTenant' => 'புதிய குத்தகைதாரரைச் சேர்',
			'common.shareInstallLink' => 'நிறுவும் இணைப்பை பகிரவும்',
			'common.tenantList' => 'குத்தகைதாரர் பட்டியல்',
			'common.editMaintenanceRequest' => 'பராமரிப்பு கோரிக்கையை திருத்து',
			'common.addNewMaintenance' => 'புதிய பராமரிப்பைச் சேர்',
			'common.landlordId' => 'வீட்டு உரிமையாளர் ID',
			'common.tenantAgrementUnderReviewNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'குறிப்பு '), note('உங்கள் ஒப்பந்தம் மதிப்பாய்வில் உள்ளது. வீட்டு உரிமையாளர் உங்கள் வாடகையை அங்கீகரிக்கும் வரை காத்திருக்கவும்.'), ]), 
			'common.editReview' => 'மதிப்பாய்வை திருத்து',
			'common.writeAReview' => 'ஒரு மதிப்பாய்வை எழுது',
			'common.selectRating' => 'மதிப்பீட்டைத் தேர்ந்தெடுக்கவும்',
			'common.enterYourOpinion' => 'உங்கள் கருத்தை உள்ளிடுக',
			'common.askToEnterReviewMsg' => 'தயவுசெய்து ஒரு மதிப்பாய்வு செய்தியை உள்ளிடவும்',
			'common.pressBackAgainToExit' => 'வெளியேற மீண்டும் பின்செல்லவும்.',
			'common.selectPaymentMethod' => 'பணம் செலுத்தும் முறையைத் தேர்ந்தெடுக்கவும்',
			'common.filter' => 'வடிகட்டி',
			'common.perMonth' => '/1 மாதம்',
			'common.searchHintWithAppName' => ({required String appName}) => '${appName} இல் எதையும் தேடவும்...',
			'common.propertyInfo' => 'சொத்து தகவல்',
			'common.units' => 'அலகுகள்',
			'common.depositPeriod' => 'வைப்பு காலம்',
			'common.facilitiesList' => 'வசதிகள் பட்டியல்',
			'common.facility' => 'வசதி',
			'common.amenity' => 'அடிப்படை வசதி',
			'common.amenitiesList' => 'அடிப்படை வசதிகள் பட்டியல்',
			'common.addNewFacility' => 'புதிய வசதியைச் சேர்',
			'common.editFacility' => 'வசதியை திருத்து',
			'common.facilityName' => 'வசதியின் பெயர்',
			'common.amenityName' => 'அடிப்படை வசதியின் பெயர்',
			'common.addNewAmenity' => 'புதிய அடிப்படை வசதியைச் சேர்',
			'common.editAmenity' => 'அடிப்படை வசதியை திருத்து',
			'common.family' => 'குடும்பம்',
			'common.lateFee' => 'தாமத கட்டணம்',
			'common.lateFeeAfterDays' => '${_root.common.lateFee} க்குப் பிறகு (நாட்கள்)',
			'common.propertyPricing' => ({required String propertyType}) => '${propertyType} விலை நிர்ணயம்',
			'common.thankYouSoMuchYouHaveJustPublishedYourProperty' => 'மிக்க நன்றி, நீங்கள் உங்கள் சொத்தை இடுகையிட்டுள்ளீர்கள்',
			'common.titleAndDescription' => 'தலைப்பு மற்றும் விளக்கம்',
			'common.rentPricing' => 'வாடகை விலை நிர்ணயம்',
			'common.step' => 'படி',
			'common.of' => 'இல்',
			'common.pricing' => 'விலை நிர்ணயம்',
			'common.sameRentForAllUnit' => 'அனைத்து அலகுகளுக்கும் ஒரே வாடகை',
			'common.unit' => 'அலகு',
			'common.pleaseSelectAnUnitFirst' => 'தயவுசெய்து முதலில் ஒரு அலகைத் தேர்ந்தெடுக்கவும்.',
			'common.saleAmount' => 'விற்பனை தொகை',
			'common.selectCategory' => 'ஒரு பிரிவைத் தேர்ந்தெடுக்கவும்',
			'common.pleaseSelectACategory' => 'தயவுசெய்து ஒரு பிரிவைத் தேர்ந்தெடுக்கவும்',
			'common.pleaseEnterAdTitle' => 'தயவுசெய்து விளம்பர தலைப்பை உள்ளிடவும்',
			'common.addCoverPhoto' => 'அட்டைப் படத்தை சேர்',
			'common.findAProperty' => 'ஒரு சொத்தைக் கண்டுபிடி',
			'common.categories' => 'பிரிவுகள்',
			'common.recmmendedProperties' => 'பரிந்துரைக்கப்பட்ட சொத்துக்கள்',
			'common.recentSearch' => 'சமீபத்திய தேடல்',
			'common.pleaseEnterYourAccountNumber' => 'தயவுசெய்து உங்கள் கணக்கு எண்ணை உள்ளிடவும்.',
			'common.pleaseSelectALanguageToContinue' => 'தொடர ஒரு மொழியைத் தேர்ந்தெடுக்கவும்.',
			'common.subscribe' => 'சந்தா செலுத்துங்கள்',
			'common.noFacilitiesFound' => 'வசதிகள் எதுவும் காணப்படவில்லை!',
			'common.invalidLaborDetailsPleaseTryAgain' => 'தவறான வேலை விவரங்கள், தயவுசெய்து மீண்டும் முயற்சிக்கவும்',
			'common.maintenanceWork' => 'பராமரிப்பு வேலை',
			'common.selectLabor' => 'வேலையைத் தேர்ந்தெடுக்கவும்',
			'common.enterMaintenanceCost' => 'பராமரிப்பு செலவை உள்ளிடவும்',
			'common.pleaseEnterMaintenanceCost' => 'தயவுசெய்து பராமரிப்பு செலவை உள்ளிடவும்',
			'common.writeComment' => 'கருத்தை எழுதுங்கள்',
			'common.maintenancePending' => 'நிலுவையிலுள்ள பராமரிப்பு',
			'common.yourEarnings' => 'உங்கள் வருவாய்',
			'common.totalPaid' => 'மொத்தம் செலுத்தப்பட்டது',
			'common.linkANewBankAccount' => 'புதிய வங்கிக் கணக்கை இணைக்கவும்',
			'common.payoutRequest' => 'பணம் வழங்கல் கோரிக்கை',
			'exceptions.somethingWentWrong' => 'ஏதோ தவறு நடந்தது, தயவுசெய்து மீண்டும் முயற்சிக்கவும்',
			'exceptions.noNidPassport' => 'NID/கடவுச்சீட்டு படம் வழங்கப்படவில்லை.',
			'exceptions.noRentPropertyFound' => 'இந்தக் குத்தகைதாரருக்கு வாடகைச் சொத்து எதுவும் காணப்படவில்லை.',
			'exceptions.noPropertyFoundWithKeyWord' => 'சொத்து எதுவும் காணப்படவில்லை!\nதயவுசெய்து வேறு முக்கிய வார்த்தைகளைக் கொண்டு முயற்சிக்கவும்',
			'exceptions.noSubscriptionFoundRefreshPage' => 'சந்தா திட்டம் எதுவும் காணப்படவில்லை!\nதயவுசெய்து பக்கத்தை புதுப்பித்து மீண்டும் முயற்சிக்கவும்.',
			'exceptions.invalidApiDataRefreshPage' => ({required String dataType}) => 'தவறான ${dataType} தகவல்! தயவுசெய்து பக்கத்தை புதுப்பித்து மீண்டும் முயற்சிக்கவும்.',
			'exceptions.invalidDownloadUrl' => 'தவறான பதிவிறக்க URL!',
			'exceptions.failedToSaveFile' => ({required String error}) => 'கோப்பை சேமிக்க முடியவில்லை! ${error}',
			'exceptions.errorOpeningFile' => ({required String error}) => 'கோப்பை திறப்பதில் பிழை! ${error}',
			'exceptions.noVehicleInfoProvided' => 'வாகனத் தகவல் எதுவும் வழங்கப்படவில்லை.',
			'exceptions.yourApplicationRejected' => 'உங்கள் விண்ணப்பம் நிராகரிக்கப்பட்டுள்ளது',
			'exceptions.noApplicationFoundHint.template' => ({required String subject}) => 'விண்ணப்பம் எதுவும் காணப்படவில்லை!\n${subject} கிடைக்கும்போது இங்கே காட்டப்படும்.',
			'exceptions.noApplicationFoundHint.subjects.tenant' => 'உங்கள் விண்ணப்பம்',
			'exceptions.noApplicationFoundHint.subjects.landlord' => 'குத்தகைதாரரின் விண்ணப்பம்',
			'exceptions.noPropertyFoundHint.landlordHome' => 'சொத்து எதுவும் காணப்படவில்லை!\nஇங்கே காண சொத்தை சேர்த்து முயற்சிக்கவும்.',
			'exceptions.noPropertyFoundHint.tenantRecommended' => 'பரிந்துரைக்கப்பட்ட சொத்துக்கள் எதுவும் காணப்படவில்லை\nதயவுசெய்து பின்னர் முயற்சிக்கவும்.',
			'exceptions.noPropertyFoundHint.tenantAllProperty' => 'சொத்துக்கள் கிடைக்கவில்லை\nதயவுசெய்து பின்னர் முயற்சிக்கவும்.',
			'exceptions.noImageProvided' => 'படம் எதுவும் வழங்கப்படவில்லை',
			'exceptions.noStatusMaintenantFound.landlord' => ({required Object status}) => '${status} பராமரிப்பு எதுவும் காணப்படவில்லை.',
			'exceptions.noStatusMaintenantFound.tenant' => 'பராமரிப்பு எதுவும் காணப்படவில்லை! இங்கே பார்க்க நீங்கள் பராமரிப்பு கோரிக்கையை உருவாக்கலாம்.',
			'exceptions.noDepositFound' => 'பாதுகாப்பு வைப்பு எதுவும் காணப்படவில்லை!\nகிடைக்கும்போது பாதுகாப்பு வைப்புகளை நீங்கள் பார்க்கலாம்',
			'exceptions.noRentPaymentFound' => 'வாடகை கட்டணம் எதுவும் காணப்படவில்லை!\nகிடைக்கும்போது வாடகை கட்டணங்களை நீங்கள் பார்க்கலாம்',
			'exceptions.transactionSummaryApiException' => 'பரிவர்த்தனை சுருக்கத்தைப் பெறத் தவறிவிட்டது.',
			'exceptions.noWithdrawRequestFound' => 'கோரிக்கை எதுவும் காணப்படவில்லை!\nஇங்கே காண பணம் எடுக்கும் கோரிக்கையை உருவாக்க முயற்சிக்கவும்.',
			'exceptions.withdrawRequestNotApproved' => 'இந்தப் பணம் எடுக்கும் கோரிக்கை அங்கீகரிக்கப்படவில்லை!.',
			'exceptions.nonZeroError' => 'தயவுசெய்து பூஜ்ஜியத்தை விட அதிகமான சரியான தொகையை உள்ளிடவும்.',
			'exceptions.minAmountError' => ({required String minValue}) => 'தொகை குறைந்தது ${minValue} ஆக இருக்க வேண்டும்.',
			'exceptions.maxAmountError' => ({required String maxValue}) => 'தொகை ${maxValue} க்கு மேல் இருக்கக்கூடாது.',
			'exceptions.selectPaymentMethodHint' => 'தயவுசெய்து முதலில் பணம் செலுத்தும் முறையைத் தேர்ந்தெடுக்கவும்.',
			'exceptions.noStatusRefundReqFound.landlord' => ({required Object status}) => '${status} பணம் திரும்பக் கோரிக்கை எதுவும் காணப்படவில்லை!\nகிடைக்கும்போது பணம் திரும்பக் கோரிக்கையை இங்கே நீங்கள் பார்க்கலாம்.',
			'exceptions.noStatusRefundReqFound.tenant' => 'பணம் திரும்பக் கோரிக்கை எதுவும் காணப்படவில்லை!\nஇங்கே காண நீங்கள் பணம் திரும்பக் கோரிக்கையை உருவாக்கலாம்.',
			'exceptions.refundRequestHint.inTenantList' => 'குத்தகைதாரர் பணத்தை திரும்பப் பெற்றவுடன் பணம் திரும்பப் பெறுதலை அங்கீகரிப்பார்',
			'exceptions.refundRequestHint.tenantReqSuccess' => 'நாங்கள் பணம் திரும்பக் கோரிக்கையை மதிப்பாய்வு செய்து 24 மணி நேரத்திற்குள் அதை அங்கீகரிப்போம்.',
			'exceptions.oneToTenRequiredField' => ({required String value}) => 'தயவுசெய்து ${value} எண்ணைத் தேர்ந்தெடுக்கவும்',
			'exceptions.invalidDateRange' => 'தவறான தேதி வரம்பு.',
			'exceptions.valueMustBeGreaterThanZero' => ({required String value}) => '${value} பூஜ்ஜியத்தை விட அதிகமாக இருக்க வேண்டும்.',
			'exceptions.editProperty.rentalChange' => 'வாடகை சொத்து மாறுகிறது. இது அடுத்த மாத வாடகை கட்டணத்துக்கு மட்டுமே செல்லுபடியாகும் (பயனுள்ள).',
			'exceptions.editProperty.deleteOnRent' => 'உங்கள் சொத்து ஏற்கனவே குத்தகைதாரரால் வாடகைக்கு எடுக்கப்பட்டுள்ளது. முதலில் குத்தகைதாரரை அகற்றும் வரை அதை நீக்க முடியாது',
			'exceptions.editProperty.alreayRented' => 'இந்த சொத்து ஏற்கனவே வாடகைக்கு விடப்பட்டுள்ளது. தயவுசெய்து பின்னர் முயற்சிக்கவும்.\nஅல்லது மேலும் தகவலுக்கு வீட்டு உரிமையாளரைத் தொடர்பு கொள்ளலாம்.',
			'exceptions.rentInvitation.landlordNoRentInvitation' => 'வாடகை அழைப்பு எதுவும் காணப்படவில்லை!\nஇங்கே காண வாடகை அழைப்பை உருவாக்க முயற்சிக்கவும்.',
			'exceptions.rentInvitation.tenantNoRentInvitation' => 'வாடகை அழைப்பு எதுவும் காணப்படவில்லை!\nகிடைக்கும்போது வாடகை அழைப்பை இங்கே நீங்கள் பார்க்கலாம்.',
			'exceptions.notenantFoundList' => 'குத்தகைதாரர்கள் இல்லை!\nஇங்கே காண ஒரு குத்தகைதாரரை சேர்த்து முயற்சிக்கவும்.',
			'exceptions.noFeaturesProvided' => 'அம்சங்கள் எதுவும் வழங்கப்படவில்லை.',
			'exceptions.noNotificationFound' => 'அறிவிப்பு எதுவும் கிடைக்கவில்லை.\nகிடைக்கும்போது உங்கள் அறிவிப்பை இங்கே நீங்கள் பார்க்கலாம்.',
			'exceptions.noFacilitiesFound' => 'வசதிகள் எதுவும் காணப்படவில்லை.',
			'exceptions.noAmenitiesFound' => 'அடிப்படை வசதிகள் எதுவும் காணப்படவில்லை!',
			'exceptions.noLaborFound' => 'வேலை எதுவும் காணப்படவில்லை\nதயவுசெய்து பின்னர் முயற்சிக்கவும்.',
			'exceptions.areYouSureYouWantToRemoveThisUnit' => 'இந்த அலகை நீங்கள் அகற்ற விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?',
			'prompt.logout.title' => _root.common.logout,
			'prompt.logout.message' => 'நீங்கள் வெளியேற விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?',
			'prompt.application.rejectTitle' => 'இந்த விண்ணப்பத்தை நீங்கள் ஏன் நிராகரிக்கிறீர்கள்?',
			'prompt.application.applicationSent.successfully' => 'விண்ணப்பம் வெற்றிகரமாக அனுப்பப்பட்டது!',
			'prompt.application.applicationSent.sucessDescription' => 'இந்த விண்ணப்பத்தை உங்கள் விண்ணப்பப் பட்டியலில் பார்க்கலாம்',
			'prompt.labor.delete.title' => 'வேலையை நீக்கவா?',
			'prompt.labor.delete.description' => 'இந்த வேலையை நீக்க விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?',
			'prompt.maintenanceRequest.rejectTitle' => 'இந்தக் கோரிக்கை ஏன் நிராகரிக்கப்படுகிறது?',
			'prompt.maintenanceRequest.processTitle' => 'இந்த பராமரிப்பு கோரிக்கையைச் செயல்படுத்த நீங்கள் உறுதியாக இருக்கிறீர்களா?',
			'prompt.maintenanceRequest.completeTitle' => 'வேலை முடிவடைந்ததா?',
			'prompt.withdrawMethod.deleteTitle' => 'பணம் எடுக்கும் முறையை நீக்கவா?',
			'prompt.withdrawMethod.deleteDescription' => 'இந்த பணம் எடுக்கும் முறையை நீக்க விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?',
			'prompt.unsavedChanges.title' => 'நீங்கள் பின்செல்ல விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?',
			'prompt.unsavedChanges.message' => 'மாற்றப்பட்ட புலங்கள் சேமிக்கப்படாது!',
			'prompt.property.delete.title' => 'சொத்தை நீக்கவா?',
			'prompt.property.delete.message' => 'இந்தச் சொத்தை நீக்க விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?',
			'prompt.rentInvitation.landlordApprove.title' => 'இந்த வாடகையை அங்கீகரிக்க விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?',
			'prompt.rentInvitation.landlordApprove.description' => 'குத்தகைதாரரால் கையொப்பமிடப்பட்ட ஒப்பந்தத்தை நீங்கள் மதிப்பாய்வு செய்துள்ளீர்கள் என்பதை உறுதிப்படுத்தவும்.',
			'prompt.rentInvitation.tenantAccept.title' => 'இந்த அழைப்பை ஏற்க விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?',
			'prompt.rentInvitation.tenantAccept.description' => 'நீங்கள் ஒப்பந்த PDF கோப்பை பதிவிறக்கம் செய்துள்ளீர்கள் என்பதை உறுதிப்படுத்தவும்!',
			'prompt.sessionExpired.title' => 'அமர்வு காலாவதியானது',
			'prompt.sessionExpired.message' => 'உங்கள் அமர்வு காலாவதியாகிவிட்டது. தயவுசெய்து மீண்டும் உள்நுழையவும்',
			'prompt.sessionExpired.action' => 'உள்நுழைக',
			'prompt.noInternet.title' => 'இணைய இணைப்பு இல்லை',
			'prompt.noInternet.message' => 'தயவுசெய்து உங்கள் வைஃபை மொபைல் நெட்வொர்க் இணைப்பைச் சரிபார்த்து மீண்டும் முயற்சிக்கவும்',
			'prompt.noInternet.action' => 'மீண்டும் முயற்சிக்கவும்',
			'prompt.permissionHandler.title' => 'அனுமதி தேவை!',
			'prompt.permissionHandler.message' => 'பயன்பாட்டு அமைப்புகளில் நீங்கள் அனுமதிகளை வழங்க வேண்டும். நீங்கள் இப்போது அமைப்புகளைத் திறக்க விரும்புகிறீர்களா?',
			'prompt.imagePicker.title' => 'விருப்பத்தைத் தேர்ந்தெடுக்கவும்',
			'prompt.imagePicker.gallery' => 'கேலரி',
			'prompt.imagePicker.camera' => 'கேமரா',
			'prompt.verificationDialog.title' => 'உங்கள் மின்னஞ்சலை சரிபார்க்கவும்',
			'prompt.verificationDialog.message' => 'நாங்கள் ஒரு சரிபார்ப்புக் குறியீடு மின்னஞ்சலை அனுப்பியுள்ளோம்',
			'prompt.verificationDialog.messageWithEmail' => ({required String? email}) => '${_root.prompt.verificationDialog.message} க்கு ${email}',
			'prompt.notification.clearTitle' => 'அறிவிப்புகளை அழிக்கவா?',
			'prompt.notification.clearMessage' => 'அனைத்து அறிவிப்புகளையும் அழிக்க விரும்புகிறீர்களா என்பது உறுதியாக உள்ளதா?',
			'prompt.genericDeletePrompt.title' => ({required String item}) => 'நீங்கள் இந்த ${item} ஐ நீக்க விரும்புகிறீர்களா?',
			'prompt.subscriptionModal.title' => 'சந்தா காலாவதியானது!',
			'prompt.subscriptionModal.message' => 'தொடர சந்தா செலுத்துங்கள்.',
			'form.fullName.label' => _root.common.fullName,
			'form.fullName.hint' => '${_root.common.fullName} ஐ உள்ளிடவும்',
			'form.fullName.errors.required' => 'தயவுசெய்து உங்கள் ${_root.common.fullName} ஐ உள்ளிடவும்',
			'form.email.label' => _root.common.email,
			'form.email.hint' => 'உங்கள் ${_root.common.email} ஐ உள்ளிடவும்',
			'form.email.errors.required' => 'தயவுசெய்து உங்கள் ${_root.common.email} முகவரியை உள்ளிடவும்',
			'form.email.errors.invalid' => '⦸ தவறான மின்னஞ்சல், தயவுசெய்து மீண்டும் முயற்சிக்கவும்',
			'form.password.label' => _root.common.password,
			'form.password.hint' => '* * * * * * * *',
			'form.password.errors.required' => 'தயவுசெய்து உங்கள் ${_root.common.password} ஐ உள்ளிடவும்',
			'form.password.errors.minLength' => ({required Object count}) => 'கடவுச்சொல் குறைந்தது ${count} எழுத்துக்களைக் கொண்டிருக்க வேண்டும்!',
			'form.confirmPassword.label' => 'உறுதிப்படுத்த ${_root.common.password}',
			'form.confirmPassword.hint' => '* * * * * * * *',
			'form.confirmPassword.errors.required' => 'தயவுசெய்து உங்கள் ${_root.common.password} ஐ உள்ளிடவும்',
			'form.confirmPassword.errors.notMatched' => 'உறுதிப்படுத்திய கடவுச்சொல் பொருந்தவில்லை!',
			'form.mobileNumber.label' => _root.common.mobileNumber,
			'form.mobileNumber.hint' => '(+60) 555-0123',
			'form.mobileNumber.errors.required' => 'தயவுசெய்து உங்கள் ${_root.common.mobileNumber} ஐ உள்ளிடவும்',
			'form.address1.label' => '${_root.common.address} 1',
			'form.address1.hint' => 'வீட்டு எண் மற்றும் தெருப் பெயர்',
			'form.address1.errors.required' => 'தயவுசெய்து உங்கள் ${_root.form.address1.label} ஐ உள்ளிடவும்',
			'form.address2.label' => '${_root.common.address} 2',
			'form.address2.hint' => 'அபார்ட்மெண்ட், சூட், அலகு, முதலியன',
			'form.address2.errors.required' => 'தயவுசெய்து உங்கள் ${_root.form.address2.label} ஐ உள்ளிடவும்',
			'form.postalCode.label' => _root.common.postalCode,
			'form.postalCode.hint' => '${_root.common.postalCode} ஐ உள்ளிடவும்',
			'form.postalCode.errors.required' => 'தயவுசெய்து உங்கள் ${_root.common.postalCode} ஐ உள்ளிடவும்',
			'form.city.label' => _root.common.city,
			'form.city.hint' => '${_root.common.city} பெயரை உள்ளிடவும்.',
			'form.city.errors.required' => 'தயவுசெய்து உங்கள் ${_root.common.city} பெயரை உள்ளிடவும்.',
			'form.state.label' => _root.common.state,
			'form.state.hint' => '${_root.common.state} பெயரை உள்ளிடவும்.',
			'form.state.errors.required' => 'தயவுசெய்து உங்கள் ${_root.common.state} பெயரை உள்ளிடவும்.',
			'form.country.label' => _root.common.country,
			'form.country.hint' => '${_root.common.country} ஐ தேர்ந்தெடுக்கவும்.',
			'form.country.errors.required' => 'தயவுசெய்து உங்கள் ${_root.common.country} ஐ தேர்ந்தெடுக்கவும்',
			'form.otp.errors.required' => 'தயவுசெய்து OTP ஐ உள்ளிடவும்.',
			'form.otp.errors.invalid' => 'தயவுசெய்து சரியான OTP ஐ உள்ளிடவும்.',
			'form.title.label' => 'தலைப்பு',
			'form.title.hint' => 'தலைப்பை உள்ளிடவும்',
			'form.title.errors.required' => 'தயவுசெய்து தலைப்பை உள்ளிடவும்',
			'form.date.label' => ({required String label}) => '${label}',
			'form.date.hint' => ({required String label}) => '${_root.form.date.label(label: label)} ஐ தேர்ந்தெடுக்கவும்',
			'form.date.errors.required' => ({required String label}) => 'தயவுசெய்து ${_root.form.date.label(label: label)} ஐ தேர்ந்தெடுக்கவும்',
			'form.reason.label' => 'காரணம்',
			'form.reason.hint' => 'காரணத்தை உள்ளிடவும்',
			'form.reason.errors.required' => 'தயவுசெய்து காரணத்தை உள்ளிடவும்',
			'form.withdrawMethod.label' => _root.common.withdrawMethod,
			'form.withdrawMethod.hint' => '${_root.common.withdrawMethod} ஐ தேர்ந்தெடுக்கவும்',
			'form.withdrawMethod.errors.required' => 'தயவுசெய்து ${_root.common.withdrawMethod} ஐ தேர்ந்தெடுக்கவும்',
			'form.fileField.label' => ({required String label}) => '${label}',
			'form.fileField.hint' => ({required String label}) => '${label} ஐ பதிவேற்றவும்',
			'form.fileField.errors.required' => ({required String label}) => 'தயவுசெய்து ${label} ஐ தேர்ந்தெடுக்கவும்',
			'form.note.label' => ({required String note}) => '${note}',
			'form.note.hint' => ({required String note}) => '${_root.form.note.label(note: note)} ஐ உள்ளிடவும்',
			'form.note.errors.required' => ({required String note}) => 'தயவுசெய்து ${_root.form.note.label(note: note)} ஐ உள்ளிடவும்',
			'form.gender.label' => _root.common.gender,
			'form.gender.hint' => '${_root.common.gender} ஐ தேர்ந்தெடுக்கவும்',
			'form.gender.errors.required' => 'தயவுசெய்து ${_root.common.gender} ஐ தேர்ந்தெடுக்கவும்',
			'form.anyField.label' => ({required String label}) => '${label}',
			'form.anyField.hint' => ({required String label}) => '${_root.form.anyField.label(label: label)} ஐ உள்ளிடவும்',
			'form.anyField.errors.required' => ({required String label}) => 'தயவுசெய்து ${_root.form.anyField.label(label: label)} ஐ உள்ளிடவும்',
			'form.anyField.errors.invalid' => ({required String label}) => 'தயவுசெய்து சரியான ${_root.form.anyField.label(label: label)} ஐ உள்ளிடவும்',
			'form.anyDropdown.label' => ({required String label}) => '${label}',
			'form.anyDropdown.hint' => ({required String label}) => '${_root.form.anyDropdown.label(label: label)} ஐ தேர்ந்தெடுக்கவும்',
			'form.anyDropdown.errors.required' => ({required String label}) => 'தயவுசெய்து ${_root.form.anyDropdown.label(label: label)} ஐ தேர்ந்தெடுக்கவும்',
			'form.anyDropdown.errors.invalid' => ({required String label}) => 'தயவுசெய்து சரியான ${_root.form.anyDropdown.label(label: label)} ஐ தேர்ந்தெடுக்கவும்',
			'action.next' => 'அடுத்து',
			'action.getStarted' => 'தொடங்கவும்',
			'action.skip' => 'தவிர்',
			'action.select' => 'தேர்ந்தெடு',
			'action.save' => 'சேமி',
			'action.signIn' => 'உள்நுழைக',
			'action.signUp' => 'பதிவு செய்க',
			'action.kContinue' => 'தொடரவும்',
			'action.clearAll' => 'அனைத்தையும் அழி',
			'action.cancelRenting' => _root.common.cancelRenting,
			'action.send' => 'அனுப்பு',
			'action.pay' => 'செலுத்து',
			'action.remove' => 'அகற்று',
			'action.goBack' => 'பின்செல்லவும்',
			'action.buyNow' => 'இப்போது வாங்கு',
			_ => null,
		} ?? switch (path) {
			'action.no' => 'இல்லை',
			'action.open' => 'திற',
			'action.addProperty' => 'சொத்தைச் சேர்',
			'action.process' => 'செயல்படுத்து',
			'action.approve' => 'அங்கீகரி',
			'action.reject' => 'நிராகரி',
			'action.viewRent' => 'வாடகையைக் காண்க',
			'action.openNavigationMenu' => 'வழிசெலுத்தல் மெனுவைத் திற',
			'action.seeAll' => 'அனைத்தையும் காண்க',
			'action.update' => 'புதுப்பி',
			'action.printTransaction' => 'பரிவர்த்தனையை அச்சிடு',
			'action.payoutRequest' => 'பணம் வழங்கல் கோரிக்கை',
			'action.addNew' => '+ புதியதைச் சேர்',
			'action.sendRequest' => 'கோரிக்கையை அனுப்பு',
			'action.print' => 'அச்சிடு',
			'action.requestForRefund' => 'பணம் திரும்பக் கோரிக்கை',
			'action.previous' => 'முந்தையது',
			'action.delete' => 'நீக்கு',
			'action.applyProperty' => 'சொத்துக்கு விண்ணப்பி',
			'action.viewApplication' => 'விண்ணப்பத்தைக் காண்க',
			'action.inviteTenant' => 'குத்தகைதாரரை அழை',
			'action.inviteRent' => 'வாடகைக்கு அழை',
			'action.cancel' => 'ரத்துசெய்',
			'action.accept' => 'ஏற்கவும்',
			'action.submit' => 'சமர்ப்பி',
			'action.yes' => 'ஆம்',
			'action.okay' => 'சரி',
			'action.confirm' => 'உறுதிப்படுத்து',
			'action.apply' => 'விண்ணப்பி',
			'action.reset' => 'மீட்டமை',
			'action.retry' => 'மீண்டும் முயற்சி',
			'action.viewAll' => 'அனைத்தையும் காண்க',
			'action.addMore' => 'மேலும் சேர்',
			'action.done' => 'முடிந்தது',
			'pages.language.appbarTitle' => '${_root.action.select} ${_root.common.language} ஐத் தேர்ந்தெடுக்கவும்',
			'pages.onboard.onboardData.data1.title' => 'உங்கள் சொத்தைக் கண்டுபிடி',
			'pages.onboard.onboardData.data1.description' => 'அது ஒரு அறையாக இருந்தாலும், ஒரு அடுக்குமாடி குடியிருப்பாக இருந்தாலும் அல்லது ஒரு வீடாக இருந்தாலும் – உங்கள் வாழ்க்கைக்குப் பொருந்தக்கூடிய இடத்தைக் கண்டுபிடிப்பதை நாங்கள் எளிதாக்கியுள்ளோம்.',
			'pages.onboard.onboardData.data2.title' => 'நகரத்தில் அபார்ட்மெண்ட்',
			'pages.onboard.onboardData.data2.description' => 'அது மறைந்து போவதற்கு முன், சரியான சொத்துடன் உங்களை விரைவாகப் பொருத்துவதன் மூலம் உங்கள் நேரத்தை நாங்கள் மிச்சப்படுத்துகிறோம், இதன் மூலம் நீங்கள் உங்கள் புதிய வீட்டை அனுபவிக்கலாம் அல்லது உங்கள் சொந்த சொத்தை இலவசமாகப் பட்டியலிடலாம்.',
			'pages.onboard.onboardData.data3.title' => 'உங்கள் வசதியான வீடு',
			'pages.onboard.onboardData.data3.description' => 'நீங்கள் வசிப்பதற்கு ஒரு இடத்தைத் தேடுகிறீர்களானால், எங்கள் வாடகை வீடுகளைப் பாருங்கள். நாடு முழுவதும் நீங்கள் தேர்ந்தெடுப்பதற்கு பரந்த அளவிலான வீடுகள் எங்களிடம் உள்ளன.',
			'pages.signIn.title' => 'மீண்டும் வருக',
			'pages.signIn.subtitle' => 'அற்புதமான பயணத்தைத் தொடங்க இப்போது உள்நுழையவும்.',
			'pages.signIn.extra.rememberMe' => 'என்னை நினைவில் வைத்துக்கொள்',
			'pages.signIn.extra.signUpNavigator' => ({required InlineSpanBuilder getStarted}) => TextSpan(children: [ const TextSpan(text: 'கணக்கு இல்லையா? '), getStarted(_root.action.getStarted), ]), 
			'pages.signIn.extra.forgotPassword' => '${_root.common.forgotPassword}?',
			'pages.forgotPassword.title' => 'கடவுச்சொல்லை மறந்துவிட்டீர்களா',
			'pages.forgotPassword.subtitle' => 'உங்கள் கடவுச்சொல்லை மீட்டெடுக்க உங்கள் மின்னஞ்சல் முகவரியை உள்ளிடவும்.',
			'pages.otpVerification.title' => 'சரிபார்ப்பு',
			'pages.otpVerification.subtitle' => ({required String email}) => '6 இலக்க PIN உங்கள் மின்னஞ்சல் முகவரிக்கு அனுப்பப்பட்டுள்ளது. ${email}',
			'pages.otpVerification.extra.codeResend.codeSendIn' => ({required Object minutes, required Object seconds}) => 'குறியீடு ${minutes}:${seconds} இல் அனுப்பப்பட்டது',
			'pages.otpVerification.extra.codeResend.resendCode' => ({required InlineSpanBuilder resendCode}) => TextSpan(children: [ const TextSpan(text: ' '), resendCode('மீண்டும் குறியீட்டை அனுப்பு'), const TextSpan(text: ' '), ]), 
			'pages.resetPassword.title' => 'கடவுச்சொல்லை மீட்டமை',
			'pages.resetPassword.subtitle' => 'உங்கள் கடவுச்சொல்லை மீட்டமைத்து உங்கள் கணக்கில் உள்நுழையவும்',
			'pages.resetPassword.extra.dialog.title' => 'வெற்றிகரமாக மாற்றப்பட்டது!',
			'pages.resetPassword.extra.dialog.subtitle' => 'உங்கள் புதிய கடவுச்சொல்லுடன் உள்நுழையவும்.\n உள்நுழைவுக்கு திருப்பி விடுகிறது...',
			'pages.signUp.title' => 'ஒரு கணக்கை உருவாக்கவும்',
			'pages.signUp.subtitle' => 'அற்புதமான பயணத்தைத் தொடங்க இப்போது பதிவு செய்க',
			'pages.signUp.extra.signInNavigator' => ({required InlineSpanBuilder signIn}) => TextSpan(children: [ const TextSpan(text: 'ஒரு கணக்கு உள்ளதா? '), signIn(_root.action.signIn), ]), 
			'pages.welcome.title' => 'நீங்கள் யார்?',
			'pages.welcome.subtitle' => 'கீழே உள்ள விருப்பத்தைத் தேர்ந்தெடுக்கவும்.',
			'pages.welcome.extra.landlordTag' => 'உங்கள் சொந்த சொத்துக்களை நிர்வகிக்கவும்',
			'pages.welcome.extra.tenantTag' => 'உங்கள் வாடகைக் கணக்கில் உள்நுழைக',
			'pages.aboutUs.appbarTitle' => _root.common.aboutUs,
			'pages.termsAndConditions.appbarTitle' => _root.common.termsAndConditions,
			'pages.notificationList.appbarTitle' => 'அறிவிப்புகள்',
			'pages.contactUs.appbarTitle' => _root.common.contactUs,
			'pages.contactUs.extra.messageHint' => 'செய்தி...',
			'pages.cancelRenting.appbarTitle' => _root.common.cancelRenting,
			'pages.cancelRenting.title' => 'நீங்கள் ஏன் ${_root.common.cancelRenting} செய்கிறீர்கள்?',
			'pages.cancelRenting.form.reason.hint' => 'காரணத்தை எழுது',
			'pages.cancelRenting.form.reason.errors.required' => 'வாடகை ரத்துக்கான காரணத்தை உள்ளிடவும்',
			'pages.invoiceDetails.appbarTitle' => _root.common.viewDetails,
			'pages.offlinePayment.appbarTitle' => 'ஆஃப்லைன் கட்டணம்',
			'pages.offlinePayment.form.paymentNote.label' => 'கட்டணக் குறிப்பு (${_root.common.optional})',
			'pages.offlinePayment.form.paymentNote.hint' => 'சில உரையை உள்ளிடவும்...',
			'pages.offlinePayment.extra.payAmount' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'கட்டணத் தொகை: '), amount, ]), 
			'pages.offlinePayment.extra.accountHolderName' => 'கணக்கு வைத்திருப்பவர் பெயர்',
			'pages.offlinePayment.extra.accountNumber' => 'கணக்கு எண்',
			'pages.offlinePayment.extra.swiftCode' => 'ஸ்விஃப்ட் குறியீடு',
			'pages.offlinePayment.extra.branch' => 'கிளை',
			'pages.offlinePayment.extra.fileTypeHint' => ({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [ fileType('JPG, PNG,PDF'), const TextSpan(text: ' அல்லது '), fileType('DOC'), const TextSpan(text: ' வடிவக் கோப்புகளை மட்டுமே தேர்ந்தெடுக்கவும். கோப்பு அளவு '), fileSize('2000 KB'), ]), 
			'pages.paymentStatus.success.actionButton' => 'விலைப்பட்டியலைக் காண்க',
			'pages.paymentStatus.success.title' => _root.common.thankYou,
			'pages.paymentStatus.success.description' => 'நாங்கள் கட்டணத்தை மதிப்பாய்வு செய்து 24 மணி நேரத்திற்குள் அதை அங்கீகரிப்போம்.',
			'pages.paymentStatus.fail.actionButton' => 'மீண்டும் முயற்சி',
			'pages.paymentStatus.fail.title' => 'ஐயோ! கட்டணம் தோல்வியடைந்தது',
			'pages.paymentStatus.fail.description' => 'தொழில்நுட்ப பிழை காரணமாக உங்கள் பரிவர்த்தனை தோல்வியடைந்தது.',
			'pages.propertyDetails.extra.landlord' => ({required InlineSpan landlordName}) => TextSpan(children: [ TextSpan(text: '${_root.common.landlord}: '), landlordName, ]), 
			'pages.propertyDetails.extra.ratingReviews' => ({required InlineSpan rating, required InlineSpanBuilder reviews}) => TextSpan(children: [ rating, const TextSpan(text: ' '), reviews(_root.common.reviews), ]), 
			'pages.propertyDetails.extra.features' => ({required InlineSpanBuilder fa}) => TextSpan(children: [ const TextSpan(text: 'அம்சங்கள் '), fa('(வசதிகள் மற்றும் அடிப்படை வசதிகள்)'), ]), 
			'pages.propertyDetails.extra.selectRentalPeriod' => 'வாடகை காலத்தைத் தேர்ந்தெடுக்கவும்',
			'pages.propertyDetails.extra.writeAReview' => '+ ஒரு விமர்சனம் எழுது',
			'pages.search.appbarTitle' => 'தேடல்',
			'pages.search.extra.hint' => 'பகுதிகள், அடுக்குமாடி குடியிருப்புகள், அறைகள்...',
			'pages.search.extra.noRecentSearch' => 'சமீபத்திய தேடல்கள் எதுவும் உங்களிடம் இல்லை.',
			'pages.subscriptionPlan.appbarTitle' => 'உங்கள் திட்டத்தைத் தேர்ந்தெடுக்கவும்',
			'pages.subscriptionPlan.extra.subscriptionPaymentSuccess' => 'சந்தா கட்டணம் வெற்றிகரமாக முடிந்தது.\nசந்தா செலுத்திய அம்சங்களை இப்போது அணுகலாம்.',
			'pages.landlordMaintenanceReport.totalMaintenanceCost' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'மொத்த பராமரிப்பு செலவு: '), amount, ]), 
			'pages.landlordMaintenanceReport.maintenancePending' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}',
			'pages.landlordMaintenanceReport.maintenanceProcessing' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}',
			'pages.landlordMaintenanceReport.maintenanceCompleted' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}',
			'pages.landlordMaintenanceReport.maintenanceRejected' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}',
			'enums.propertyStatus.allProperty' => 'அனைத்து சொத்து',
			'enums.propertyStatus.pending' => 'நிலுவையில் உள்ளது',
			'enums.propertyStatus.active' => 'செயலில் உள்ளது',
			'enums.propertyStatus.inactive' => 'செயலில் இல்லை',
			'enums.propertyStatus.rejected' => 'நிராகரிக்கப்பட்டது',
			'enums.propertyType.rent' => 'வாடகை',
			'enums.propertyType.sale' => 'விற்பனை',
			'enums.propertyCategory.apartment' => 'அடுக்குமாடி குடியிருப்பு',
			'enums.propertyCategory.house' => 'வீடு',
			'enums.propertyCategory.commercial' => 'வணிகம்',
			'enums.propertyCategory.land' => 'நிலம்',
			'enums.propertyCategory.room' => 'அறை',
			'enums.propertyCategory.unitOrFlat' => 'அலகு / பிளாட்',
			'enums.propertyCategory.bungalow' => 'பங்களா',
			'enums.propertyCategory.plot' => 'மனை',
			'enums.applicationStatus.all' => 'அனைத்தும்',
			'enums.applicationStatus.pending' => 'நிலுவையில் உள்ளது',
			'enums.applicationStatus.processing' => 'செயலாக்கத்தில் உள்ளது',
			'enums.applicationStatus.approved' => 'அங்கீகரிக்கப்பட்டது',
			'enums.applicationStatus.rejected' => 'நிராகரிக்கப்பட்டது',
			'enums.myRentStatus.pending' => 'நிலுவையில் உள்ளது',
			'enums.myRentStatus.processing' => 'செயலாக்கத்தில் உள்ளது',
			'enums.myRentStatus.active' => 'செயலில் உள்ளது',
			'enums.myRentStatus.expired' => 'காலாவதியானது',
			'enums.myRentStatus.cancelled' => 'ரத்து செய்யப்பட்டது',
			'enums.maintenanceStatus.pending' => 'நிலுவையில் உள்ளது',
			'enums.maintenanceStatus.processing' => 'செயலாக்கத்தில் உள்ளது',
			'enums.maintenanceStatus.rejected' => 'நிராகரிக்கப்பட்டது',
			'enums.maintenanceStatus.completed' => 'பூர்த்தி செய்யப்பட்டது',
			'enums.tenantProfileType.privateIndividual' => 'தனிநபர் (தனியார்)',
			'enums.tenantProfileType.company' => 'நிறுவனம்',
			'enums.tenantType.newTenant' => 'புதிய குத்தகைதாரர்',
			'enums.tenantType.activeTenant' => 'செயலில் உள்ள குத்தகைதாரர்',
			'enums.tenantType.expiredTenant' => 'காலாவதியான குத்தகைதாரர்',
			'enums.paymentStatus.all' => 'அனைத்தும்',
			'enums.paymentStatus.pending' => 'நிலுவையில் உள்ளது',
			'enums.paymentStatus.paid' => 'செலுத்தியது',
			'enums.paymentStatus.unpaid' => 'செலுத்தாதது',
			'enums.paymentStatus.rejected' => 'நிராகரிக்கப்பட்டது',
			'enums.paymentStatus.refund' => 'பணம் திரும்பப்பெறுதல்',
			'enums.paymentOptions.onlinePayment' => 'ஆன்லைன் கட்டணம்',
			'enums.paymentOptions.offlinePayment' => 'ஆஃப்லைன் கட்டணம்',
			'enums.paymentType.securityDeposit' => 'பாதுகாப்பு வைப்பு',
			'enums.paymentType.rentPayment' => 'வாடகை கட்டணம்',
			'enums.paymentType.subscription' => 'சந்தா',
			'enums.gender.male' => 'ஆண்',
			'enums.gender.female' => 'பெண்',
			'enums.gender.other' => 'மற்றவை',
			'enums.ecRelation.wife' => 'மனைவி',
			'enums.ecRelation.parent' => 'பெற்றோர்',
			'enums.ecRelation.friend' => 'நண்பர்',
			'enums.ecRelation.brother' => 'சகோதரர்',
			'enums.ecRelation.sister' => 'சகோதரி',
			'enums.ecRelation.child' => 'குழந்தை',
			'enums.vehicleType.car' => 'கார்',
			'enums.vehicleType.motorcycles' => 'மோட்டார் சைக்கிள்கள்',
			'enums.vehicleType.lorry' => 'லாரி',
			'enums.sortBy.lowToHigh' => 'குறைந்ததில் இருந்து அதிகமானது',
			'enums.sortBy.highToLow' => 'அதிகமானது முதல் குறைந்தது',
			'enums.residentialType.flat' => 'பிளாட்',
			'enums.residentialType.apartment' => 'அடுக்குமாடி குடியிருப்பு',
			'enums.residentialType.condominium' => 'கண்டோமினியம்',
			'enums.residentialType.serviceResidence' => 'சேவை குடியிருப்பு',
			'enums.residentialType.studio' => 'ஸ்டுடியோ',
			'enums.residentialType.duplex' => 'டூப்ளக்ஸ்',
			'enums.residentialType.townhouseCondo' => 'டவுன்ஹவுஸ் கண்டோ',
			'enums.residentialType.condo' => 'கண்டோ / சேவை குடியிருப்பு / பென்ட்ஹவுஸ்',
			'enums.residentialType.house' => 'வீடுகள்',
			'enums.residentialType.shoplot' => 'ஷாப்லாட்',
			'enums.residentialType.sharing' => 'வீடு / பிளாட்டைப் பகிர்ந்துகொள்வது',
			'enums.residentialType.others' => 'மற்றவை',
			'enums.floorRange.high' => 'உயரம்',
			'enums.floorRange.medium' => 'நடுத்தரம்',
			'enums.floorRange.low' => 'குறைவானது',
			'enums.furnishings.fullyFurnished' => 'முழுமையாக தளபாடங்களுடன்',
			'enums.furnishings.partiallyFurnished' => 'பகுதி தளபாடங்களுடன்',
			'enums.furnishings.notFurnished' => 'தளபாடங்கள் இல்லாதது',
			'enums.commercialPropertyType.officeSpace' => 'அலுவலக இடம்',
			'enums.commercialPropertyType.retailSpace' => 'சில்லறை வணிக இடம்',
			'enums.commercialPropertyType.shopLot' => 'கடை லாட்',
			'enums.commercialPropertyType.warehouseFactory' => 'கிடங்கு / தொழிற்சாலை',
			'enums.commercialPropertyType.hotelResort' => 'ஹோட்டல் / ரிசார்ட்',
			'enums.commercialPropertyType.sofo' => 'சோஃபோ',
			'enums.commercialPropertyType.soho' => 'சோஹோ',
			'enums.commercialPropertyType.sovo' => 'ஸோவோ',
			'enums.commercialPropertyType.others' => 'மற்றவை',
			'enums.landPropertyType.residential' => 'குடியிருப்பு',
			'enums.landPropertyType.industrial' => 'தொழில்துறை',
			'enums.landPropertyType.agricultural' => 'விவசாயம்',
			'enums.landPropertyType.commercial' => 'வணிகம்',
			'enums.landPropertyType.mixedDevelopment' => 'கலப்பு மேம்பாடு',
			'enums.landPropertyType.others' => 'மற்றவை',
			'enums.minimumRentalPeriod.sixMonths' => '6 மாதங்கள்',
			'enums.minimumRentalPeriod.oneYear' => '1 வருடம்',
			'enums.minimumRentalPeriod.oneAndHalfYears' => '1.5 வருடங்கள்',
			'enums.minimumRentalPeriod.twoYears' => '2 வருடங்கள்',
			'enums.minimumRentalPeriod.twoAndHalfYears' => '2.5 வருடங்கள்',
			'enums.dropdownDateFilter.daily' => 'தினசரி',
			'enums.dropdownDateFilter.weekly' => 'வாராந்திர',
			'enums.dropdownDateFilter.monthly' => 'மாதாந்திர',
			'enums.dropdownDateFilter.yearly' => 'ஆண்டுதோறும்',
			'enums.dropdownDateFilter.custom' => 'விருப்பப்படி',
			'enums.bungalowType.modern' => 'நவீன',
			'enums.bungalowType.cottage' => 'குடிசை',
			'enums.bungalowType.luxury' => 'ஆடம்பர',
			'enums.bungalowType.ecoSmart' => 'சுற்றுச்சூழல் / ஸ்மார்ட்',
			'enums.bungalowType.beachSide' => 'கடற்கரை ஓரம்',
			'enums.bungalowType.others' => 'மற்றவை',
			_ => null,
		};
	}
}
