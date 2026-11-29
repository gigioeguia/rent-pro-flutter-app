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
class TranslationsBg with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsBg({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.bg,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <bg>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsBg _root = this; // ignore: unused_field

	@override 
	TranslationsBg $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsBg(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$bg common = _Translations$common$bg._(_root);
	@override late final _Translations$exceptions$bg exceptions = _Translations$exceptions$bg._(_root);
	@override late final _Translations$prompt$bg prompt = _Translations$prompt$bg._(_root);
	@override late final _Translations$form$bg form = _Translations$form$bg._(_root);
	@override late final _Translations$action$bg action = _Translations$action$bg._(_root);
	@override late final _Translations$pages$bg pages = _Translations$pages$bg._(_root);
	@override late final _Translations$enums$bg enums = _Translations$enums$bg._(_root);
}

// Path: common
class _Translations$common$bg implements Translations$common$en {
	_Translations$common$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get profile => 'Профил';
	@override String get language => 'Език';
	@override String get subscriptionPlan => 'Абонаментен план';
	@override String get contactUs => 'Свържете се с нас';
	@override String get termsAndConditions => 'Общи условия';
	@override String get aboutUs => 'За нас';
	@override String get logout => 'Изход';
	@override String get editProfile => 'Редактиране на профил';
	@override String get fullName => 'Пълно име';
	@override String get email => 'Имейл';
	@override String get mobileNumber => 'Мобилен номер';
	@override String get address => 'Адрес';
	@override String get postalCode => 'Пощенски код';
	@override String get city => 'Град';
	@override String get country => 'Държава';
	@override String get state => 'Област';
	@override String get password => 'Парола';
	@override String get forgotPassword => 'Забравена парола';
	@override String get tenant => 'Наемател';
	@override String get landlord => 'Наемодател';
	@override String get cancelRenting => 'Отказ от наем';
	@override String get startDate => 'Начална дата';
	@override String get endDate => 'Крайна дата';
	@override String get fromDate => 'От дата';
	@override String get toDate => 'До дата';
	@override String get online => 'Онлайн';
	@override String get bankList => 'Списък с банки';
	@override String get withdrawMethod => 'Метод за теглене';
	@override String get uploadPaymentReceipt => 'Качване на разписка за плащане';
	@override TextSpan offlinePaymentNote({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [
		const TextSpan(text: 'Забележка: '),
		note('Плащането изисква ръчно одобрение от администратора в рамките на'),
		const TextSpan(text: ' '),
		duraion('24~48 часа.'),
	]);
	@override String get reviews => 'Отзиви';
	@override String get description => 'Описание';
	@override String get about => 'Относно';
	@override String get propertyTypes => 'Видове имоти';
	@override String get features => 'Характеристики';
	@override String get floorPlans => 'Етажни планове';
	@override String get buildingDetails => 'Данни за сградата';
	@override String get buildingName => 'Име на сградата';
	@override String get propertyAddress => 'Адрес на имота';
	@override String get completionYear => 'Година на завършване';
	@override String get lotNumber => 'Номер на парцел';
	@override String get residentialType => 'Тип жилище';
	@override String get furnishings => 'Обзавеждане';
	@override String get floorRange => 'Етажен диапазон';
	@override String get bedrooms => 'Спални';
	@override String get bathrooms => 'Бани';
	@override String get propertySize => 'Размер на имота';
	@override String get rentalPeriod => 'Период на наемане';
	@override String get securityDeposit => 'Гаранционен депозит';
	@override String get utilityBill => 'Сметка за комунални услуги';
	@override String get facilities => 'Удобства';
	@override String get amenities => 'Съоръжения';
	@override String get expiringReason => 'Причина за изтичане';
	@override String get tenantDetails => 'Данни за наемателя';
	@override String get typeOfTenant => 'Тип на наемателя';
	@override String get tenantName => 'Име на наемателя';
	@override String get nidPassport => 'ЛК/Паспорт';
	@override String get nidPassportId => '${_root.common.nidPassport} ID';
	@override String get tenantId => 'ID на наемателя';
	@override String get dateOfBirth => 'Дата на раждане';
	@override String get gender => 'Пол';
	@override String get nominee => 'Номиниран';
	@override String get name => 'Име';
	@override String get optional => 'По желание';
	@override String get nomineeName => '${_root.common.nominee} ${_root.common.name}';
	@override String get nomineeEmail => '${_root.common.nominee} ${_root.common.email}';
	@override late final _Translations$common$nomineeMobile$bg nomineeMobile = _Translations$common$nomineeMobile$bg._(_root);
	@override String get emergencyContact => 'Спешен контакт';
	@override String get relation => 'Връзка';
	@override String get relationWith => '${_root.common.relation} С';
	@override String get relationWithYou => '${_root.common.relationWith} Вас';
	@override String get company => 'Компания';
	@override String get companyName => '${_root.common.company} ${_root.common.name}';
	@override String get companySSMNo => '${_root.common.company} SSM Но.';
	@override String get workplace => 'Работно място';
	@override String get officePhoneNo => 'Служебен телефонен номер';
	@override String get officeMobileNo => 'Служебен ${_root.common.mobileNumber}';
	@override String get vehicle => 'Превозно средство';
	@override late final _Translations$common$vehiclesInfo$bg vehiclesInfo = _Translations$common$vehiclesInfo$bg._(_root);
	@override String get vehiclesType => '${_root.common.vehicle} Тип';
	@override late final _Translations$common$vehicleRegistrationNo$bg vehicleRegistrationNo = _Translations$common$vehicleRegistrationNo$bg._(_root);
	@override String get vehicleBrand => '${_root.common.vehicle} Марка';
	@override String get rentProperty => 'Имот под наем';
	@override String get propertyDetails => 'Данни за имота';
	@override String get propertyId => 'ID на имота';
	@override String get propertyType => 'Тип имот';
	@override String get propertyName => 'Име на имота';
	@override String get paymentDetails => 'Данни за плащане';
	@override String get monthlyRent => 'Месечен наем';
	@override String get thisMonthPayment => 'Плащане за този месец';
	@override String get totalPaidRent => 'Общо платен наем';
	@override String get dueRent => 'Дължим наем';
	@override String get rentStartDate => 'Наем ${_root.common.startDate}';
	@override String get rentEndDate => 'Наем ${_root.common.endDate}';
	@override String get status => 'Статус';
	@override String get rentAgreementPdf => 'PDF на договор за наем';
	@override String get noFile => 'Няма файл';
	@override String get tenantImageOp => 'Изображение на наемателя ${_root.common.optional}';
	@override String get addNewVechicle => 'Добавяне на ново превозно средство';
	@override String get uploadNidPassport => 'Качване на ЛК/Паспорт';
	@override String get nidPassportUploadNote => 'Ще бъдат приети само файлове с тип изображение. Ограничение на файла до 2,5 MB.';
	@override String get search => 'Търсене';
	@override String get sortBy => 'Сортиране по';
	@override String get subscription => 'Абонамент';
	@override String get downloading => 'Изтегляне...';
	@override String get downloadSuccess => 'Файлът е изтеглен успешно!';
	@override String get addPropertyBannerTitle => 'Търсите да дадете под наем Вашия имот?';
	@override String get application => 'Заявление';
	@override String get tenantHasPaidDeposit => 'Наемателят е платил депозита.';
	@override String get askProcessingRentApplication => 'Сигурни ли сте, че обработвате тази заявка за имот под наем?';
	@override String get dateAndTime => 'Дата и час';
	@override String get applicationDetails => 'Данни за заявлението';
	@override String get depositStatus => 'Статус на депозита';
	@override String get uploadRentAgreement => 'Качване на договор за наем';
	@override String get uploadFilePDF => 'Качване на файл (PDF)';
	@override String get askSelectRentAgreement => 'Моля, изберете файл с документ за договор.';
	@override String get landlordRentAgreementPDF => 'PDF на договор за наем на наемодателя';
	@override String get tenantRentAgreementPDF => 'PDF на договор за наем на наемателя';
	@override TextSpan landlordApplicationApproveNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Забележка: '),
		note('Одобрявайте заявлението само след като наемателят извърши плащане на депозит.'),
	]);
	@override String get reasonOfRejection => 'Причина за отхвърляне';
	@override String get youveRejectedThisApplication => 'Отхвърлихте това заявление';
	@override String get landlordDetails => 'Данни за наемодателя';
	@override String get landlordName => 'Име на наемодателя';
	@override String get downloadRentAgreement => 'Изтегляне на договор за наем';
	@override TextSpan acceptTermsConditions({required InlineSpanBuilder toc}) => TextSpan(children: [
		const TextSpan(text: 'Приемам '),
		toc('Общи условия'),
	]);
	@override TextSpan tenantAgreementSignNote1({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Забележка: '),
		note('Моля, изтеглете и прочетете договора. Моля, изпратете подписания договор на наемодателя чрез WhatsApp или имейл.'),
	]);
	@override TextSpan tenantAgreementSignNote2({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Забележка: '),
		note('Наемодателят одобрява заявлението, когато наемателят плати гаранционния депозит, комуналните услуги и наема за един месец предварително.'),
	]);
	@override TextSpan completeRentAgreementPdf({required InlineSpanBuilder complete}) => TextSpan(children: [
		const TextSpan(text: 'Договор за наем (PDF) '),
		complete('Пълен договор'),
	]);
	@override TextSpan tenantApplicationDepositNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Забележка: '),
		note('Наемодателят одобрява заявлението, когато наемателят плати гаранционния депозит, комуналните услуги и наема за един месец предварително.'),
	]);
	@override String get whatsapp => 'Whatsapp';
	@override String get applicationList => 'Списък със заявления';
	@override String get viewDetails => 'Преглед на данни';
	@override String get searchHint => '${_root.common.search}...';
	@override String get home => 'Начало';
	@override String get dashboard => 'Табло';
	@override String get tenants => 'Наематели';
	@override String get maintenance => 'Поддръжка';
	@override String get maintenanceList => 'Списък за поддръжка';
	@override String get maintenanceReport => 'Доклад за поддръжка';
	@override String get labor => 'Труд';
	@override String get applications => 'Заявления';
	@override String get rentInvitation => 'Покана за наем';
	@override String get payment => 'Плащане';
	@override String get rentPayment => 'Плащане на наем';
	@override String get depositUtilityPayment => 'Плащане на депозит и комунални услуги';
	@override String get refundRequest => 'Заявка за възстановяване';
	@override String get withdrawRequest => 'Заявка за теглене';
	@override String get myProperty => 'Мой имот';
	@override String get myRent => 'Моят наем';
	@override String get wishlist => 'Списък с желания';
	@override String get properties => 'Имоти';
	@override String get allProperties => 'Всички имоти';
	@override String get totalPropery => 'Общо имоти';
	@override String get occupied => 'Зает';
	@override String get vacant => 'Свободен';
	@override String get accounting => 'Счетоводство';
	@override String get totalIncome => 'Общ доход';
	@override String get totalExpense => 'Общ разход';
	@override String get currentBalance => 'Текущ баланс';
	@override String get totalWithdrawal => 'Общо (Теглене)';
	@override String get totalProperties => 'Общо имоти';
	@override String get totalTenant => 'Общо наематели';
	@override String get totalRentPaid => 'Общо платен наем';
	@override String get totalRentDue => 'Общо дължим наем';
	@override String get totalApplication => 'Общо заявления';
	@override String get pendingApplication => 'Висящи заявления';
	@override String get processingApplication => 'Обработващи се заявления';
	@override String get approveApplication => 'Одобрени заявления';
	@override String get rejectApplication => 'Отхвърлени заявления';
	@override String get maintenanceCost => 'Разход за поддръжка';
	@override String get transactionSummary => 'Резюме на транзакциите';
	@override String get maintenanceRequest => 'Заявка за поддръжка';
	@override String get notifications => 'Известия';
	@override String get myProperties => 'Моите имоти';
	@override String get recommendationProperties => 'Препоръчани имоти';
	@override String get laborList => 'Списък с труд';
	@override String get addLabor => 'Добавяне на труд';
	@override String get laborDetails => 'Данни за труда';
	@override String get laborSalary => 'Заплата за труд';
	@override String get editLabor => 'Редактиране на труд';
	@override String get addNewLabor => 'Добавяне на нов труд';
	@override String get enterAmount => 'Въведете сума';
	@override String get maintenanceDetails => 'Данни за поддръжка';
	@override String get laborName => 'Име на труда';
	@override String get comment => 'Коментар';
	@override String get image => 'Изображение';
	@override String get complete => 'Завършено';
	@override String get details => 'Данни';
	@override String get title => 'Заглавие';
	@override String get date => 'Дата';
	@override String get reason => 'Причина';
	@override String get edit => 'Редактиране';
	@override String get property => 'Имот';
	@override String get completeYourProfile => 'Попълнете Вашия профил';
	@override String get profileImage => 'Профилна снимка';
	@override String get imagePickHint => 'Само JPEG и PNG изображения с максимален размер 120x120 пиксела.';
	@override String get invoiceId => 'ID на фактура';
	@override String get depositAmount => 'Сума на депозита';
	@override String get landlordPhone => 'Телефон на наемодателя';
	@override String get rentalAdvance => 'Наем (Авансово)';
	@override String get totalAmount => 'Обща сума';
	@override String get rentAmount => 'Сума на наема';
	@override String get adminCharge => 'Административна такса';
	@override String get editAccount => 'Редактиране на акаунт';
	@override String get addNewAccount => 'Добавяне на нов акаунт';
	@override String get transactionId => 'ID на транзакция';
	@override String get transactionType => 'Тип транзакция';
	@override String get requestDate => 'Дата на заявка';
	@override String get amount => 'Сума';
	@override String get fee => 'Такса';
	@override String get paymentStatus => 'Статус на плащане';
	@override String get generatedTime => 'Генерирано време';
	@override TextSpan systemGeneratedReportHint({required InlineSpan appName}) => TextSpan(children: [
		const TextSpan(text: 'Това е системно генериран доклад от '),
		appName,
	]);
	@override String get withdrawHistory => 'История на тегленията';
	@override String get history => 'История';
	@override String get withdrawAmount => 'Сума за теглене';
	@override String get availableBalance => 'Наличен баланс';
	@override String get withdrawCharge => 'Такса за теглене';
	@override String get paymentMethod => 'Метод на плащане';
	@override String get requestSendSuccess => 'Заявката е изпратена успешно!';
	@override String get paymentReceiptSubmitSuccess => 'Разписката за плащане е изпратена успешно.';
	@override String get refundReason => 'Причина за възстановяване';
	@override String get note => 'Забележка';
	@override String get refundReceiveSuccess => 'Възстановяването е получено успешно.';
	@override String get downloadPaymentReceipt => 'Изтегляне на разписка за плащане';
	@override String get invoice => 'Фактура';
	@override String get selectPropertyToSeeInvoice => 'Изберете имот, за да видите номера на фактурата...';
	@override String get bankAccName => 'Име на банкова сметка';
	@override String get bankName => 'Име на банка';
	@override String get bankAccNum => 'Номер на банкова сметка';
	@override String get thankYou => 'Благодаря Ви!';
	@override String get basicInfo => 'Основна информация';
	@override String get descriptionPricing => 'Описание и ценообразуване';
	@override String get contact => 'Контакт';
	@override String get photos => 'Снимки';
	@override String get successfullySubmitted => 'Успешно изпратено!';
	@override String get editProperty => 'Редактиране на имот';
	@override String get addNewProperty => 'Добавяне на нов имот';
	@override String get propertyManageRequestSuccess => 'Вашата обява е изпратена за преглед.';
	@override String get postAnotherProperty => 'Публикуване на друг имот';
	@override String get browseYourProperty => 'Разглеждане на Вашия имот';
	@override TextSpan stepIndicator({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [
		const TextSpan(text: 'Стъпка '),
		step,
		const TextSpan(text: ' от '),
		totalSteps,
	]);
	@override String get whatWouldYouLikeToPost => 'Какво бихте искали да публикувате?';
	@override String get category => 'Категория';
	@override String get invalidCategory => 'Невалидна категория';
	@override String get unitNumber => 'Номер на единица';
	@override String get sqft => 'кв.фута.';
	@override String get propertySizeMustBeGreaterThan0 => 'Размерът на имота трябва да бъде по-голям от нула';
	@override String get whatAreTheFacility => 'Какви са удобствата?';
	@override String get whatAreTheAmenity => 'Какви са съоръженията?';
	@override String get parkingLot => 'Паркинг';
	@override String get houseType => 'Тип къща';
	@override String get value => 'Стойност';
	@override String get unitLotSize => 'Размер на единица / парцел';
	@override String get landSize => 'Размер на земята';
	@override String get acres => 'акър(и)';
	@override String get roomSize => 'Размер на стая';
	@override String get askTenantPreference => 'Какви са Вашите предпочитания за наемател?';
	@override String get couple => 'Двойка';
	@override String describeTheProperty({required String propertyType}) => 'Опишете ${propertyType}';
	@override String get adTitle => 'Заглавие на обявата';
	@override String get minimumRentalPeriod => 'Минимален период на наемане';
	@override String get whatsappNumber => '${_root.common.whatsapp} Номер';
	@override String get hideOrDisplayEmail => 'Скриване или показване на имейл адрес';
	@override String thankYouForPostingProperty({required String appName}) => 'Благодарим Ви, че публикувахте в ${appName}!';
	@override String get propertyList => 'Списък с имоти';
	@override String get newInviteRent => 'Нова покана за наем';
	@override String get rentAgreement => 'Договор за наем';
	@override String get rentDetails => 'Данни за наем';
	@override TextSpan landlordRentInvitationPendingNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Забележка: '),
		note('Моля, изчакайте наемателят да приеме поканата.'),
	]);
	@override String get rent => 'Наем';
	@override String get editTenant => 'Редактиране на наемател';
	@override String get addNewTenant => 'Добавяне на нов наемател';
	@override String get shareInstallLink => 'Споделяне на връзка за инсталиране';
	@override String get tenantList => 'Списък с наематели';
	@override String get editMaintenanceRequest => 'Редактиране на заявка за поддръжка';
	@override String get addNewMaintenance => 'Добавяне на нова поддръжка';
	@override String get landlordId => 'ID на наемодателя';
	@override TextSpan tenantAgrementUnderReviewNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Забележка '),
		note('Вашият договор се преглежда. Моля, изчакайте, докато наемодателят одобри Вашия наем.'),
	]);
	@override String get editReview => 'Редактиране на отзив';
	@override String get writeAReview => 'Напишете отзив';
	@override String get selectRating => 'Изберете оценка';
	@override String get enterYourOpinion => 'Въведете Вашето мнение';
	@override String get askToEnterReviewMsg => 'Моля, въведете съобщение за отзив';
	@override String get pressBackAgainToExit => 'Натиснете \'назад\' отново, за да излезете.';
	@override String get selectPaymentMethod => 'Изберете метод на плащане';
	@override String get filter => 'Филтър';
	@override String get perMonth => '/1 Месец';
	@override String searchHintWithAppName({required String appName}) => 'Търсете всичко в ${appName}...';
	@override String get propertyInfo => 'Информация за имота';
	@override String get units => 'Единици';
	@override String get depositPeriod => 'Период на депозит';
	@override String get facilitiesList => 'Списък с удобства';
	@override String get facility => 'Удобство';
	@override String get amenity => 'Съоръжение';
	@override String get amenitiesList => 'Списък със съоръжения';
	@override String get addNewFacility => 'Добавяне на ново удобство';
	@override String get editFacility => 'Редактиране на удобство';
	@override String get facilityName => 'Име на удобството';
	@override String get amenityName => 'Име на съоръжението';
	@override String get addNewAmenity => 'Добавяне на ново съоръжение';
	@override String get editAmenity => 'Редактиране на съоръжение';
	@override String get family => 'Семейство';
	@override String get lateFee => 'Такса за закъснение';
	@override String get lateFeeAfterDays => '${_root.common.lateFee} След (дни)';
	@override String propertyPricing({required String propertyType}) => 'Ценообразуване на ${propertyType}';
	@override String get thankYouSoMuchYouHaveJustPublishedYourProperty => 'Благодаря Ви много, току-що публикувахте Вашия имот';
	@override String get titleAndDescription => 'Заглавие и описание';
	@override String get rentPricing => 'Ценообразуване на наема';
	@override String get step => 'Стъпка';
	@override String get of => 'ОТ';
	@override String get pricing => 'Ценообразуване';
	@override String get sameRentForAllUnit => 'Един и същ наем за всички единици';
	@override String get unit => 'единица';
	@override String get pleaseSelectAnUnitFirst => 'Моля, първо изберете единица.';
	@override String get saleAmount => 'Сума за продажба';
	@override String get selectCategory => 'Изберете категория';
	@override String get pleaseSelectACategory => 'Моля, изберете категория';
	@override String get pleaseEnterAdTitle => 'Моля, въведете заглавие на обявата';
	@override String get addCoverPhoto => 'Добавяне на заглавна снимка';
	@override String get findAProperty => 'Намерете имот';
	@override String get categories => 'Категории';
	@override String get recmmendedProperties => 'Препоръчани имоти';
	@override String get recentSearch => 'Скорошно търсене';
	@override String get pleaseEnterYourAccountNumber => 'Моля, въведете номера на Вашия акаунт.';
	@override String get pleaseSelectALanguageToContinue => 'Моля, изберете език, за да продължите.';
	@override String get subscribe => 'Абониране';
	@override String get noFacilitiesFound => 'Няма намерени удобства!';
	@override String get invalidLaborDetailsPleaseTryAgain => 'Невалидни данни за труда, моля, опитайте отново';
	@override String get maintenanceWork => 'Работа по поддръжка';
	@override String get selectLabor => 'Изберете труд';
	@override String get enterMaintenanceCost => 'Въведете разход за поддръжка';
	@override String get pleaseEnterMaintenanceCost => 'Моля, въведете разход за поддръжка';
	@override String get writeComment => 'Напишете коментар';
	@override String get maintenancePending => 'Поддръжка в изчакване';
	@override String get yourEarnings => 'Вашите печалби';
	@override String get totalPaid => 'Общо платено';
	@override String get linkANewBankAccount => 'Свързване на нова банкова сметка';
	@override String get payoutRequest => 'Заявка за изплащане';
}

// Path: exceptions
class _Translations$exceptions$bg implements Translations$exceptions$en {
	_Translations$exceptions$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get somethingWentWrong => 'Нещо се обърка, моля, опитайте отново';
	@override String get noNidPassport => 'Няма предоставено изображение на ЛК/Паспорт.';
	@override String get noRentPropertyFound => 'Няма намерен имот под наем за този наемател.';
	@override String get noPropertyFoundWithKeyWord => 'Няма намерен имот!\nМоля, опитайте с различни ключови думи';
	@override String get noSubscriptionFoundRefreshPage => 'Няма намерен абонаментен план!\nМоля, опреснете страницата и опитайте отново.';
	@override String invalidApiDataRefreshPage({required String dataType}) => 'Невалидна ${dataType} информация! Моля, опреснете страницата и опитайте отново.';
	@override String get invalidDownloadUrl => 'Невалиден URL за изтегляне!';
	@override String failedToSaveFile({required String error}) => 'Неуспешно запазване на файла! ${error}';
	@override String errorOpeningFile({required String error}) => 'Грешка при отваряне на файла! ${error}';
	@override String get noVehicleInfoProvided => 'Няма предоставена информация за превозно средство.';
	@override String get yourApplicationRejected => 'Вашето заявление е отхвърлено';
	@override late final _Translations$exceptions$noApplicationFoundHint$bg noApplicationFoundHint = _Translations$exceptions$noApplicationFoundHint$bg._(_root);
	@override late final _Translations$exceptions$noPropertyFoundHint$bg noPropertyFoundHint = _Translations$exceptions$noPropertyFoundHint$bg._(_root);
	@override String get noImageProvided => 'Няма предоставено изображение';
	@override late final _Translations$exceptions$noStatusMaintenantFound$bg noStatusMaintenantFound = _Translations$exceptions$noStatusMaintenantFound$bg._(_root);
	@override String get noDepositFound => 'Няма намерен гаранционен депозит!\nМоля, можете да видите гаранционните депозити, когато бъдат налични';
	@override String get noRentPaymentFound => 'Няма намерено плащане на наем!\nМоля, можете да видите плащанията на наем, когато бъдат налични';
	@override String get transactionSummaryApiException => 'Неуспешно получаване на резюме на транзакциите.';
	@override String get noWithdrawRequestFound => 'Няма намерена заявка!\nМоля, опитайте да създадете заявка за теглене, за да я видите тук.';
	@override String get withdrawRequestNotApproved => 'Тази заявка за теглене не е одобрена!.';
	@override String get nonZeroError => 'Моля, въведете валидна сума, по-голяма от нула.';
	@override String minAmountError({required String minValue}) => 'Сумата трябва да бъде поне ${minValue}.';
	@override String maxAmountError({required String maxValue}) => 'Сумата не трябва да надвишава ${maxValue}.';
	@override String get selectPaymentMethodHint => 'Моля, първо изберете метод на плащане.';
	@override late final _Translations$exceptions$noStatusRefundReqFound$bg noStatusRefundReqFound = _Translations$exceptions$noStatusRefundReqFound$bg._(_root);
	@override late final _Translations$exceptions$refundRequestHint$bg refundRequestHint = _Translations$exceptions$refundRequestHint$bg._(_root);
	@override String oneToTenRequiredField({required String value}) => 'Моля, изберете броя на ${value}';
	@override String get invalidDateRange => 'Невалиден период от дати.';
	@override String valueMustBeGreaterThanZero({required String value}) => '${value} трябва да бъде по-голямо от нула.';
	@override late final _Translations$exceptions$editProperty$bg editProperty = _Translations$exceptions$editProperty$bg._(_root);
	@override late final _Translations$exceptions$rentInvitation$bg rentInvitation = _Translations$exceptions$rentInvitation$bg._(_root);
	@override String get notenantFoundList => 'Няма наематели!\nМоля, опитайте да добавите наемател, за да го видите тук.';
	@override String get noFeaturesProvided => 'Няма предоставени характеристики.';
	@override String get noNotificationFound => 'Няма налично известие.\nМожете да видите Вашето известие тук, когато бъде налично.';
	@override String get noFacilitiesFound => 'Няма намерени удобства.';
	@override String get noAmenitiesFound => 'Няма намерени съоръжения!';
	@override String get noLaborFound => 'Няма намерен труд\nМоля, опитайте отново по-късно.';
	@override String get areYouSureYouWantToRemoveThisUnit => 'Сигурни ли сте, че искате да премахнете тази единица?';
}

// Path: prompt
class _Translations$prompt$bg implements Translations$prompt$en {
	_Translations$prompt$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$logout$bg logout = _Translations$prompt$logout$bg._(_root);
	@override late final _Translations$prompt$application$bg application = _Translations$prompt$application$bg._(_root);
	@override late final _Translations$prompt$labor$bg labor = _Translations$prompt$labor$bg._(_root);
	@override late final _Translations$prompt$maintenanceRequest$bg maintenanceRequest = _Translations$prompt$maintenanceRequest$bg._(_root);
	@override late final _Translations$prompt$withdrawMethod$bg withdrawMethod = _Translations$prompt$withdrawMethod$bg._(_root);
	@override late final _Translations$prompt$unsavedChanges$bg unsavedChanges = _Translations$prompt$unsavedChanges$bg._(_root);
	@override late final _Translations$prompt$property$bg property = _Translations$prompt$property$bg._(_root);
	@override late final _Translations$prompt$rentInvitation$bg rentInvitation = _Translations$prompt$rentInvitation$bg._(_root);
	@override late final _Translations$prompt$sessionExpired$bg sessionExpired = _Translations$prompt$sessionExpired$bg._(_root);
	@override late final _Translations$prompt$noInternet$bg noInternet = _Translations$prompt$noInternet$bg._(_root);
	@override late final _Translations$prompt$permissionHandler$bg permissionHandler = _Translations$prompt$permissionHandler$bg._(_root);
	@override late final _Translations$prompt$imagePicker$bg imagePicker = _Translations$prompt$imagePicker$bg._(_root);
	@override late final _Translations$prompt$verificationDialog$bg verificationDialog = _Translations$prompt$verificationDialog$bg._(_root);
	@override late final _Translations$prompt$notification$bg notification = _Translations$prompt$notification$bg._(_root);
	@override late final _Translations$prompt$genericDeletePrompt$bg genericDeletePrompt = _Translations$prompt$genericDeletePrompt$bg._(_root);
	@override late final _Translations$prompt$subscriptionModal$bg subscriptionModal = _Translations$prompt$subscriptionModal$bg._(_root);
}

// Path: form
class _Translations$form$bg implements Translations$form$en {
	_Translations$form$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$fullName$bg fullName = _Translations$form$fullName$bg._(_root);
	@override late final _Translations$form$email$bg email = _Translations$form$email$bg._(_root);
	@override late final _Translations$form$password$bg password = _Translations$form$password$bg._(_root);
	@override late final _Translations$form$confirmPassword$bg confirmPassword = _Translations$form$confirmPassword$bg._(_root);
	@override late final _Translations$form$mobileNumber$bg mobileNumber = _Translations$form$mobileNumber$bg._(_root);
	@override late final _Translations$form$address1$bg address1 = _Translations$form$address1$bg._(_root);
	@override late final _Translations$form$address2$bg address2 = _Translations$form$address2$bg._(_root);
	@override late final _Translations$form$postalCode$bg postalCode = _Translations$form$postalCode$bg._(_root);
	@override late final _Translations$form$city$bg city = _Translations$form$city$bg._(_root);
	@override late final _Translations$form$state$bg state = _Translations$form$state$bg._(_root);
	@override late final _Translations$form$country$bg country = _Translations$form$country$bg._(_root);
	@override late final _Translations$form$otp$bg otp = _Translations$form$otp$bg._(_root);
	@override late final _Translations$form$title$bg title = _Translations$form$title$bg._(_root);
	@override late final _Translations$form$date$bg date = _Translations$form$date$bg._(_root);
	@override late final _Translations$form$reason$bg reason = _Translations$form$reason$bg._(_root);
	@override late final _Translations$form$withdrawMethod$bg withdrawMethod = _Translations$form$withdrawMethod$bg._(_root);
	@override late final _Translations$form$fileField$bg fileField = _Translations$form$fileField$bg._(_root);
	@override late final _Translations$form$note$bg note = _Translations$form$note$bg._(_root);
	@override late final _Translations$form$gender$bg gender = _Translations$form$gender$bg._(_root);
	@override late final _Translations$form$anyField$bg anyField = _Translations$form$anyField$bg._(_root);
	@override late final _Translations$form$anyDropdown$bg anyDropdown = _Translations$form$anyDropdown$bg._(_root);
}

// Path: action
class _Translations$action$bg implements Translations$action$en {
	_Translations$action$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get next => 'Напред';
	@override String get getStarted => 'Започни';
	@override String get skip => 'Пропусни';
	@override String get select => 'Избери';
	@override String get save => 'Запази';
	@override String get signIn => 'Вход';
	@override String get signUp => 'Регистрация';
	@override String get kContinue => 'Продължи';
	@override String get clearAll => 'Изчисти всички';
	@override String get cancelRenting => _root.common.cancelRenting;
	@override String get send => 'Изпрати';
	@override String get pay => 'Плати';
	@override String get remove => 'Премахни';
	@override String get goBack => 'Назад';
	@override String get buyNow => 'Купи сега';
	@override String get no => 'Не';
	@override String get open => 'Отвори';
	@override String get addProperty => 'Добави имот';
	@override String get process => 'Обработи';
	@override String get approve => 'Одобри';
	@override String get reject => 'Отхвърли';
	@override String get viewRent => 'Преглед на наем';
	@override String get openNavigationMenu => 'Отвори менюто за навигация';
	@override String get seeAll => 'Виж всички';
	@override String get update => 'Актуализирай';
	@override String get printTransaction => 'Разпечатай транзакция';
	@override String get payoutRequest => 'Заявка за изплащане';
	@override String get addNew => '+ Добави нов';
	@override String get sendRequest => 'Изпрати заявка';
	@override String get print => 'Печат';
	@override String get requestForRefund => 'Заявка за възстановяване';
	@override String get previous => 'Предишна';
	@override String get delete => 'Изтрий';
	@override String get applyProperty => 'Кандидатствай за имот';
	@override String get viewApplication => 'Преглед на заявление';
	@override String get inviteTenant => 'Покани наемател';
	@override String get inviteRent => 'Покани наем';
	@override String get cancel => 'Откажи';
	@override String get accept => 'Приеми';
	@override String get submit => 'Потвърди';
	@override String get yes => 'Да';
	@override String get okay => 'Добре';
	@override String get confirm => 'Потвърди';
	@override String get apply => 'Приложи';
	@override String get reset => 'Нулирай';
	@override String get retry => 'Опитай отново';
	@override String get viewAll => 'Преглед на всички';
	@override String get addMore => 'Добави още';
	@override String get done => 'Готово';
}

// Path: pages
class _Translations$pages$bg implements Translations$pages$en {
	_Translations$pages$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$language$bg language = _Translations$pages$language$bg._(_root);
	@override late final _Translations$pages$onboard$bg onboard = _Translations$pages$onboard$bg._(_root);
	@override late final _Translations$pages$signIn$bg signIn = _Translations$pages$signIn$bg._(_root);
	@override late final _Translations$pages$forgotPassword$bg forgotPassword = _Translations$pages$forgotPassword$bg._(_root);
	@override late final _Translations$pages$otpVerification$bg otpVerification = _Translations$pages$otpVerification$bg._(_root);
	@override late final _Translations$pages$resetPassword$bg resetPassword = _Translations$pages$resetPassword$bg._(_root);
	@override late final _Translations$pages$signUp$bg signUp = _Translations$pages$signUp$bg._(_root);
	@override late final _Translations$pages$welcome$bg welcome = _Translations$pages$welcome$bg._(_root);
	@override late final _Translations$pages$aboutUs$bg aboutUs = _Translations$pages$aboutUs$bg._(_root);
	@override late final _Translations$pages$termsAndConditions$bg termsAndConditions = _Translations$pages$termsAndConditions$bg._(_root);
	@override late final _Translations$pages$notificationList$bg notificationList = _Translations$pages$notificationList$bg._(_root);
	@override late final _Translations$pages$contactUs$bg contactUs = _Translations$pages$contactUs$bg._(_root);
	@override late final _Translations$pages$cancelRenting$bg cancelRenting = _Translations$pages$cancelRenting$bg._(_root);
	@override late final _Translations$pages$invoiceDetails$bg invoiceDetails = _Translations$pages$invoiceDetails$bg._(_root);
	@override late final _Translations$pages$offlinePayment$bg offlinePayment = _Translations$pages$offlinePayment$bg._(_root);
	@override late final _Translations$pages$paymentStatus$bg paymentStatus = _Translations$pages$paymentStatus$bg._(_root);
	@override late final _Translations$pages$propertyDetails$bg propertyDetails = _Translations$pages$propertyDetails$bg._(_root);
	@override late final _Translations$pages$search$bg search = _Translations$pages$search$bg._(_root);
	@override late final _Translations$pages$subscriptionPlan$bg subscriptionPlan = _Translations$pages$subscriptionPlan$bg._(_root);
	@override late final _Translations$pages$landlordMaintenanceReport$bg landlordMaintenanceReport = _Translations$pages$landlordMaintenanceReport$bg._(_root);
}

// Path: enums
class _Translations$enums$bg implements Translations$enums$en {
	_Translations$enums$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override late final _Translations$enums$propertyStatus$bg propertyStatus = _Translations$enums$propertyStatus$bg._(_root);
	@override late final _Translations$enums$propertyType$bg propertyType = _Translations$enums$propertyType$bg._(_root);
	@override late final _Translations$enums$propertyCategory$bg propertyCategory = _Translations$enums$propertyCategory$bg._(_root);
	@override late final _Translations$enums$applicationStatus$bg applicationStatus = _Translations$enums$applicationStatus$bg._(_root);
	@override late final _Translations$enums$myRentStatus$bg myRentStatus = _Translations$enums$myRentStatus$bg._(_root);
	@override late final _Translations$enums$maintenanceStatus$bg maintenanceStatus = _Translations$enums$maintenanceStatus$bg._(_root);
	@override late final _Translations$enums$tenantProfileType$bg tenantProfileType = _Translations$enums$tenantProfileType$bg._(_root);
	@override late final _Translations$enums$tenantType$bg tenantType = _Translations$enums$tenantType$bg._(_root);
	@override late final _Translations$enums$paymentStatus$bg paymentStatus = _Translations$enums$paymentStatus$bg._(_root);
	@override late final _Translations$enums$paymentOptions$bg paymentOptions = _Translations$enums$paymentOptions$bg._(_root);
	@override late final _Translations$enums$paymentType$bg paymentType = _Translations$enums$paymentType$bg._(_root);
	@override late final _Translations$enums$gender$bg gender = _Translations$enums$gender$bg._(_root);
	@override late final _Translations$enums$ecRelation$bg ecRelation = _Translations$enums$ecRelation$bg._(_root);
	@override late final _Translations$enums$vehicleType$bg vehicleType = _Translations$enums$vehicleType$bg._(_root);
	@override late final _Translations$enums$sortBy$bg sortBy = _Translations$enums$sortBy$bg._(_root);
	@override late final _Translations$enums$residentialType$bg residentialType = _Translations$enums$residentialType$bg._(_root);
	@override late final _Translations$enums$floorRange$bg floorRange = _Translations$enums$floorRange$bg._(_root);
	@override late final _Translations$enums$furnishings$bg furnishings = _Translations$enums$furnishings$bg._(_root);
	@override late final _Translations$enums$commercialPropertyType$bg commercialPropertyType = _Translations$enums$commercialPropertyType$bg._(_root);
	@override late final _Translations$enums$landPropertyType$bg landPropertyType = _Translations$enums$landPropertyType$bg._(_root);
	@override late final _Translations$enums$minimumRentalPeriod$bg minimumRentalPeriod = _Translations$enums$minimumRentalPeriod$bg._(_root);
	@override late final _Translations$enums$dropdownDateFilter$bg dropdownDateFilter = _Translations$enums$dropdownDateFilter$bg._(_root);
	@override late final _Translations$enums$bungalowType$bg bungalowType = _Translations$enums$bungalowType$bg._(_root);
}

// Path: common.nomineeMobile
class _Translations$common$nomineeMobile$bg implements Translations$common$nomineeMobile$en {
	_Translations$common$nomineeMobile$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get short => '${_root.common.nominee} Моб. Но.';
	@override String get full => '${_root.common.nominee} ${_root.common.mobileNumber}';
}

// Path: common.vehiclesInfo
class _Translations$common$vehiclesInfo$bg implements Translations$common$vehiclesInfo$en {
	_Translations$common$vehiclesInfo$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get plain => 'Информация за превозните средства';
	@override String get optional => 'Информация за превозните средства (${_root.common.optional})';
}

// Path: common.vehicleRegistrationNo
class _Translations$common$vehicleRegistrationNo$bg implements Translations$common$vehicleRegistrationNo$en {
	_Translations$common$vehicleRegistrationNo$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get normal => 'Регистрационен номер на превозно средство';
	@override String get short => 'Регистрационен номер';
	@override String get alt => 'Номер на табела';
}

// Path: exceptions.noApplicationFoundHint
class _Translations$exceptions$noApplicationFoundHint$bg implements Translations$exceptions$noApplicationFoundHint$en {
	_Translations$exceptions$noApplicationFoundHint$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String template({required String subject}) => 'Няма намерено заявление!\n${subject} ще се покаже тук, когато бъде налично.';
	@override late final _Translations$exceptions$noApplicationFoundHint$subjects$bg subjects = _Translations$exceptions$noApplicationFoundHint$subjects$bg._(_root);
}

// Path: exceptions.noPropertyFoundHint
class _Translations$exceptions$noPropertyFoundHint$bg implements Translations$exceptions$noPropertyFoundHint$en {
	_Translations$exceptions$noPropertyFoundHint$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get landlordHome => 'Няма намерен имот!\nМоля, опитайте да добавите имот, за да го видите тук.';
	@override String get tenantRecommended => 'Няма намерени препоръчани имоти\nМоля, опитайте отново по-късно.';
	@override String get tenantAllProperty => 'Имоти не са налични\nМоля, опитайте отново по-късно.';
}

// Path: exceptions.noStatusMaintenantFound
class _Translations$exceptions$noStatusMaintenantFound$bg implements Translations$exceptions$noStatusMaintenantFound$en {
	_Translations$exceptions$noStatusMaintenantFound$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Няма намерена ${status} поддръжка.';
	@override String get tenant => 'Няма намерена поддръжка! Можете да създадете заявка за поддръжка, за да я видите тук.';
}

// Path: exceptions.noStatusRefundReqFound
class _Translations$exceptions$noStatusRefundReqFound$bg implements Translations$exceptions$noStatusRefundReqFound$en {
	_Translations$exceptions$noStatusRefundReqFound$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Няма намерена ${status} заявка за възстановяване!\nМожете да видите заявките за възстановяване тук, когато бъдат налични.';
	@override String get tenant => 'Няма намерена заявка за възстановяване!\nМожете да създадете заявка за възстановяване, за да я видите тук.';
}

// Path: exceptions.refundRequestHint
class _Translations$exceptions$refundRequestHint$bg implements Translations$exceptions$refundRequestHint$en {
	_Translations$exceptions$refundRequestHint$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get inTenantList => 'Наемателят ще одобри възстановяването, когато получи парите обратно';
	@override String get tenantReqSuccess => 'Ще прегледаме заявката за възстановяване и ще я одобрим в рамките на 24 часа.';
}

// Path: exceptions.editProperty
class _Translations$exceptions$editProperty$bg implements Translations$exceptions$editProperty$en {
	_Translations$exceptions$editProperty$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get rentalChange => 'Имотът под наем се променя. Това трябва да бъде валидно (в сила) само за плащането на наема през следващия месец.';
	@override String get deleteOnRent => 'Вашият имот вече е нает от наемател. Не може да бъде изтрит, докато не премахнете наемателя първо';
	@override String get alreayRented => 'Този имот вече е нает. Моля, опитайте отново по-късно.\nИли можете да се свържете с наемодателя за повече информация.';
}

// Path: exceptions.rentInvitation
class _Translations$exceptions$rentInvitation$bg implements Translations$exceptions$rentInvitation$en {
	_Translations$exceptions$rentInvitation$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get landlordNoRentInvitation => 'Няма намерена покана за наем!\nМоля, опитайте да създадете покана за наем, за да я видите тук.';
	@override String get tenantNoRentInvitation => 'Няма намерена покана за наем!\nМожете да видите покана за наем тук, когато бъде налично.';
}

// Path: prompt.logout
class _Translations$prompt$logout$bg implements Translations$prompt$logout$en {
	_Translations$prompt$logout$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => _root.common.logout;
	@override String get message => 'Сигурни ли сте, че искате да излезете?';
}

// Path: prompt.application
class _Translations$prompt$application$bg implements Translations$prompt$application$en {
	_Translations$prompt$application$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Защо отхвърляте това заявление?';
	@override late final _Translations$prompt$application$applicationSent$bg applicationSent = _Translations$prompt$application$applicationSent$bg._(_root);
}

// Path: prompt.labor
class _Translations$prompt$labor$bg implements Translations$prompt$labor$en {
	_Translations$prompt$labor$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$labor$delete$bg delete = _Translations$prompt$labor$delete$bg._(_root);
}

// Path: prompt.maintenanceRequest
class _Translations$prompt$maintenanceRequest$bg implements Translations$prompt$maintenanceRequest$en {
	_Translations$prompt$maintenanceRequest$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Защо тази заявка се отхвърля?';
	@override String get processTitle => 'Сигурни ли сте, че обработвате тази заявка за поддръжка?';
	@override String get completeTitle => 'Работата завършена ли е?';
}

// Path: prompt.withdrawMethod
class _Translations$prompt$withdrawMethod$bg implements Translations$prompt$withdrawMethod$en {
	_Translations$prompt$withdrawMethod$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get deleteTitle => 'Изтриване на метод за теглене?';
	@override String get deleteDescription => 'Сигурни ли сте, че искате да изтриете този метод за теглене?';
}

// Path: prompt.unsavedChanges
class _Translations$prompt$unsavedChanges$bg implements Translations$prompt$unsavedChanges$en {
	_Translations$prompt$unsavedChanges$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сигурни ли сте, че искате да се върнете назад?';
	@override String get message => 'Променените полета няма да бъдат запазени!';
}

// Path: prompt.property
class _Translations$prompt$property$bg implements Translations$prompt$property$en {
	_Translations$prompt$property$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$property$delete$bg delete = _Translations$prompt$property$delete$bg._(_root);
}

// Path: prompt.rentInvitation
class _Translations$prompt$rentInvitation$bg implements Translations$prompt$rentInvitation$en {
	_Translations$prompt$rentInvitation$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$rentInvitation$landlordApprove$bg landlordApprove = _Translations$prompt$rentInvitation$landlordApprove$bg._(_root);
	@override late final _Translations$prompt$rentInvitation$tenantAccept$bg tenantAccept = _Translations$prompt$rentInvitation$tenantAccept$bg._(_root);
}

// Path: prompt.sessionExpired
class _Translations$prompt$sessionExpired$bg implements Translations$prompt$sessionExpired$en {
	_Translations$prompt$sessionExpired$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сесията е изтекла';
	@override String get message => 'Вашата сесия е изтекла. Моля, влезте отново';
	@override String get action => 'Вход';
}

// Path: prompt.noInternet
class _Translations$prompt$noInternet$bg implements Translations$prompt$noInternet$en {
	_Translations$prompt$noInternet$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Няма интернет връзка';
	@override String get message => 'Моля, проверете Вашата Wi-Fi мобилна мрежова връзка и опитайте отново';
	@override String get action => 'Опитайте отново';
}

// Path: prompt.permissionHandler
class _Translations$prompt$permissionHandler$bg implements Translations$prompt$permissionHandler$en {
	_Translations$prompt$permissionHandler$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Изисква се разрешение!';
	@override String get message => 'Трябва да предоставите разрешения в настройките на приложението. Искате ли да отворите настройките сега?';
}

// Path: prompt.imagePicker
class _Translations$prompt$imagePicker$bg implements Translations$prompt$imagePicker$en {
	_Translations$prompt$imagePicker$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Изберете опция';
	@override String get gallery => 'Галерия';
	@override String get camera => 'Камера';
}

// Path: prompt.verificationDialog
class _Translations$prompt$verificationDialog$bg implements Translations$prompt$verificationDialog$en {
	_Translations$prompt$verificationDialog$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Потвърдете Вашия имейл';
	@override String get message => 'Изпратихме имейл с код за потвърждение';
	@override String messageWithEmail({required String? email}) => '${_root.prompt.verificationDialog.message} до ${email}';
}

// Path: prompt.notification
class _Translations$prompt$notification$bg implements Translations$prompt$notification$en {
	_Translations$prompt$notification$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get clearTitle => 'Изчистване на известията?';
	@override String get clearMessage => 'Сигурни ли сте, че искате да изчистите всички известия?';
}

// Path: prompt.genericDeletePrompt
class _Translations$prompt$genericDeletePrompt$bg implements Translations$prompt$genericDeletePrompt$en {
	_Translations$prompt$genericDeletePrompt$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String title({required String item}) => 'Искате ли да изтриете този(а) ${item}';
}

// Path: prompt.subscriptionModal
class _Translations$prompt$subscriptionModal$bg implements Translations$prompt$subscriptionModal$en {
	_Translations$prompt$subscriptionModal$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Абонаментът е изтекъл!';
	@override String get message => 'Моля, абонирайте се, за да продължите.';
}

// Path: form.fullName
class _Translations$form$fullName$bg implements Translations$form$fullName$en {
	_Translations$form$fullName$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.fullName;
	@override String get hint => 'Въведете ${_root.common.fullName}';
	@override late final _Translations$form$fullName$errors$bg errors = _Translations$form$fullName$errors$bg._(_root);
}

// Path: form.email
class _Translations$form$email$bg implements Translations$form$email$en {
	_Translations$form$email$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.email;
	@override String get hint => 'Въведете Вашия ${_root.common.email}';
	@override late final _Translations$form$email$errors$bg errors = _Translations$form$email$errors$bg._(_root);
}

// Path: form.password
class _Translations$form$password$bg implements Translations$form$password$en {
	_Translations$form$password$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.password;
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$password$errors$bg errors = _Translations$form$password$errors$bg._(_root);
}

// Path: form.confirmPassword
class _Translations$form$confirmPassword$bg implements Translations$form$confirmPassword$en {
	_Translations$form$confirmPassword$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get label => 'Потвърдете ${_root.common.password}';
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$confirmPassword$errors$bg errors = _Translations$form$confirmPassword$errors$bg._(_root);
}

// Path: form.mobileNumber
class _Translations$form$mobileNumber$bg implements Translations$form$mobileNumber$en {
	_Translations$form$mobileNumber$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.mobileNumber;
	@override String get hint => '(+60) 555-0123';
	@override late final _Translations$form$mobileNumber$errors$bg errors = _Translations$form$mobileNumber$errors$bg._(_root);
}

// Path: form.address1
class _Translations$form$address1$bg implements Translations$form$address1$en {
	_Translations$form$address1$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 1';
	@override String get hint => 'Номер на къща и име на улица';
	@override late final _Translations$form$address1$errors$bg errors = _Translations$form$address1$errors$bg._(_root);
}

// Path: form.address2
class _Translations$form$address2$bg implements Translations$form$address2$en {
	_Translations$form$address2$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 2';
	@override String get hint => 'Апартамент, апартамент, единица и т.н.';
	@override late final _Translations$form$address2$errors$bg errors = _Translations$form$address2$errors$bg._(_root);
}

// Path: form.postalCode
class _Translations$form$postalCode$bg implements Translations$form$postalCode$en {
	_Translations$form$postalCode$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.postalCode;
	@override String get hint => 'Въведете ${_root.common.postalCode}';
	@override late final _Translations$form$postalCode$errors$bg errors = _Translations$form$postalCode$errors$bg._(_root);
}

// Path: form.city
class _Translations$form$city$bg implements Translations$form$city$en {
	_Translations$form$city$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.city;
	@override String get hint => 'Въведете ${_root.common.city} име.';
	@override late final _Translations$form$city$errors$bg errors = _Translations$form$city$errors$bg._(_root);
}

// Path: form.state
class _Translations$form$state$bg implements Translations$form$state$en {
	_Translations$form$state$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.state;
	@override String get hint => 'Въведете ${_root.common.state} име.';
	@override late final _Translations$form$state$errors$bg errors = _Translations$form$state$errors$bg._(_root);
}

// Path: form.country
class _Translations$form$country$bg implements Translations$form$country$en {
	_Translations$form$country$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.country;
	@override String get hint => 'Изберете ${_root.common.country}.';
	@override late final _Translations$form$country$errors$bg errors = _Translations$form$country$errors$bg._(_root);
}

// Path: form.otp
class _Translations$form$otp$bg implements Translations$form$otp$en {
	_Translations$form$otp$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$otp$errors$bg errors = _Translations$form$otp$errors$bg._(_root);
}

// Path: form.title
class _Translations$form$title$bg implements Translations$form$title$en {
	_Translations$form$title$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get label => 'Заглавие';
	@override String get hint => 'Въведете заглавие';
	@override late final _Translations$form$title$errors$bg errors = _Translations$form$title$errors$bg._(_root);
}

// Path: form.date
class _Translations$form$date$bg implements Translations$form$date$en {
	_Translations$form$date$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Изберете ${_root.form.date.label(label: label)}';
	@override late final _Translations$form$date$errors$bg errors = _Translations$form$date$errors$bg._(_root);
}

// Path: form.reason
class _Translations$form$reason$bg implements Translations$form$reason$en {
	_Translations$form$reason$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get label => 'Причина';
	@override String get hint => 'Въведете причина';
	@override late final _Translations$form$reason$errors$bg errors = _Translations$form$reason$errors$bg._(_root);
}

// Path: form.withdrawMethod
class _Translations$form$withdrawMethod$bg implements Translations$form$withdrawMethod$en {
	_Translations$form$withdrawMethod$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.withdrawMethod;
	@override String get hint => 'Изберете ${_root.common.withdrawMethod}';
	@override late final _Translations$form$withdrawMethod$errors$bg errors = _Translations$form$withdrawMethod$errors$bg._(_root);
}

// Path: form.fileField
class _Translations$form$fileField$bg implements Translations$form$fileField$en {
	_Translations$form$fileField$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Качване на ${label}';
	@override late final _Translations$form$fileField$errors$bg errors = _Translations$form$fileField$errors$bg._(_root);
}

// Path: form.note
class _Translations$form$note$bg implements Translations$form$note$en {
	_Translations$form$note$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String label({required String note}) => '${note}';
	@override String hint({required String note}) => 'Въведете ${_root.form.note.label(note: note)}';
	@override late final _Translations$form$note$errors$bg errors = _Translations$form$note$errors$bg._(_root);
}

// Path: form.gender
class _Translations$form$gender$bg implements Translations$form$gender$en {
	_Translations$form$gender$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.gender;
	@override String get hint => 'Изберете ${_root.common.gender}';
	@override late final _Translations$form$gender$errors$bg errors = _Translations$form$gender$errors$bg._(_root);
}

// Path: form.anyField
class _Translations$form$anyField$bg implements Translations$form$anyField$en {
	_Translations$form$anyField$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Въведете ${_root.form.anyField.label(label: label)}';
	@override late final _Translations$form$anyField$errors$bg errors = _Translations$form$anyField$errors$bg._(_root);
}

// Path: form.anyDropdown
class _Translations$form$anyDropdown$bg implements Translations$form$anyDropdown$en {
	_Translations$form$anyDropdown$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Изберете ${_root.form.anyDropdown.label(label: label)}';
	@override late final _Translations$form$anyDropdown$errors$bg errors = _Translations$form$anyDropdown$errors$bg._(_root);
}

// Path: pages.language
class _Translations$pages$language$bg implements Translations$pages$language$en {
	_Translations$pages$language$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => '${_root.action.select} ${_root.common.language}';
}

// Path: pages.onboard
class _Translations$pages$onboard$bg implements Translations$pages$onboard$en {
	_Translations$pages$onboard$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$bg onboardData = _Translations$pages$onboard$onboardData$bg._(_root);
}

// Path: pages.signIn
class _Translations$pages$signIn$bg implements Translations$pages$signIn$en {
	_Translations$pages$signIn$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Добре дошли отново';
	@override String get subtitle => 'Влезте сега, за да започнете едно невероятно пътешествие.';
	@override late final _Translations$pages$signIn$extra$bg extra = _Translations$pages$signIn$extra$bg._(_root);
}

// Path: pages.forgotPassword
class _Translations$pages$forgotPassword$bg implements Translations$pages$forgotPassword$en {
	_Translations$pages$forgotPassword$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Забравена парола';
	@override String get subtitle => 'Въведете Вашия имейл адрес, за да възстановите паролата си.';
}

// Path: pages.otpVerification
class _Translations$pages$otpVerification$bg implements Translations$pages$otpVerification$en {
	_Translations$pages$otpVerification$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Потвърждение';
	@override String subtitle({required String email}) => 'Изпратен е 6-цифрен ПИН на Вашия имейл адрес. ${email}';
	@override late final _Translations$pages$otpVerification$extra$bg extra = _Translations$pages$otpVerification$extra$bg._(_root);
}

// Path: pages.resetPassword
class _Translations$pages$resetPassword$bg implements Translations$pages$resetPassword$en {
	_Translations$pages$resetPassword$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Нулиране на парола';
	@override String get subtitle => 'Нулирайте паролата си за възстановяване и влезте в профила си';
	@override late final _Translations$pages$resetPassword$extra$bg extra = _Translations$pages$resetPassword$extra$bg._(_root);
}

// Path: pages.signUp
class _Translations$pages$signUp$bg implements Translations$pages$signUp$en {
	_Translations$pages$signUp$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Създайте профил';
	@override String get subtitle => 'Регистрирайте се сега, за да започнете едно невероятно пътешествие';
	@override late final _Translations$pages$signUp$extra$bg extra = _Translations$pages$signUp$extra$bg._(_root);
}

// Path: pages.welcome
class _Translations$pages$welcome$bg implements Translations$pages$welcome$en {
	_Translations$pages$welcome$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Кой сте Вие?';
	@override String get subtitle => 'Моля, изберете опцията по-долу.';
	@override late final _Translations$pages$welcome$extra$bg extra = _Translations$pages$welcome$extra$bg._(_root);
}

// Path: pages.aboutUs
class _Translations$pages$aboutUs$bg implements Translations$pages$aboutUs$en {
	_Translations$pages$aboutUs$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.aboutUs;
}

// Path: pages.termsAndConditions
class _Translations$pages$termsAndConditions$bg implements Translations$pages$termsAndConditions$en {
	_Translations$pages$termsAndConditions$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.termsAndConditions;
}

// Path: pages.notificationList
class _Translations$pages$notificationList$bg implements Translations$pages$notificationList$en {
	_Translations$pages$notificationList$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Известия';
}

// Path: pages.contactUs
class _Translations$pages$contactUs$bg implements Translations$pages$contactUs$en {
	_Translations$pages$contactUs$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.contactUs;
	@override late final _Translations$pages$contactUs$extra$bg extra = _Translations$pages$contactUs$extra$bg._(_root);
}

// Path: pages.cancelRenting
class _Translations$pages$cancelRenting$bg implements Translations$pages$cancelRenting$en {
	_Translations$pages$cancelRenting$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.cancelRenting;
	@override String get title => 'Защо ${_root.common.cancelRenting}?';
	@override late final _Translations$pages$cancelRenting$form$bg form = _Translations$pages$cancelRenting$form$bg._(_root);
}

// Path: pages.invoiceDetails
class _Translations$pages$invoiceDetails$bg implements Translations$pages$invoiceDetails$en {
	_Translations$pages$invoiceDetails$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.viewDetails;
}

// Path: pages.offlinePayment
class _Translations$pages$offlinePayment$bg implements Translations$pages$offlinePayment$en {
	_Translations$pages$offlinePayment$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Офлайн плащане';
	@override late final _Translations$pages$offlinePayment$form$bg form = _Translations$pages$offlinePayment$form$bg._(_root);
	@override late final _Translations$pages$offlinePayment$extra$bg extra = _Translations$pages$offlinePayment$extra$bg._(_root);
}

// Path: pages.paymentStatus
class _Translations$pages$paymentStatus$bg implements Translations$pages$paymentStatus$en {
	_Translations$pages$paymentStatus$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$paymentStatus$success$bg success = _Translations$pages$paymentStatus$success$bg._(_root);
	@override late final _Translations$pages$paymentStatus$fail$bg fail = _Translations$pages$paymentStatus$fail$bg._(_root);
}

// Path: pages.propertyDetails
class _Translations$pages$propertyDetails$bg implements Translations$pages$propertyDetails$en {
	_Translations$pages$propertyDetails$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$propertyDetails$extra$bg extra = _Translations$pages$propertyDetails$extra$bg._(_root);
}

// Path: pages.search
class _Translations$pages$search$bg implements Translations$pages$search$en {
	_Translations$pages$search$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Търсене';
	@override late final _Translations$pages$search$extra$bg extra = _Translations$pages$search$extra$bg._(_root);
}

// Path: pages.subscriptionPlan
class _Translations$pages$subscriptionPlan$bg implements Translations$pages$subscriptionPlan$en {
	_Translations$pages$subscriptionPlan$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Изберете Вашия план';
	@override late final _Translations$pages$subscriptionPlan$extra$bg extra = _Translations$pages$subscriptionPlan$extra$bg._(_root);
}

// Path: pages.landlordMaintenanceReport
class _Translations$pages$landlordMaintenanceReport$bg implements Translations$pages$landlordMaintenanceReport$en {
	_Translations$pages$landlordMaintenanceReport$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override TextSpan totalMaintenanceCost({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Обща цена за поддръжка: '),
		amount,
	]);
	@override String get maintenancePending => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}';
	@override String get maintenanceProcessing => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}';
	@override String get maintenanceCompleted => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}';
	@override String get maintenanceRejected => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}';
}

// Path: enums.propertyStatus
class _Translations$enums$propertyStatus$bg implements Translations$enums$propertyStatus$en {
	_Translations$enums$propertyStatus$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get allProperty => 'Всички имоти';
	@override String get pending => 'В процес';
	@override String get active => 'Активен';
	@override String get inactive => 'Неактивен';
	@override String get rejected => 'Отхвърлен';
}

// Path: enums.propertyType
class _Translations$enums$propertyType$bg implements Translations$enums$propertyType$en {
	_Translations$enums$propertyType$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get rent => 'Наем';
	@override String get sale => 'Продажба';
}

// Path: enums.propertyCategory
class _Translations$enums$propertyCategory$bg implements Translations$enums$propertyCategory$en {
	_Translations$enums$propertyCategory$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get apartment => 'Апартамент';
	@override String get house => 'Къща';
	@override String get commercial => 'Търговски';
	@override String get land => 'Земя';
	@override String get room => 'Стая';
	@override String get unitOrFlat => 'Единица / Апартамент';
	@override String get bungalow => 'Бунгало';
	@override String get plot => 'Парцел';
}

// Path: enums.applicationStatus
class _Translations$enums$applicationStatus$bg implements Translations$enums$applicationStatus$en {
	_Translations$enums$applicationStatus$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get all => 'Всички';
	@override String get pending => 'В процес';
	@override String get processing => 'Обработва се';
	@override String get approved => 'Одобрен';
	@override String get rejected => 'Отхвърлен';
}

// Path: enums.myRentStatus
class _Translations$enums$myRentStatus$bg implements Translations$enums$myRentStatus$en {
	_Translations$enums$myRentStatus$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get pending => 'В процес';
	@override String get processing => 'Обработва се';
	@override String get active => 'Активен';
	@override String get expired => 'Изтекъл';
	@override String get cancelled => 'Отменен';
}

// Path: enums.maintenanceStatus
class _Translations$enums$maintenanceStatus$bg implements Translations$enums$maintenanceStatus$en {
	_Translations$enums$maintenanceStatus$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get pending => 'В процес';
	@override String get processing => 'Обработва се';
	@override String get rejected => 'Отхвърлен';
	@override String get completed => 'Завършен';
}

// Path: enums.tenantProfileType
class _Translations$enums$tenantProfileType$bg implements Translations$enums$tenantProfileType$en {
	_Translations$enums$tenantProfileType$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get privateIndividual => 'Частно лице (Индивидуално)';
	@override String get company => 'Компания';
}

// Path: enums.tenantType
class _Translations$enums$tenantType$bg implements Translations$enums$tenantType$en {
	_Translations$enums$tenantType$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get newTenant => 'Нов наемател';
	@override String get activeTenant => 'Активен наемател';
	@override String get expiredTenant => 'Изтекъл наемател';
}

// Path: enums.paymentStatus
class _Translations$enums$paymentStatus$bg implements Translations$enums$paymentStatus$en {
	_Translations$enums$paymentStatus$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get all => 'Всички';
	@override String get pending => 'В процес';
	@override String get paid => 'Платен';
	@override String get unpaid => 'Неплатен';
	@override String get rejected => 'Отхвърлен';
	@override String get refund => 'Възстановяване';
}

// Path: enums.paymentOptions
class _Translations$enums$paymentOptions$bg implements Translations$enums$paymentOptions$en {
	_Translations$enums$paymentOptions$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get onlinePayment => 'Онлайн плащане';
	@override String get offlinePayment => 'Офлайн плащане';
}

// Path: enums.paymentType
class _Translations$enums$paymentType$bg implements Translations$enums$paymentType$en {
	_Translations$enums$paymentType$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get securityDeposit => 'Гаранционен депозит';
	@override String get rentPayment => 'Плащане на наем';
	@override String get subscription => 'Абонамент';
}

// Path: enums.gender
class _Translations$enums$gender$bg implements Translations$enums$gender$en {
	_Translations$enums$gender$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get male => 'Мъж';
	@override String get female => 'Жена';
	@override String get other => 'Друг';
}

// Path: enums.ecRelation
class _Translations$enums$ecRelation$bg implements Translations$enums$ecRelation$en {
	_Translations$enums$ecRelation$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get wife => 'Съпруга';
	@override String get parent => 'Родител';
	@override String get friend => 'Приятел';
	@override String get brother => 'Брат';
	@override String get sister => 'Сестра';
	@override String get child => 'Дете';
}

// Path: enums.vehicleType
class _Translations$enums$vehicleType$bg implements Translations$enums$vehicleType$en {
	_Translations$enums$vehicleType$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get car => 'Автомобил';
	@override String get motorcycles => 'Мотоциклети';
	@override String get lorry => 'Камион';
}

// Path: enums.sortBy
class _Translations$enums$sortBy$bg implements Translations$enums$sortBy$en {
	_Translations$enums$sortBy$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get lowToHigh => 'От ниско към високо';
	@override String get highToLow => 'От високо към ниско';
}

// Path: enums.residentialType
class _Translations$enums$residentialType$bg implements Translations$enums$residentialType$en {
	_Translations$enums$residentialType$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get flat => 'Апартамент (флат)';
	@override String get apartment => 'Апартамент';
	@override String get condominium => 'Етажна собственост';
	@override String get serviceResidence => 'Сервизен апартамент';
	@override String get studio => 'Студио';
	@override String get duplex => 'Двуетажен';
	@override String get townhouseCondo => 'Таунхаус етажна собственост';
	@override String get condo => 'Етажна собственост / Сервизен апартамент / Пентхаус';
	@override String get house => 'Къщи';
	@override String get shoplot => 'Търговски обект';
	@override String get sharing => 'Споделяне на къща / Апартамент';
	@override String get others => 'Други';
}

// Path: enums.floorRange
class _Translations$enums$floorRange$bg implements Translations$enums$floorRange$en {
	_Translations$enums$floorRange$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get high => 'Висок';
	@override String get medium => 'Среден';
	@override String get low => 'Нисък';
}

// Path: enums.furnishings
class _Translations$enums$furnishings$bg implements Translations$enums$furnishings$en {
	_Translations$enums$furnishings$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get fullyFurnished => 'Напълно обзаведен';
	@override String get partiallyFurnished => 'Частично обзаведен';
	@override String get notFurnished => 'Необзаведен';
}

// Path: enums.commercialPropertyType
class _Translations$enums$commercialPropertyType$bg implements Translations$enums$commercialPropertyType$en {
	_Translations$enums$commercialPropertyType$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get officeSpace => 'Офис площ';
	@override String get retailSpace => 'Търговска площ';
	@override String get shopLot => 'Търговски обект';
	@override String get warehouseFactory => 'Склад / Фабрика';
	@override String get hotelResort => 'Хотел / Курорт';
	@override String get sofo => 'Софо (SOFO)';
	@override String get soho => 'Сохо (SOHO)';
	@override String get sovo => 'Сово (SOVO)';
	@override String get others => 'Други';
}

// Path: enums.landPropertyType
class _Translations$enums$landPropertyType$bg implements Translations$enums$landPropertyType$en {
	_Translations$enums$landPropertyType$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get residential => 'Жилищен';
	@override String get industrial => 'Индустриален';
	@override String get agricultural => 'Земеделски';
	@override String get commercial => 'Търговски';
	@override String get mixedDevelopment => 'Смесено развитие';
	@override String get others => 'Други';
}

// Path: enums.minimumRentalPeriod
class _Translations$enums$minimumRentalPeriod$bg implements Translations$enums$minimumRentalPeriod$en {
	_Translations$enums$minimumRentalPeriod$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get sixMonths => '6 Месеца';
	@override String get oneYear => '1 Година';
	@override String get oneAndHalfYears => '1.5 Години';
	@override String get twoYears => '2 Години';
	@override String get twoAndHalfYears => '2.5 Години';
}

// Path: enums.dropdownDateFilter
class _Translations$enums$dropdownDateFilter$bg implements Translations$enums$dropdownDateFilter$en {
	_Translations$enums$dropdownDateFilter$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get daily => 'Дневен';
	@override String get weekly => 'Седмичен';
	@override String get monthly => 'Месечен';
	@override String get yearly => 'Годишен';
	@override String get custom => 'Персонализиран';
}

// Path: enums.bungalowType
class _Translations$enums$bungalowType$bg implements Translations$enums$bungalowType$en {
	_Translations$enums$bungalowType$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get modern => 'Модерен';
	@override String get cottage => 'Вила';
	@override String get luxury => 'Луксозен';
	@override String get ecoSmart => 'Еко / Интелигентен';
	@override String get beachSide => 'Крайбрежен';
	@override String get others => 'Други';
}

// Path: exceptions.noApplicationFoundHint.subjects
class _Translations$exceptions$noApplicationFoundHint$subjects$bg implements Translations$exceptions$noApplicationFoundHint$subjects$en {
	_Translations$exceptions$noApplicationFoundHint$subjects$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get tenant => 'Вашето заявление';
	@override String get landlord => 'Заявление на наемателя';
}

// Path: prompt.application.applicationSent
class _Translations$prompt$application$applicationSent$bg implements Translations$prompt$application$applicationSent$en {
	_Translations$prompt$application$applicationSent$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get successfully => 'Заявлението е изпратено успешно!';
	@override String get sucessDescription => 'Можете да видите това заявление във Вашия списък със заявления';
}

// Path: prompt.labor.delete
class _Translations$prompt$labor$delete$bg implements Translations$prompt$labor$delete$en {
	_Translations$prompt$labor$delete$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Изтриване на труд?';
	@override String get description => 'Сигурни ли сте, че искате да изтриете този труд?';
}

// Path: prompt.property.delete
class _Translations$prompt$property$delete$bg implements Translations$prompt$property$delete$en {
	_Translations$prompt$property$delete$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Изтриване на имот?';
	@override String get message => 'Сигурни ли сте, че искате да изтриете този имот?';
}

// Path: prompt.rentInvitation.landlordApprove
class _Translations$prompt$rentInvitation$landlordApprove$bg implements Translations$prompt$rentInvitation$landlordApprove$en {
	_Translations$prompt$rentInvitation$landlordApprove$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сигурни ли сте, че искате да одобрите този наем?';
	@override String get description => 'Уверете се, че сте прегледали договора, подписан от наемателя.';
}

// Path: prompt.rentInvitation.tenantAccept
class _Translations$prompt$rentInvitation$tenantAccept$bg implements Translations$prompt$rentInvitation$tenantAccept$en {
	_Translations$prompt$rentInvitation$tenantAccept$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сигурни ли сте, че искате да приемете тази покана?';
	@override String get description => 'Уверете се, че сте изтеглили PDF файла на договора!';
}

// Path: form.fullName.errors
class _Translations$form$fullName$errors$bg implements Translations$form$fullName$errors$en {
	_Translations$form$fullName$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get required => 'Моля, въведете Вашия ${_root.common.fullName}';
}

// Path: form.email.errors
class _Translations$form$email$errors$bg implements Translations$form$email$errors$en {
	_Translations$form$email$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get required => 'Моля, въведете Вашия ${_root.common.email} адрес';
	@override String get invalid => '⦸ Невалиден имейл, моля, опитайте отново';
}

// Path: form.password.errors
class _Translations$form$password$errors$bg implements Translations$form$password$errors$en {
	_Translations$form$password$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get required => 'Моля, въведете Вашата ${_root.common.password}';
	@override String minLength({required Object count}) => 'Паролата трябва да бъде поне ${count} знака!';
}

// Path: form.confirmPassword.errors
class _Translations$form$confirmPassword$errors$bg implements Translations$form$confirmPassword$errors$en {
	_Translations$form$confirmPassword$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get required => 'Моля, въведете Вашата ${_root.common.password}';
	@override String get notMatched => 'Потвърждението на паролата не съвпада!';
}

// Path: form.mobileNumber.errors
class _Translations$form$mobileNumber$errors$bg implements Translations$form$mobileNumber$errors$en {
	_Translations$form$mobileNumber$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get required => 'Моля, въведете Вашия ${_root.common.mobileNumber}';
}

// Path: form.address1.errors
class _Translations$form$address1$errors$bg implements Translations$form$address1$errors$en {
	_Translations$form$address1$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get required => 'Моля, въведете Вашия ${_root.form.address1.label}';
}

// Path: form.address2.errors
class _Translations$form$address2$errors$bg implements Translations$form$address2$errors$en {
	_Translations$form$address2$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get required => 'Моля, въведете Вашия ${_root.form.address2.label}';
}

// Path: form.postalCode.errors
class _Translations$form$postalCode$errors$bg implements Translations$form$postalCode$errors$en {
	_Translations$form$postalCode$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get required => 'Моля, въведете Вашия ${_root.common.postalCode}';
}

// Path: form.city.errors
class _Translations$form$city$errors$bg implements Translations$form$city$errors$en {
	_Translations$form$city$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get required => 'Моля, въведете Вашия ${_root.common.city} име.';
}

// Path: form.state.errors
class _Translations$form$state$errors$bg implements Translations$form$state$errors$en {
	_Translations$form$state$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get required => 'Моля, въведете Вашия ${_root.common.state} име.';
}

// Path: form.country.errors
class _Translations$form$country$errors$bg implements Translations$form$country$errors$en {
	_Translations$form$country$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get required => 'Моля, изберете Вашата ${_root.common.country}';
}

// Path: form.otp.errors
class _Translations$form$otp$errors$bg implements Translations$form$otp$errors$en {
	_Translations$form$otp$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get required => 'Моля, въведете еднократната парола (OTP).';
	@override String get invalid => 'Моля, въведете правилната еднократна парола (OTP).';
}

// Path: form.title.errors
class _Translations$form$title$errors$bg implements Translations$form$title$errors$en {
	_Translations$form$title$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get required => 'Моля, въведете заглавие';
}

// Path: form.date.errors
class _Translations$form$date$errors$bg implements Translations$form$date$errors$en {
	_Translations$form$date$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Моля, изберете ${_root.form.date.label(label: label)}';
}

// Path: form.reason.errors
class _Translations$form$reason$errors$bg implements Translations$form$reason$errors$en {
	_Translations$form$reason$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get required => 'Моля, въведете причина';
}

// Path: form.withdrawMethod.errors
class _Translations$form$withdrawMethod$errors$bg implements Translations$form$withdrawMethod$errors$en {
	_Translations$form$withdrawMethod$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get required => 'Моля, изберете ${_root.common.withdrawMethod}';
}

// Path: form.fileField.errors
class _Translations$form$fileField$errors$bg implements Translations$form$fileField$errors$en {
	_Translations$form$fileField$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Моля, изберете ${label}';
}

// Path: form.note.errors
class _Translations$form$note$errors$bg implements Translations$form$note$errors$en {
	_Translations$form$note$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String required({required String note}) => 'Моля, въведете ${_root.form.note.label(note: note)}';
}

// Path: form.gender.errors
class _Translations$form$gender$errors$bg implements Translations$form$gender$errors$en {
	_Translations$form$gender$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get required => 'Моля, изберете ${_root.common.gender}';
}

// Path: form.anyField.errors
class _Translations$form$anyField$errors$bg implements Translations$form$anyField$errors$en {
	_Translations$form$anyField$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Моля, въведете ${_root.form.anyField.label(label: label)}';
	@override String invalid({required String label}) => 'Моля, въведете валиден ${_root.form.anyField.label(label: label)}';
}

// Path: form.anyDropdown.errors
class _Translations$form$anyDropdown$errors$bg implements Translations$form$anyDropdown$errors$en {
	_Translations$form$anyDropdown$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Моля, изберете ${_root.form.anyDropdown.label(label: label)}';
	@override String invalid({required String label}) => 'Моля, изберете валиден ${_root.form.anyDropdown.label(label: label)}';
}

// Path: pages.onboard.onboardData
class _Translations$pages$onboard$onboardData$bg implements Translations$pages$onboard$onboardData$en {
	_Translations$pages$onboard$onboardData$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$data1$bg data1 = _Translations$pages$onboard$onboardData$data1$bg._(_root);
	@override late final _Translations$pages$onboard$onboardData$data2$bg data2 = _Translations$pages$onboard$onboardData$data2$bg._(_root);
	@override late final _Translations$pages$onboard$onboardData$data3$bg data3 = _Translations$pages$onboard$onboardData$data3$bg._(_root);
}

// Path: pages.signIn.extra
class _Translations$pages$signIn$extra$bg implements Translations$pages$signIn$extra$en {
	_Translations$pages$signIn$extra$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get rememberMe => 'Запомни ме';
	@override TextSpan signUpNavigator({required InlineSpanBuilder getStarted}) => TextSpan(children: [
		const TextSpan(text: 'Нямате профил? '),
		getStarted(_root.action.getStarted),
	]);
	@override String get forgotPassword => '${_root.common.forgotPassword}?';
}

// Path: pages.otpVerification.extra
class _Translations$pages$otpVerification$extra$bg implements Translations$pages$otpVerification$extra$en {
	_Translations$pages$otpVerification$extra$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$otpVerification$extra$codeResend$bg codeResend = _Translations$pages$otpVerification$extra$codeResend$bg._(_root);
}

// Path: pages.resetPassword.extra
class _Translations$pages$resetPassword$extra$bg implements Translations$pages$resetPassword$extra$en {
	_Translations$pages$resetPassword$extra$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$resetPassword$extra$dialog$bg dialog = _Translations$pages$resetPassword$extra$dialog$bg._(_root);
}

// Path: pages.signUp.extra
class _Translations$pages$signUp$extra$bg implements Translations$pages$signUp$extra$en {
	_Translations$pages$signUp$extra$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override TextSpan signInNavigator({required InlineSpanBuilder signIn}) => TextSpan(children: [
		const TextSpan(text: 'Имате профил? '),
		signIn(_root.action.signIn),
	]);
}

// Path: pages.welcome.extra
class _Translations$pages$welcome$extra$bg implements Translations$pages$welcome$extra$en {
	_Translations$pages$welcome$extra$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get landlordTag => 'Управлявайте собствените си имоти';
	@override String get tenantTag => 'Влезте във Вашия наемен профил';
}

// Path: pages.contactUs.extra
class _Translations$pages$contactUs$extra$bg implements Translations$pages$contactUs$extra$en {
	_Translations$pages$contactUs$extra$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get messageHint => 'Съобщение...';
}

// Path: pages.cancelRenting.form
class _Translations$pages$cancelRenting$form$bg implements Translations$pages$cancelRenting$form$en {
	_Translations$pages$cancelRenting$form$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$cancelRenting$form$reason$bg reason = _Translations$pages$cancelRenting$form$reason$bg._(_root);
}

// Path: pages.offlinePayment.form
class _Translations$pages$offlinePayment$form$bg implements Translations$pages$offlinePayment$form$en {
	_Translations$pages$offlinePayment$form$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$offlinePayment$form$paymentNote$bg paymentNote = _Translations$pages$offlinePayment$form$paymentNote$bg._(_root);
}

// Path: pages.offlinePayment.extra
class _Translations$pages$offlinePayment$extra$bg implements Translations$pages$offlinePayment$extra$en {
	_Translations$pages$offlinePayment$extra$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override TextSpan payAmount({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Сума за плащане: '),
		amount,
	]);
	@override String get accountHolderName => 'Име на титуляря на сметката';
	@override String get accountNumber => 'Номер на сметка';
	@override String get swiftCode => 'SWIFT код';
	@override String get branch => 'Клон';
	@override TextSpan fileTypeHint({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [
		const TextSpan(text: 'Изберете само файлове във формат '),
		fileType('JPG, PNG,PDF'),
		const TextSpan(text: ' или '),
		fileType('DOC'),
		const TextSpan(text: '. Размер на файла '),
		fileSize('2000 KB'),
	]);
}

// Path: pages.paymentStatus.success
class _Translations$pages$paymentStatus$success$bg implements Translations$pages$paymentStatus$success$en {
	_Translations$pages$paymentStatus$success$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Преглед на фактура';
	@override String get title => _root.common.thankYou;
	@override String get description => 'Ще прегледаме плащането и ще го одобрим в рамките на 24 часа.';
}

// Path: pages.paymentStatus.fail
class _Translations$pages$paymentStatus$fail$bg implements Translations$pages$paymentStatus$fail$en {
	_Translations$pages$paymentStatus$fail$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Опитай отново';
	@override String get title => 'Упс! Плащането е неуспешно';
	@override String get description => 'Вашата транзакция е неуспешна поради техническа грешка.';
}

// Path: pages.propertyDetails.extra
class _Translations$pages$propertyDetails$extra$bg implements Translations$pages$propertyDetails$extra$en {
	_Translations$pages$propertyDetails$extra$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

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
		const TextSpan(text: 'Характеристики '),
		fa('(Удобства и съоръжения)'),
	]);
	@override String get selectRentalPeriod => 'Изберете период на наемане';
	@override String get writeAReview => '+ Напиши отзив';
}

// Path: pages.search.extra
class _Translations$pages$search$extra$bg implements Translations$pages$search$extra$en {
	_Translations$pages$search$extra$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Търсене на парцели, апартаменти, стаи...';
	@override String get noRecentSearch => 'Нямате скорошни търсения.';
}

// Path: pages.subscriptionPlan.extra
class _Translations$pages$subscriptionPlan$extra$bg implements Translations$pages$subscriptionPlan$extra$en {
	_Translations$pages$subscriptionPlan$extra$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get subscriptionPaymentSuccess => 'Плащането на абонамента е успешно.\nВече можете да получите достъп до абонираните функции.';
}

// Path: pages.onboard.onboardData.data1
class _Translations$pages$onboard$onboardData$data1$bg implements Translations$pages$onboard$onboardData$data1$en {
	_Translations$pages$onboard$onboardData$data1$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Намерете Вашия имот';
	@override String get description => 'Улеснихме намирането на място, което отговаря на Вашия живот — независимо дали е стая, апартамент или къща.';
}

// Path: pages.onboard.onboardData.data2
class _Translations$pages$onboard$onboardData$data2$bg implements Translations$pages$onboard$onboardData$data2$en {
	_Translations$pages$onboard$onboardData$data2$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Апартамент в града';
	@override String get description => 'Спестяваме Ви време, като бързо Ви свързваме с перфектния имот, преди да е изчезнал, за да можете да се насладите на новия си дом, или да обявите своя безплатно.';
}

// Path: pages.onboard.onboardData.data3
class _Translations$pages$onboard$onboardData$data3$bg implements Translations$pages$onboard$onboardData$data3$en {
	_Translations$pages$onboard$onboardData$data3$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Вашата уютна къща';
	@override String get description => 'Ако търсите място за живеене, разгледайте нашите къщи под наем. Имаме широка гама от къщи, от които можете да избирате в цялата страна.';
}

// Path: pages.otpVerification.extra.codeResend
class _Translations$pages$otpVerification$extra$codeResend$bg implements Translations$pages$otpVerification$extra$codeResend$en {
	_Translations$pages$otpVerification$extra$codeResend$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String codeSendIn({required Object minutes, required Object seconds}) => 'Кодът е изпратен след ${minutes}:${seconds}';
	@override TextSpan resendCode({required InlineSpanBuilder resendCode}) => TextSpan(children: [
		const TextSpan(text: ' '),
		resendCode('Изпрати код отново'),
		const TextSpan(text: ' '),
	]);
}

// Path: pages.resetPassword.extra.dialog
class _Translations$pages$resetPassword$extra$dialog$bg implements Translations$pages$resetPassword$extra$dialog$en {
	_Translations$pages$resetPassword$extra$dialog$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get title => 'Успешно променена!';
	@override String get subtitle => 'Влезте с новата си парола.\n Пренасочване към Вход...';
}

// Path: pages.cancelRenting.form.reason
class _Translations$pages$cancelRenting$form$reason$bg implements Translations$pages$cancelRenting$form$reason$en {
	_Translations$pages$cancelRenting$form$reason$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Напишете причина';
	@override late final _Translations$pages$cancelRenting$form$reason$errors$bg errors = _Translations$pages$cancelRenting$form$reason$errors$bg._(_root);
}

// Path: pages.offlinePayment.form.paymentNote
class _Translations$pages$offlinePayment$form$paymentNote$bg implements Translations$pages$offlinePayment$form$paymentNote$en {
	_Translations$pages$offlinePayment$form$paymentNote$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get label => 'Бележка за плащане (${_root.common.optional})';
	@override String get hint => 'Въведете някакъв текст...';
}

// Path: pages.cancelRenting.form.reason.errors
class _Translations$pages$cancelRenting$form$reason$errors$bg implements Translations$pages$cancelRenting$form$reason$errors$en {
	_Translations$pages$cancelRenting$form$reason$errors$bg._(this._root);

	final TranslationsBg _root; // ignore: unused_field

	// Translations
	@override String get required => 'Моля, въведете причината за анулиране на наема';
}

/// The flat map containing all translations for locale <bg>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsBg {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.profile' => 'Профил',
			'common.language' => 'Език',
			'common.subscriptionPlan' => 'Абонаментен план',
			'common.contactUs' => 'Свържете се с нас',
			'common.termsAndConditions' => 'Общи условия',
			'common.aboutUs' => 'За нас',
			'common.logout' => 'Изход',
			'common.editProfile' => 'Редактиране на профил',
			'common.fullName' => 'Пълно име',
			'common.email' => 'Имейл',
			'common.mobileNumber' => 'Мобилен номер',
			'common.address' => 'Адрес',
			'common.postalCode' => 'Пощенски код',
			'common.city' => 'Град',
			'common.country' => 'Държава',
			'common.state' => 'Област',
			'common.password' => 'Парола',
			'common.forgotPassword' => 'Забравена парола',
			'common.tenant' => 'Наемател',
			'common.landlord' => 'Наемодател',
			'common.cancelRenting' => 'Отказ от наем',
			'common.startDate' => 'Начална дата',
			'common.endDate' => 'Крайна дата',
			'common.fromDate' => 'От дата',
			'common.toDate' => 'До дата',
			'common.online' => 'Онлайн',
			'common.bankList' => 'Списък с банки',
			'common.withdrawMethod' => 'Метод за теглене',
			'common.uploadPaymentReceipt' => 'Качване на разписка за плащане',
			'common.offlinePaymentNote' => ({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [ const TextSpan(text: 'Забележка: '), note('Плащането изисква ръчно одобрение от администратора в рамките на'), const TextSpan(text: ' '), duraion('24~48 часа.'), ]), 
			'common.reviews' => 'Отзиви',
			'common.description' => 'Описание',
			'common.about' => 'Относно',
			'common.propertyTypes' => 'Видове имоти',
			'common.features' => 'Характеристики',
			'common.floorPlans' => 'Етажни планове',
			'common.buildingDetails' => 'Данни за сградата',
			'common.buildingName' => 'Име на сградата',
			'common.propertyAddress' => 'Адрес на имота',
			'common.completionYear' => 'Година на завършване',
			'common.lotNumber' => 'Номер на парцел',
			'common.residentialType' => 'Тип жилище',
			'common.furnishings' => 'Обзавеждане',
			'common.floorRange' => 'Етажен диапазон',
			'common.bedrooms' => 'Спални',
			'common.bathrooms' => 'Бани',
			'common.propertySize' => 'Размер на имота',
			'common.rentalPeriod' => 'Период на наемане',
			'common.securityDeposit' => 'Гаранционен депозит',
			'common.utilityBill' => 'Сметка за комунални услуги',
			'common.facilities' => 'Удобства',
			'common.amenities' => 'Съоръжения',
			'common.expiringReason' => 'Причина за изтичане',
			'common.tenantDetails' => 'Данни за наемателя',
			'common.typeOfTenant' => 'Тип на наемателя',
			'common.tenantName' => 'Име на наемателя',
			'common.nidPassport' => 'ЛК/Паспорт',
			'common.nidPassportId' => '${_root.common.nidPassport} ID',
			'common.tenantId' => 'ID на наемателя',
			'common.dateOfBirth' => 'Дата на раждане',
			'common.gender' => 'Пол',
			'common.nominee' => 'Номиниран',
			'common.name' => 'Име',
			'common.optional' => 'По желание',
			'common.nomineeName' => '${_root.common.nominee} ${_root.common.name}',
			'common.nomineeEmail' => '${_root.common.nominee} ${_root.common.email}',
			'common.nomineeMobile.short' => '${_root.common.nominee} Моб. Но.',
			'common.nomineeMobile.full' => '${_root.common.nominee} ${_root.common.mobileNumber}',
			'common.emergencyContact' => 'Спешен контакт',
			'common.relation' => 'Връзка',
			'common.relationWith' => '${_root.common.relation} С',
			'common.relationWithYou' => '${_root.common.relationWith} Вас',
			'common.company' => 'Компания',
			'common.companyName' => '${_root.common.company} ${_root.common.name}',
			'common.companySSMNo' => '${_root.common.company} SSM Но.',
			'common.workplace' => 'Работно място',
			'common.officePhoneNo' => 'Служебен телефонен номер',
			'common.officeMobileNo' => 'Служебен ${_root.common.mobileNumber}',
			'common.vehicle' => 'Превозно средство',
			'common.vehiclesInfo.plain' => 'Информация за превозните средства',
			'common.vehiclesInfo.optional' => 'Информация за превозните средства (${_root.common.optional})',
			'common.vehiclesType' => '${_root.common.vehicle} Тип',
			'common.vehicleRegistrationNo.normal' => 'Регистрационен номер на превозно средство',
			'common.vehicleRegistrationNo.short' => 'Регистрационен номер',
			'common.vehicleRegistrationNo.alt' => 'Номер на табела',
			'common.vehicleBrand' => '${_root.common.vehicle} Марка',
			'common.rentProperty' => 'Имот под наем',
			'common.propertyDetails' => 'Данни за имота',
			'common.propertyId' => 'ID на имота',
			'common.propertyType' => 'Тип имот',
			'common.propertyName' => 'Име на имота',
			'common.paymentDetails' => 'Данни за плащане',
			'common.monthlyRent' => 'Месечен наем',
			'common.thisMonthPayment' => 'Плащане за този месец',
			'common.totalPaidRent' => 'Общо платен наем',
			'common.dueRent' => 'Дължим наем',
			'common.rentStartDate' => 'Наем ${_root.common.startDate}',
			'common.rentEndDate' => 'Наем ${_root.common.endDate}',
			'common.status' => 'Статус',
			'common.rentAgreementPdf' => 'PDF на договор за наем',
			'common.noFile' => 'Няма файл',
			'common.tenantImageOp' => 'Изображение на наемателя ${_root.common.optional}',
			'common.addNewVechicle' => 'Добавяне на ново превозно средство',
			'common.uploadNidPassport' => 'Качване на ЛК/Паспорт',
			'common.nidPassportUploadNote' => 'Ще бъдат приети само файлове с тип изображение. Ограничение на файла до 2,5 MB.',
			'common.search' => 'Търсене',
			'common.sortBy' => 'Сортиране по',
			'common.subscription' => 'Абонамент',
			'common.downloading' => 'Изтегляне...',
			'common.downloadSuccess' => 'Файлът е изтеглен успешно!',
			'common.addPropertyBannerTitle' => 'Търсите да дадете под наем Вашия имот?',
			'common.application' => 'Заявление',
			'common.tenantHasPaidDeposit' => 'Наемателят е платил депозита.',
			'common.askProcessingRentApplication' => 'Сигурни ли сте, че обработвате тази заявка за имот под наем?',
			'common.dateAndTime' => 'Дата и час',
			'common.applicationDetails' => 'Данни за заявлението',
			'common.depositStatus' => 'Статус на депозита',
			'common.uploadRentAgreement' => 'Качване на договор за наем',
			'common.uploadFilePDF' => 'Качване на файл (PDF)',
			'common.askSelectRentAgreement' => 'Моля, изберете файл с документ за договор.',
			'common.landlordRentAgreementPDF' => 'PDF на договор за наем на наемодателя',
			'common.tenantRentAgreementPDF' => 'PDF на договор за наем на наемателя',
			'common.landlordApplicationApproveNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Забележка: '), note('Одобрявайте заявлението само след като наемателят извърши плащане на депозит.'), ]), 
			'common.reasonOfRejection' => 'Причина за отхвърляне',
			'common.youveRejectedThisApplication' => 'Отхвърлихте това заявление',
			'common.landlordDetails' => 'Данни за наемодателя',
			'common.landlordName' => 'Име на наемодателя',
			'common.downloadRentAgreement' => 'Изтегляне на договор за наем',
			'common.acceptTermsConditions' => ({required InlineSpanBuilder toc}) => TextSpan(children: [ const TextSpan(text: 'Приемам '), toc('Общи условия'), ]), 
			'common.tenantAgreementSignNote1' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Забележка: '), note('Моля, изтеглете и прочетете договора. Моля, изпратете подписания договор на наемодателя чрез WhatsApp или имейл.'), ]), 
			'common.tenantAgreementSignNote2' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Забележка: '), note('Наемодателят одобрява заявлението, когато наемателят плати гаранционния депозит, комуналните услуги и наема за един месец предварително.'), ]), 
			'common.completeRentAgreementPdf' => ({required InlineSpanBuilder complete}) => TextSpan(children: [ const TextSpan(text: 'Договор за наем (PDF) '), complete('Пълен договор'), ]), 
			'common.tenantApplicationDepositNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Забележка: '), note('Наемодателят одобрява заявлението, когато наемателят плати гаранционния депозит, комуналните услуги и наема за един месец предварително.'), ]), 
			'common.whatsapp' => 'Whatsapp',
			'common.applicationList' => 'Списък със заявления',
			'common.viewDetails' => 'Преглед на данни',
			'common.searchHint' => '${_root.common.search}...',
			'common.home' => 'Начало',
			'common.dashboard' => 'Табло',
			'common.tenants' => 'Наематели',
			'common.maintenance' => 'Поддръжка',
			'common.maintenanceList' => 'Списък за поддръжка',
			'common.maintenanceReport' => 'Доклад за поддръжка',
			'common.labor' => 'Труд',
			'common.applications' => 'Заявления',
			'common.rentInvitation' => 'Покана за наем',
			'common.payment' => 'Плащане',
			'common.rentPayment' => 'Плащане на наем',
			'common.depositUtilityPayment' => 'Плащане на депозит и комунални услуги',
			'common.refundRequest' => 'Заявка за възстановяване',
			'common.withdrawRequest' => 'Заявка за теглене',
			'common.myProperty' => 'Мой имот',
			'common.myRent' => 'Моят наем',
			'common.wishlist' => 'Списък с желания',
			'common.properties' => 'Имоти',
			'common.allProperties' => 'Всички имоти',
			'common.totalPropery' => 'Общо имоти',
			'common.occupied' => 'Зает',
			'common.vacant' => 'Свободен',
			'common.accounting' => 'Счетоводство',
			'common.totalIncome' => 'Общ доход',
			'common.totalExpense' => 'Общ разход',
			'common.currentBalance' => 'Текущ баланс',
			'common.totalWithdrawal' => 'Общо (Теглене)',
			'common.totalProperties' => 'Общо имоти',
			'common.totalTenant' => 'Общо наематели',
			'common.totalRentPaid' => 'Общо платен наем',
			'common.totalRentDue' => 'Общо дължим наем',
			'common.totalApplication' => 'Общо заявления',
			'common.pendingApplication' => 'Висящи заявления',
			'common.processingApplication' => 'Обработващи се заявления',
			'common.approveApplication' => 'Одобрени заявления',
			'common.rejectApplication' => 'Отхвърлени заявления',
			'common.maintenanceCost' => 'Разход за поддръжка',
			'common.transactionSummary' => 'Резюме на транзакциите',
			'common.maintenanceRequest' => 'Заявка за поддръжка',
			'common.notifications' => 'Известия',
			'common.myProperties' => 'Моите имоти',
			'common.recommendationProperties' => 'Препоръчани имоти',
			'common.laborList' => 'Списък с труд',
			'common.addLabor' => 'Добавяне на труд',
			'common.laborDetails' => 'Данни за труда',
			'common.laborSalary' => 'Заплата за труд',
			'common.editLabor' => 'Редактиране на труд',
			'common.addNewLabor' => 'Добавяне на нов труд',
			'common.enterAmount' => 'Въведете сума',
			'common.maintenanceDetails' => 'Данни за поддръжка',
			'common.laborName' => 'Име на труда',
			'common.comment' => 'Коментар',
			'common.image' => 'Изображение',
			'common.complete' => 'Завършено',
			'common.details' => 'Данни',
			'common.title' => 'Заглавие',
			'common.date' => 'Дата',
			'common.reason' => 'Причина',
			'common.edit' => 'Редактиране',
			'common.property' => 'Имот',
			'common.completeYourProfile' => 'Попълнете Вашия профил',
			'common.profileImage' => 'Профилна снимка',
			'common.imagePickHint' => 'Само JPEG и PNG изображения с максимален размер 120x120 пиксела.',
			'common.invoiceId' => 'ID на фактура',
			'common.depositAmount' => 'Сума на депозита',
			'common.landlordPhone' => 'Телефон на наемодателя',
			'common.rentalAdvance' => 'Наем (Авансово)',
			'common.totalAmount' => 'Обща сума',
			'common.rentAmount' => 'Сума на наема',
			'common.adminCharge' => 'Административна такса',
			'common.editAccount' => 'Редактиране на акаунт',
			'common.addNewAccount' => 'Добавяне на нов акаунт',
			'common.transactionId' => 'ID на транзакция',
			'common.transactionType' => 'Тип транзакция',
			'common.requestDate' => 'Дата на заявка',
			'common.amount' => 'Сума',
			'common.fee' => 'Такса',
			'common.paymentStatus' => 'Статус на плащане',
			'common.generatedTime' => 'Генерирано време',
			'common.systemGeneratedReportHint' => ({required InlineSpan appName}) => TextSpan(children: [ const TextSpan(text: 'Това е системно генериран доклад от '), appName, ]), 
			'common.withdrawHistory' => 'История на тегленията',
			'common.history' => 'История',
			'common.withdrawAmount' => 'Сума за теглене',
			'common.availableBalance' => 'Наличен баланс',
			'common.withdrawCharge' => 'Такса за теглене',
			'common.paymentMethod' => 'Метод на плащане',
			'common.requestSendSuccess' => 'Заявката е изпратена успешно!',
			'common.paymentReceiptSubmitSuccess' => 'Разписката за плащане е изпратена успешно.',
			'common.refundReason' => 'Причина за възстановяване',
			'common.note' => 'Забележка',
			'common.refundReceiveSuccess' => 'Възстановяването е получено успешно.',
			'common.downloadPaymentReceipt' => 'Изтегляне на разписка за плащане',
			'common.invoice' => 'Фактура',
			'common.selectPropertyToSeeInvoice' => 'Изберете имот, за да видите номера на фактурата...',
			'common.bankAccName' => 'Име на банкова сметка',
			'common.bankName' => 'Име на банка',
			'common.bankAccNum' => 'Номер на банкова сметка',
			'common.thankYou' => 'Благодаря Ви!',
			'common.basicInfo' => 'Основна информация',
			'common.descriptionPricing' => 'Описание и ценообразуване',
			'common.contact' => 'Контакт',
			'common.photos' => 'Снимки',
			'common.successfullySubmitted' => 'Успешно изпратено!',
			'common.editProperty' => 'Редактиране на имот',
			'common.addNewProperty' => 'Добавяне на нов имот',
			'common.propertyManageRequestSuccess' => 'Вашата обява е изпратена за преглед.',
			'common.postAnotherProperty' => 'Публикуване на друг имот',
			'common.browseYourProperty' => 'Разглеждане на Вашия имот',
			'common.stepIndicator' => ({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [ const TextSpan(text: 'Стъпка '), step, const TextSpan(text: ' от '), totalSteps, ]), 
			'common.whatWouldYouLikeToPost' => 'Какво бихте искали да публикувате?',
			'common.category' => 'Категория',
			'common.invalidCategory' => 'Невалидна категория',
			'common.unitNumber' => 'Номер на единица',
			'common.sqft' => 'кв.фута.',
			'common.propertySizeMustBeGreaterThan0' => 'Размерът на имота трябва да бъде по-голям от нула',
			'common.whatAreTheFacility' => 'Какви са удобствата?',
			'common.whatAreTheAmenity' => 'Какви са съоръженията?',
			'common.parkingLot' => 'Паркинг',
			'common.houseType' => 'Тип къща',
			'common.value' => 'Стойност',
			'common.unitLotSize' => 'Размер на единица / парцел',
			'common.landSize' => 'Размер на земята',
			'common.acres' => 'акър(и)',
			'common.roomSize' => 'Размер на стая',
			'common.askTenantPreference' => 'Какви са Вашите предпочитания за наемател?',
			'common.couple' => 'Двойка',
			'common.describeTheProperty' => ({required String propertyType}) => 'Опишете ${propertyType}',
			'common.adTitle' => 'Заглавие на обявата',
			'common.minimumRentalPeriod' => 'Минимален период на наемане',
			'common.whatsappNumber' => '${_root.common.whatsapp} Номер',
			'common.hideOrDisplayEmail' => 'Скриване или показване на имейл адрес',
			'common.thankYouForPostingProperty' => ({required String appName}) => 'Благодарим Ви, че публикувахте в ${appName}!',
			'common.propertyList' => 'Списък с имоти',
			'common.newInviteRent' => 'Нова покана за наем',
			'common.rentAgreement' => 'Договор за наем',
			'common.rentDetails' => 'Данни за наем',
			'common.landlordRentInvitationPendingNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Забележка: '), note('Моля, изчакайте наемателят да приеме поканата.'), ]), 
			'common.rent' => 'Наем',
			'common.editTenant' => 'Редактиране на наемател',
			'common.addNewTenant' => 'Добавяне на нов наемател',
			'common.shareInstallLink' => 'Споделяне на връзка за инсталиране',
			'common.tenantList' => 'Списък с наематели',
			'common.editMaintenanceRequest' => 'Редактиране на заявка за поддръжка',
			'common.addNewMaintenance' => 'Добавяне на нова поддръжка',
			'common.landlordId' => 'ID на наемодателя',
			'common.tenantAgrementUnderReviewNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Забележка '), note('Вашият договор се преглежда. Моля, изчакайте, докато наемодателят одобри Вашия наем.'), ]), 
			'common.editReview' => 'Редактиране на отзив',
			'common.writeAReview' => 'Напишете отзив',
			'common.selectRating' => 'Изберете оценка',
			'common.enterYourOpinion' => 'Въведете Вашето мнение',
			'common.askToEnterReviewMsg' => 'Моля, въведете съобщение за отзив',
			'common.pressBackAgainToExit' => 'Натиснете \'назад\' отново, за да излезете.',
			'common.selectPaymentMethod' => 'Изберете метод на плащане',
			'common.filter' => 'Филтър',
			'common.perMonth' => '/1 Месец',
			'common.searchHintWithAppName' => ({required String appName}) => 'Търсете всичко в ${appName}...',
			'common.propertyInfo' => 'Информация за имота',
			'common.units' => 'Единици',
			'common.depositPeriod' => 'Период на депозит',
			'common.facilitiesList' => 'Списък с удобства',
			'common.facility' => 'Удобство',
			'common.amenity' => 'Съоръжение',
			'common.amenitiesList' => 'Списък със съоръжения',
			'common.addNewFacility' => 'Добавяне на ново удобство',
			'common.editFacility' => 'Редактиране на удобство',
			'common.facilityName' => 'Име на удобството',
			'common.amenityName' => 'Име на съоръжението',
			'common.addNewAmenity' => 'Добавяне на ново съоръжение',
			'common.editAmenity' => 'Редактиране на съоръжение',
			'common.family' => 'Семейство',
			'common.lateFee' => 'Такса за закъснение',
			'common.lateFeeAfterDays' => '${_root.common.lateFee} След (дни)',
			'common.propertyPricing' => ({required String propertyType}) => 'Ценообразуване на ${propertyType}',
			'common.thankYouSoMuchYouHaveJustPublishedYourProperty' => 'Благодаря Ви много, току-що публикувахте Вашия имот',
			'common.titleAndDescription' => 'Заглавие и описание',
			'common.rentPricing' => 'Ценообразуване на наема',
			'common.step' => 'Стъпка',
			'common.of' => 'ОТ',
			'common.pricing' => 'Ценообразуване',
			'common.sameRentForAllUnit' => 'Един и същ наем за всички единици',
			'common.unit' => 'единица',
			'common.pleaseSelectAnUnitFirst' => 'Моля, първо изберете единица.',
			'common.saleAmount' => 'Сума за продажба',
			'common.selectCategory' => 'Изберете категория',
			'common.pleaseSelectACategory' => 'Моля, изберете категория',
			'common.pleaseEnterAdTitle' => 'Моля, въведете заглавие на обявата',
			'common.addCoverPhoto' => 'Добавяне на заглавна снимка',
			'common.findAProperty' => 'Намерете имот',
			'common.categories' => 'Категории',
			'common.recmmendedProperties' => 'Препоръчани имоти',
			'common.recentSearch' => 'Скорошно търсене',
			'common.pleaseEnterYourAccountNumber' => 'Моля, въведете номера на Вашия акаунт.',
			'common.pleaseSelectALanguageToContinue' => 'Моля, изберете език, за да продължите.',
			'common.subscribe' => 'Абониране',
			'common.noFacilitiesFound' => 'Няма намерени удобства!',
			'common.invalidLaborDetailsPleaseTryAgain' => 'Невалидни данни за труда, моля, опитайте отново',
			'common.maintenanceWork' => 'Работа по поддръжка',
			'common.selectLabor' => 'Изберете труд',
			'common.enterMaintenanceCost' => 'Въведете разход за поддръжка',
			'common.pleaseEnterMaintenanceCost' => 'Моля, въведете разход за поддръжка',
			'common.writeComment' => 'Напишете коментар',
			'common.maintenancePending' => 'Поддръжка в изчакване',
			'common.yourEarnings' => 'Вашите печалби',
			'common.totalPaid' => 'Общо платено',
			'common.linkANewBankAccount' => 'Свързване на нова банкова сметка',
			'common.payoutRequest' => 'Заявка за изплащане',
			'exceptions.somethingWentWrong' => 'Нещо се обърка, моля, опитайте отново',
			'exceptions.noNidPassport' => 'Няма предоставено изображение на ЛК/Паспорт.',
			'exceptions.noRentPropertyFound' => 'Няма намерен имот под наем за този наемател.',
			'exceptions.noPropertyFoundWithKeyWord' => 'Няма намерен имот!\nМоля, опитайте с различни ключови думи',
			'exceptions.noSubscriptionFoundRefreshPage' => 'Няма намерен абонаментен план!\nМоля, опреснете страницата и опитайте отново.',
			'exceptions.invalidApiDataRefreshPage' => ({required String dataType}) => 'Невалидна ${dataType} информация! Моля, опреснете страницата и опитайте отново.',
			'exceptions.invalidDownloadUrl' => 'Невалиден URL за изтегляне!',
			'exceptions.failedToSaveFile' => ({required String error}) => 'Неуспешно запазване на файла! ${error}',
			'exceptions.errorOpeningFile' => ({required String error}) => 'Грешка при отваряне на файла! ${error}',
			'exceptions.noVehicleInfoProvided' => 'Няма предоставена информация за превозно средство.',
			'exceptions.yourApplicationRejected' => 'Вашето заявление е отхвърлено',
			'exceptions.noApplicationFoundHint.template' => ({required String subject}) => 'Няма намерено заявление!\n${subject} ще се покаже тук, когато бъде налично.',
			'exceptions.noApplicationFoundHint.subjects.tenant' => 'Вашето заявление',
			'exceptions.noApplicationFoundHint.subjects.landlord' => 'Заявление на наемателя',
			'exceptions.noPropertyFoundHint.landlordHome' => 'Няма намерен имот!\nМоля, опитайте да добавите имот, за да го видите тук.',
			'exceptions.noPropertyFoundHint.tenantRecommended' => 'Няма намерени препоръчани имоти\nМоля, опитайте отново по-късно.',
			'exceptions.noPropertyFoundHint.tenantAllProperty' => 'Имоти не са налични\nМоля, опитайте отново по-късно.',
			'exceptions.noImageProvided' => 'Няма предоставено изображение',
			'exceptions.noStatusMaintenantFound.landlord' => ({required Object status}) => 'Няма намерена ${status} поддръжка.',
			'exceptions.noStatusMaintenantFound.tenant' => 'Няма намерена поддръжка! Можете да създадете заявка за поддръжка, за да я видите тук.',
			'exceptions.noDepositFound' => 'Няма намерен гаранционен депозит!\nМоля, можете да видите гаранционните депозити, когато бъдат налични',
			'exceptions.noRentPaymentFound' => 'Няма намерено плащане на наем!\nМоля, можете да видите плащанията на наем, когато бъдат налични',
			'exceptions.transactionSummaryApiException' => 'Неуспешно получаване на резюме на транзакциите.',
			'exceptions.noWithdrawRequestFound' => 'Няма намерена заявка!\nМоля, опитайте да създадете заявка за теглене, за да я видите тук.',
			'exceptions.withdrawRequestNotApproved' => 'Тази заявка за теглене не е одобрена!.',
			'exceptions.nonZeroError' => 'Моля, въведете валидна сума, по-голяма от нула.',
			'exceptions.minAmountError' => ({required String minValue}) => 'Сумата трябва да бъде поне ${minValue}.',
			'exceptions.maxAmountError' => ({required String maxValue}) => 'Сумата не трябва да надвишава ${maxValue}.',
			'exceptions.selectPaymentMethodHint' => 'Моля, първо изберете метод на плащане.',
			'exceptions.noStatusRefundReqFound.landlord' => ({required Object status}) => 'Няма намерена ${status} заявка за възстановяване!\nМожете да видите заявките за възстановяване тук, когато бъдат налични.',
			'exceptions.noStatusRefundReqFound.tenant' => 'Няма намерена заявка за възстановяване!\nМожете да създадете заявка за възстановяване, за да я видите тук.',
			'exceptions.refundRequestHint.inTenantList' => 'Наемателят ще одобри възстановяването, когато получи парите обратно',
			'exceptions.refundRequestHint.tenantReqSuccess' => 'Ще прегледаме заявката за възстановяване и ще я одобрим в рамките на 24 часа.',
			'exceptions.oneToTenRequiredField' => ({required String value}) => 'Моля, изберете броя на ${value}',
			'exceptions.invalidDateRange' => 'Невалиден период от дати.',
			'exceptions.valueMustBeGreaterThanZero' => ({required String value}) => '${value} трябва да бъде по-голямо от нула.',
			'exceptions.editProperty.rentalChange' => 'Имотът под наем се променя. Това трябва да бъде валидно (в сила) само за плащането на наема през следващия месец.',
			'exceptions.editProperty.deleteOnRent' => 'Вашият имот вече е нает от наемател. Не може да бъде изтрит, докато не премахнете наемателя първо',
			'exceptions.editProperty.alreayRented' => 'Този имот вече е нает. Моля, опитайте отново по-късно.\nИли можете да се свържете с наемодателя за повече информация.',
			'exceptions.rentInvitation.landlordNoRentInvitation' => 'Няма намерена покана за наем!\nМоля, опитайте да създадете покана за наем, за да я видите тук.',
			'exceptions.rentInvitation.tenantNoRentInvitation' => 'Няма намерена покана за наем!\nМожете да видите покана за наем тук, когато бъде налично.',
			'exceptions.notenantFoundList' => 'Няма наематели!\nМоля, опитайте да добавите наемател, за да го видите тук.',
			'exceptions.noFeaturesProvided' => 'Няма предоставени характеристики.',
			'exceptions.noNotificationFound' => 'Няма налично известие.\nМожете да видите Вашето известие тук, когато бъде налично.',
			'exceptions.noFacilitiesFound' => 'Няма намерени удобства.',
			'exceptions.noAmenitiesFound' => 'Няма намерени съоръжения!',
			'exceptions.noLaborFound' => 'Няма намерен труд\nМоля, опитайте отново по-късно.',
			'exceptions.areYouSureYouWantToRemoveThisUnit' => 'Сигурни ли сте, че искате да премахнете тази единица?',
			'prompt.logout.title' => _root.common.logout,
			'prompt.logout.message' => 'Сигурни ли сте, че искате да излезете?',
			'prompt.application.rejectTitle' => 'Защо отхвърляте това заявление?',
			'prompt.application.applicationSent.successfully' => 'Заявлението е изпратено успешно!',
			'prompt.application.applicationSent.sucessDescription' => 'Можете да видите това заявление във Вашия списък със заявления',
			'prompt.labor.delete.title' => 'Изтриване на труд?',
			'prompt.labor.delete.description' => 'Сигурни ли сте, че искате да изтриете този труд?',
			'prompt.maintenanceRequest.rejectTitle' => 'Защо тази заявка се отхвърля?',
			'prompt.maintenanceRequest.processTitle' => 'Сигурни ли сте, че обработвате тази заявка за поддръжка?',
			'prompt.maintenanceRequest.completeTitle' => 'Работата завършена ли е?',
			'prompt.withdrawMethod.deleteTitle' => 'Изтриване на метод за теглене?',
			'prompt.withdrawMethod.deleteDescription' => 'Сигурни ли сте, че искате да изтриете този метод за теглене?',
			'prompt.unsavedChanges.title' => 'Сигурни ли сте, че искате да се върнете назад?',
			'prompt.unsavedChanges.message' => 'Променените полета няма да бъдат запазени!',
			'prompt.property.delete.title' => 'Изтриване на имот?',
			'prompt.property.delete.message' => 'Сигурни ли сте, че искате да изтриете този имот?',
			'prompt.rentInvitation.landlordApprove.title' => 'Сигурни ли сте, че искате да одобрите този наем?',
			'prompt.rentInvitation.landlordApprove.description' => 'Уверете се, че сте прегледали договора, подписан от наемателя.',
			'prompt.rentInvitation.tenantAccept.title' => 'Сигурни ли сте, че искате да приемете тази покана?',
			'prompt.rentInvitation.tenantAccept.description' => 'Уверете се, че сте изтеглили PDF файла на договора!',
			'prompt.sessionExpired.title' => 'Сесията е изтекла',
			'prompt.sessionExpired.message' => 'Вашата сесия е изтекла. Моля, влезте отново',
			'prompt.sessionExpired.action' => 'Вход',
			'prompt.noInternet.title' => 'Няма интернет връзка',
			'prompt.noInternet.message' => 'Моля, проверете Вашата Wi-Fi мобилна мрежова връзка и опитайте отново',
			'prompt.noInternet.action' => 'Опитайте отново',
			'prompt.permissionHandler.title' => 'Изисква се разрешение!',
			'prompt.permissionHandler.message' => 'Трябва да предоставите разрешения в настройките на приложението. Искате ли да отворите настройките сега?',
			'prompt.imagePicker.title' => 'Изберете опция',
			'prompt.imagePicker.gallery' => 'Галерия',
			'prompt.imagePicker.camera' => 'Камера',
			'prompt.verificationDialog.title' => 'Потвърдете Вашия имейл',
			'prompt.verificationDialog.message' => 'Изпратихме имейл с код за потвърждение',
			'prompt.verificationDialog.messageWithEmail' => ({required String? email}) => '${_root.prompt.verificationDialog.message} до ${email}',
			'prompt.notification.clearTitle' => 'Изчистване на известията?',
			'prompt.notification.clearMessage' => 'Сигурни ли сте, че искате да изчистите всички известия?',
			'prompt.genericDeletePrompt.title' => ({required String item}) => 'Искате ли да изтриете този(а) ${item}',
			'prompt.subscriptionModal.title' => 'Абонаментът е изтекъл!',
			'prompt.subscriptionModal.message' => 'Моля, абонирайте се, за да продължите.',
			'form.fullName.label' => _root.common.fullName,
			'form.fullName.hint' => 'Въведете ${_root.common.fullName}',
			'form.fullName.errors.required' => 'Моля, въведете Вашия ${_root.common.fullName}',
			'form.email.label' => _root.common.email,
			'form.email.hint' => 'Въведете Вашия ${_root.common.email}',
			'form.email.errors.required' => 'Моля, въведете Вашия ${_root.common.email} адрес',
			'form.email.errors.invalid' => '⦸ Невалиден имейл, моля, опитайте отново',
			'form.password.label' => _root.common.password,
			'form.password.hint' => '* * * * * * * *',
			'form.password.errors.required' => 'Моля, въведете Вашата ${_root.common.password}',
			'form.password.errors.minLength' => ({required Object count}) => 'Паролата трябва да бъде поне ${count} знака!',
			'form.confirmPassword.label' => 'Потвърдете ${_root.common.password}',
			'form.confirmPassword.hint' => '* * * * * * * *',
			'form.confirmPassword.errors.required' => 'Моля, въведете Вашата ${_root.common.password}',
			'form.confirmPassword.errors.notMatched' => 'Потвърждението на паролата не съвпада!',
			'form.mobileNumber.label' => _root.common.mobileNumber,
			'form.mobileNumber.hint' => '(+60) 555-0123',
			'form.mobileNumber.errors.required' => 'Моля, въведете Вашия ${_root.common.mobileNumber}',
			'form.address1.label' => '${_root.common.address} 1',
			'form.address1.hint' => 'Номер на къща и име на улица',
			'form.address1.errors.required' => 'Моля, въведете Вашия ${_root.form.address1.label}',
			'form.address2.label' => '${_root.common.address} 2',
			'form.address2.hint' => 'Апартамент, апартамент, единица и т.н.',
			'form.address2.errors.required' => 'Моля, въведете Вашия ${_root.form.address2.label}',
			'form.postalCode.label' => _root.common.postalCode,
			'form.postalCode.hint' => 'Въведете ${_root.common.postalCode}',
			'form.postalCode.errors.required' => 'Моля, въведете Вашия ${_root.common.postalCode}',
			'form.city.label' => _root.common.city,
			'form.city.hint' => 'Въведете ${_root.common.city} име.',
			'form.city.errors.required' => 'Моля, въведете Вашия ${_root.common.city} име.',
			'form.state.label' => _root.common.state,
			'form.state.hint' => 'Въведете ${_root.common.state} име.',
			'form.state.errors.required' => 'Моля, въведете Вашия ${_root.common.state} име.',
			'form.country.label' => _root.common.country,
			'form.country.hint' => 'Изберете ${_root.common.country}.',
			'form.country.errors.required' => 'Моля, изберете Вашата ${_root.common.country}',
			'form.otp.errors.required' => 'Моля, въведете еднократната парола (OTP).',
			'form.otp.errors.invalid' => 'Моля, въведете правилната еднократна парола (OTP).',
			'form.title.label' => 'Заглавие',
			'form.title.hint' => 'Въведете заглавие',
			'form.title.errors.required' => 'Моля, въведете заглавие',
			'form.date.label' => ({required String label}) => '${label}',
			'form.date.hint' => ({required String label}) => 'Изберете ${_root.form.date.label(label: label)}',
			'form.date.errors.required' => ({required String label}) => 'Моля, изберете ${_root.form.date.label(label: label)}',
			'form.reason.label' => 'Причина',
			'form.reason.hint' => 'Въведете причина',
			'form.reason.errors.required' => 'Моля, въведете причина',
			'form.withdrawMethod.label' => _root.common.withdrawMethod,
			'form.withdrawMethod.hint' => 'Изберете ${_root.common.withdrawMethod}',
			'form.withdrawMethod.errors.required' => 'Моля, изберете ${_root.common.withdrawMethod}',
			'form.fileField.label' => ({required String label}) => '${label}',
			'form.fileField.hint' => ({required String label}) => 'Качване на ${label}',
			'form.fileField.errors.required' => ({required String label}) => 'Моля, изберете ${label}',
			'form.note.label' => ({required String note}) => '${note}',
			'form.note.hint' => ({required String note}) => 'Въведете ${_root.form.note.label(note: note)}',
			'form.note.errors.required' => ({required String note}) => 'Моля, въведете ${_root.form.note.label(note: note)}',
			'form.gender.label' => _root.common.gender,
			'form.gender.hint' => 'Изберете ${_root.common.gender}',
			'form.gender.errors.required' => 'Моля, изберете ${_root.common.gender}',
			'form.anyField.label' => ({required String label}) => '${label}',
			'form.anyField.hint' => ({required String label}) => 'Въведете ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.required' => ({required String label}) => 'Моля, въведете ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.invalid' => ({required String label}) => 'Моля, въведете валиден ${_root.form.anyField.label(label: label)}',
			'form.anyDropdown.label' => ({required String label}) => '${label}',
			'form.anyDropdown.hint' => ({required String label}) => 'Изберете ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.required' => ({required String label}) => 'Моля, изберете ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.invalid' => ({required String label}) => 'Моля, изберете валиден ${_root.form.anyDropdown.label(label: label)}',
			'action.next' => 'Напред',
			'action.getStarted' => 'Започни',
			'action.skip' => 'Пропусни',
			'action.select' => 'Избери',
			'action.save' => 'Запази',
			'action.signIn' => 'Вход',
			'action.signUp' => 'Регистрация',
			'action.kContinue' => 'Продължи',
			'action.clearAll' => 'Изчисти всички',
			'action.cancelRenting' => _root.common.cancelRenting,
			'action.send' => 'Изпрати',
			'action.pay' => 'Плати',
			'action.remove' => 'Премахни',
			'action.goBack' => 'Назад',
			'action.buyNow' => 'Купи сега',
			_ => null,
		} ?? switch (path) {
			'action.no' => 'Не',
			'action.open' => 'Отвори',
			'action.addProperty' => 'Добави имот',
			'action.process' => 'Обработи',
			'action.approve' => 'Одобри',
			'action.reject' => 'Отхвърли',
			'action.viewRent' => 'Преглед на наем',
			'action.openNavigationMenu' => 'Отвори менюто за навигация',
			'action.seeAll' => 'Виж всички',
			'action.update' => 'Актуализирай',
			'action.printTransaction' => 'Разпечатай транзакция',
			'action.payoutRequest' => 'Заявка за изплащане',
			'action.addNew' => '+ Добави нов',
			'action.sendRequest' => 'Изпрати заявка',
			'action.print' => 'Печат',
			'action.requestForRefund' => 'Заявка за възстановяване',
			'action.previous' => 'Предишна',
			'action.delete' => 'Изтрий',
			'action.applyProperty' => 'Кандидатствай за имот',
			'action.viewApplication' => 'Преглед на заявление',
			'action.inviteTenant' => 'Покани наемател',
			'action.inviteRent' => 'Покани наем',
			'action.cancel' => 'Откажи',
			'action.accept' => 'Приеми',
			'action.submit' => 'Потвърди',
			'action.yes' => 'Да',
			'action.okay' => 'Добре',
			'action.confirm' => 'Потвърди',
			'action.apply' => 'Приложи',
			'action.reset' => 'Нулирай',
			'action.retry' => 'Опитай отново',
			'action.viewAll' => 'Преглед на всички',
			'action.addMore' => 'Добави още',
			'action.done' => 'Готово',
			'pages.language.appbarTitle' => '${_root.action.select} ${_root.common.language}',
			'pages.onboard.onboardData.data1.title' => 'Намерете Вашия имот',
			'pages.onboard.onboardData.data1.description' => 'Улеснихме намирането на място, което отговаря на Вашия живот — независимо дали е стая, апартамент или къща.',
			'pages.onboard.onboardData.data2.title' => 'Апартамент в града',
			'pages.onboard.onboardData.data2.description' => 'Спестяваме Ви време, като бързо Ви свързваме с перфектния имот, преди да е изчезнал, за да можете да се насладите на новия си дом, или да обявите своя безплатно.',
			'pages.onboard.onboardData.data3.title' => 'Вашата уютна къща',
			'pages.onboard.onboardData.data3.description' => 'Ако търсите място за живеене, разгледайте нашите къщи под наем. Имаме широка гама от къщи, от които можете да избирате в цялата страна.',
			'pages.signIn.title' => 'Добре дошли отново',
			'pages.signIn.subtitle' => 'Влезте сега, за да започнете едно невероятно пътешествие.',
			'pages.signIn.extra.rememberMe' => 'Запомни ме',
			'pages.signIn.extra.signUpNavigator' => ({required InlineSpanBuilder getStarted}) => TextSpan(children: [ const TextSpan(text: 'Нямате профил? '), getStarted(_root.action.getStarted), ]), 
			'pages.signIn.extra.forgotPassword' => '${_root.common.forgotPassword}?',
			'pages.forgotPassword.title' => 'Забравена парола',
			'pages.forgotPassword.subtitle' => 'Въведете Вашия имейл адрес, за да възстановите паролата си.',
			'pages.otpVerification.title' => 'Потвърждение',
			'pages.otpVerification.subtitle' => ({required String email}) => 'Изпратен е 6-цифрен ПИН на Вашия имейл адрес. ${email}',
			'pages.otpVerification.extra.codeResend.codeSendIn' => ({required Object minutes, required Object seconds}) => 'Кодът е изпратен след ${minutes}:${seconds}',
			'pages.otpVerification.extra.codeResend.resendCode' => ({required InlineSpanBuilder resendCode}) => TextSpan(children: [ const TextSpan(text: ' '), resendCode('Изпрати код отново'), const TextSpan(text: ' '), ]), 
			'pages.resetPassword.title' => 'Нулиране на парола',
			'pages.resetPassword.subtitle' => 'Нулирайте паролата си за възстановяване и влезте в профила си',
			'pages.resetPassword.extra.dialog.title' => 'Успешно променена!',
			'pages.resetPassword.extra.dialog.subtitle' => 'Влезте с новата си парола.\n Пренасочване към Вход...',
			'pages.signUp.title' => 'Създайте профил',
			'pages.signUp.subtitle' => 'Регистрирайте се сега, за да започнете едно невероятно пътешествие',
			'pages.signUp.extra.signInNavigator' => ({required InlineSpanBuilder signIn}) => TextSpan(children: [ const TextSpan(text: 'Имате профил? '), signIn(_root.action.signIn), ]), 
			'pages.welcome.title' => 'Кой сте Вие?',
			'pages.welcome.subtitle' => 'Моля, изберете опцията по-долу.',
			'pages.welcome.extra.landlordTag' => 'Управлявайте собствените си имоти',
			'pages.welcome.extra.tenantTag' => 'Влезте във Вашия наемен профил',
			'pages.aboutUs.appbarTitle' => _root.common.aboutUs,
			'pages.termsAndConditions.appbarTitle' => _root.common.termsAndConditions,
			'pages.notificationList.appbarTitle' => 'Известия',
			'pages.contactUs.appbarTitle' => _root.common.contactUs,
			'pages.contactUs.extra.messageHint' => 'Съобщение...',
			'pages.cancelRenting.appbarTitle' => _root.common.cancelRenting,
			'pages.cancelRenting.title' => 'Защо ${_root.common.cancelRenting}?',
			'pages.cancelRenting.form.reason.hint' => 'Напишете причина',
			'pages.cancelRenting.form.reason.errors.required' => 'Моля, въведете причината за анулиране на наема',
			'pages.invoiceDetails.appbarTitle' => _root.common.viewDetails,
			'pages.offlinePayment.appbarTitle' => 'Офлайн плащане',
			'pages.offlinePayment.form.paymentNote.label' => 'Бележка за плащане (${_root.common.optional})',
			'pages.offlinePayment.form.paymentNote.hint' => 'Въведете някакъв текст...',
			'pages.offlinePayment.extra.payAmount' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Сума за плащане: '), amount, ]), 
			'pages.offlinePayment.extra.accountHolderName' => 'Име на титуляря на сметката',
			'pages.offlinePayment.extra.accountNumber' => 'Номер на сметка',
			'pages.offlinePayment.extra.swiftCode' => 'SWIFT код',
			'pages.offlinePayment.extra.branch' => 'Клон',
			'pages.offlinePayment.extra.fileTypeHint' => ({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [ const TextSpan(text: 'Изберете само файлове във формат '), fileType('JPG, PNG,PDF'), const TextSpan(text: ' или '), fileType('DOC'), const TextSpan(text: '. Размер на файла '), fileSize('2000 KB'), ]), 
			'pages.paymentStatus.success.actionButton' => 'Преглед на фактура',
			'pages.paymentStatus.success.title' => _root.common.thankYou,
			'pages.paymentStatus.success.description' => 'Ще прегледаме плащането и ще го одобрим в рамките на 24 часа.',
			'pages.paymentStatus.fail.actionButton' => 'Опитай отново',
			'pages.paymentStatus.fail.title' => 'Упс! Плащането е неуспешно',
			'pages.paymentStatus.fail.description' => 'Вашата транзакция е неуспешна поради техническа грешка.',
			'pages.propertyDetails.extra.landlord' => ({required InlineSpan landlordName}) => TextSpan(children: [ TextSpan(text: '${_root.common.landlord}: '), landlordName, ]), 
			'pages.propertyDetails.extra.ratingReviews' => ({required InlineSpan rating, required InlineSpanBuilder reviews}) => TextSpan(children: [ rating, const TextSpan(text: ' '), reviews(_root.common.reviews), ]), 
			'pages.propertyDetails.extra.features' => ({required InlineSpanBuilder fa}) => TextSpan(children: [ const TextSpan(text: 'Характеристики '), fa('(Удобства и съоръжения)'), ]), 
			'pages.propertyDetails.extra.selectRentalPeriod' => 'Изберете период на наемане',
			'pages.propertyDetails.extra.writeAReview' => '+ Напиши отзив',
			'pages.search.appbarTitle' => 'Търсене',
			'pages.search.extra.hint' => 'Търсене на парцели, апартаменти, стаи...',
			'pages.search.extra.noRecentSearch' => 'Нямате скорошни търсения.',
			'pages.subscriptionPlan.appbarTitle' => 'Изберете Вашия план',
			'pages.subscriptionPlan.extra.subscriptionPaymentSuccess' => 'Плащането на абонамента е успешно.\nВече можете да получите достъп до абонираните функции.',
			'pages.landlordMaintenanceReport.totalMaintenanceCost' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Обща цена за поддръжка: '), amount, ]), 
			'pages.landlordMaintenanceReport.maintenancePending' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}',
			'pages.landlordMaintenanceReport.maintenanceProcessing' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}',
			'pages.landlordMaintenanceReport.maintenanceCompleted' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}',
			'pages.landlordMaintenanceReport.maintenanceRejected' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}',
			'enums.propertyStatus.allProperty' => 'Всички имоти',
			'enums.propertyStatus.pending' => 'В процес',
			'enums.propertyStatus.active' => 'Активен',
			'enums.propertyStatus.inactive' => 'Неактивен',
			'enums.propertyStatus.rejected' => 'Отхвърлен',
			'enums.propertyType.rent' => 'Наем',
			'enums.propertyType.sale' => 'Продажба',
			'enums.propertyCategory.apartment' => 'Апартамент',
			'enums.propertyCategory.house' => 'Къща',
			'enums.propertyCategory.commercial' => 'Търговски',
			'enums.propertyCategory.land' => 'Земя',
			'enums.propertyCategory.room' => 'Стая',
			'enums.propertyCategory.unitOrFlat' => 'Единица / Апартамент',
			'enums.propertyCategory.bungalow' => 'Бунгало',
			'enums.propertyCategory.plot' => 'Парцел',
			'enums.applicationStatus.all' => 'Всички',
			'enums.applicationStatus.pending' => 'В процес',
			'enums.applicationStatus.processing' => 'Обработва се',
			'enums.applicationStatus.approved' => 'Одобрен',
			'enums.applicationStatus.rejected' => 'Отхвърлен',
			'enums.myRentStatus.pending' => 'В процес',
			'enums.myRentStatus.processing' => 'Обработва се',
			'enums.myRentStatus.active' => 'Активен',
			'enums.myRentStatus.expired' => 'Изтекъл',
			'enums.myRentStatus.cancelled' => 'Отменен',
			'enums.maintenanceStatus.pending' => 'В процес',
			'enums.maintenanceStatus.processing' => 'Обработва се',
			'enums.maintenanceStatus.rejected' => 'Отхвърлен',
			'enums.maintenanceStatus.completed' => 'Завършен',
			'enums.tenantProfileType.privateIndividual' => 'Частно лице (Индивидуално)',
			'enums.tenantProfileType.company' => 'Компания',
			'enums.tenantType.newTenant' => 'Нов наемател',
			'enums.tenantType.activeTenant' => 'Активен наемател',
			'enums.tenantType.expiredTenant' => 'Изтекъл наемател',
			'enums.paymentStatus.all' => 'Всички',
			'enums.paymentStatus.pending' => 'В процес',
			'enums.paymentStatus.paid' => 'Платен',
			'enums.paymentStatus.unpaid' => 'Неплатен',
			'enums.paymentStatus.rejected' => 'Отхвърлен',
			'enums.paymentStatus.refund' => 'Възстановяване',
			'enums.paymentOptions.onlinePayment' => 'Онлайн плащане',
			'enums.paymentOptions.offlinePayment' => 'Офлайн плащане',
			'enums.paymentType.securityDeposit' => 'Гаранционен депозит',
			'enums.paymentType.rentPayment' => 'Плащане на наем',
			'enums.paymentType.subscription' => 'Абонамент',
			'enums.gender.male' => 'Мъж',
			'enums.gender.female' => 'Жена',
			'enums.gender.other' => 'Друг',
			'enums.ecRelation.wife' => 'Съпруга',
			'enums.ecRelation.parent' => 'Родител',
			'enums.ecRelation.friend' => 'Приятел',
			'enums.ecRelation.brother' => 'Брат',
			'enums.ecRelation.sister' => 'Сестра',
			'enums.ecRelation.child' => 'Дете',
			'enums.vehicleType.car' => 'Автомобил',
			'enums.vehicleType.motorcycles' => 'Мотоциклети',
			'enums.vehicleType.lorry' => 'Камион',
			'enums.sortBy.lowToHigh' => 'От ниско към високо',
			'enums.sortBy.highToLow' => 'От високо към ниско',
			'enums.residentialType.flat' => 'Апартамент (флат)',
			'enums.residentialType.apartment' => 'Апартамент',
			'enums.residentialType.condominium' => 'Етажна собственост',
			'enums.residentialType.serviceResidence' => 'Сервизен апартамент',
			'enums.residentialType.studio' => 'Студио',
			'enums.residentialType.duplex' => 'Двуетажен',
			'enums.residentialType.townhouseCondo' => 'Таунхаус етажна собственост',
			'enums.residentialType.condo' => 'Етажна собственост / Сервизен апартамент / Пентхаус',
			'enums.residentialType.house' => 'Къщи',
			'enums.residentialType.shoplot' => 'Търговски обект',
			'enums.residentialType.sharing' => 'Споделяне на къща / Апартамент',
			'enums.residentialType.others' => 'Други',
			'enums.floorRange.high' => 'Висок',
			'enums.floorRange.medium' => 'Среден',
			'enums.floorRange.low' => 'Нисък',
			'enums.furnishings.fullyFurnished' => 'Напълно обзаведен',
			'enums.furnishings.partiallyFurnished' => 'Частично обзаведен',
			'enums.furnishings.notFurnished' => 'Необзаведен',
			'enums.commercialPropertyType.officeSpace' => 'Офис площ',
			'enums.commercialPropertyType.retailSpace' => 'Търговска площ',
			'enums.commercialPropertyType.shopLot' => 'Търговски обект',
			'enums.commercialPropertyType.warehouseFactory' => 'Склад / Фабрика',
			'enums.commercialPropertyType.hotelResort' => 'Хотел / Курорт',
			'enums.commercialPropertyType.sofo' => 'Софо (SOFO)',
			'enums.commercialPropertyType.soho' => 'Сохо (SOHO)',
			'enums.commercialPropertyType.sovo' => 'Сово (SOVO)',
			'enums.commercialPropertyType.others' => 'Други',
			'enums.landPropertyType.residential' => 'Жилищен',
			'enums.landPropertyType.industrial' => 'Индустриален',
			'enums.landPropertyType.agricultural' => 'Земеделски',
			'enums.landPropertyType.commercial' => 'Търговски',
			'enums.landPropertyType.mixedDevelopment' => 'Смесено развитие',
			'enums.landPropertyType.others' => 'Други',
			'enums.minimumRentalPeriod.sixMonths' => '6 Месеца',
			'enums.minimumRentalPeriod.oneYear' => '1 Година',
			'enums.minimumRentalPeriod.oneAndHalfYears' => '1.5 Години',
			'enums.minimumRentalPeriod.twoYears' => '2 Години',
			'enums.minimumRentalPeriod.twoAndHalfYears' => '2.5 Години',
			'enums.dropdownDateFilter.daily' => 'Дневен',
			'enums.dropdownDateFilter.weekly' => 'Седмичен',
			'enums.dropdownDateFilter.monthly' => 'Месечен',
			'enums.dropdownDateFilter.yearly' => 'Годишен',
			'enums.dropdownDateFilter.custom' => 'Персонализиран',
			'enums.bungalowType.modern' => 'Модерен',
			'enums.bungalowType.cottage' => 'Вила',
			'enums.bungalowType.luxury' => 'Луксозен',
			'enums.bungalowType.ecoSmart' => 'Еко / Интелигентен',
			'enums.bungalowType.beachSide' => 'Крайбрежен',
			'enums.bungalowType.others' => 'Други',
			_ => null,
		};
	}
}
