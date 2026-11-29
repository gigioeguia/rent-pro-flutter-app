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
class TranslationsTr with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsTr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.tr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <tr>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsTr _root = this; // ignore: unused_field

	@override 
	TranslationsTr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsTr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$tr common = _Translations$common$tr._(_root);
	@override late final _Translations$exceptions$tr exceptions = _Translations$exceptions$tr._(_root);
	@override late final _Translations$prompt$tr prompt = _Translations$prompt$tr._(_root);
	@override late final _Translations$form$tr form = _Translations$form$tr._(_root);
	@override late final _Translations$action$tr action = _Translations$action$tr._(_root);
	@override late final _Translations$pages$tr pages = _Translations$pages$tr._(_root);
	@override late final _Translations$enums$tr enums = _Translations$enums$tr._(_root);
}

// Path: common
class _Translations$common$tr implements Translations$common$en {
	_Translations$common$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get profile => 'Profil';
	@override String get language => 'Dil';
	@override String get subscriptionPlan => 'Abonelik Planı';
	@override String get contactUs => 'Bize Ulaşın';
	@override String get termsAndConditions => 'Şartlar ve Koşullar';
	@override String get aboutUs => 'Hakkımızda';
	@override String get logout => 'Çıkış Yap';
	@override String get editProfile => 'Profili Düzenle';
	@override String get fullName => 'Tam Ad';
	@override String get email => 'E-posta';
	@override String get mobileNumber => 'Cep Telefonu Numarası';
	@override String get address => 'Adres';
	@override String get postalCode => 'Posta Kodu';
	@override String get city => 'Şehir';
	@override String get country => 'Ülke';
	@override String get state => 'Eyalet/İl';
	@override String get password => 'Şifre';
	@override String get forgotPassword => 'Şifremi Unuttum';
	@override String get tenant => 'Kiracı';
	@override String get landlord => 'Ev Sahibi';
	@override String get cancelRenting => 'Kiralamayı İptal Et';
	@override String get startDate => 'Başlangıç Tarihi';
	@override String get endDate => 'Bitiş Tarihi';
	@override String get fromDate => 'Başlangıç Tarihi';
	@override String get toDate => 'Bitiş Tarihi';
	@override String get online => 'Çevrimiçi';
	@override String get bankList => 'Banka Listesi';
	@override String get withdrawMethod => 'Para Çekme Yöntemi';
	@override String get uploadPaymentReceipt => 'Ödeme Dekontu Yükle';
	@override TextSpan offlinePaymentNote({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [
		const TextSpan(text: 'Not: '),
		note('Ödemenin yönetici tarafından manuel onayı gereklidir'),
		const TextSpan(text: ' '),
		duraion('24~48 saat içinde.'),
	]);
	@override String get reviews => 'İncelemeler';
	@override String get description => 'Açıklama';
	@override String get about => 'Hakkında';
	@override String get propertyTypes => 'Mülk Türleri';
	@override String get features => 'Özellikler';
	@override String get floorPlans => 'Kat Planları';
	@override String get buildingDetails => 'Bina Detayları';
	@override String get buildingName => 'Bina Adı';
	@override String get propertyAddress => 'Mülk Adresi';
	@override String get completionYear => 'Yapım Yılı';
	@override String get lotNumber => 'Arsa Numarası';
	@override String get residentialType => 'Konut Tipi';
	@override String get furnishings => 'Mobilyalar';
	@override String get floorRange => 'Kat Aralığı';
	@override String get bedrooms => 'Yatak Odası';
	@override String get bathrooms => 'Banyo';
	@override String get propertySize => 'Mülk Boyutu';
	@override String get rentalPeriod => 'Kiralama Süresi';
	@override String get securityDeposit => 'Güvenlik Depozitosu';
	@override String get utilityBill => 'Fatura';
	@override String get facilities => 'Tesisler';
	@override String get amenities => 'Olanaklar';
	@override String get expiringReason => 'Sona Erme Nedeni';
	@override String get tenantDetails => 'Kiracı Detayları';
	@override String get typeOfTenant => 'Kiracı Türü';
	@override String get tenantName => 'Kiracı Adı';
	@override String get nidPassport => 'NID/Pasaport';
	@override String get nidPassportId => '${_root.common.nidPassport} ID';
	@override String get tenantId => 'Kiracı Kimliği';
	@override String get dateOfBirth => 'Doğum Tarihi';
	@override String get gender => 'Cinsiyet';
	@override String get nominee => 'Vekil';
	@override String get name => 'Ad';
	@override String get optional => 'İsteğe Bağlı';
	@override String get nomineeName => '${_root.common.nominee} ${_root.common.name}';
	@override String get nomineeEmail => '${_root.common.nominee} ${_root.common.email}';
	@override late final _Translations$common$nomineeMobile$tr nomineeMobile = _Translations$common$nomineeMobile$tr._(_root);
	@override String get emergencyContact => 'Acil Durum İletişimi';
	@override String get relation => 'İlişki';
	@override String get relationWith => '${_root.common.relation} ile';
	@override String get relationWithYou => 'Sizinle ${_root.common.relationWith}';
	@override String get company => 'Şirket';
	@override String get companyName => '${_root.common.company} ${_root.common.name}';
	@override String get companySSMNo => '${_root.common.company} SSM No.';
	@override String get workplace => 'İşyeri';
	@override String get officePhoneNo => 'Ofis Telefon Numarası';
	@override String get officeMobileNo => 'Ofis ${_root.common.mobileNumber}';
	@override String get vehicle => 'Araç';
	@override late final _Translations$common$vehiclesInfo$tr vehiclesInfo = _Translations$common$vehiclesInfo$tr._(_root);
	@override String get vehiclesType => '${_root.common.vehicle} Tipi';
	@override late final _Translations$common$vehicleRegistrationNo$tr vehicleRegistrationNo = _Translations$common$vehicleRegistrationNo$tr._(_root);
	@override String get vehicleBrand => '${_root.common.vehicle} Markası';
	@override String get rentProperty => 'Mülk Kirala';
	@override String get propertyDetails => 'Mülk Detayları';
	@override String get propertyId => 'Mülk Kimliği';
	@override String get propertyType => 'Mülk Tipi';
	@override String get propertyName => 'Mülk Adı';
	@override String get paymentDetails => 'Ödeme Detayları';
	@override String get monthlyRent => 'Aylık Kira';
	@override String get thisMonthPayment => 'Bu Ay Ödemesi';
	@override String get totalPaidRent => 'Toplam Ödenen Kira';
	@override String get dueRent => 'Ödenmemiş Kira';
	@override String get rentStartDate => 'Kira ${_root.common.startDate}';
	@override String get rentEndDate => 'Kira ${_root.common.endDate}';
	@override String get status => 'Durum';
	@override String get rentAgreementPdf => 'Kira Sözleşmesi PDF';
	@override String get noFile => 'Dosya Yok';
	@override String get tenantImageOp => 'Kiracı Görseli ${_root.common.optional}';
	@override String get addNewVechicle => 'Yeni Araç Ekle';
	@override String get uploadNidPassport => 'NID/Pasaport Yükle';
	@override String get nidPassportUploadNote => 'Yalnızca resim dosya türü kabul edilecektir. Dosya limiti 2.5 MB\'a kadardır.';
	@override String get search => 'Ara';
	@override String get sortBy => 'Şuna Göre Sırala';
	@override String get subscription => 'Abonelik';
	@override String get downloading => 'İndiriliyor...';
	@override String get downloadSuccess => 'Dosya başarıyla indirildi!';
	@override String get addPropertyBannerTitle => 'Mülkünüzü Kiralamak mı İstiyorsunuz?';
	@override String get application => 'Başvuru';
	@override String get tenantHasPaidDeposit => 'Kiracı depozitoyu ödedi.';
	@override String get askProcessingRentApplication => 'Bu kiralık mülk talebini işleme koymak istediğinizden emin misiniz?';
	@override String get dateAndTime => 'Tarih ve Saat';
	@override String get applicationDetails => 'Başvuru Detayları';
	@override String get depositStatus => 'Depozito Durumu';
	@override String get uploadRentAgreement => 'Kira Sözleşmesi Yükle';
	@override String get uploadFilePDF => 'Dosya Yükle (PDF)';
	@override String get askSelectRentAgreement => 'Lütfen bir sözleşme belgesi dosyası seçin.';
	@override String get landlordRentAgreementPDF => 'Ev Sahibi Kira Sözleşmesi PDF';
	@override String get tenantRentAgreementPDF => 'Kiracı Kira Sözleşmesi PDF';
	@override TextSpan landlordApplicationApproveNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Not: '),
		note('Yalnızca kiracı depozito ödemesi yaptıktan sonra başvuruyu onaylayın.'),
	]);
	@override String get reasonOfRejection => 'Reddetme Nedeni';
	@override String get youveRejectedThisApplication => 'Bu başvuruyu reddettiniz';
	@override String get landlordDetails => 'Ev Sahibi Detayları';
	@override String get landlordName => 'Ev Sahibi Adı';
	@override String get downloadRentAgreement => 'Kira Sözleşmesi İndir';
	@override TextSpan acceptTermsConditions({required InlineSpanBuilder toc}) => TextSpan(children: [
		toc('Şartlar ve Koşullar'),
		const TextSpan(text: ' Kabul Et'),
	]);
	@override TextSpan tenantAgreementSignNote1({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Not: '),
		note('Lütfen sözleşmeyi indirin ve okuyun. İmzalı sözleşmeyi WhatsApp veya e-posta yoluyla ev sahibine gönderin.'),
	]);
	@override TextSpan tenantAgreementSignNote2({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Not: '),
		note('Ev sahibi, kiracı güvenlik, fatura ve bir aylık peşin kira ödemesini yaptığında başvuruyu onaylar.'),
	]);
	@override TextSpan completeRentAgreementPdf({required InlineSpanBuilder complete}) => TextSpan(children: [
		const TextSpan(text: 'Kira Sözleşmesi (PDF) '),
		complete('Tam Sözleşme'),
	]);
	@override TextSpan tenantApplicationDepositNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Not: '),
		note('Ev sahibi, kiracı güvenlik, fatura ve bir aylık peşin kira ödemesini yaptığında başvuruyu onaylar.'),
	]);
	@override String get whatsapp => 'Whatsapp';
	@override String get applicationList => 'Başvuru Listesi';
	@override String get viewDetails => 'Detayları Görüntüle';
	@override String get searchHint => '${_root.common.search}...';
	@override String get home => 'Ana Sayfa';
	@override String get dashboard => 'Kontrol Paneli';
	@override String get tenants => 'Kiracılar';
	@override String get maintenance => 'Bakım';
	@override String get maintenanceList => 'Bakım Listesi';
	@override String get maintenanceReport => 'Bakım Raporu';
	@override String get labor => 'İşgücü';
	@override String get applications => 'Başvurular';
	@override String get rentInvitation => 'Kira Daveti';
	@override String get payment => 'Ödeme';
	@override String get rentPayment => 'Kira Ödemesi';
	@override String get depositUtilityPayment => 'Depozito ve Fatura Ödemesi';
	@override String get refundRequest => 'Geri Ödeme Talebi';
	@override String get withdrawRequest => 'Para Çekme Talebi';
	@override String get myProperty => 'Mülklerim';
	@override String get myRent => 'Kiralamam';
	@override String get wishlist => 'İstek Listesi';
	@override String get properties => 'Mülkler';
	@override String get allProperties => 'Tüm Mülkler';
	@override String get totalPropery => 'Toplam Mülk';
	@override String get occupied => 'Dolu';
	@override String get vacant => 'Boş';
	@override String get accounting => 'Muhasebe';
	@override String get totalIncome => 'Toplam Gelir';
	@override String get totalExpense => 'Toplam Gider';
	@override String get currentBalance => 'Mevcut Bakiye';
	@override String get totalWithdrawal => 'Toplam (Para Çekme)';
	@override String get totalProperties => 'Toplam Mülk';
	@override String get totalTenant => 'Toplam Kiracı';
	@override String get totalRentPaid => 'Toplam Ödenen Kira';
	@override String get totalRentDue => 'Toplam Ödenmemiş Kira';
	@override String get totalApplication => 'Toplam Başvuru';
	@override String get pendingApplication => 'Bekleyen Başvuru';
	@override String get processingApplication => 'İşlenen Başvuru';
	@override String get approveApplication => 'Onaylanan Başvuru';
	@override String get rejectApplication => 'Reddedilen Başvuru';
	@override String get maintenanceCost => 'Bakım Maliyeti';
	@override String get transactionSummary => 'İşlem Özeti';
	@override String get maintenanceRequest => 'Bakım Talebi';
	@override String get notifications => 'Bildirimler';
	@override String get myProperties => 'Mülklerim';
	@override String get recommendationProperties => 'Önerilen Mülkler';
	@override String get laborList => 'İşgücü Listesi';
	@override String get addLabor => 'İşgücü Ekle';
	@override String get laborDetails => 'İşgücü Detayları';
	@override String get laborSalary => 'İşgücü Maaşı';
	@override String get editLabor => 'İşgücünü Düzenle';
	@override String get addNewLabor => 'Yeni İşgücü Ekle';
	@override String get enterAmount => 'Tutar Girin';
	@override String get maintenanceDetails => 'Bakım Detayları';
	@override String get laborName => 'İşgücü Adı';
	@override String get comment => 'Yorum';
	@override String get image => 'Görsel';
	@override String get complete => 'Tamamla';
	@override String get details => 'Detaylar';
	@override String get title => 'Başlık';
	@override String get date => 'Tarih';
	@override String get reason => 'Neden';
	@override String get edit => 'Düzenle';
	@override String get property => 'Mülk';
	@override String get completeYourProfile => 'Profilinizi Tamamlayın';
	@override String get profileImage => 'Profil Görseli';
	@override String get imagePickHint => 'Yalnızca maksimum 120x120 piksel boyutunda JPEG & PNG Görseli.';
	@override String get invoiceId => 'Fatura Kimliği';
	@override String get depositAmount => 'Depozito Tutarı';
	@override String get landlordPhone => 'Ev Sahibi Telefonu';
	@override String get rentalAdvance => 'Kira (Peşin)';
	@override String get totalAmount => 'Toplam Tutar';
	@override String get rentAmount => 'Kira Tutarı';
	@override String get adminCharge => 'Yönetici Ücreti';
	@override String get editAccount => 'Hesabı Düzenle';
	@override String get addNewAccount => 'Yeni Hesap Ekle';
	@override String get transactionId => 'İşlem Kimliği';
	@override String get transactionType => 'İşlem Tipi';
	@override String get requestDate => 'Talep Tarihi';
	@override String get amount => 'Tutar';
	@override String get fee => 'Ücret';
	@override String get paymentStatus => 'Ödeme Durumu';
	@override String get generatedTime => 'Oluşturulma Zamanı';
	@override TextSpan systemGeneratedReportHint({required InlineSpan appName}) => TextSpan(children: [
		const TextSpan(text: 'Bu, '),
		appName,
		const TextSpan(text: ' tarafından oluşturulmuş bir sistem raporudur'),
	]);
	@override String get withdrawHistory => 'Para Çekme Geçmişi';
	@override String get history => 'Geçmiş';
	@override String get withdrawAmount => 'Para Çekme Tutarı';
	@override String get availableBalance => 'Kullanılabilir Bakiye';
	@override String get withdrawCharge => 'Para Çekme Ücreti';
	@override String get paymentMethod => 'Ödeme Yöntemi';
	@override String get requestSendSuccess => 'Talep başarıyla gönderildi!';
	@override String get paymentReceiptSubmitSuccess => 'Ödeme dekontu başarıyla gönderildi.';
	@override String get refundReason => 'Geri Ödeme Nedeni';
	@override String get note => 'Not';
	@override String get refundReceiveSuccess => 'Geri ödeme başarıyla alındı.';
	@override String get downloadPaymentReceipt => 'Ödeme Dekontu İndir';
	@override String get invoice => 'Fatura';
	@override String get selectPropertyToSeeInvoice => 'Fatura numarasını görmek için mülk seçin...';
	@override String get bankAccName => 'Banka Hesap Adı';
	@override String get bankName => 'Banka Adı';
	@override String get bankAccNum => 'Banka Hesap Numarası';
	@override String get thankYou => 'Teşekkür Ederiz!';
	@override String get basicInfo => 'Temel Bilgiler';
	@override String get descriptionPricing => 'Açıklama ve Fiyatlandırma';
	@override String get contact => 'İletişim';
	@override String get photos => 'Fotoğraflar';
	@override String get successfullySubmitted => 'Başarıyla gönderildi!';
	@override String get editProperty => 'Mülkü Düzenle';
	@override String get addNewProperty => 'Yeni Mülk Ekle';
	@override String get propertyManageRequestSuccess => 'İlanınız inceleme için gönderildi.';
	@override String get postAnotherProperty => 'Başka Bir Mülk İlan Et';
	@override String get browseYourProperty => 'Mülkünüze Göz Atın';
	@override TextSpan stepIndicator({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [
		const TextSpan(text: 'Adım '),
		step,
		const TextSpan(text: ' / '),
		totalSteps,
	]);
	@override String get whatWouldYouLikeToPost => 'Ne İlan Etmek İstersiniz?';
	@override String get category => 'Kategori';
	@override String get invalidCategory => 'Geçersiz Kategori';
	@override String get unitNumber => 'Birim Numarası';
	@override String get sqft => 'metre kare';
	@override String get propertySizeMustBeGreaterThan0 => 'Mülk boyutu sıfırdan büyük olmalıdır';
	@override String get whatAreTheFacility => 'Tesisler nelerdir?';
	@override String get whatAreTheAmenity => 'Olanaklar nelerdir?';
	@override String get parkingLot => 'Otopark Alanı';
	@override String get houseType => 'Ev Tipi';
	@override String get value => 'Değer';
	@override String get unitLotSize => 'Birim / Arsa Boyutu';
	@override String get landSize => 'Arazi Büyüklüğü';
	@override String get acres => 'dönüm';
	@override String get roomSize => 'Oda Boyutu';
	@override String get askTenantPreference => 'Kiracı tercihiniz nedir?';
	@override String get couple => 'Çift';
	@override String describeTheProperty({required String propertyType}) => '${propertyType} Açıklayın';
	@override String get adTitle => 'İlan Başlığı';
	@override String get minimumRentalPeriod => 'Minimum Kiralama Süresi';
	@override String get whatsappNumber => '${_root.common.whatsapp} Numarası';
	@override String get hideOrDisplayEmail => 'E-posta adresini gizle veya göster';
	@override String thankYouForPostingProperty({required String appName}) => ' ${appName}\'de ilan yayınladığınız için teşekkür ederiz!';
	@override String get propertyList => 'Mülk Listesi';
	@override String get newInviteRent => 'Yeni Kira Daveti';
	@override String get rentAgreement => 'Kira Sözleşmesi';
	@override String get rentDetails => 'Kira Detayları';
	@override TextSpan landlordRentInvitationPendingNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Not: '),
		note('Lütfen kiracının daveti kabul etmesini bekleyin.'),
	]);
	@override String get rent => 'Kira';
	@override String get editTenant => 'Kiracıyı Düzenle';
	@override String get addNewTenant => 'Yeni Kiracı Ekle';
	@override String get shareInstallLink => 'Yükleme Bağlantısını Paylaş';
	@override String get tenantList => 'Kiracı Listesi';
	@override String get editMaintenanceRequest => 'Bakım Talebini Düzenle';
	@override String get addNewMaintenance => 'Yeni Bakım Ekle';
	@override String get landlordId => 'Ev Sahibi Kimliği';
	@override TextSpan tenantAgrementUnderReviewNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Not '),
		note('Sözleşmeniz inceleme aşamasındadır. Lütfen ev sahibi kiralamanızı onaylayana kadar bekleyin.'),
	]);
	@override String get editReview => 'İncelemeyi Düzenle';
	@override String get writeAReview => 'İnceleme Yaz';
	@override String get selectRating => 'Derecelendirme Seç';
	@override String get enterYourOpinion => 'Görüşünüzü Girin';
	@override String get askToEnterReviewMsg => 'Lütfen bir inceleme mesajı girin';
	@override String get pressBackAgainToExit => 'Çıkmak için tekrar geri tuşuna basın.';
	@override String get selectPaymentMethod => 'Ödeme Yöntemi Seç';
	@override String get filter => 'Filtrele';
	@override String get perMonth => '/1 Ay';
	@override String searchHintWithAppName({required String appName}) => '${appName} içinde herhangi bir şey arayın...';
	@override String get propertyInfo => 'Mülk Bilgisi';
	@override String get units => 'Birimler';
	@override String get depositPeriod => 'Depozito Süresi';
	@override String get facilitiesList => 'Tesis Listesi';
	@override String get facility => 'Tesis';
	@override String get amenity => 'Olanak';
	@override String get amenitiesList => 'Olanaklar Listesi';
	@override String get addNewFacility => 'Yeni Tesis Ekle';
	@override String get editFacility => 'Tesisi Düzenle';
	@override String get facilityName => 'Tesis Adı';
	@override String get amenityName => 'Olanak Adı';
	@override String get addNewAmenity => 'Yeni Olanak Ekle';
	@override String get editAmenity => 'Olanağı Düzenle';
	@override String get family => 'Aile';
	@override String get lateFee => 'Gecikme Ücreti';
	@override String get lateFeeAfterDays => '${_root.common.lateFee} Sonra (Gün)';
	@override String propertyPricing({required String propertyType}) => '${propertyType} Fiyatlandırması';
	@override String get thankYouSoMuchYouHaveJustPublishedYourProperty => 'Çok teşekkür ederiz, mülkünüzü yayınladınız';
	@override String get titleAndDescription => 'Başlık ve Açıklama';
	@override String get rentPricing => 'Kira Fiyatlandırması';
	@override String get step => 'Adım';
	@override String get of => 'BÖLÜM';
	@override String get pricing => 'Fiyatlandırma';
	@override String get sameRentForAllUnit => 'Tüm birimler için aynı kira';
	@override String get unit => 'birim';
	@override String get pleaseSelectAnUnitFirst => 'Lütfen önce bir birim seçin.';
	@override String get saleAmount => 'Satış Tutarı';
	@override String get selectCategory => 'Bir Kategori Seçin';
	@override String get pleaseSelectACategory => 'Lütfen bir kategori seçin';
	@override String get pleaseEnterAdTitle => 'Lütfen ilan başlığını girin';
	@override String get addCoverPhoto => 'Kapak Fotoğrafı Ekle';
	@override String get findAProperty => 'Mülk Bul';
	@override String get categories => 'Kategoriler';
	@override String get recmmendedProperties => 'Önerilen Mülkler';
	@override String get recentSearch => 'Son Aramalar';
	@override String get pleaseEnterYourAccountNumber => 'Lütfen hesap numaranızı girin.';
	@override String get pleaseSelectALanguageToContinue => 'Devam etmek için lütfen bir dil seçin.';
	@override String get subscribe => 'Abone Ol';
	@override String get noFacilitiesFound => 'Tesis bulunamadı!';
	@override String get invalidLaborDetailsPleaseTryAgain => 'Geçersiz işgücü detayları, lütfen tekrar deneyin';
	@override String get maintenanceWork => 'Bakım çalışması';
	@override String get selectLabor => 'İşgücü Seç';
	@override String get enterMaintenanceCost => 'Bakım maliyetini girin';
	@override String get pleaseEnterMaintenanceCost => 'Lütfen bakım maliyetini girin';
	@override String get writeComment => 'Yorum yaz';
	@override String get maintenancePending => 'Bekleyen Bakım';
	@override String get yourEarnings => 'Kazançlarınız';
	@override String get totalPaid => 'Toplam Ödenen';
	@override String get linkANewBankAccount => 'Yeni bir banka hesabı bağlayın';
	@override String get payoutRequest => 'Ödeme Talebi';
}

// Path: exceptions
class _Translations$exceptions$tr implements Translations$exceptions$en {
	_Translations$exceptions$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get somethingWentWrong => 'Bir şeyler ters gitti, lütfen tekrar deneyin';
	@override String get noNidPassport => 'NID/Pasaport görseli sağlanmadı.';
	@override String get noRentPropertyFound => 'Bu kiracı için kiralık mülk bulunamadı.';
	@override String get noPropertyFoundWithKeyWord => 'Mülk bulunamadı!\nLütfen farklı anahtar kelimelerle deneyin';
	@override String get noSubscriptionFoundRefreshPage => 'Abonelik planı bulunamadı!\nLütfen sayfayı yenileyin ve tekrar deneyin.';
	@override String invalidApiDataRefreshPage({required String dataType}) => 'Geçersiz ${dataType} bilgisi! Lütfen sayfayı yenileyin ve tekrar deneyin.';
	@override String get invalidDownloadUrl => 'Geçersiz indirme URL\'si!';
	@override String failedToSaveFile({required String error}) => 'Dosya kaydedilemedi! ${error}';
	@override String errorOpeningFile({required String error}) => 'Dosya açılırken hata oluştu! ${error}';
	@override String get noVehicleInfoProvided => 'Araç bilgisi sağlanmadı.';
	@override String get yourApplicationRejected => 'Başvurunuz reddedildi';
	@override late final _Translations$exceptions$noApplicationFoundHint$tr noApplicationFoundHint = _Translations$exceptions$noApplicationFoundHint$tr._(_root);
	@override late final _Translations$exceptions$noPropertyFoundHint$tr noPropertyFoundHint = _Translations$exceptions$noPropertyFoundHint$tr._(_root);
	@override String get noImageProvided => 'Görsel Sağlanmadı';
	@override late final _Translations$exceptions$noStatusMaintenantFound$tr noStatusMaintenantFound = _Translations$exceptions$noStatusMaintenantFound$tr._(_root);
	@override String get noDepositFound => 'Güvenlik depozitosu bulunamadı!\nUygun olduğunda güvenlik depozitolarını görebilirsiniz';
	@override String get noRentPaymentFound => 'Kira ödemesi bulunamadı!\nUygun olduğunda kira ödemelerini görebilirsiniz';
	@override String get transactionSummaryApiException => 'İşlem özetini alma başarısız oldu.';
	@override String get noWithdrawRequestFound => 'Talep bulunamadı!\nGörmek için lütfen bir para çekme talebi oluşturmayı deneyin.';
	@override String get withdrawRequestNotApproved => 'Bu para çekme talebi onaylanmadı!.';
	@override String get nonZeroError => 'Lütfen sıfırdan büyük geçerli bir miktar girin.';
	@override String minAmountError({required String minValue}) => 'Miktar en az ${minValue} olmalıdır.';
	@override String maxAmountError({required String maxValue}) => 'Miktar ${maxValue} değerini aşmamalıdır.';
	@override String get selectPaymentMethodHint => 'Lütfen önce bir ödeme yöntemi seçin.';
	@override late final _Translations$exceptions$noStatusRefundReqFound$tr noStatusRefundReqFound = _Translations$exceptions$noStatusRefundReqFound$tr._(_root);
	@override late final _Translations$exceptions$refundRequestHint$tr refundRequestHint = _Translations$exceptions$refundRequestHint$tr._(_root);
	@override String oneToTenRequiredField({required String value}) => 'Lütfen ${value} sayısını seçin';
	@override String get invalidDateRange => 'Geçersiz tarih aralığı.';
	@override String valueMustBeGreaterThanZero({required String value}) => '${value} sıfırdan büyük olmalıdır.';
	@override late final _Translations$exceptions$editProperty$tr editProperty = _Translations$exceptions$editProperty$tr._(_root);
	@override late final _Translations$exceptions$rentInvitation$tr rentInvitation = _Translations$exceptions$rentInvitation$tr._(_root);
	@override String get notenantFoundList => 'Kiracı yok!\nGörmek için lütfen bir kiracı eklemeyi deneyin.';
	@override String get noFeaturesProvided => 'Özellik sağlanmadı.';
	@override String get noNotificationFound => 'Bildirim mevcut değil.\nUygun olduğunda bildirimlerinizi burada görebilirsiniz.';
	@override String get noFacilitiesFound => 'Tesis bulunamadı.';
	@override String get noAmenitiesFound => 'Olanak bulunamadı!';
	@override String get noLaborFound => 'İşgücü bulunamadı\nLütfen daha sonra tekrar deneyin.';
	@override String get areYouSureYouWantToRemoveThisUnit => 'Bu birimi kaldırmak istediğinizden emin misiniz?';
}

// Path: prompt
class _Translations$prompt$tr implements Translations$prompt$en {
	_Translations$prompt$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$logout$tr logout = _Translations$prompt$logout$tr._(_root);
	@override late final _Translations$prompt$application$tr application = _Translations$prompt$application$tr._(_root);
	@override late final _Translations$prompt$labor$tr labor = _Translations$prompt$labor$tr._(_root);
	@override late final _Translations$prompt$maintenanceRequest$tr maintenanceRequest = _Translations$prompt$maintenanceRequest$tr._(_root);
	@override late final _Translations$prompt$withdrawMethod$tr withdrawMethod = _Translations$prompt$withdrawMethod$tr._(_root);
	@override late final _Translations$prompt$unsavedChanges$tr unsavedChanges = _Translations$prompt$unsavedChanges$tr._(_root);
	@override late final _Translations$prompt$property$tr property = _Translations$prompt$property$tr._(_root);
	@override late final _Translations$prompt$rentInvitation$tr rentInvitation = _Translations$prompt$rentInvitation$tr._(_root);
	@override late final _Translations$prompt$sessionExpired$tr sessionExpired = _Translations$prompt$sessionExpired$tr._(_root);
	@override late final _Translations$prompt$noInternet$tr noInternet = _Translations$prompt$noInternet$tr._(_root);
	@override late final _Translations$prompt$permissionHandler$tr permissionHandler = _Translations$prompt$permissionHandler$tr._(_root);
	@override late final _Translations$prompt$imagePicker$tr imagePicker = _Translations$prompt$imagePicker$tr._(_root);
	@override late final _Translations$prompt$verificationDialog$tr verificationDialog = _Translations$prompt$verificationDialog$tr._(_root);
	@override late final _Translations$prompt$notification$tr notification = _Translations$prompt$notification$tr._(_root);
	@override late final _Translations$prompt$genericDeletePrompt$tr genericDeletePrompt = _Translations$prompt$genericDeletePrompt$tr._(_root);
	@override late final _Translations$prompt$subscriptionModal$tr subscriptionModal = _Translations$prompt$subscriptionModal$tr._(_root);
}

// Path: form
class _Translations$form$tr implements Translations$form$en {
	_Translations$form$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$fullName$tr fullName = _Translations$form$fullName$tr._(_root);
	@override late final _Translations$form$email$tr email = _Translations$form$email$tr._(_root);
	@override late final _Translations$form$password$tr password = _Translations$form$password$tr._(_root);
	@override late final _Translations$form$confirmPassword$tr confirmPassword = _Translations$form$confirmPassword$tr._(_root);
	@override late final _Translations$form$mobileNumber$tr mobileNumber = _Translations$form$mobileNumber$tr._(_root);
	@override late final _Translations$form$address1$tr address1 = _Translations$form$address1$tr._(_root);
	@override late final _Translations$form$address2$tr address2 = _Translations$form$address2$tr._(_root);
	@override late final _Translations$form$postalCode$tr postalCode = _Translations$form$postalCode$tr._(_root);
	@override late final _Translations$form$city$tr city = _Translations$form$city$tr._(_root);
	@override late final _Translations$form$state$tr state = _Translations$form$state$tr._(_root);
	@override late final _Translations$form$country$tr country = _Translations$form$country$tr._(_root);
	@override late final _Translations$form$otp$tr otp = _Translations$form$otp$tr._(_root);
	@override late final _Translations$form$title$tr title = _Translations$form$title$tr._(_root);
	@override late final _Translations$form$date$tr date = _Translations$form$date$tr._(_root);
	@override late final _Translations$form$reason$tr reason = _Translations$form$reason$tr._(_root);
	@override late final _Translations$form$withdrawMethod$tr withdrawMethod = _Translations$form$withdrawMethod$tr._(_root);
	@override late final _Translations$form$fileField$tr fileField = _Translations$form$fileField$tr._(_root);
	@override late final _Translations$form$note$tr note = _Translations$form$note$tr._(_root);
	@override late final _Translations$form$gender$tr gender = _Translations$form$gender$tr._(_root);
	@override late final _Translations$form$anyField$tr anyField = _Translations$form$anyField$tr._(_root);
	@override late final _Translations$form$anyDropdown$tr anyDropdown = _Translations$form$anyDropdown$tr._(_root);
}

// Path: action
class _Translations$action$tr implements Translations$action$en {
	_Translations$action$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get next => 'İleri';
	@override String get getStarted => 'Başla';
	@override String get skip => 'Atla';
	@override String get select => 'Seç';
	@override String get save => 'Kaydet';
	@override String get signIn => 'Oturum Aç';
	@override String get signUp => 'Kaydol';
	@override String get kContinue => 'Devam Et';
	@override String get clearAll => 'Tümünü Temizle';
	@override String get cancelRenting => _root.common.cancelRenting;
	@override String get send => 'Gönder';
	@override String get pay => 'Öde';
	@override String get remove => 'Kaldır';
	@override String get goBack => 'Geri Git';
	@override String get buyNow => 'Şimdi Satın Al';
	@override String get no => 'Hayır';
	@override String get open => 'Aç';
	@override String get addProperty => 'Mülk Ekle';
	@override String get process => 'İşle';
	@override String get approve => 'Onayla';
	@override String get reject => 'Reddet';
	@override String get viewRent => 'Kiralamayı Görüntüle';
	@override String get openNavigationMenu => 'Navigasyon menüsünü aç';
	@override String get seeAll => 'Tümünü Gör';
	@override String get update => 'Güncelle';
	@override String get printTransaction => 'İşlemi Yazdır';
	@override String get payoutRequest => 'Ödeme Talebi';
	@override String get addNew => '+ Yeni Ekle';
	@override String get sendRequest => 'Talep Gönder';
	@override String get print => 'Yazdır';
	@override String get requestForRefund => 'Geri Ödeme Talebi';
	@override String get previous => 'Önceki';
	@override String get delete => 'Sil';
	@override String get applyProperty => 'Mülk Başvurusu Yap';
	@override String get viewApplication => 'Başvuruyu Görüntüle';
	@override String get inviteTenant => 'Kiracı Davet Et';
	@override String get inviteRent => 'Kira Davet Et';
	@override String get cancel => 'İptal';
	@override String get accept => 'Kabul Et';
	@override String get submit => 'Gönder';
	@override String get yes => 'Evet';
	@override String get okay => 'Tamam';
	@override String get confirm => 'Onayla';
	@override String get apply => 'Uygula';
	@override String get reset => 'Sıfırla';
	@override String get retry => 'Tekrar Dene';
	@override String get viewAll => 'Tümünü Görüntüle';
	@override String get addMore => 'Daha Fazla Ekle';
	@override String get done => 'Bitti';
}

// Path: pages
class _Translations$pages$tr implements Translations$pages$en {
	_Translations$pages$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$language$tr language = _Translations$pages$language$tr._(_root);
	@override late final _Translations$pages$onboard$tr onboard = _Translations$pages$onboard$tr._(_root);
	@override late final _Translations$pages$signIn$tr signIn = _Translations$pages$signIn$tr._(_root);
	@override late final _Translations$pages$forgotPassword$tr forgotPassword = _Translations$pages$forgotPassword$tr._(_root);
	@override late final _Translations$pages$otpVerification$tr otpVerification = _Translations$pages$otpVerification$tr._(_root);
	@override late final _Translations$pages$resetPassword$tr resetPassword = _Translations$pages$resetPassword$tr._(_root);
	@override late final _Translations$pages$signUp$tr signUp = _Translations$pages$signUp$tr._(_root);
	@override late final _Translations$pages$welcome$tr welcome = _Translations$pages$welcome$tr._(_root);
	@override late final _Translations$pages$aboutUs$tr aboutUs = _Translations$pages$aboutUs$tr._(_root);
	@override late final _Translations$pages$termsAndConditions$tr termsAndConditions = _Translations$pages$termsAndConditions$tr._(_root);
	@override late final _Translations$pages$notificationList$tr notificationList = _Translations$pages$notificationList$tr._(_root);
	@override late final _Translations$pages$contactUs$tr contactUs = _Translations$pages$contactUs$tr._(_root);
	@override late final _Translations$pages$cancelRenting$tr cancelRenting = _Translations$pages$cancelRenting$tr._(_root);
	@override late final _Translations$pages$invoiceDetails$tr invoiceDetails = _Translations$pages$invoiceDetails$tr._(_root);
	@override late final _Translations$pages$offlinePayment$tr offlinePayment = _Translations$pages$offlinePayment$tr._(_root);
	@override late final _Translations$pages$paymentStatus$tr paymentStatus = _Translations$pages$paymentStatus$tr._(_root);
	@override late final _Translations$pages$propertyDetails$tr propertyDetails = _Translations$pages$propertyDetails$tr._(_root);
	@override late final _Translations$pages$search$tr search = _Translations$pages$search$tr._(_root);
	@override late final _Translations$pages$subscriptionPlan$tr subscriptionPlan = _Translations$pages$subscriptionPlan$tr._(_root);
	@override late final _Translations$pages$landlordMaintenanceReport$tr landlordMaintenanceReport = _Translations$pages$landlordMaintenanceReport$tr._(_root);
}

// Path: enums
class _Translations$enums$tr implements Translations$enums$en {
	_Translations$enums$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$enums$propertyStatus$tr propertyStatus = _Translations$enums$propertyStatus$tr._(_root);
	@override late final _Translations$enums$propertyType$tr propertyType = _Translations$enums$propertyType$tr._(_root);
	@override late final _Translations$enums$propertyCategory$tr propertyCategory = _Translations$enums$propertyCategory$tr._(_root);
	@override late final _Translations$enums$applicationStatus$tr applicationStatus = _Translations$enums$applicationStatus$tr._(_root);
	@override late final _Translations$enums$myRentStatus$tr myRentStatus = _Translations$enums$myRentStatus$tr._(_root);
	@override late final _Translations$enums$maintenanceStatus$tr maintenanceStatus = _Translations$enums$maintenanceStatus$tr._(_root);
	@override late final _Translations$enums$tenantProfileType$tr tenantProfileType = _Translations$enums$tenantProfileType$tr._(_root);
	@override late final _Translations$enums$tenantType$tr tenantType = _Translations$enums$tenantType$tr._(_root);
	@override late final _Translations$enums$paymentStatus$tr paymentStatus = _Translations$enums$paymentStatus$tr._(_root);
	@override late final _Translations$enums$paymentOptions$tr paymentOptions = _Translations$enums$paymentOptions$tr._(_root);
	@override late final _Translations$enums$paymentType$tr paymentType = _Translations$enums$paymentType$tr._(_root);
	@override late final _Translations$enums$gender$tr gender = _Translations$enums$gender$tr._(_root);
	@override late final _Translations$enums$ecRelation$tr ecRelation = _Translations$enums$ecRelation$tr._(_root);
	@override late final _Translations$enums$vehicleType$tr vehicleType = _Translations$enums$vehicleType$tr._(_root);
	@override late final _Translations$enums$sortBy$tr sortBy = _Translations$enums$sortBy$tr._(_root);
	@override late final _Translations$enums$residentialType$tr residentialType = _Translations$enums$residentialType$tr._(_root);
	@override late final _Translations$enums$floorRange$tr floorRange = _Translations$enums$floorRange$tr._(_root);
	@override late final _Translations$enums$furnishings$tr furnishings = _Translations$enums$furnishings$tr._(_root);
	@override late final _Translations$enums$commercialPropertyType$tr commercialPropertyType = _Translations$enums$commercialPropertyType$tr._(_root);
	@override late final _Translations$enums$landPropertyType$tr landPropertyType = _Translations$enums$landPropertyType$tr._(_root);
	@override late final _Translations$enums$minimumRentalPeriod$tr minimumRentalPeriod = _Translations$enums$minimumRentalPeriod$tr._(_root);
	@override late final _Translations$enums$dropdownDateFilter$tr dropdownDateFilter = _Translations$enums$dropdownDateFilter$tr._(_root);
	@override late final _Translations$enums$bungalowType$tr bungalowType = _Translations$enums$bungalowType$tr._(_root);
}

// Path: common.nomineeMobile
class _Translations$common$nomineeMobile$tr implements Translations$common$nomineeMobile$en {
	_Translations$common$nomineeMobile$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get short => '${_root.common.nominee} Cep No.';
	@override String get full => '${_root.common.nominee} ${_root.common.mobileNumber}';
}

// Path: common.vehiclesInfo
class _Translations$common$vehiclesInfo$tr implements Translations$common$vehiclesInfo$en {
	_Translations$common$vehiclesInfo$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get plain => 'Araç Bilgileri';
	@override String get optional => 'Araç Bilgileri (${_root.common.optional})';
}

// Path: common.vehicleRegistrationNo
class _Translations$common$vehicleRegistrationNo$tr implements Translations$common$vehicleRegistrationNo$en {
	_Translations$common$vehicleRegistrationNo$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get normal => 'Araç Kayıt No.';
	@override String get short => 'Kayıt No.';
	@override String get alt => 'Plaka No.';
}

// Path: exceptions.noApplicationFoundHint
class _Translations$exceptions$noApplicationFoundHint$tr implements Translations$exceptions$noApplicationFoundHint$en {
	_Translations$exceptions$noApplicationFoundHint$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String template({required String subject}) => 'Başvuru bulunamadı!\n${subject} uygun olduğunda burada görüntülenecektir.';
	@override late final _Translations$exceptions$noApplicationFoundHint$subjects$tr subjects = _Translations$exceptions$noApplicationFoundHint$subjects$tr._(_root);
}

// Path: exceptions.noPropertyFoundHint
class _Translations$exceptions$noPropertyFoundHint$tr implements Translations$exceptions$noPropertyFoundHint$en {
	_Translations$exceptions$noPropertyFoundHint$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get landlordHome => 'Mülk bulunamadı!\nGörmek için lütfen bir mülk eklemeyi deneyin.';
	@override String get tenantRecommended => 'Önerilen Mülk bulunamadı\nLütfen daha sonra tekrar deneyin.';
	@override String get tenantAllProperty => 'Mülkler mevcut değil\nLütfen daha sonra tekrar deneyin.';
}

// Path: exceptions.noStatusMaintenantFound
class _Translations$exceptions$noStatusMaintenantFound$tr implements Translations$exceptions$noStatusMaintenantFound$en {
	_Translations$exceptions$noStatusMaintenantFound$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => '${status} bakımı bulunamadı.';
	@override String get tenant => 'Bakım bulunamadı! Buradan görmek için bakım talebi oluşturabilirsiniz.';
}

// Path: exceptions.noStatusRefundReqFound
class _Translations$exceptions$noStatusRefundReqFound$tr implements Translations$exceptions$noStatusRefundReqFound$en {
	_Translations$exceptions$noStatusRefundReqFound$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => ' ${status} geri ödeme talebi bulunamadı!\nUygun olduğunda geri ödeme talebini burada görebilirsiniz.';
	@override String get tenant => 'Geri ödeme talebi bulunamadı!\nBuradan görmek için geri ödeme talebi oluşturabilirsiniz.';
}

// Path: exceptions.refundRequestHint
class _Translations$exceptions$refundRequestHint$tr implements Translations$exceptions$refundRequestHint$en {
	_Translations$exceptions$refundRequestHint$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get inTenantList => 'Kiracı parayı geri aldığında geri ödemeyi onaylayacaktır';
	@override String get tenantReqSuccess => 'Geri ödeme talebini inceleyip 24 saat içinde onaylayacağız.';
}

// Path: exceptions.editProperty
class _Translations$exceptions$editProperty$tr implements Translations$exceptions$editProperty$en {
	_Translations$exceptions$editProperty$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get rentalChange => 'Kiralık mülk değişiyor. Yalnızca bir sonraki ayın kira ödemesi için geçerli (etkili) olmalıdır.';
	@override String get deleteOnRent => 'Mülkünüz zaten kiracı tarafından kiralanmış. Önce kiracıyı çıkarmadan silinemez';
	@override String get alreayRented => 'Bu mülk zaten kiralanmış. Lütfen daha sonra tekrar deneyin.\nVeya daha fazla bilgi için ev sahibiyle iletişime geçebilirsiniz.';
}

// Path: exceptions.rentInvitation
class _Translations$exceptions$rentInvitation$tr implements Translations$exceptions$rentInvitation$en {
	_Translations$exceptions$rentInvitation$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get landlordNoRentInvitation => 'Kira daveti bulunamadı!\nGörmek için lütfen bir kira daveti oluşturmayı deneyin.';
	@override String get tenantNoRentInvitation => 'Kira daveti bulunamadı!\nUygun olduğunda kira davetini burada görebilirsiniz.';
}

// Path: prompt.logout
class _Translations$prompt$logout$tr implements Translations$prompt$logout$en {
	_Translations$prompt$logout$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => _root.common.logout;
	@override String get message => 'Çıkış yapmak istediğinizden emin misiniz?';
}

// Path: prompt.application
class _Translations$prompt$application$tr implements Translations$prompt$application$en {
	_Translations$prompt$application$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Bu başvuruyu neden reddediyorsunuz?';
	@override late final _Translations$prompt$application$applicationSent$tr applicationSent = _Translations$prompt$application$applicationSent$tr._(_root);
}

// Path: prompt.labor
class _Translations$prompt$labor$tr implements Translations$prompt$labor$en {
	_Translations$prompt$labor$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$labor$delete$tr delete = _Translations$prompt$labor$delete$tr._(_root);
}

// Path: prompt.maintenanceRequest
class _Translations$prompt$maintenanceRequest$tr implements Translations$prompt$maintenanceRequest$en {
	_Translations$prompt$maintenanceRequest$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Bu talep neden reddediliyor?';
	@override String get processTitle => 'Bu Bakım talebini İşleme Almak istediğinizden emin misiniz?';
	@override String get completeTitle => 'İş tamamlandı mı?';
}

// Path: prompt.withdrawMethod
class _Translations$prompt$withdrawMethod$tr implements Translations$prompt$withdrawMethod$en {
	_Translations$prompt$withdrawMethod$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get deleteTitle => 'Para Çekme Yöntemini Sil?';
	@override String get deleteDescription => 'Bu para çekme yöntemini silmek istediğinizden emin misiniz?';
}

// Path: prompt.unsavedChanges
class _Translations$prompt$unsavedChanges$tr implements Translations$prompt$unsavedChanges$en {
	_Translations$prompt$unsavedChanges$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Geri dönmek istediğinizden emin misiniz?';
	@override String get message => 'Değiştirilen alanlar kaydedilmeyecektir!';
}

// Path: prompt.property
class _Translations$prompt$property$tr implements Translations$prompt$property$en {
	_Translations$prompt$property$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$property$delete$tr delete = _Translations$prompt$property$delete$tr._(_root);
}

// Path: prompt.rentInvitation
class _Translations$prompt$rentInvitation$tr implements Translations$prompt$rentInvitation$en {
	_Translations$prompt$rentInvitation$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$rentInvitation$landlordApprove$tr landlordApprove = _Translations$prompt$rentInvitation$landlordApprove$tr._(_root);
	@override late final _Translations$prompt$rentInvitation$tenantAccept$tr tenantAccept = _Translations$prompt$rentInvitation$tenantAccept$tr._(_root);
}

// Path: prompt.sessionExpired
class _Translations$prompt$sessionExpired$tr implements Translations$prompt$sessionExpired$en {
	_Translations$prompt$sessionExpired$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Oturumun Süresi Doldu';
	@override String get message => 'Oturumunuzun süresi doldu. Lütfen tekrar oturum açın';
	@override String get action => 'Oturum Aç';
}

// Path: prompt.noInternet
class _Translations$prompt$noInternet$tr implements Translations$prompt$noInternet$en {
	_Translations$prompt$noInternet$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'İnternet Bağlantısı Yok';
	@override String get message => 'Lütfen Wi-Fi mobil ağ bağlantınızı kontrol edin ve tekrar deneyin';
	@override String get action => 'Tekrar Dene';
}

// Path: prompt.permissionHandler
class _Translations$prompt$permissionHandler$tr implements Translations$prompt$permissionHandler$en {
	_Translations$prompt$permissionHandler$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'İzin Gerekli!';
	@override String get message => 'Uygulama ayarlarında izin vermeniz gerekiyor. Ayarları şimdi açmak ister misiniz?';
}

// Path: prompt.imagePicker
class _Translations$prompt$imagePicker$tr implements Translations$prompt$imagePicker$en {
	_Translations$prompt$imagePicker$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Seçenek Seçin';
	@override String get gallery => 'Galeri';
	@override String get camera => 'Kamera';
}

// Path: prompt.verificationDialog
class _Translations$prompt$verificationDialog$tr implements Translations$prompt$verificationDialog$en {
	_Translations$prompt$verificationDialog$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'E-postanızı Doğrulayın';
	@override String get message => 'Bir doğrulama kodu e-postası gönderdik';
	@override String messageWithEmail({required String? email}) => '${_root.prompt.verificationDialog.message} ${email}\'e';
}

// Path: prompt.notification
class _Translations$prompt$notification$tr implements Translations$prompt$notification$en {
	_Translations$prompt$notification$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get clearTitle => 'Bildirimleri temizle?';
	@override String get clearMessage => 'Tüm bildirimleri temizlemek istediğinizden emin misiniz?';
}

// Path: prompt.genericDeletePrompt
class _Translations$prompt$genericDeletePrompt$tr implements Translations$prompt$genericDeletePrompt$en {
	_Translations$prompt$genericDeletePrompt$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String title({required String item}) => 'Bu ${item} silmek istiyor musunuz?';
}

// Path: prompt.subscriptionModal
class _Translations$prompt$subscriptionModal$tr implements Translations$prompt$subscriptionModal$en {
	_Translations$prompt$subscriptionModal$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Abonelik Süresi Doldu!';
	@override String get message => 'Devam etmek için lütfen abone olun.';
}

// Path: form.fullName
class _Translations$form$fullName$tr implements Translations$form$fullName$en {
	_Translations$form$fullName$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.fullName;
	@override String get hint => '${_root.common.fullName} Girin';
	@override late final _Translations$form$fullName$errors$tr errors = _Translations$form$fullName$errors$tr._(_root);
}

// Path: form.email
class _Translations$form$email$tr implements Translations$form$email$en {
	_Translations$form$email$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.email;
	@override String get hint => '${_root.common.email} adresinizi girin';
	@override late final _Translations$form$email$errors$tr errors = _Translations$form$email$errors$tr._(_root);
}

// Path: form.password
class _Translations$form$password$tr implements Translations$form$password$en {
	_Translations$form$password$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.password;
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$password$errors$tr errors = _Translations$form$password$errors$tr._(_root);
}

// Path: form.confirmPassword
class _Translations$form$confirmPassword$tr implements Translations$form$confirmPassword$en {
	_Translations$form$confirmPassword$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.password} Onayla';
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$confirmPassword$errors$tr errors = _Translations$form$confirmPassword$errors$tr._(_root);
}

// Path: form.mobileNumber
class _Translations$form$mobileNumber$tr implements Translations$form$mobileNumber$en {
	_Translations$form$mobileNumber$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.mobileNumber;
	@override String get hint => '(+60) 555-0123';
	@override late final _Translations$form$mobileNumber$errors$tr errors = _Translations$form$mobileNumber$errors$tr._(_root);
}

// Path: form.address1
class _Translations$form$address1$tr implements Translations$form$address1$en {
	_Translations$form$address1$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 1';
	@override String get hint => 'Ev numarası ve sokak adı';
	@override late final _Translations$form$address1$errors$tr errors = _Translations$form$address1$errors$tr._(_root);
}

// Path: form.address2
class _Translations$form$address2$tr implements Translations$form$address2$en {
	_Translations$form$address2$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 2';
	@override String get hint => 'Daire, süit, birim, vb.';
	@override late final _Translations$form$address2$errors$tr errors = _Translations$form$address2$errors$tr._(_root);
}

// Path: form.postalCode
class _Translations$form$postalCode$tr implements Translations$form$postalCode$en {
	_Translations$form$postalCode$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.postalCode;
	@override String get hint => '${_root.common.postalCode} Girin';
	@override late final _Translations$form$postalCode$errors$tr errors = _Translations$form$postalCode$errors$tr._(_root);
}

// Path: form.city
class _Translations$form$city$tr implements Translations$form$city$en {
	_Translations$form$city$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.city;
	@override String get hint => '${_root.common.city} adını girin.';
	@override late final _Translations$form$city$errors$tr errors = _Translations$form$city$errors$tr._(_root);
}

// Path: form.state
class _Translations$form$state$tr implements Translations$form$state$en {
	_Translations$form$state$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.state;
	@override String get hint => '${_root.common.state} adını girin.';
	@override late final _Translations$form$state$errors$tr errors = _Translations$form$state$errors$tr._(_root);
}

// Path: form.country
class _Translations$form$country$tr implements Translations$form$country$en {
	_Translations$form$country$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.country;
	@override String get hint => '${_root.common.country} Seçin.';
	@override late final _Translations$form$country$errors$tr errors = _Translations$form$country$errors$tr._(_root);
}

// Path: form.otp
class _Translations$form$otp$tr implements Translations$form$otp$en {
	_Translations$form$otp$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$otp$errors$tr errors = _Translations$form$otp$errors$tr._(_root);
}

// Path: form.title
class _Translations$form$title$tr implements Translations$form$title$en {
	_Translations$form$title$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => 'Başlık';
	@override String get hint => 'Başlık girin';
	@override late final _Translations$form$title$errors$tr errors = _Translations$form$title$errors$tr._(_root);
}

// Path: form.date
class _Translations$form$date$tr implements Translations$form$date$en {
	_Translations$form$date$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${_root.form.date.label(label: label)} Seçin';
	@override late final _Translations$form$date$errors$tr errors = _Translations$form$date$errors$tr._(_root);
}

// Path: form.reason
class _Translations$form$reason$tr implements Translations$form$reason$en {
	_Translations$form$reason$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => 'Neden';
	@override String get hint => 'Neden girin';
	@override late final _Translations$form$reason$errors$tr errors = _Translations$form$reason$errors$tr._(_root);
}

// Path: form.withdrawMethod
class _Translations$form$withdrawMethod$tr implements Translations$form$withdrawMethod$en {
	_Translations$form$withdrawMethod$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.withdrawMethod;
	@override String get hint => '${_root.common.withdrawMethod} Seçin';
	@override late final _Translations$form$withdrawMethod$errors$tr errors = _Translations$form$withdrawMethod$errors$tr._(_root);
}

// Path: form.fileField
class _Translations$form$fileField$tr implements Translations$form$fileField$en {
	_Translations$form$fileField$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${label} Yükle';
	@override late final _Translations$form$fileField$errors$tr errors = _Translations$form$fileField$errors$tr._(_root);
}

// Path: form.note
class _Translations$form$note$tr implements Translations$form$note$en {
	_Translations$form$note$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String label({required String note}) => '${note}';
	@override String hint({required String note}) => '${_root.form.note.label(note: note)} Girin';
	@override late final _Translations$form$note$errors$tr errors = _Translations$form$note$errors$tr._(_root);
}

// Path: form.gender
class _Translations$form$gender$tr implements Translations$form$gender$en {
	_Translations$form$gender$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.gender;
	@override String get hint => '${_root.common.gender} Seçin';
	@override late final _Translations$form$gender$errors$tr errors = _Translations$form$gender$errors$tr._(_root);
}

// Path: form.anyField
class _Translations$form$anyField$tr implements Translations$form$anyField$en {
	_Translations$form$anyField$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${_root.form.anyField.label(label: label)} Girin';
	@override late final _Translations$form$anyField$errors$tr errors = _Translations$form$anyField$errors$tr._(_root);
}

// Path: form.anyDropdown
class _Translations$form$anyDropdown$tr implements Translations$form$anyDropdown$en {
	_Translations$form$anyDropdown$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${_root.form.anyDropdown.label(label: label)} Seçin';
	@override late final _Translations$form$anyDropdown$errors$tr errors = _Translations$form$anyDropdown$errors$tr._(_root);
}

// Path: pages.language
class _Translations$pages$language$tr implements Translations$pages$language$en {
	_Translations$pages$language$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => '${_root.action.select} ${_root.common.language}';
}

// Path: pages.onboard
class _Translations$pages$onboard$tr implements Translations$pages$onboard$en {
	_Translations$pages$onboard$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$tr onboardData = _Translations$pages$onboard$onboardData$tr._(_root);
}

// Path: pages.signIn
class _Translations$pages$signIn$tr implements Translations$pages$signIn$en {
	_Translations$pages$signIn$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tekrar Hoş Geldiniz';
	@override String get subtitle => 'Harika bir yolculuğa başlamak için şimdi Oturum Açın.';
	@override late final _Translations$pages$signIn$extra$tr extra = _Translations$pages$signIn$extra$tr._(_root);
}

// Path: pages.forgotPassword
class _Translations$pages$forgotPassword$tr implements Translations$pages$forgotPassword$en {
	_Translations$pages$forgotPassword$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Şifremi unuttum';
	@override String get subtitle => 'Şifrenizi kurtarmak için e-posta adresinizi girin.';
}

// Path: pages.otpVerification
class _Translations$pages$otpVerification$tr implements Translations$pages$otpVerification$en {
	_Translations$pages$otpVerification$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Doğrulama';
	@override String subtitle({required String email}) => '6 haneli pin e-posta adresinize gönderildi. ${email}';
	@override late final _Translations$pages$otpVerification$extra$tr extra = _Translations$pages$otpVerification$extra$tr._(_root);
}

// Path: pages.resetPassword
class _Translations$pages$resetPassword$tr implements Translations$pages$resetPassword$en {
	_Translations$pages$resetPassword$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Şifreyi sıfırla';
	@override String get subtitle => 'Hesabınızı kurtarmak ve oturum açmak için şifrenizi sıfırlayın';
	@override late final _Translations$pages$resetPassword$extra$tr extra = _Translations$pages$resetPassword$extra$tr._(_root);
}

// Path: pages.signUp
class _Translations$pages$signUp$tr implements Translations$pages$signUp$en {
	_Translations$pages$signUp$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bir Hesap Oluşturun';
	@override String get subtitle => 'Harika bir yolculuğa başlamak için şimdi Kaydolun';
	@override late final _Translations$pages$signUp$extra$tr extra = _Translations$pages$signUp$extra$tr._(_root);
}

// Path: pages.welcome
class _Translations$pages$welcome$tr implements Translations$pages$welcome$en {
	_Translations$pages$welcome$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Siz kimsiniz?';
	@override String get subtitle => 'Lütfen aşağıdaki seçeneği belirleyin.';
	@override late final _Translations$pages$welcome$extra$tr extra = _Translations$pages$welcome$extra$tr._(_root);
}

// Path: pages.aboutUs
class _Translations$pages$aboutUs$tr implements Translations$pages$aboutUs$en {
	_Translations$pages$aboutUs$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.aboutUs;
}

// Path: pages.termsAndConditions
class _Translations$pages$termsAndConditions$tr implements Translations$pages$termsAndConditions$en {
	_Translations$pages$termsAndConditions$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.termsAndConditions;
}

// Path: pages.notificationList
class _Translations$pages$notificationList$tr implements Translations$pages$notificationList$en {
	_Translations$pages$notificationList$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Bildirimler';
}

// Path: pages.contactUs
class _Translations$pages$contactUs$tr implements Translations$pages$contactUs$en {
	_Translations$pages$contactUs$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.contactUs;
	@override late final _Translations$pages$contactUs$extra$tr extra = _Translations$pages$contactUs$extra$tr._(_root);
}

// Path: pages.cancelRenting
class _Translations$pages$cancelRenting$tr implements Translations$pages$cancelRenting$en {
	_Translations$pages$cancelRenting$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.cancelRenting;
	@override String get title => 'Neden ${_root.common.cancelRenting} yapıyorsunuz?';
	@override late final _Translations$pages$cancelRenting$form$tr form = _Translations$pages$cancelRenting$form$tr._(_root);
}

// Path: pages.invoiceDetails
class _Translations$pages$invoiceDetails$tr implements Translations$pages$invoiceDetails$en {
	_Translations$pages$invoiceDetails$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.viewDetails;
}

// Path: pages.offlinePayment
class _Translations$pages$offlinePayment$tr implements Translations$pages$offlinePayment$en {
	_Translations$pages$offlinePayment$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Çevrimdışı Ödeme';
	@override late final _Translations$pages$offlinePayment$form$tr form = _Translations$pages$offlinePayment$form$tr._(_root);
	@override late final _Translations$pages$offlinePayment$extra$tr extra = _Translations$pages$offlinePayment$extra$tr._(_root);
}

// Path: pages.paymentStatus
class _Translations$pages$paymentStatus$tr implements Translations$pages$paymentStatus$en {
	_Translations$pages$paymentStatus$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$paymentStatus$success$tr success = _Translations$pages$paymentStatus$success$tr._(_root);
	@override late final _Translations$pages$paymentStatus$fail$tr fail = _Translations$pages$paymentStatus$fail$tr._(_root);
}

// Path: pages.propertyDetails
class _Translations$pages$propertyDetails$tr implements Translations$pages$propertyDetails$en {
	_Translations$pages$propertyDetails$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$propertyDetails$extra$tr extra = _Translations$pages$propertyDetails$extra$tr._(_root);
}

// Path: pages.search
class _Translations$pages$search$tr implements Translations$pages$search$en {
	_Translations$pages$search$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Ara';
	@override late final _Translations$pages$search$extra$tr extra = _Translations$pages$search$extra$tr._(_root);
}

// Path: pages.subscriptionPlan
class _Translations$pages$subscriptionPlan$tr implements Translations$pages$subscriptionPlan$en {
	_Translations$pages$subscriptionPlan$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Planınızı Seçin';
	@override late final _Translations$pages$subscriptionPlan$extra$tr extra = _Translations$pages$subscriptionPlan$extra$tr._(_root);
}

// Path: pages.landlordMaintenanceReport
class _Translations$pages$landlordMaintenanceReport$tr implements Translations$pages$landlordMaintenanceReport$en {
	_Translations$pages$landlordMaintenanceReport$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override TextSpan totalMaintenanceCost({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Toplam Bakım Maliyeti: '),
		amount,
	]);
	@override String get maintenancePending => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}';
	@override String get maintenanceProcessing => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}';
	@override String get maintenanceCompleted => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}';
	@override String get maintenanceRejected => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}';
}

// Path: enums.propertyStatus
class _Translations$enums$propertyStatus$tr implements Translations$enums$propertyStatus$en {
	_Translations$enums$propertyStatus$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get allProperty => 'Tüm Mülkler';
	@override String get pending => 'Beklemede';
	@override String get active => 'Aktif';
	@override String get inactive => 'Pasif';
	@override String get rejected => 'Reddedildi';
}

// Path: enums.propertyType
class _Translations$enums$propertyType$tr implements Translations$enums$propertyType$en {
	_Translations$enums$propertyType$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get rent => 'Kiralık';
	@override String get sale => 'Satılık';
}

// Path: enums.propertyCategory
class _Translations$enums$propertyCategory$tr implements Translations$enums$propertyCategory$en {
	_Translations$enums$propertyCategory$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get apartment => 'Apartman';
	@override String get house => 'Ev';
	@override String get commercial => 'Ticari';
	@override String get land => 'Arsa';
	@override String get room => 'Oda';
	@override String get unitOrFlat => 'Birim / Daire';
	@override String get bungalow => 'Bungalov';
	@override String get plot => 'Parsel';
}

// Path: enums.applicationStatus
class _Translations$enums$applicationStatus$tr implements Translations$enums$applicationStatus$en {
	_Translations$enums$applicationStatus$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get all => 'Tümü';
	@override String get pending => 'Beklemede';
	@override String get processing => 'İşleniyor';
	@override String get approved => 'Onaylandı';
	@override String get rejected => 'Reddedildi';
}

// Path: enums.myRentStatus
class _Translations$enums$myRentStatus$tr implements Translations$enums$myRentStatus$en {
	_Translations$enums$myRentStatus$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get pending => 'Beklemede';
	@override String get processing => 'İşleniyor';
	@override String get active => 'Aktif';
	@override String get expired => 'Süresi Doldu';
	@override String get cancelled => 'İptal Edildi';
}

// Path: enums.maintenanceStatus
class _Translations$enums$maintenanceStatus$tr implements Translations$enums$maintenanceStatus$en {
	_Translations$enums$maintenanceStatus$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get pending => 'Beklemede';
	@override String get processing => 'İşleniyor';
	@override String get rejected => 'Reddedildi';
	@override String get completed => 'Tamamlandı';
}

// Path: enums.tenantProfileType
class _Translations$enums$tenantProfileType$tr implements Translations$enums$tenantProfileType$en {
	_Translations$enums$tenantProfileType$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get privateIndividual => 'Özel (Bireysel)';
	@override String get company => 'Şirket';
}

// Path: enums.tenantType
class _Translations$enums$tenantType$tr implements Translations$enums$tenantType$en {
	_Translations$enums$tenantType$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get newTenant => 'Yeni Kiracı';
	@override String get activeTenant => 'Aktif Kiracı';
	@override String get expiredTenant => 'Süresi Dolan Kiracı';
}

// Path: enums.paymentStatus
class _Translations$enums$paymentStatus$tr implements Translations$enums$paymentStatus$en {
	_Translations$enums$paymentStatus$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get all => 'Tümü';
	@override String get pending => 'Beklemede';
	@override String get paid => 'Ödendi';
	@override String get unpaid => 'Ödenmedi';
	@override String get rejected => 'Reddedildi';
	@override String get refund => 'Geri Ödeme';
}

// Path: enums.paymentOptions
class _Translations$enums$paymentOptions$tr implements Translations$enums$paymentOptions$en {
	_Translations$enums$paymentOptions$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get onlinePayment => 'Çevrimiçi Ödeme';
	@override String get offlinePayment => 'Çevrimdışı Ödeme';
}

// Path: enums.paymentType
class _Translations$enums$paymentType$tr implements Translations$enums$paymentType$en {
	_Translations$enums$paymentType$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get securityDeposit => 'Güvenlik Depozitosu';
	@override String get rentPayment => 'Kira Ödemesi';
	@override String get subscription => 'Abonelik';
}

// Path: enums.gender
class _Translations$enums$gender$tr implements Translations$enums$gender$en {
	_Translations$enums$gender$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get male => 'Erkek';
	@override String get female => 'Kadın';
	@override String get other => 'Diğer';
}

// Path: enums.ecRelation
class _Translations$enums$ecRelation$tr implements Translations$enums$ecRelation$en {
	_Translations$enums$ecRelation$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get wife => 'Eş';
	@override String get parent => 'Ebeveyn';
	@override String get friend => 'Arkadaş';
	@override String get brother => 'Erkek Kardeş/Abi';
	@override String get sister => 'Kız Kardeş/Abla';
	@override String get child => 'Çocuk';
}

// Path: enums.vehicleType
class _Translations$enums$vehicleType$tr implements Translations$enums$vehicleType$en {
	_Translations$enums$vehicleType$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get car => 'Araba';
	@override String get motorcycles => 'Motosiklet';
	@override String get lorry => 'Kamyon';
}

// Path: enums.sortBy
class _Translations$enums$sortBy$tr implements Translations$enums$sortBy$en {
	_Translations$enums$sortBy$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get lowToHigh => 'Düşükten Yükseğe';
	@override String get highToLow => 'Yüksekten Düşüğe';
}

// Path: enums.residentialType
class _Translations$enums$residentialType$tr implements Translations$enums$residentialType$en {
	_Translations$enums$residentialType$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get flat => 'Daire';
	@override String get apartment => 'Apartman';
	@override String get condominium => 'Kondominyum';
	@override String get serviceResidence => 'Servisli Konut';
	@override String get studio => 'Stüdyo';
	@override String get duplex => 'Dubleks';
	@override String get townhouseCondo => 'Sıra Ev Kondominyum';
	@override String get condo => 'Kondominyum / Servisli Konut / Penthouse';
	@override String get house => 'Evler';
	@override String get shoplot => 'Dükkan/İşyeri';
	@override String get sharing => 'Ev / Daire Paylaşımı';
	@override String get others => 'Diğerleri';
}

// Path: enums.floorRange
class _Translations$enums$floorRange$tr implements Translations$enums$floorRange$en {
	_Translations$enums$floorRange$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get high => 'Yüksek';
	@override String get medium => 'Orta';
	@override String get low => 'Düşük';
}

// Path: enums.furnishings
class _Translations$enums$furnishings$tr implements Translations$enums$furnishings$en {
	_Translations$enums$furnishings$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get fullyFurnished => 'Tamamen Eşyalı';
	@override String get partiallyFurnished => 'Yarı Eşyalı';
	@override String get notFurnished => 'Eşyasız';
}

// Path: enums.commercialPropertyType
class _Translations$enums$commercialPropertyType$tr implements Translations$enums$commercialPropertyType$en {
	_Translations$enums$commercialPropertyType$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get officeSpace => 'Ofis Alanı';
	@override String get retailSpace => 'Perakende Alanı';
	@override String get shopLot => 'Dükkan/İşyeri';
	@override String get warehouseFactory => 'Depo / Fabrika';
	@override String get hotelResort => 'Otel / Tatil Köyü';
	@override String get sofo => 'Sofo';
	@override String get soho => 'Soho';
	@override String get sovo => 'Sovo';
	@override String get others => 'Diğerleri';
}

// Path: enums.landPropertyType
class _Translations$enums$landPropertyType$tr implements Translations$enums$landPropertyType$en {
	_Translations$enums$landPropertyType$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get residential => 'Konut';
	@override String get industrial => 'Endüstriyel';
	@override String get agricultural => 'Tarımsal';
	@override String get commercial => 'Ticari';
	@override String get mixedDevelopment => 'Karma Geliştirme';
	@override String get others => 'Diğerleri';
}

// Path: enums.minimumRentalPeriod
class _Translations$enums$minimumRentalPeriod$tr implements Translations$enums$minimumRentalPeriod$en {
	_Translations$enums$minimumRentalPeriod$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get sixMonths => '6 Ay';
	@override String get oneYear => '1 Yıl';
	@override String get oneAndHalfYears => '1.5 Yıl';
	@override String get twoYears => '2 Yıl';
	@override String get twoAndHalfYears => '2.5 Yıl';
}

// Path: enums.dropdownDateFilter
class _Translations$enums$dropdownDateFilter$tr implements Translations$enums$dropdownDateFilter$en {
	_Translations$enums$dropdownDateFilter$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get daily => 'Günlük';
	@override String get weekly => 'Haftalık';
	@override String get monthly => 'Aylık';
	@override String get yearly => 'Yıllık';
	@override String get custom => 'Özel';
}

// Path: enums.bungalowType
class _Translations$enums$bungalowType$tr implements Translations$enums$bungalowType$en {
	_Translations$enums$bungalowType$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get modern => 'Modern';
	@override String get cottage => 'Kır Evi';
	@override String get luxury => 'Lüks';
	@override String get ecoSmart => 'Eko / Akıllı';
	@override String get beachSide => 'Plaj Kenarı';
	@override String get others => 'Diğerleri';
}

// Path: exceptions.noApplicationFoundHint.subjects
class _Translations$exceptions$noApplicationFoundHint$subjects$tr implements Translations$exceptions$noApplicationFoundHint$subjects$en {
	_Translations$exceptions$noApplicationFoundHint$subjects$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get tenant => 'Başvurunuz';
	@override String get landlord => 'Kiracının başvurusu';
}

// Path: prompt.application.applicationSent
class _Translations$prompt$application$applicationSent$tr implements Translations$prompt$application$applicationSent$en {
	_Translations$prompt$application$applicationSent$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get successfully => 'Başvuru başarıyla gönderildi!';
	@override String get sucessDescription => 'Bu başvuruyu başvuru listenizde görebilirsiniz';
}

// Path: prompt.labor.delete
class _Translations$prompt$labor$delete$tr implements Translations$prompt$labor$delete$en {
	_Translations$prompt$labor$delete$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'İşgücünü Sil?';
	@override String get description => 'Bu işgücünü silmek istediğinizden emin misiniz?';
}

// Path: prompt.property.delete
class _Translations$prompt$property$delete$tr implements Translations$prompt$property$delete$en {
	_Translations$prompt$property$delete$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mülkü Sil?';
	@override String get message => 'Bu mülkü silmek istediğinizden emin misiniz?';
}

// Path: prompt.rentInvitation.landlordApprove
class _Translations$prompt$rentInvitation$landlordApprove$tr implements Translations$prompt$rentInvitation$landlordApprove$en {
	_Translations$prompt$rentInvitation$landlordApprove$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bu kiralamayı onaylamak istediğinizden emin misiniz?';
	@override String get description => 'Kiracı tarafından imzalanan sözleşmeyi incelediğinizden emin olun.';
}

// Path: prompt.rentInvitation.tenantAccept
class _Translations$prompt$rentInvitation$tenantAccept$tr implements Translations$prompt$rentInvitation$tenantAccept$en {
	_Translations$prompt$rentInvitation$tenantAccept$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bu daveti kabul etmek istediğinizden emin misiniz?';
	@override String get description => 'Sözleşme PDF dosyasını indirdiğinizden emin olun!';
}

// Path: form.fullName.errors
class _Translations$form$fullName$errors$tr implements Translations$form$fullName$errors$en {
	_Translations$form$fullName$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen ${_root.common.fullName} girin';
}

// Path: form.email.errors
class _Translations$form$email$errors$tr implements Translations$form$email$errors$en {
	_Translations$form$email$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen ${_root.common.email} adresinizi girin';
	@override String get invalid => '⦸ Geçersiz E-posta, Lütfen Tekrar Deneyin';
}

// Path: form.password.errors
class _Translations$form$password$errors$tr implements Translations$form$password$errors$en {
	_Translations$form$password$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen ${_root.common.password} girin';
	@override String minLength({required Object count}) => 'Şifre en az ${count} karakter olmalıdır!';
}

// Path: form.confirmPassword.errors
class _Translations$form$confirmPassword$errors$tr implements Translations$form$confirmPassword$errors$en {
	_Translations$form$confirmPassword$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen ${_root.common.password} girin';
	@override String get notMatched => 'Şifre onayı eşleşmiyor!';
}

// Path: form.mobileNumber.errors
class _Translations$form$mobileNumber$errors$tr implements Translations$form$mobileNumber$errors$en {
	_Translations$form$mobileNumber$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen ${_root.common.mobileNumber} girin';
}

// Path: form.address1.errors
class _Translations$form$address1$errors$tr implements Translations$form$address1$errors$en {
	_Translations$form$address1$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen ${_root.form.address1.label} girin';
}

// Path: form.address2.errors
class _Translations$form$address2$errors$tr implements Translations$form$address2$errors$en {
	_Translations$form$address2$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen ${_root.form.address2.label} girin';
}

// Path: form.postalCode.errors
class _Translations$form$postalCode$errors$tr implements Translations$form$postalCode$errors$en {
	_Translations$form$postalCode$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen ${_root.common.postalCode} girin';
}

// Path: form.city.errors
class _Translations$form$city$errors$tr implements Translations$form$city$errors$en {
	_Translations$form$city$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen ${_root.common.city} adını girin.';
}

// Path: form.state.errors
class _Translations$form$state$errors$tr implements Translations$form$state$errors$en {
	_Translations$form$state$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen ${_root.common.state} adını girin.';
}

// Path: form.country.errors
class _Translations$form$country$errors$tr implements Translations$form$country$errors$en {
	_Translations$form$country$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen ${_root.common.country} seçin';
}

// Path: form.otp.errors
class _Translations$form$otp$errors$tr implements Translations$form$otp$errors$en {
	_Translations$form$otp$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen OTP\'yi girin.';
	@override String get invalid => 'Lütfen doğru OTP\'yi girin.';
}

// Path: form.title.errors
class _Translations$form$title$errors$tr implements Translations$form$title$errors$en {
	_Translations$form$title$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen başlık girin';
}

// Path: form.date.errors
class _Translations$form$date$errors$tr implements Translations$form$date$errors$en {
	_Translations$form$date$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Lütfen ${_root.form.date.label(label: label)} seçin';
}

// Path: form.reason.errors
class _Translations$form$reason$errors$tr implements Translations$form$reason$errors$en {
	_Translations$form$reason$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen neden girin';
}

// Path: form.withdrawMethod.errors
class _Translations$form$withdrawMethod$errors$tr implements Translations$form$withdrawMethod$errors$en {
	_Translations$form$withdrawMethod$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen ${_root.common.withdrawMethod} seçin';
}

// Path: form.fileField.errors
class _Translations$form$fileField$errors$tr implements Translations$form$fileField$errors$en {
	_Translations$form$fileField$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Lütfen ${label} seçin';
}

// Path: form.note.errors
class _Translations$form$note$errors$tr implements Translations$form$note$errors$en {
	_Translations$form$note$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String required({required String note}) => 'Lütfen ${_root.form.note.label(note: note)} girin';
}

// Path: form.gender.errors
class _Translations$form$gender$errors$tr implements Translations$form$gender$errors$en {
	_Translations$form$gender$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen ${_root.common.gender} seçin';
}

// Path: form.anyField.errors
class _Translations$form$anyField$errors$tr implements Translations$form$anyField$errors$en {
	_Translations$form$anyField$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Lütfen ${_root.form.anyField.label(label: label)} girin';
	@override String invalid({required String label}) => 'Lütfen geçerli ${_root.form.anyField.label(label: label)} girin';
}

// Path: form.anyDropdown.errors
class _Translations$form$anyDropdown$errors$tr implements Translations$form$anyDropdown$errors$en {
	_Translations$form$anyDropdown$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Lütfen ${_root.form.anyDropdown.label(label: label)} seçin';
	@override String invalid({required String label}) => 'Lütfen geçerli ${_root.form.anyDropdown.label(label: label)} seçin';
}

// Path: pages.onboard.onboardData
class _Translations$pages$onboard$onboardData$tr implements Translations$pages$onboard$onboardData$en {
	_Translations$pages$onboard$onboardData$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$data1$tr data1 = _Translations$pages$onboard$onboardData$data1$tr._(_root);
	@override late final _Translations$pages$onboard$onboardData$data2$tr data2 = _Translations$pages$onboard$onboardData$data2$tr._(_root);
	@override late final _Translations$pages$onboard$onboardData$data3$tr data3 = _Translations$pages$onboard$onboardData$data3$tr._(_root);
}

// Path: pages.signIn.extra
class _Translations$pages$signIn$extra$tr implements Translations$pages$signIn$extra$en {
	_Translations$pages$signIn$extra$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get rememberMe => 'Beni Hatırla';
	@override TextSpan signUpNavigator({required InlineSpanBuilder getStarted}) => TextSpan(children: [
		const TextSpan(text: 'Hesabınız yok mu? '),
		getStarted(_root.action.getStarted),
	]);
	@override String get forgotPassword => '${_root.common.forgotPassword}?';
}

// Path: pages.otpVerification.extra
class _Translations$pages$otpVerification$extra$tr implements Translations$pages$otpVerification$extra$en {
	_Translations$pages$otpVerification$extra$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$otpVerification$extra$codeResend$tr codeResend = _Translations$pages$otpVerification$extra$codeResend$tr._(_root);
}

// Path: pages.resetPassword.extra
class _Translations$pages$resetPassword$extra$tr implements Translations$pages$resetPassword$extra$en {
	_Translations$pages$resetPassword$extra$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$resetPassword$extra$dialog$tr dialog = _Translations$pages$resetPassword$extra$dialog$tr._(_root);
}

// Path: pages.signUp.extra
class _Translations$pages$signUp$extra$tr implements Translations$pages$signUp$extra$en {
	_Translations$pages$signUp$extra$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override TextSpan signInNavigator({required InlineSpanBuilder signIn}) => TextSpan(children: [
		const TextSpan(text: 'Zaten bir hesabınız var mı? '),
		signIn(_root.action.signIn),
	]);
}

// Path: pages.welcome.extra
class _Translations$pages$welcome$extra$tr implements Translations$pages$welcome$extra$en {
	_Translations$pages$welcome$extra$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get landlordTag => 'Kendi mülklerinizi yönetin';
	@override String get tenantTag => 'Kira hesabınıza giriş yapın';
}

// Path: pages.contactUs.extra
class _Translations$pages$contactUs$extra$tr implements Translations$pages$contactUs$extra$en {
	_Translations$pages$contactUs$extra$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get messageHint => 'Mesaj...';
}

// Path: pages.cancelRenting.form
class _Translations$pages$cancelRenting$form$tr implements Translations$pages$cancelRenting$form$en {
	_Translations$pages$cancelRenting$form$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$cancelRenting$form$reason$tr reason = _Translations$pages$cancelRenting$form$reason$tr._(_root);
}

// Path: pages.offlinePayment.form
class _Translations$pages$offlinePayment$form$tr implements Translations$pages$offlinePayment$form$en {
	_Translations$pages$offlinePayment$form$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$offlinePayment$form$paymentNote$tr paymentNote = _Translations$pages$offlinePayment$form$paymentNote$tr._(_root);
}

// Path: pages.offlinePayment.extra
class _Translations$pages$offlinePayment$extra$tr implements Translations$pages$offlinePayment$extra$en {
	_Translations$pages$offlinePayment$extra$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override TextSpan payAmount({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Ödeme Tutarı: '),
		amount,
	]);
	@override String get accountHolderName => 'Hesap Sahibinin Adı';
	@override String get accountNumber => 'Hesap Numarası';
	@override String get swiftCode => 'Swift Kodu';
	@override String get branch => 'Şube';
	@override TextSpan fileTypeHint({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [
		const TextSpan(text: 'Yalnızca '),
		fileType('JPG, PNG,PDF'),
		const TextSpan(text: ' Veya '),
		fileType('DOC'),
		const TextSpan(text: ' formatındaki dosyaları seçin. Dosya boyutu '),
		fileSize('2000 KB'),
	]);
}

// Path: pages.paymentStatus.success
class _Translations$pages$paymentStatus$success$tr implements Translations$pages$paymentStatus$success$en {
	_Translations$pages$paymentStatus$success$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Faturayı Görüntüle';
	@override String get title => _root.common.thankYou;
	@override String get description => 'Ödemeyi inceleyecek ve 24 saat içinde onaylayacağız.';
}

// Path: pages.paymentStatus.fail
class _Translations$pages$paymentStatus$fail$tr implements Translations$pages$paymentStatus$fail$en {
	_Translations$pages$paymentStatus$fail$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Tekrar Dene';
	@override String get title => 'Hay aksi! Ödeme Başarısız Oldu';
	@override String get description => 'İşleminiz teknik bir hata nedeniyle başarısız oldu.';
}

// Path: pages.propertyDetails.extra
class _Translations$pages$propertyDetails$extra$tr implements Translations$pages$propertyDetails$extra$en {
	_Translations$pages$propertyDetails$extra$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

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
		const TextSpan(text: 'Özellikler '),
		fa('(Tesisler & Olanaklar)'),
	]);
	@override String get selectRentalPeriod => 'Kiralama Süresini Seçin';
	@override String get writeAReview => '+ İnceleme yaz';
}

// Path: pages.search.extra
class _Translations$pages$search$extra$tr implements Translations$pages$search$extra$en {
	_Translations$pages$search$extra$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Arsa, daire, oda ara...';
	@override String get noRecentSearch => 'Yakın zamanda arama yapmadınız.';
}

// Path: pages.subscriptionPlan.extra
class _Translations$pages$subscriptionPlan$extra$tr implements Translations$pages$subscriptionPlan$extra$en {
	_Translations$pages$subscriptionPlan$extra$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get subscriptionPaymentSuccess => 'Abonelik ödemesi başarılı.\nAbone olunan özelliklere artık erişebilirsiniz.';
}

// Path: pages.onboard.onboardData.data1
class _Translations$pages$onboard$onboardData$data1$tr implements Translations$pages$onboard$onboardData$data1$en {
	_Translations$pages$onboard$onboardData$data1$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mülkünüzü Bulun';
	@override String get description => 'Hayatınıza uygun bir yer bulmayı çok kolaylaştırdık — ister bir oda, ister bir daire, ister bir ev olsun.';
}

// Path: pages.onboard.onboardData.data2
class _Translations$pages$onboard$onboardData$data2$tr implements Translations$pages$onboard$onboardData$data2$en {
	_Translations$pages$onboard$onboardData$data2$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Şehirdeki Daire';
	@override String get description => 'Mükemmel mülkü tükenmeden önce hızlıca sizinle eşleştirerek zamandan tasarruf etmenizi sağlıyoruz, böylece yeni evinizin keyfini çıkarabilir veya kendi evinizi ücretsiz listeleyebilirsiniz.';
}

// Path: pages.onboard.onboardData.data3
class _Translations$pages$onboard$onboardData$data3$tr implements Translations$pages$onboard$onboardData$data3$en {
	_Translations$pages$onboard$onboardData$data3$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Konforlu Eviniz';
	@override String get description => 'Yaşayacak bir yer arıyorsanız, kiralık evlerimize göz atın. Ülkenin her yerinden seçebileceğiniz geniş bir ev yelpazemiz var.';
}

// Path: pages.otpVerification.extra.codeResend
class _Translations$pages$otpVerification$extra$codeResend$tr implements Translations$pages$otpVerification$extra$codeResend$en {
	_Translations$pages$otpVerification$extra$codeResend$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String codeSendIn({required Object minutes, required Object seconds}) => 'Kod ${minutes}:${seconds} içinde gönderilecek';
	@override TextSpan resendCode({required InlineSpanBuilder resendCode}) => TextSpan(children: [
		const TextSpan(text: ' '),
		resendCode('Kodu tekrar gönder'),
		const TextSpan(text: ' '),
	]);
}

// Path: pages.resetPassword.extra.dialog
class _Translations$pages$resetPassword$extra$dialog$tr implements Translations$pages$resetPassword$extra$dialog$en {
	_Translations$pages$resetPassword$extra$dialog$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Başarıyla değiştirildi!';
	@override String get subtitle => 'Yeni şifrenizle oturum açın.\n Oturum Açma sayfasına yönlendiriliyorsunuz...';
}

// Path: pages.cancelRenting.form.reason
class _Translations$pages$cancelRenting$form$reason$tr implements Translations$pages$cancelRenting$form$reason$en {
	_Translations$pages$cancelRenting$form$reason$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Nedenini yazın';
	@override late final _Translations$pages$cancelRenting$form$reason$errors$tr errors = _Translations$pages$cancelRenting$form$reason$errors$tr._(_root);
}

// Path: pages.offlinePayment.form.paymentNote
class _Translations$pages$offlinePayment$form$paymentNote$tr implements Translations$pages$offlinePayment$form$paymentNote$en {
	_Translations$pages$offlinePayment$form$paymentNote$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => 'Ödeme Notu (${_root.common.optional})';
	@override String get hint => 'Bir miktar metin girin...';
}

// Path: pages.cancelRenting.form.reason.errors
class _Translations$pages$cancelRenting$form$reason$errors$tr implements Translations$pages$cancelRenting$form$reason$errors$en {
	_Translations$pages$cancelRenting$form$reason$errors$tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen kira iptalinin nedenini girin';
}

/// The flat map containing all translations for locale <tr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsTr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.profile' => 'Profil',
			'common.language' => 'Dil',
			'common.subscriptionPlan' => 'Abonelik Planı',
			'common.contactUs' => 'Bize Ulaşın',
			'common.termsAndConditions' => 'Şartlar ve Koşullar',
			'common.aboutUs' => 'Hakkımızda',
			'common.logout' => 'Çıkış Yap',
			'common.editProfile' => 'Profili Düzenle',
			'common.fullName' => 'Tam Ad',
			'common.email' => 'E-posta',
			'common.mobileNumber' => 'Cep Telefonu Numarası',
			'common.address' => 'Adres',
			'common.postalCode' => 'Posta Kodu',
			'common.city' => 'Şehir',
			'common.country' => 'Ülke',
			'common.state' => 'Eyalet/İl',
			'common.password' => 'Şifre',
			'common.forgotPassword' => 'Şifremi Unuttum',
			'common.tenant' => 'Kiracı',
			'common.landlord' => 'Ev Sahibi',
			'common.cancelRenting' => 'Kiralamayı İptal Et',
			'common.startDate' => 'Başlangıç Tarihi',
			'common.endDate' => 'Bitiş Tarihi',
			'common.fromDate' => 'Başlangıç Tarihi',
			'common.toDate' => 'Bitiş Tarihi',
			'common.online' => 'Çevrimiçi',
			'common.bankList' => 'Banka Listesi',
			'common.withdrawMethod' => 'Para Çekme Yöntemi',
			'common.uploadPaymentReceipt' => 'Ödeme Dekontu Yükle',
			'common.offlinePaymentNote' => ({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [ const TextSpan(text: 'Not: '), note('Ödemenin yönetici tarafından manuel onayı gereklidir'), const TextSpan(text: ' '), duraion('24~48 saat içinde.'), ]), 
			'common.reviews' => 'İncelemeler',
			'common.description' => 'Açıklama',
			'common.about' => 'Hakkında',
			'common.propertyTypes' => 'Mülk Türleri',
			'common.features' => 'Özellikler',
			'common.floorPlans' => 'Kat Planları',
			'common.buildingDetails' => 'Bina Detayları',
			'common.buildingName' => 'Bina Adı',
			'common.propertyAddress' => 'Mülk Adresi',
			'common.completionYear' => 'Yapım Yılı',
			'common.lotNumber' => 'Arsa Numarası',
			'common.residentialType' => 'Konut Tipi',
			'common.furnishings' => 'Mobilyalar',
			'common.floorRange' => 'Kat Aralığı',
			'common.bedrooms' => 'Yatak Odası',
			'common.bathrooms' => 'Banyo',
			'common.propertySize' => 'Mülk Boyutu',
			'common.rentalPeriod' => 'Kiralama Süresi',
			'common.securityDeposit' => 'Güvenlik Depozitosu',
			'common.utilityBill' => 'Fatura',
			'common.facilities' => 'Tesisler',
			'common.amenities' => 'Olanaklar',
			'common.expiringReason' => 'Sona Erme Nedeni',
			'common.tenantDetails' => 'Kiracı Detayları',
			'common.typeOfTenant' => 'Kiracı Türü',
			'common.tenantName' => 'Kiracı Adı',
			'common.nidPassport' => 'NID/Pasaport',
			'common.nidPassportId' => '${_root.common.nidPassport} ID',
			'common.tenantId' => 'Kiracı Kimliği',
			'common.dateOfBirth' => 'Doğum Tarihi',
			'common.gender' => 'Cinsiyet',
			'common.nominee' => 'Vekil',
			'common.name' => 'Ad',
			'common.optional' => 'İsteğe Bağlı',
			'common.nomineeName' => '${_root.common.nominee} ${_root.common.name}',
			'common.nomineeEmail' => '${_root.common.nominee} ${_root.common.email}',
			'common.nomineeMobile.short' => '${_root.common.nominee} Cep No.',
			'common.nomineeMobile.full' => '${_root.common.nominee} ${_root.common.mobileNumber}',
			'common.emergencyContact' => 'Acil Durum İletişimi',
			'common.relation' => 'İlişki',
			'common.relationWith' => '${_root.common.relation} ile',
			'common.relationWithYou' => 'Sizinle ${_root.common.relationWith}',
			'common.company' => 'Şirket',
			'common.companyName' => '${_root.common.company} ${_root.common.name}',
			'common.companySSMNo' => '${_root.common.company} SSM No.',
			'common.workplace' => 'İşyeri',
			'common.officePhoneNo' => 'Ofis Telefon Numarası',
			'common.officeMobileNo' => 'Ofis ${_root.common.mobileNumber}',
			'common.vehicle' => 'Araç',
			'common.vehiclesInfo.plain' => 'Araç Bilgileri',
			'common.vehiclesInfo.optional' => 'Araç Bilgileri (${_root.common.optional})',
			'common.vehiclesType' => '${_root.common.vehicle} Tipi',
			'common.vehicleRegistrationNo.normal' => 'Araç Kayıt No.',
			'common.vehicleRegistrationNo.short' => 'Kayıt No.',
			'common.vehicleRegistrationNo.alt' => 'Plaka No.',
			'common.vehicleBrand' => '${_root.common.vehicle} Markası',
			'common.rentProperty' => 'Mülk Kirala',
			'common.propertyDetails' => 'Mülk Detayları',
			'common.propertyId' => 'Mülk Kimliği',
			'common.propertyType' => 'Mülk Tipi',
			'common.propertyName' => 'Mülk Adı',
			'common.paymentDetails' => 'Ödeme Detayları',
			'common.monthlyRent' => 'Aylık Kira',
			'common.thisMonthPayment' => 'Bu Ay Ödemesi',
			'common.totalPaidRent' => 'Toplam Ödenen Kira',
			'common.dueRent' => 'Ödenmemiş Kira',
			'common.rentStartDate' => 'Kira ${_root.common.startDate}',
			'common.rentEndDate' => 'Kira ${_root.common.endDate}',
			'common.status' => 'Durum',
			'common.rentAgreementPdf' => 'Kira Sözleşmesi PDF',
			'common.noFile' => 'Dosya Yok',
			'common.tenantImageOp' => 'Kiracı Görseli ${_root.common.optional}',
			'common.addNewVechicle' => 'Yeni Araç Ekle',
			'common.uploadNidPassport' => 'NID/Pasaport Yükle',
			'common.nidPassportUploadNote' => 'Yalnızca resim dosya türü kabul edilecektir. Dosya limiti 2.5 MB\'a kadardır.',
			'common.search' => 'Ara',
			'common.sortBy' => 'Şuna Göre Sırala',
			'common.subscription' => 'Abonelik',
			'common.downloading' => 'İndiriliyor...',
			'common.downloadSuccess' => 'Dosya başarıyla indirildi!',
			'common.addPropertyBannerTitle' => 'Mülkünüzü Kiralamak mı İstiyorsunuz?',
			'common.application' => 'Başvuru',
			'common.tenantHasPaidDeposit' => 'Kiracı depozitoyu ödedi.',
			'common.askProcessingRentApplication' => 'Bu kiralık mülk talebini işleme koymak istediğinizden emin misiniz?',
			'common.dateAndTime' => 'Tarih ve Saat',
			'common.applicationDetails' => 'Başvuru Detayları',
			'common.depositStatus' => 'Depozito Durumu',
			'common.uploadRentAgreement' => 'Kira Sözleşmesi Yükle',
			'common.uploadFilePDF' => 'Dosya Yükle (PDF)',
			'common.askSelectRentAgreement' => 'Lütfen bir sözleşme belgesi dosyası seçin.',
			'common.landlordRentAgreementPDF' => 'Ev Sahibi Kira Sözleşmesi PDF',
			'common.tenantRentAgreementPDF' => 'Kiracı Kira Sözleşmesi PDF',
			'common.landlordApplicationApproveNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Not: '), note('Yalnızca kiracı depozito ödemesi yaptıktan sonra başvuruyu onaylayın.'), ]), 
			'common.reasonOfRejection' => 'Reddetme Nedeni',
			'common.youveRejectedThisApplication' => 'Bu başvuruyu reddettiniz',
			'common.landlordDetails' => 'Ev Sahibi Detayları',
			'common.landlordName' => 'Ev Sahibi Adı',
			'common.downloadRentAgreement' => 'Kira Sözleşmesi İndir',
			'common.acceptTermsConditions' => ({required InlineSpanBuilder toc}) => TextSpan(children: [ toc('Şartlar ve Koşullar'), const TextSpan(text: ' Kabul Et'), ]), 
			'common.tenantAgreementSignNote1' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Not: '), note('Lütfen sözleşmeyi indirin ve okuyun. İmzalı sözleşmeyi WhatsApp veya e-posta yoluyla ev sahibine gönderin.'), ]), 
			'common.tenantAgreementSignNote2' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Not: '), note('Ev sahibi, kiracı güvenlik, fatura ve bir aylık peşin kira ödemesini yaptığında başvuruyu onaylar.'), ]), 
			'common.completeRentAgreementPdf' => ({required InlineSpanBuilder complete}) => TextSpan(children: [ const TextSpan(text: 'Kira Sözleşmesi (PDF) '), complete('Tam Sözleşme'), ]), 
			'common.tenantApplicationDepositNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Not: '), note('Ev sahibi, kiracı güvenlik, fatura ve bir aylık peşin kira ödemesini yaptığında başvuruyu onaylar.'), ]), 
			'common.whatsapp' => 'Whatsapp',
			'common.applicationList' => 'Başvuru Listesi',
			'common.viewDetails' => 'Detayları Görüntüle',
			'common.searchHint' => '${_root.common.search}...',
			'common.home' => 'Ana Sayfa',
			'common.dashboard' => 'Kontrol Paneli',
			'common.tenants' => 'Kiracılar',
			'common.maintenance' => 'Bakım',
			'common.maintenanceList' => 'Bakım Listesi',
			'common.maintenanceReport' => 'Bakım Raporu',
			'common.labor' => 'İşgücü',
			'common.applications' => 'Başvurular',
			'common.rentInvitation' => 'Kira Daveti',
			'common.payment' => 'Ödeme',
			'common.rentPayment' => 'Kira Ödemesi',
			'common.depositUtilityPayment' => 'Depozito ve Fatura Ödemesi',
			'common.refundRequest' => 'Geri Ödeme Talebi',
			'common.withdrawRequest' => 'Para Çekme Talebi',
			'common.myProperty' => 'Mülklerim',
			'common.myRent' => 'Kiralamam',
			'common.wishlist' => 'İstek Listesi',
			'common.properties' => 'Mülkler',
			'common.allProperties' => 'Tüm Mülkler',
			'common.totalPropery' => 'Toplam Mülk',
			'common.occupied' => 'Dolu',
			'common.vacant' => 'Boş',
			'common.accounting' => 'Muhasebe',
			'common.totalIncome' => 'Toplam Gelir',
			'common.totalExpense' => 'Toplam Gider',
			'common.currentBalance' => 'Mevcut Bakiye',
			'common.totalWithdrawal' => 'Toplam (Para Çekme)',
			'common.totalProperties' => 'Toplam Mülk',
			'common.totalTenant' => 'Toplam Kiracı',
			'common.totalRentPaid' => 'Toplam Ödenen Kira',
			'common.totalRentDue' => 'Toplam Ödenmemiş Kira',
			'common.totalApplication' => 'Toplam Başvuru',
			'common.pendingApplication' => 'Bekleyen Başvuru',
			'common.processingApplication' => 'İşlenen Başvuru',
			'common.approveApplication' => 'Onaylanan Başvuru',
			'common.rejectApplication' => 'Reddedilen Başvuru',
			'common.maintenanceCost' => 'Bakım Maliyeti',
			'common.transactionSummary' => 'İşlem Özeti',
			'common.maintenanceRequest' => 'Bakım Talebi',
			'common.notifications' => 'Bildirimler',
			'common.myProperties' => 'Mülklerim',
			'common.recommendationProperties' => 'Önerilen Mülkler',
			'common.laborList' => 'İşgücü Listesi',
			'common.addLabor' => 'İşgücü Ekle',
			'common.laborDetails' => 'İşgücü Detayları',
			'common.laborSalary' => 'İşgücü Maaşı',
			'common.editLabor' => 'İşgücünü Düzenle',
			'common.addNewLabor' => 'Yeni İşgücü Ekle',
			'common.enterAmount' => 'Tutar Girin',
			'common.maintenanceDetails' => 'Bakım Detayları',
			'common.laborName' => 'İşgücü Adı',
			'common.comment' => 'Yorum',
			'common.image' => 'Görsel',
			'common.complete' => 'Tamamla',
			'common.details' => 'Detaylar',
			'common.title' => 'Başlık',
			'common.date' => 'Tarih',
			'common.reason' => 'Neden',
			'common.edit' => 'Düzenle',
			'common.property' => 'Mülk',
			'common.completeYourProfile' => 'Profilinizi Tamamlayın',
			'common.profileImage' => 'Profil Görseli',
			'common.imagePickHint' => 'Yalnızca maksimum 120x120 piksel boyutunda JPEG & PNG Görseli.',
			'common.invoiceId' => 'Fatura Kimliği',
			'common.depositAmount' => 'Depozito Tutarı',
			'common.landlordPhone' => 'Ev Sahibi Telefonu',
			'common.rentalAdvance' => 'Kira (Peşin)',
			'common.totalAmount' => 'Toplam Tutar',
			'common.rentAmount' => 'Kira Tutarı',
			'common.adminCharge' => 'Yönetici Ücreti',
			'common.editAccount' => 'Hesabı Düzenle',
			'common.addNewAccount' => 'Yeni Hesap Ekle',
			'common.transactionId' => 'İşlem Kimliği',
			'common.transactionType' => 'İşlem Tipi',
			'common.requestDate' => 'Talep Tarihi',
			'common.amount' => 'Tutar',
			'common.fee' => 'Ücret',
			'common.paymentStatus' => 'Ödeme Durumu',
			'common.generatedTime' => 'Oluşturulma Zamanı',
			'common.systemGeneratedReportHint' => ({required InlineSpan appName}) => TextSpan(children: [ const TextSpan(text: 'Bu, '), appName, const TextSpan(text: ' tarafından oluşturulmuş bir sistem raporudur'), ]), 
			'common.withdrawHistory' => 'Para Çekme Geçmişi',
			'common.history' => 'Geçmiş',
			'common.withdrawAmount' => 'Para Çekme Tutarı',
			'common.availableBalance' => 'Kullanılabilir Bakiye',
			'common.withdrawCharge' => 'Para Çekme Ücreti',
			'common.paymentMethod' => 'Ödeme Yöntemi',
			'common.requestSendSuccess' => 'Talep başarıyla gönderildi!',
			'common.paymentReceiptSubmitSuccess' => 'Ödeme dekontu başarıyla gönderildi.',
			'common.refundReason' => 'Geri Ödeme Nedeni',
			'common.note' => 'Not',
			'common.refundReceiveSuccess' => 'Geri ödeme başarıyla alındı.',
			'common.downloadPaymentReceipt' => 'Ödeme Dekontu İndir',
			'common.invoice' => 'Fatura',
			'common.selectPropertyToSeeInvoice' => 'Fatura numarasını görmek için mülk seçin...',
			'common.bankAccName' => 'Banka Hesap Adı',
			'common.bankName' => 'Banka Adı',
			'common.bankAccNum' => 'Banka Hesap Numarası',
			'common.thankYou' => 'Teşekkür Ederiz!',
			'common.basicInfo' => 'Temel Bilgiler',
			'common.descriptionPricing' => 'Açıklama ve Fiyatlandırma',
			'common.contact' => 'İletişim',
			'common.photos' => 'Fotoğraflar',
			'common.successfullySubmitted' => 'Başarıyla gönderildi!',
			'common.editProperty' => 'Mülkü Düzenle',
			'common.addNewProperty' => 'Yeni Mülk Ekle',
			'common.propertyManageRequestSuccess' => 'İlanınız inceleme için gönderildi.',
			'common.postAnotherProperty' => 'Başka Bir Mülk İlan Et',
			'common.browseYourProperty' => 'Mülkünüze Göz Atın',
			'common.stepIndicator' => ({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [ const TextSpan(text: 'Adım '), step, const TextSpan(text: ' / '), totalSteps, ]), 
			'common.whatWouldYouLikeToPost' => 'Ne İlan Etmek İstersiniz?',
			'common.category' => 'Kategori',
			'common.invalidCategory' => 'Geçersiz Kategori',
			'common.unitNumber' => 'Birim Numarası',
			'common.sqft' => 'metre kare',
			'common.propertySizeMustBeGreaterThan0' => 'Mülk boyutu sıfırdan büyük olmalıdır',
			'common.whatAreTheFacility' => 'Tesisler nelerdir?',
			'common.whatAreTheAmenity' => 'Olanaklar nelerdir?',
			'common.parkingLot' => 'Otopark Alanı',
			'common.houseType' => 'Ev Tipi',
			'common.value' => 'Değer',
			'common.unitLotSize' => 'Birim / Arsa Boyutu',
			'common.landSize' => 'Arazi Büyüklüğü',
			'common.acres' => 'dönüm',
			'common.roomSize' => 'Oda Boyutu',
			'common.askTenantPreference' => 'Kiracı tercihiniz nedir?',
			'common.couple' => 'Çift',
			'common.describeTheProperty' => ({required String propertyType}) => '${propertyType} Açıklayın',
			'common.adTitle' => 'İlan Başlığı',
			'common.minimumRentalPeriod' => 'Minimum Kiralama Süresi',
			'common.whatsappNumber' => '${_root.common.whatsapp} Numarası',
			'common.hideOrDisplayEmail' => 'E-posta adresini gizle veya göster',
			'common.thankYouForPostingProperty' => ({required String appName}) => ' ${appName}\'de ilan yayınladığınız için teşekkür ederiz!',
			'common.propertyList' => 'Mülk Listesi',
			'common.newInviteRent' => 'Yeni Kira Daveti',
			'common.rentAgreement' => 'Kira Sözleşmesi',
			'common.rentDetails' => 'Kira Detayları',
			'common.landlordRentInvitationPendingNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Not: '), note('Lütfen kiracının daveti kabul etmesini bekleyin.'), ]), 
			'common.rent' => 'Kira',
			'common.editTenant' => 'Kiracıyı Düzenle',
			'common.addNewTenant' => 'Yeni Kiracı Ekle',
			'common.shareInstallLink' => 'Yükleme Bağlantısını Paylaş',
			'common.tenantList' => 'Kiracı Listesi',
			'common.editMaintenanceRequest' => 'Bakım Talebini Düzenle',
			'common.addNewMaintenance' => 'Yeni Bakım Ekle',
			'common.landlordId' => 'Ev Sahibi Kimliği',
			'common.tenantAgrementUnderReviewNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Not '), note('Sözleşmeniz inceleme aşamasındadır. Lütfen ev sahibi kiralamanızı onaylayana kadar bekleyin.'), ]), 
			'common.editReview' => 'İncelemeyi Düzenle',
			'common.writeAReview' => 'İnceleme Yaz',
			'common.selectRating' => 'Derecelendirme Seç',
			'common.enterYourOpinion' => 'Görüşünüzü Girin',
			'common.askToEnterReviewMsg' => 'Lütfen bir inceleme mesajı girin',
			'common.pressBackAgainToExit' => 'Çıkmak için tekrar geri tuşuna basın.',
			'common.selectPaymentMethod' => 'Ödeme Yöntemi Seç',
			'common.filter' => 'Filtrele',
			'common.perMonth' => '/1 Ay',
			'common.searchHintWithAppName' => ({required String appName}) => '${appName} içinde herhangi bir şey arayın...',
			'common.propertyInfo' => 'Mülk Bilgisi',
			'common.units' => 'Birimler',
			'common.depositPeriod' => 'Depozito Süresi',
			'common.facilitiesList' => 'Tesis Listesi',
			'common.facility' => 'Tesis',
			'common.amenity' => 'Olanak',
			'common.amenitiesList' => 'Olanaklar Listesi',
			'common.addNewFacility' => 'Yeni Tesis Ekle',
			'common.editFacility' => 'Tesisi Düzenle',
			'common.facilityName' => 'Tesis Adı',
			'common.amenityName' => 'Olanak Adı',
			'common.addNewAmenity' => 'Yeni Olanak Ekle',
			'common.editAmenity' => 'Olanağı Düzenle',
			'common.family' => 'Aile',
			'common.lateFee' => 'Gecikme Ücreti',
			'common.lateFeeAfterDays' => '${_root.common.lateFee} Sonra (Gün)',
			'common.propertyPricing' => ({required String propertyType}) => '${propertyType} Fiyatlandırması',
			'common.thankYouSoMuchYouHaveJustPublishedYourProperty' => 'Çok teşekkür ederiz, mülkünüzü yayınladınız',
			'common.titleAndDescription' => 'Başlık ve Açıklama',
			'common.rentPricing' => 'Kira Fiyatlandırması',
			'common.step' => 'Adım',
			'common.of' => 'BÖLÜM',
			'common.pricing' => 'Fiyatlandırma',
			'common.sameRentForAllUnit' => 'Tüm birimler için aynı kira',
			'common.unit' => 'birim',
			'common.pleaseSelectAnUnitFirst' => 'Lütfen önce bir birim seçin.',
			'common.saleAmount' => 'Satış Tutarı',
			'common.selectCategory' => 'Bir Kategori Seçin',
			'common.pleaseSelectACategory' => 'Lütfen bir kategori seçin',
			'common.pleaseEnterAdTitle' => 'Lütfen ilan başlığını girin',
			'common.addCoverPhoto' => 'Kapak Fotoğrafı Ekle',
			'common.findAProperty' => 'Mülk Bul',
			'common.categories' => 'Kategoriler',
			'common.recmmendedProperties' => 'Önerilen Mülkler',
			'common.recentSearch' => 'Son Aramalar',
			'common.pleaseEnterYourAccountNumber' => 'Lütfen hesap numaranızı girin.',
			'common.pleaseSelectALanguageToContinue' => 'Devam etmek için lütfen bir dil seçin.',
			'common.subscribe' => 'Abone Ol',
			'common.noFacilitiesFound' => 'Tesis bulunamadı!',
			'common.invalidLaborDetailsPleaseTryAgain' => 'Geçersiz işgücü detayları, lütfen tekrar deneyin',
			'common.maintenanceWork' => 'Bakım çalışması',
			'common.selectLabor' => 'İşgücü Seç',
			'common.enterMaintenanceCost' => 'Bakım maliyetini girin',
			'common.pleaseEnterMaintenanceCost' => 'Lütfen bakım maliyetini girin',
			'common.writeComment' => 'Yorum yaz',
			'common.maintenancePending' => 'Bekleyen Bakım',
			'common.yourEarnings' => 'Kazançlarınız',
			'common.totalPaid' => 'Toplam Ödenen',
			'common.linkANewBankAccount' => 'Yeni bir banka hesabı bağlayın',
			'common.payoutRequest' => 'Ödeme Talebi',
			'exceptions.somethingWentWrong' => 'Bir şeyler ters gitti, lütfen tekrar deneyin',
			'exceptions.noNidPassport' => 'NID/Pasaport görseli sağlanmadı.',
			'exceptions.noRentPropertyFound' => 'Bu kiracı için kiralık mülk bulunamadı.',
			'exceptions.noPropertyFoundWithKeyWord' => 'Mülk bulunamadı!\nLütfen farklı anahtar kelimelerle deneyin',
			'exceptions.noSubscriptionFoundRefreshPage' => 'Abonelik planı bulunamadı!\nLütfen sayfayı yenileyin ve tekrar deneyin.',
			'exceptions.invalidApiDataRefreshPage' => ({required String dataType}) => 'Geçersiz ${dataType} bilgisi! Lütfen sayfayı yenileyin ve tekrar deneyin.',
			'exceptions.invalidDownloadUrl' => 'Geçersiz indirme URL\'si!',
			'exceptions.failedToSaveFile' => ({required String error}) => 'Dosya kaydedilemedi! ${error}',
			'exceptions.errorOpeningFile' => ({required String error}) => 'Dosya açılırken hata oluştu! ${error}',
			'exceptions.noVehicleInfoProvided' => 'Araç bilgisi sağlanmadı.',
			'exceptions.yourApplicationRejected' => 'Başvurunuz reddedildi',
			'exceptions.noApplicationFoundHint.template' => ({required String subject}) => 'Başvuru bulunamadı!\n${subject} uygun olduğunda burada görüntülenecektir.',
			'exceptions.noApplicationFoundHint.subjects.tenant' => 'Başvurunuz',
			'exceptions.noApplicationFoundHint.subjects.landlord' => 'Kiracının başvurusu',
			'exceptions.noPropertyFoundHint.landlordHome' => 'Mülk bulunamadı!\nGörmek için lütfen bir mülk eklemeyi deneyin.',
			'exceptions.noPropertyFoundHint.tenantRecommended' => 'Önerilen Mülk bulunamadı\nLütfen daha sonra tekrar deneyin.',
			'exceptions.noPropertyFoundHint.tenantAllProperty' => 'Mülkler mevcut değil\nLütfen daha sonra tekrar deneyin.',
			'exceptions.noImageProvided' => 'Görsel Sağlanmadı',
			'exceptions.noStatusMaintenantFound.landlord' => ({required Object status}) => '${status} bakımı bulunamadı.',
			'exceptions.noStatusMaintenantFound.tenant' => 'Bakım bulunamadı! Buradan görmek için bakım talebi oluşturabilirsiniz.',
			'exceptions.noDepositFound' => 'Güvenlik depozitosu bulunamadı!\nUygun olduğunda güvenlik depozitolarını görebilirsiniz',
			'exceptions.noRentPaymentFound' => 'Kira ödemesi bulunamadı!\nUygun olduğunda kira ödemelerini görebilirsiniz',
			'exceptions.transactionSummaryApiException' => 'İşlem özetini alma başarısız oldu.',
			'exceptions.noWithdrawRequestFound' => 'Talep bulunamadı!\nGörmek için lütfen bir para çekme talebi oluşturmayı deneyin.',
			'exceptions.withdrawRequestNotApproved' => 'Bu para çekme talebi onaylanmadı!.',
			'exceptions.nonZeroError' => 'Lütfen sıfırdan büyük geçerli bir miktar girin.',
			'exceptions.minAmountError' => ({required String minValue}) => 'Miktar en az ${minValue} olmalıdır.',
			'exceptions.maxAmountError' => ({required String maxValue}) => 'Miktar ${maxValue} değerini aşmamalıdır.',
			'exceptions.selectPaymentMethodHint' => 'Lütfen önce bir ödeme yöntemi seçin.',
			'exceptions.noStatusRefundReqFound.landlord' => ({required Object status}) => ' ${status} geri ödeme talebi bulunamadı!\nUygun olduğunda geri ödeme talebini burada görebilirsiniz.',
			'exceptions.noStatusRefundReqFound.tenant' => 'Geri ödeme talebi bulunamadı!\nBuradan görmek için geri ödeme talebi oluşturabilirsiniz.',
			'exceptions.refundRequestHint.inTenantList' => 'Kiracı parayı geri aldığında geri ödemeyi onaylayacaktır',
			'exceptions.refundRequestHint.tenantReqSuccess' => 'Geri ödeme talebini inceleyip 24 saat içinde onaylayacağız.',
			'exceptions.oneToTenRequiredField' => ({required String value}) => 'Lütfen ${value} sayısını seçin',
			'exceptions.invalidDateRange' => 'Geçersiz tarih aralığı.',
			'exceptions.valueMustBeGreaterThanZero' => ({required String value}) => '${value} sıfırdan büyük olmalıdır.',
			'exceptions.editProperty.rentalChange' => 'Kiralık mülk değişiyor. Yalnızca bir sonraki ayın kira ödemesi için geçerli (etkili) olmalıdır.',
			'exceptions.editProperty.deleteOnRent' => 'Mülkünüz zaten kiracı tarafından kiralanmış. Önce kiracıyı çıkarmadan silinemez',
			'exceptions.editProperty.alreayRented' => 'Bu mülk zaten kiralanmış. Lütfen daha sonra tekrar deneyin.\nVeya daha fazla bilgi için ev sahibiyle iletişime geçebilirsiniz.',
			'exceptions.rentInvitation.landlordNoRentInvitation' => 'Kira daveti bulunamadı!\nGörmek için lütfen bir kira daveti oluşturmayı deneyin.',
			'exceptions.rentInvitation.tenantNoRentInvitation' => 'Kira daveti bulunamadı!\nUygun olduğunda kira davetini burada görebilirsiniz.',
			'exceptions.notenantFoundList' => 'Kiracı yok!\nGörmek için lütfen bir kiracı eklemeyi deneyin.',
			'exceptions.noFeaturesProvided' => 'Özellik sağlanmadı.',
			'exceptions.noNotificationFound' => 'Bildirim mevcut değil.\nUygun olduğunda bildirimlerinizi burada görebilirsiniz.',
			'exceptions.noFacilitiesFound' => 'Tesis bulunamadı.',
			'exceptions.noAmenitiesFound' => 'Olanak bulunamadı!',
			'exceptions.noLaborFound' => 'İşgücü bulunamadı\nLütfen daha sonra tekrar deneyin.',
			'exceptions.areYouSureYouWantToRemoveThisUnit' => 'Bu birimi kaldırmak istediğinizden emin misiniz?',
			'prompt.logout.title' => _root.common.logout,
			'prompt.logout.message' => 'Çıkış yapmak istediğinizden emin misiniz?',
			'prompt.application.rejectTitle' => 'Bu başvuruyu neden reddediyorsunuz?',
			'prompt.application.applicationSent.successfully' => 'Başvuru başarıyla gönderildi!',
			'prompt.application.applicationSent.sucessDescription' => 'Bu başvuruyu başvuru listenizde görebilirsiniz',
			'prompt.labor.delete.title' => 'İşgücünü Sil?',
			'prompt.labor.delete.description' => 'Bu işgücünü silmek istediğinizden emin misiniz?',
			'prompt.maintenanceRequest.rejectTitle' => 'Bu talep neden reddediliyor?',
			'prompt.maintenanceRequest.processTitle' => 'Bu Bakım talebini İşleme Almak istediğinizden emin misiniz?',
			'prompt.maintenanceRequest.completeTitle' => 'İş tamamlandı mı?',
			'prompt.withdrawMethod.deleteTitle' => 'Para Çekme Yöntemini Sil?',
			'prompt.withdrawMethod.deleteDescription' => 'Bu para çekme yöntemini silmek istediğinizden emin misiniz?',
			'prompt.unsavedChanges.title' => 'Geri dönmek istediğinizden emin misiniz?',
			'prompt.unsavedChanges.message' => 'Değiştirilen alanlar kaydedilmeyecektir!',
			'prompt.property.delete.title' => 'Mülkü Sil?',
			'prompt.property.delete.message' => 'Bu mülkü silmek istediğinizden emin misiniz?',
			'prompt.rentInvitation.landlordApprove.title' => 'Bu kiralamayı onaylamak istediğinizden emin misiniz?',
			'prompt.rentInvitation.landlordApprove.description' => 'Kiracı tarafından imzalanan sözleşmeyi incelediğinizden emin olun.',
			'prompt.rentInvitation.tenantAccept.title' => 'Bu daveti kabul etmek istediğinizden emin misiniz?',
			'prompt.rentInvitation.tenantAccept.description' => 'Sözleşme PDF dosyasını indirdiğinizden emin olun!',
			'prompt.sessionExpired.title' => 'Oturumun Süresi Doldu',
			'prompt.sessionExpired.message' => 'Oturumunuzun süresi doldu. Lütfen tekrar oturum açın',
			'prompt.sessionExpired.action' => 'Oturum Aç',
			'prompt.noInternet.title' => 'İnternet Bağlantısı Yok',
			'prompt.noInternet.message' => 'Lütfen Wi-Fi mobil ağ bağlantınızı kontrol edin ve tekrar deneyin',
			'prompt.noInternet.action' => 'Tekrar Dene',
			'prompt.permissionHandler.title' => 'İzin Gerekli!',
			'prompt.permissionHandler.message' => 'Uygulama ayarlarında izin vermeniz gerekiyor. Ayarları şimdi açmak ister misiniz?',
			'prompt.imagePicker.title' => 'Seçenek Seçin',
			'prompt.imagePicker.gallery' => 'Galeri',
			'prompt.imagePicker.camera' => 'Kamera',
			'prompt.verificationDialog.title' => 'E-postanızı Doğrulayın',
			'prompt.verificationDialog.message' => 'Bir doğrulama kodu e-postası gönderdik',
			'prompt.verificationDialog.messageWithEmail' => ({required String? email}) => '${_root.prompt.verificationDialog.message} ${email}\'e',
			'prompt.notification.clearTitle' => 'Bildirimleri temizle?',
			'prompt.notification.clearMessage' => 'Tüm bildirimleri temizlemek istediğinizden emin misiniz?',
			'prompt.genericDeletePrompt.title' => ({required String item}) => 'Bu ${item} silmek istiyor musunuz?',
			'prompt.subscriptionModal.title' => 'Abonelik Süresi Doldu!',
			'prompt.subscriptionModal.message' => 'Devam etmek için lütfen abone olun.',
			'form.fullName.label' => _root.common.fullName,
			'form.fullName.hint' => '${_root.common.fullName} Girin',
			'form.fullName.errors.required' => 'Lütfen ${_root.common.fullName} girin',
			'form.email.label' => _root.common.email,
			'form.email.hint' => '${_root.common.email} adresinizi girin',
			'form.email.errors.required' => 'Lütfen ${_root.common.email} adresinizi girin',
			'form.email.errors.invalid' => '⦸ Geçersiz E-posta, Lütfen Tekrar Deneyin',
			'form.password.label' => _root.common.password,
			'form.password.hint' => '* * * * * * * *',
			'form.password.errors.required' => 'Lütfen ${_root.common.password} girin',
			'form.password.errors.minLength' => ({required Object count}) => 'Şifre en az ${count} karakter olmalıdır!',
			'form.confirmPassword.label' => '${_root.common.password} Onayla',
			'form.confirmPassword.hint' => '* * * * * * * *',
			'form.confirmPassword.errors.required' => 'Lütfen ${_root.common.password} girin',
			'form.confirmPassword.errors.notMatched' => 'Şifre onayı eşleşmiyor!',
			'form.mobileNumber.label' => _root.common.mobileNumber,
			'form.mobileNumber.hint' => '(+60) 555-0123',
			'form.mobileNumber.errors.required' => 'Lütfen ${_root.common.mobileNumber} girin',
			'form.address1.label' => '${_root.common.address} 1',
			'form.address1.hint' => 'Ev numarası ve sokak adı',
			'form.address1.errors.required' => 'Lütfen ${_root.form.address1.label} girin',
			'form.address2.label' => '${_root.common.address} 2',
			'form.address2.hint' => 'Daire, süit, birim, vb.',
			'form.address2.errors.required' => 'Lütfen ${_root.form.address2.label} girin',
			'form.postalCode.label' => _root.common.postalCode,
			'form.postalCode.hint' => '${_root.common.postalCode} Girin',
			'form.postalCode.errors.required' => 'Lütfen ${_root.common.postalCode} girin',
			'form.city.label' => _root.common.city,
			'form.city.hint' => '${_root.common.city} adını girin.',
			'form.city.errors.required' => 'Lütfen ${_root.common.city} adını girin.',
			'form.state.label' => _root.common.state,
			'form.state.hint' => '${_root.common.state} adını girin.',
			'form.state.errors.required' => 'Lütfen ${_root.common.state} adını girin.',
			'form.country.label' => _root.common.country,
			'form.country.hint' => '${_root.common.country} Seçin.',
			'form.country.errors.required' => 'Lütfen ${_root.common.country} seçin',
			'form.otp.errors.required' => 'Lütfen OTP\'yi girin.',
			'form.otp.errors.invalid' => 'Lütfen doğru OTP\'yi girin.',
			'form.title.label' => 'Başlık',
			'form.title.hint' => 'Başlık girin',
			'form.title.errors.required' => 'Lütfen başlık girin',
			'form.date.label' => ({required String label}) => '${label}',
			'form.date.hint' => ({required String label}) => '${_root.form.date.label(label: label)} Seçin',
			'form.date.errors.required' => ({required String label}) => 'Lütfen ${_root.form.date.label(label: label)} seçin',
			'form.reason.label' => 'Neden',
			'form.reason.hint' => 'Neden girin',
			'form.reason.errors.required' => 'Lütfen neden girin',
			'form.withdrawMethod.label' => _root.common.withdrawMethod,
			'form.withdrawMethod.hint' => '${_root.common.withdrawMethod} Seçin',
			'form.withdrawMethod.errors.required' => 'Lütfen ${_root.common.withdrawMethod} seçin',
			'form.fileField.label' => ({required String label}) => '${label}',
			'form.fileField.hint' => ({required String label}) => '${label} Yükle',
			'form.fileField.errors.required' => ({required String label}) => 'Lütfen ${label} seçin',
			'form.note.label' => ({required String note}) => '${note}',
			'form.note.hint' => ({required String note}) => '${_root.form.note.label(note: note)} Girin',
			'form.note.errors.required' => ({required String note}) => 'Lütfen ${_root.form.note.label(note: note)} girin',
			'form.gender.label' => _root.common.gender,
			'form.gender.hint' => '${_root.common.gender} Seçin',
			'form.gender.errors.required' => 'Lütfen ${_root.common.gender} seçin',
			'form.anyField.label' => ({required String label}) => '${label}',
			'form.anyField.hint' => ({required String label}) => '${_root.form.anyField.label(label: label)} Girin',
			'form.anyField.errors.required' => ({required String label}) => 'Lütfen ${_root.form.anyField.label(label: label)} girin',
			'form.anyField.errors.invalid' => ({required String label}) => 'Lütfen geçerli ${_root.form.anyField.label(label: label)} girin',
			'form.anyDropdown.label' => ({required String label}) => '${label}',
			'form.anyDropdown.hint' => ({required String label}) => '${_root.form.anyDropdown.label(label: label)} Seçin',
			'form.anyDropdown.errors.required' => ({required String label}) => 'Lütfen ${_root.form.anyDropdown.label(label: label)} seçin',
			'form.anyDropdown.errors.invalid' => ({required String label}) => 'Lütfen geçerli ${_root.form.anyDropdown.label(label: label)} seçin',
			'action.next' => 'İleri',
			'action.getStarted' => 'Başla',
			'action.skip' => 'Atla',
			'action.select' => 'Seç',
			'action.save' => 'Kaydet',
			'action.signIn' => 'Oturum Aç',
			'action.signUp' => 'Kaydol',
			'action.kContinue' => 'Devam Et',
			'action.clearAll' => 'Tümünü Temizle',
			'action.cancelRenting' => _root.common.cancelRenting,
			'action.send' => 'Gönder',
			'action.pay' => 'Öde',
			'action.remove' => 'Kaldır',
			'action.goBack' => 'Geri Git',
			'action.buyNow' => 'Şimdi Satın Al',
			_ => null,
		} ?? switch (path) {
			'action.no' => 'Hayır',
			'action.open' => 'Aç',
			'action.addProperty' => 'Mülk Ekle',
			'action.process' => 'İşle',
			'action.approve' => 'Onayla',
			'action.reject' => 'Reddet',
			'action.viewRent' => 'Kiralamayı Görüntüle',
			'action.openNavigationMenu' => 'Navigasyon menüsünü aç',
			'action.seeAll' => 'Tümünü Gör',
			'action.update' => 'Güncelle',
			'action.printTransaction' => 'İşlemi Yazdır',
			'action.payoutRequest' => 'Ödeme Talebi',
			'action.addNew' => '+ Yeni Ekle',
			'action.sendRequest' => 'Talep Gönder',
			'action.print' => 'Yazdır',
			'action.requestForRefund' => 'Geri Ödeme Talebi',
			'action.previous' => 'Önceki',
			'action.delete' => 'Sil',
			'action.applyProperty' => 'Mülk Başvurusu Yap',
			'action.viewApplication' => 'Başvuruyu Görüntüle',
			'action.inviteTenant' => 'Kiracı Davet Et',
			'action.inviteRent' => 'Kira Davet Et',
			'action.cancel' => 'İptal',
			'action.accept' => 'Kabul Et',
			'action.submit' => 'Gönder',
			'action.yes' => 'Evet',
			'action.okay' => 'Tamam',
			'action.confirm' => 'Onayla',
			'action.apply' => 'Uygula',
			'action.reset' => 'Sıfırla',
			'action.retry' => 'Tekrar Dene',
			'action.viewAll' => 'Tümünü Görüntüle',
			'action.addMore' => 'Daha Fazla Ekle',
			'action.done' => 'Bitti',
			'pages.language.appbarTitle' => '${_root.action.select} ${_root.common.language}',
			'pages.onboard.onboardData.data1.title' => 'Mülkünüzü Bulun',
			'pages.onboard.onboardData.data1.description' => 'Hayatınıza uygun bir yer bulmayı çok kolaylaştırdık — ister bir oda, ister bir daire, ister bir ev olsun.',
			'pages.onboard.onboardData.data2.title' => 'Şehirdeki Daire',
			'pages.onboard.onboardData.data2.description' => 'Mükemmel mülkü tükenmeden önce hızlıca sizinle eşleştirerek zamandan tasarruf etmenizi sağlıyoruz, böylece yeni evinizin keyfini çıkarabilir veya kendi evinizi ücretsiz listeleyebilirsiniz.',
			'pages.onboard.onboardData.data3.title' => 'Konforlu Eviniz',
			'pages.onboard.onboardData.data3.description' => 'Yaşayacak bir yer arıyorsanız, kiralık evlerimize göz atın. Ülkenin her yerinden seçebileceğiniz geniş bir ev yelpazemiz var.',
			'pages.signIn.title' => 'Tekrar Hoş Geldiniz',
			'pages.signIn.subtitle' => 'Harika bir yolculuğa başlamak için şimdi Oturum Açın.',
			'pages.signIn.extra.rememberMe' => 'Beni Hatırla',
			'pages.signIn.extra.signUpNavigator' => ({required InlineSpanBuilder getStarted}) => TextSpan(children: [ const TextSpan(text: 'Hesabınız yok mu? '), getStarted(_root.action.getStarted), ]), 
			'pages.signIn.extra.forgotPassword' => '${_root.common.forgotPassword}?',
			'pages.forgotPassword.title' => 'Şifremi unuttum',
			'pages.forgotPassword.subtitle' => 'Şifrenizi kurtarmak için e-posta adresinizi girin.',
			'pages.otpVerification.title' => 'Doğrulama',
			'pages.otpVerification.subtitle' => ({required String email}) => '6 haneli pin e-posta adresinize gönderildi. ${email}',
			'pages.otpVerification.extra.codeResend.codeSendIn' => ({required Object minutes, required Object seconds}) => 'Kod ${minutes}:${seconds} içinde gönderilecek',
			'pages.otpVerification.extra.codeResend.resendCode' => ({required InlineSpanBuilder resendCode}) => TextSpan(children: [ const TextSpan(text: ' '), resendCode('Kodu tekrar gönder'), const TextSpan(text: ' '), ]), 
			'pages.resetPassword.title' => 'Şifreyi sıfırla',
			'pages.resetPassword.subtitle' => 'Hesabınızı kurtarmak ve oturum açmak için şifrenizi sıfırlayın',
			'pages.resetPassword.extra.dialog.title' => 'Başarıyla değiştirildi!',
			'pages.resetPassword.extra.dialog.subtitle' => 'Yeni şifrenizle oturum açın.\n Oturum Açma sayfasına yönlendiriliyorsunuz...',
			'pages.signUp.title' => 'Bir Hesap Oluşturun',
			'pages.signUp.subtitle' => 'Harika bir yolculuğa başlamak için şimdi Kaydolun',
			'pages.signUp.extra.signInNavigator' => ({required InlineSpanBuilder signIn}) => TextSpan(children: [ const TextSpan(text: 'Zaten bir hesabınız var mı? '), signIn(_root.action.signIn), ]), 
			'pages.welcome.title' => 'Siz kimsiniz?',
			'pages.welcome.subtitle' => 'Lütfen aşağıdaki seçeneği belirleyin.',
			'pages.welcome.extra.landlordTag' => 'Kendi mülklerinizi yönetin',
			'pages.welcome.extra.tenantTag' => 'Kira hesabınıza giriş yapın',
			'pages.aboutUs.appbarTitle' => _root.common.aboutUs,
			'pages.termsAndConditions.appbarTitle' => _root.common.termsAndConditions,
			'pages.notificationList.appbarTitle' => 'Bildirimler',
			'pages.contactUs.appbarTitle' => _root.common.contactUs,
			'pages.contactUs.extra.messageHint' => 'Mesaj...',
			'pages.cancelRenting.appbarTitle' => _root.common.cancelRenting,
			'pages.cancelRenting.title' => 'Neden ${_root.common.cancelRenting} yapıyorsunuz?',
			'pages.cancelRenting.form.reason.hint' => 'Nedenini yazın',
			'pages.cancelRenting.form.reason.errors.required' => 'Lütfen kira iptalinin nedenini girin',
			'pages.invoiceDetails.appbarTitle' => _root.common.viewDetails,
			'pages.offlinePayment.appbarTitle' => 'Çevrimdışı Ödeme',
			'pages.offlinePayment.form.paymentNote.label' => 'Ödeme Notu (${_root.common.optional})',
			'pages.offlinePayment.form.paymentNote.hint' => 'Bir miktar metin girin...',
			'pages.offlinePayment.extra.payAmount' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Ödeme Tutarı: '), amount, ]), 
			'pages.offlinePayment.extra.accountHolderName' => 'Hesap Sahibinin Adı',
			'pages.offlinePayment.extra.accountNumber' => 'Hesap Numarası',
			'pages.offlinePayment.extra.swiftCode' => 'Swift Kodu',
			'pages.offlinePayment.extra.branch' => 'Şube',
			'pages.offlinePayment.extra.fileTypeHint' => ({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [ const TextSpan(text: 'Yalnızca '), fileType('JPG, PNG,PDF'), const TextSpan(text: ' Veya '), fileType('DOC'), const TextSpan(text: ' formatındaki dosyaları seçin. Dosya boyutu '), fileSize('2000 KB'), ]), 
			'pages.paymentStatus.success.actionButton' => 'Faturayı Görüntüle',
			'pages.paymentStatus.success.title' => _root.common.thankYou,
			'pages.paymentStatus.success.description' => 'Ödemeyi inceleyecek ve 24 saat içinde onaylayacağız.',
			'pages.paymentStatus.fail.actionButton' => 'Tekrar Dene',
			'pages.paymentStatus.fail.title' => 'Hay aksi! Ödeme Başarısız Oldu',
			'pages.paymentStatus.fail.description' => 'İşleminiz teknik bir hata nedeniyle başarısız oldu.',
			'pages.propertyDetails.extra.landlord' => ({required InlineSpan landlordName}) => TextSpan(children: [ TextSpan(text: '${_root.common.landlord}: '), landlordName, ]), 
			'pages.propertyDetails.extra.ratingReviews' => ({required InlineSpan rating, required InlineSpanBuilder reviews}) => TextSpan(children: [ rating, const TextSpan(text: ' '), reviews(_root.common.reviews), ]), 
			'pages.propertyDetails.extra.features' => ({required InlineSpanBuilder fa}) => TextSpan(children: [ const TextSpan(text: 'Özellikler '), fa('(Tesisler & Olanaklar)'), ]), 
			'pages.propertyDetails.extra.selectRentalPeriod' => 'Kiralama Süresini Seçin',
			'pages.propertyDetails.extra.writeAReview' => '+ İnceleme yaz',
			'pages.search.appbarTitle' => 'Ara',
			'pages.search.extra.hint' => 'Arsa, daire, oda ara...',
			'pages.search.extra.noRecentSearch' => 'Yakın zamanda arama yapmadınız.',
			'pages.subscriptionPlan.appbarTitle' => 'Planınızı Seçin',
			'pages.subscriptionPlan.extra.subscriptionPaymentSuccess' => 'Abonelik ödemesi başarılı.\nAbone olunan özelliklere artık erişebilirsiniz.',
			'pages.landlordMaintenanceReport.totalMaintenanceCost' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Toplam Bakım Maliyeti: '), amount, ]), 
			'pages.landlordMaintenanceReport.maintenancePending' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}',
			'pages.landlordMaintenanceReport.maintenanceProcessing' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}',
			'pages.landlordMaintenanceReport.maintenanceCompleted' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}',
			'pages.landlordMaintenanceReport.maintenanceRejected' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}',
			'enums.propertyStatus.allProperty' => 'Tüm Mülkler',
			'enums.propertyStatus.pending' => 'Beklemede',
			'enums.propertyStatus.active' => 'Aktif',
			'enums.propertyStatus.inactive' => 'Pasif',
			'enums.propertyStatus.rejected' => 'Reddedildi',
			'enums.propertyType.rent' => 'Kiralık',
			'enums.propertyType.sale' => 'Satılık',
			'enums.propertyCategory.apartment' => 'Apartman',
			'enums.propertyCategory.house' => 'Ev',
			'enums.propertyCategory.commercial' => 'Ticari',
			'enums.propertyCategory.land' => 'Arsa',
			'enums.propertyCategory.room' => 'Oda',
			'enums.propertyCategory.unitOrFlat' => 'Birim / Daire',
			'enums.propertyCategory.bungalow' => 'Bungalov',
			'enums.propertyCategory.plot' => 'Parsel',
			'enums.applicationStatus.all' => 'Tümü',
			'enums.applicationStatus.pending' => 'Beklemede',
			'enums.applicationStatus.processing' => 'İşleniyor',
			'enums.applicationStatus.approved' => 'Onaylandı',
			'enums.applicationStatus.rejected' => 'Reddedildi',
			'enums.myRentStatus.pending' => 'Beklemede',
			'enums.myRentStatus.processing' => 'İşleniyor',
			'enums.myRentStatus.active' => 'Aktif',
			'enums.myRentStatus.expired' => 'Süresi Doldu',
			'enums.myRentStatus.cancelled' => 'İptal Edildi',
			'enums.maintenanceStatus.pending' => 'Beklemede',
			'enums.maintenanceStatus.processing' => 'İşleniyor',
			'enums.maintenanceStatus.rejected' => 'Reddedildi',
			'enums.maintenanceStatus.completed' => 'Tamamlandı',
			'enums.tenantProfileType.privateIndividual' => 'Özel (Bireysel)',
			'enums.tenantProfileType.company' => 'Şirket',
			'enums.tenantType.newTenant' => 'Yeni Kiracı',
			'enums.tenantType.activeTenant' => 'Aktif Kiracı',
			'enums.tenantType.expiredTenant' => 'Süresi Dolan Kiracı',
			'enums.paymentStatus.all' => 'Tümü',
			'enums.paymentStatus.pending' => 'Beklemede',
			'enums.paymentStatus.paid' => 'Ödendi',
			'enums.paymentStatus.unpaid' => 'Ödenmedi',
			'enums.paymentStatus.rejected' => 'Reddedildi',
			'enums.paymentStatus.refund' => 'Geri Ödeme',
			'enums.paymentOptions.onlinePayment' => 'Çevrimiçi Ödeme',
			'enums.paymentOptions.offlinePayment' => 'Çevrimdışı Ödeme',
			'enums.paymentType.securityDeposit' => 'Güvenlik Depozitosu',
			'enums.paymentType.rentPayment' => 'Kira Ödemesi',
			'enums.paymentType.subscription' => 'Abonelik',
			'enums.gender.male' => 'Erkek',
			'enums.gender.female' => 'Kadın',
			'enums.gender.other' => 'Diğer',
			'enums.ecRelation.wife' => 'Eş',
			'enums.ecRelation.parent' => 'Ebeveyn',
			'enums.ecRelation.friend' => 'Arkadaş',
			'enums.ecRelation.brother' => 'Erkek Kardeş/Abi',
			'enums.ecRelation.sister' => 'Kız Kardeş/Abla',
			'enums.ecRelation.child' => 'Çocuk',
			'enums.vehicleType.car' => 'Araba',
			'enums.vehicleType.motorcycles' => 'Motosiklet',
			'enums.vehicleType.lorry' => 'Kamyon',
			'enums.sortBy.lowToHigh' => 'Düşükten Yükseğe',
			'enums.sortBy.highToLow' => 'Yüksekten Düşüğe',
			'enums.residentialType.flat' => 'Daire',
			'enums.residentialType.apartment' => 'Apartman',
			'enums.residentialType.condominium' => 'Kondominyum',
			'enums.residentialType.serviceResidence' => 'Servisli Konut',
			'enums.residentialType.studio' => 'Stüdyo',
			'enums.residentialType.duplex' => 'Dubleks',
			'enums.residentialType.townhouseCondo' => 'Sıra Ev Kondominyum',
			'enums.residentialType.condo' => 'Kondominyum / Servisli Konut / Penthouse',
			'enums.residentialType.house' => 'Evler',
			'enums.residentialType.shoplot' => 'Dükkan/İşyeri',
			'enums.residentialType.sharing' => 'Ev / Daire Paylaşımı',
			'enums.residentialType.others' => 'Diğerleri',
			'enums.floorRange.high' => 'Yüksek',
			'enums.floorRange.medium' => 'Orta',
			'enums.floorRange.low' => 'Düşük',
			'enums.furnishings.fullyFurnished' => 'Tamamen Eşyalı',
			'enums.furnishings.partiallyFurnished' => 'Yarı Eşyalı',
			'enums.furnishings.notFurnished' => 'Eşyasız',
			'enums.commercialPropertyType.officeSpace' => 'Ofis Alanı',
			'enums.commercialPropertyType.retailSpace' => 'Perakende Alanı',
			'enums.commercialPropertyType.shopLot' => 'Dükkan/İşyeri',
			'enums.commercialPropertyType.warehouseFactory' => 'Depo / Fabrika',
			'enums.commercialPropertyType.hotelResort' => 'Otel / Tatil Köyü',
			'enums.commercialPropertyType.sofo' => 'Sofo',
			'enums.commercialPropertyType.soho' => 'Soho',
			'enums.commercialPropertyType.sovo' => 'Sovo',
			'enums.commercialPropertyType.others' => 'Diğerleri',
			'enums.landPropertyType.residential' => 'Konut',
			'enums.landPropertyType.industrial' => 'Endüstriyel',
			'enums.landPropertyType.agricultural' => 'Tarımsal',
			'enums.landPropertyType.commercial' => 'Ticari',
			'enums.landPropertyType.mixedDevelopment' => 'Karma Geliştirme',
			'enums.landPropertyType.others' => 'Diğerleri',
			'enums.minimumRentalPeriod.sixMonths' => '6 Ay',
			'enums.minimumRentalPeriod.oneYear' => '1 Yıl',
			'enums.minimumRentalPeriod.oneAndHalfYears' => '1.5 Yıl',
			'enums.minimumRentalPeriod.twoYears' => '2 Yıl',
			'enums.minimumRentalPeriod.twoAndHalfYears' => '2.5 Yıl',
			'enums.dropdownDateFilter.daily' => 'Günlük',
			'enums.dropdownDateFilter.weekly' => 'Haftalık',
			'enums.dropdownDateFilter.monthly' => 'Aylık',
			'enums.dropdownDateFilter.yearly' => 'Yıllık',
			'enums.dropdownDateFilter.custom' => 'Özel',
			'enums.bungalowType.modern' => 'Modern',
			'enums.bungalowType.cottage' => 'Kır Evi',
			'enums.bungalowType.luxury' => 'Lüks',
			'enums.bungalowType.ecoSmart' => 'Eko / Akıllı',
			'enums.bungalowType.beachSide' => 'Plaj Kenarı',
			'enums.bungalowType.others' => 'Diğerleri',
			_ => null,
		};
	}
}
