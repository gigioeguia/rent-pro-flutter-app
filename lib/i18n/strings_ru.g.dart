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
class TranslationsRu with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsRu({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ru,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ru>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsRu _root = this; // ignore: unused_field

	@override 
	TranslationsRu $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsRu(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$ru common = _Translations$common$ru._(_root);
	@override late final _Translations$exceptions$ru exceptions = _Translations$exceptions$ru._(_root);
	@override late final _Translations$prompt$ru prompt = _Translations$prompt$ru._(_root);
	@override late final _Translations$form$ru form = _Translations$form$ru._(_root);
	@override late final _Translations$action$ru action = _Translations$action$ru._(_root);
	@override late final _Translations$pages$ru pages = _Translations$pages$ru._(_root);
	@override late final _Translations$enums$ru enums = _Translations$enums$ru._(_root);
}

// Path: common
class _Translations$common$ru implements Translations$common$en {
	_Translations$common$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get profile => 'Профиль';
	@override String get language => 'Язык';
	@override String get subscriptionPlan => 'План Подписки';
	@override String get contactUs => 'Свяжитесь с нами';
	@override String get termsAndConditions => 'Условия и положения';
	@override String get aboutUs => 'О нас';
	@override String get logout => 'Выйти';
	@override String get editProfile => 'Редактировать профиль';
	@override String get fullName => 'Полное имя';
	@override String get email => 'Электронная почта';
	@override String get mobileNumber => 'Номер телефона';
	@override String get address => 'Адрес';
	@override String get postalCode => 'Почтовый индекс';
	@override String get city => 'Город';
	@override String get country => 'Страна';
	@override String get state => 'Регион/Область';
	@override String get password => 'Пароль';
	@override String get forgotPassword => 'Забыли пароль';
	@override String get tenant => 'Арендатор';
	@override String get landlord => 'Арендодатель';
	@override String get cancelRenting => 'Отменить аренду';
	@override String get startDate => 'Дата начала';
	@override String get endDate => 'Дата окончания';
	@override String get fromDate => 'С даты';
	@override String get toDate => 'По дату';
	@override String get online => 'Онлайн';
	@override String get bankList => 'Список банков';
	@override String get withdrawMethod => 'Метод вывода средств';
	@override String get uploadPaymentReceipt => 'Загрузить квитанцию об оплате';
	@override TextSpan offlinePaymentNote({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [
		const TextSpan(text: 'Примечание: '),
		note('Оплата требует ручного одобрения администратором в течение'),
		const TextSpan(text: ' '),
		duraion('24-48 часов.'),
	]);
	@override String get reviews => 'Отзывы';
	@override String get description => 'Описание';
	@override String get about => 'О проекте';
	@override String get propertyTypes => 'Типы недвижимости';
	@override String get features => 'Особенности';
	@override String get floorPlans => 'Планировки этажей';
	@override String get buildingDetails => 'Детали здания';
	@override String get buildingName => 'Название здания';
	@override String get propertyAddress => 'Адрес недвижимости';
	@override String get completionYear => 'Год постройки';
	@override String get lotNumber => 'Номер участка';
	@override String get residentialType => 'Тип жилья';
	@override String get furnishings => 'Меблировка';
	@override String get floorRange => 'Диапазон этажей';
	@override String get bedrooms => 'Спальни';
	@override String get bathrooms => 'Ванные комнаты';
	@override String get propertySize => 'Размер недвижимости';
	@override String get rentalPeriod => 'Период аренды';
	@override String get securityDeposit => 'Страховой депозит';
	@override String get utilityBill => 'Счет за коммунальные услуги';
	@override String get facilities => 'Удобства';
	@override String get amenities => 'Благоустройство';
	@override String get expiringReason => 'Причина истечения срока';
	@override String get tenantDetails => 'Данные арендатора';
	@override String get typeOfTenant => 'Тип арендатора';
	@override String get tenantName => 'Имя арендатора';
	@override String get nidPassport => 'УДОЛ/Паспорт';
	@override String get nidPassportId => '${_root.common.nidPassport} ID';
	@override String get tenantId => 'ID арендатора';
	@override String get dateOfBirth => 'Дата рождения';
	@override String get gender => 'Пол';
	@override String get nominee => 'Преемник';
	@override String get name => 'Имя';
	@override String get optional => 'Необязательно';
	@override String get nomineeName => '${_root.common.nominee} ${_root.common.name}';
	@override String get nomineeEmail => '${_root.common.nominee} ${_root.common.email}';
	@override late final _Translations$common$nomineeMobile$ru nomineeMobile = _Translations$common$nomineeMobile$ru._(_root);
	@override String get emergencyContact => 'Контакт для экстренной связи';
	@override String get relation => 'Отношение';
	@override String get relationWith => '${_root.common.relation} С';
	@override String get relationWithYou => '${_root.common.relationWith} Вами';
	@override String get company => 'Компания';
	@override String get companyName => '${_root.common.company} ${_root.common.name}';
	@override String get companySSMNo => '${_root.common.company} Номер SSM';
	@override String get workplace => 'Место работы';
	@override String get officePhoneNo => 'Номер офисного телефона';
	@override String get officeMobileNo => 'Офисный ${_root.common.mobileNumber}';
	@override String get vehicle => 'Транспортное средство';
	@override late final _Translations$common$vehiclesInfo$ru vehiclesInfo = _Translations$common$vehiclesInfo$ru._(_root);
	@override String get vehiclesType => '${_root.common.vehicle} Тип';
	@override late final _Translations$common$vehicleRegistrationNo$ru vehicleRegistrationNo = _Translations$common$vehicleRegistrationNo$ru._(_root);
	@override String get vehicleBrand => '${_root.common.vehicle} Марка';
	@override String get rentProperty => 'Арендовать недвижимость';
	@override String get propertyDetails => 'Детали недвижимости';
	@override String get propertyId => 'ID недвижимости';
	@override String get propertyType => 'Тип недвижимости';
	@override String get propertyName => 'Название недвижимости';
	@override String get paymentDetails => 'Детали платежа';
	@override String get monthlyRent => 'Ежемесячная аренда';
	@override String get thisMonthPayment => 'Платеж за этот месяц';
	@override String get totalPaidRent => 'Общая оплаченная аренда';
	@override String get dueRent => 'Просроченная аренда';
	@override String get rentStartDate => 'Аренда ${_root.common.startDate}';
	@override String get rentEndDate => 'Аренда ${_root.common.endDate}';
	@override String get status => 'Статус';
	@override String get rentAgreementPdf => 'Договор аренды PDF';
	@override String get noFile => 'Нет файла';
	@override String get tenantImageOp => 'Фото арендатора ${_root.common.optional}';
	@override String get addNewVechicle => 'Добавить новое транспортное средство';
	@override String get uploadNidPassport => 'Загрузить УДОЛ/Паспорт';
	@override String get nidPassportUploadNote => 'Принимаются только файлы-изображения. Ограничение файла до 2,5 МБ.';
	@override String get search => 'Поиск';
	@override String get sortBy => 'Сортировать по';
	@override String get subscription => 'Подписка';
	@override String get downloading => 'Загрузка...';
	@override String get downloadSuccess => 'Файл успешно загружен!';
	@override String get addPropertyBannerTitle => 'Хотите сдать свою недвижимость в аренду?';
	@override String get application => 'Заявка';
	@override String get tenantHasPaidDeposit => 'Арендатор оплатил депозит.';
	@override String get askProcessingRentApplication => 'Вы уверены, что хотите обработать этот запрос на аренду недвижимости?';
	@override String get dateAndTime => 'Дата и время';
	@override String get applicationDetails => 'Детали заявки';
	@override String get depositStatus => 'Статус депозита';
	@override String get uploadRentAgreement => 'Загрузить договор аренды';
	@override String get uploadFilePDF => 'Загрузить файл (PDF)';
	@override String get askSelectRentAgreement => 'Пожалуйста, выберите файл документа договора.';
	@override String get landlordRentAgreementPDF => 'Договор аренды арендодателя PDF';
	@override String get tenantRentAgreementPDF => 'Договор аренды арендатора PDF';
	@override TextSpan landlordApplicationApproveNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Примечание: '),
		note('Одобряйте заявку только после того, как арендатор внесет депозит.'),
	]);
	@override String get reasonOfRejection => 'Причина отказа';
	@override String get youveRejectedThisApplication => 'Вы отклонили эту заявку';
	@override String get landlordDetails => 'Данные арендодателя';
	@override String get landlordName => 'Имя арендодателя';
	@override String get downloadRentAgreement => 'Скачать договор аренды';
	@override TextSpan acceptTermsConditions({required InlineSpanBuilder toc}) => TextSpan(children: [
		const TextSpan(text: 'Принять '),
		toc('Условия и положения'),
	]);
	@override TextSpan tenantAgreementSignNote1({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Примечание: '),
		note('Пожалуйста, скачайте и прочтите договор. Отправьте подписанный договор арендодателю через WhatsApp или по электронной почте.'),
	]);
	@override TextSpan tenantAgreementSignNote2({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Примечание: '),
		note('Арендодатель одобряет заявку, когда арендатор оплачивает страховой депозит, коммунальные услуги и арендную плату за один месяц вперед.'),
	]);
	@override TextSpan completeRentAgreementPdf({required InlineSpanBuilder complete}) => TextSpan(children: [
		const TextSpan(text: 'Договор аренды (PDF) '),
		complete('Полный договор'),
	]);
	@override TextSpan tenantApplicationDepositNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Примечание: '),
		note('Арендодатель одобряет заявку, когда арендатор оплачивает страховой депозит, коммунальные услуги и арендную плату за один месяц вперед.'),
	]);
	@override String get whatsapp => 'Whatsapp';
	@override String get applicationList => 'Список заявок';
	@override String get viewDetails => 'Посмотреть детали';
	@override String get searchHint => '${_root.common.search}...';
	@override String get home => 'Главная';
	@override String get dashboard => 'Панель управления';
	@override String get tenants => 'Арендаторы';
	@override String get maintenance => 'Обслуживание';
	@override String get maintenanceList => 'Список обслуживания';
	@override String get maintenanceReport => 'Отчет об обслуживании';
	@override String get labor => 'Рабочий';
	@override String get applications => 'Заявки';
	@override String get rentInvitation => 'Приглашение к аренде';
	@override String get payment => 'Оплата';
	@override String get rentPayment => 'Оплата аренды';
	@override String get depositUtilityPayment => 'Депозит и оплата коммунальных услуг';
	@override String get refundRequest => 'Запрос на возврат средств';
	@override String get withdrawRequest => 'Запрос на вывод средств';
	@override String get myProperty => 'Моя недвижимость';
	@override String get myRent => 'Моя аренда';
	@override String get wishlist => 'Список желаемого';
	@override String get properties => 'Недвижимость';
	@override String get allProperties => 'Вся недвижимость';
	@override String get totalPropery => 'Всего недвижимости';
	@override String get occupied => 'Занято';
	@override String get vacant => 'Свободно';
	@override String get accounting => 'Бухгалтерия';
	@override String get totalIncome => 'Общий доход';
	@override String get totalExpense => 'Общие расходы';
	@override String get currentBalance => 'Текущий баланс';
	@override String get totalWithdrawal => 'Всего (выведено)';
	@override String get totalProperties => 'Всего недвижимости';
	@override String get totalTenant => 'Всего арендаторов';
	@override String get totalRentPaid => 'Общая оплаченная аренда';
	@override String get totalRentDue => 'Общая просроченная аренда';
	@override String get totalApplication => 'Всего заявок';
	@override String get pendingApplication => 'Ожидающие заявки';
	@override String get processingApplication => 'Обрабатываемые заявки';
	@override String get approveApplication => 'Одобренные заявки';
	@override String get rejectApplication => 'Отклоненные заявки';
	@override String get maintenanceCost => 'Стоимость обслуживания';
	@override String get transactionSummary => 'Сводка транзакций';
	@override String get maintenanceRequest => 'Запрос на обслуживание';
	@override String get notifications => 'Уведомления';
	@override String get myProperties => 'Моя недвижимость';
	@override String get recommendationProperties => 'Рекомендованные объекты';
	@override String get laborList => 'Список рабочих';
	@override String get addLabor => 'Добавить рабочего';
	@override String get laborDetails => 'Детали о рабочем';
	@override String get laborSalary => 'Зарплата рабочего';
	@override String get editLabor => 'Редактировать рабочего';
	@override String get addNewLabor => 'Добавить нового рабочего';
	@override String get enterAmount => 'Введите сумму';
	@override String get maintenanceDetails => 'Детали обслуживания';
	@override String get laborName => 'Имя рабочего';
	@override String get comment => 'Комментарий';
	@override String get image => 'Изображение';
	@override String get complete => 'Завершено';
	@override String get details => 'Детали';
	@override String get title => 'Заголовок';
	@override String get date => 'Дата';
	@override String get reason => 'Причина';
	@override String get edit => 'Редактировать';
	@override String get property => 'Недвижимость';
	@override String get completeYourProfile => 'Заполните свой профиль';
	@override String get profileImage => 'Изображение профиля';
	@override String get imagePickHint => 'Только изображения JPEG и PNG с максимальным размером 120x120 пикселей.';
	@override String get invoiceId => 'ID счета';
	@override String get depositAmount => 'Сумма депозита';
	@override String get landlordPhone => 'Телефон арендодателя';
	@override String get rentalAdvance => 'Аренда (аванс)';
	@override String get totalAmount => 'Общая сумма';
	@override String get rentAmount => 'Сумма аренды';
	@override String get adminCharge => 'Административный сбор';
	@override String get editAccount => 'Редактировать аккаунт';
	@override String get addNewAccount => 'Добавить новый аккаунт';
	@override String get transactionId => 'ID транзакции';
	@override String get transactionType => 'Тип транзакции';
	@override String get requestDate => 'Дата запроса';
	@override String get amount => 'Сумма';
	@override String get fee => 'Комиссия';
	@override String get paymentStatus => 'Статус платежа';
	@override String get generatedTime => 'Время генерации';
	@override TextSpan systemGeneratedReportHint({required InlineSpan appName}) => TextSpan(children: [
		const TextSpan(text: 'Это системно сгенерированный отчет '),
		appName,
	]);
	@override String get withdrawHistory => 'История вывода средств';
	@override String get history => 'История';
	@override String get withdrawAmount => 'Сумма вывода';
	@override String get availableBalance => 'Доступный баланс';
	@override String get withdrawCharge => 'Комиссия за вывод';
	@override String get paymentMethod => 'Метод оплаты';
	@override String get requestSendSuccess => 'Запрос успешно отправлен!';
	@override String get paymentReceiptSubmitSuccess => 'Квитанция об оплате успешно отправлена.';
	@override String get refundReason => 'Причина возврата средств';
	@override String get note => 'Примечание';
	@override String get refundReceiveSuccess => 'Возврат средств успешно получен.';
	@override String get downloadPaymentReceipt => 'Скачать квитанцию об оплате';
	@override String get invoice => 'Счет-фактура';
	@override String get selectPropertyToSeeInvoice => 'Выберите недвижимость, чтобы увидеть номер счета...';
	@override String get bankAccName => 'Имя владельца банковского счета';
	@override String get bankName => 'Название банка';
	@override String get bankAccNum => 'Номер банковского счета';
	@override String get thankYou => 'Спасибо!';
	@override String get basicInfo => 'Основная информация';
	@override String get descriptionPricing => 'Описание и цены';
	@override String get contact => 'Контакты';
	@override String get photos => 'Фотографии';
	@override String get successfullySubmitted => 'Успешно отправлено!';
	@override String get editProperty => 'Редактировать недвижимость';
	@override String get addNewProperty => 'Добавить новую недвижимость';
	@override String get propertyManageRequestSuccess => 'Ваше объявление было отправлено на проверку.';
	@override String get postAnotherProperty => 'Разместить еще одну недвижимость';
	@override String get browseYourProperty => 'Просмотреть вашу недвижимость';
	@override TextSpan stepIndicator({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [
		const TextSpan(text: 'Шаг '),
		step,
		const TextSpan(text: ' из '),
		totalSteps,
	]);
	@override String get whatWouldYouLikeToPost => 'Что бы вы хотели разместить?';
	@override String get category => 'Категория';
	@override String get invalidCategory => 'Неверная категория';
	@override String get unitNumber => 'Номер блока';
	@override String get sqft => 'кв.фут.';
	@override String get propertySizeMustBeGreaterThan0 => 'Размер недвижимости должен быть больше нуля';
	@override String get whatAreTheFacility => 'Какие есть удобства?';
	@override String get whatAreTheAmenity => 'Какие есть благоустройства?';
	@override String get parkingLot => 'Парковочное место';
	@override String get houseType => 'Тип дома';
	@override String get value => 'Значение';
	@override String get unitLotSize => 'Размер блока / участка';
	@override String get landSize => 'Размер земли';
	@override String get acres => 'акр(ов)';
	@override String get roomSize => 'Размер комнаты';
	@override String get askTenantPreference => 'Каковы ваши предпочтения относительно арендатора?';
	@override String get couple => 'Пара';
	@override String describeTheProperty({required String propertyType}) => 'Опишите ${propertyType}';
	@override String get adTitle => 'Заголовок объявления';
	@override String get minimumRentalPeriod => 'Минимальный период аренды';
	@override String get whatsappNumber => '${_root.common.whatsapp} Номер';
	@override String get hideOrDisplayEmail => 'Скрыть или показать адрес электронной почты';
	@override String thankYouForPostingProperty({required String appName}) => 'Спасибо за размещение на ${appName}!';
	@override String get propertyList => 'Список недвижимости';
	@override String get newInviteRent => 'Новое приглашение к аренде';
	@override String get rentAgreement => 'Договор аренды';
	@override String get rentDetails => 'Детали аренды';
	@override TextSpan landlordRentInvitationPendingNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Примечание: '),
		note('Пожалуйста, дождитесь, пока арендатор примет приглашение.'),
	]);
	@override String get rent => 'Аренда';
	@override String get editTenant => 'Редактировать арендатора';
	@override String get addNewTenant => 'Добавить нового арендатора';
	@override String get shareInstallLink => 'Поделиться ссылкой для установки';
	@override String get tenantList => 'Список арендаторов';
	@override String get editMaintenanceRequest => 'Редактировать запрос на обслуживание';
	@override String get addNewMaintenance => 'Добавить новое обслуживание';
	@override String get landlordId => 'ID арендодателя';
	@override TextSpan tenantAgrementUnderReviewNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Примечание '),
		note('Ваш договор находится на рассмотрении. Пожалуйста, подождите, пока арендодатель одобрит вашу аренду.'),
	]);
	@override String get editReview => 'Редактировать отзыв';
	@override String get writeAReview => 'Написать отзыв';
	@override String get selectRating => 'Выберите рейтинг';
	@override String get enterYourOpinion => 'Введите ваше мнение';
	@override String get askToEnterReviewMsg => 'Пожалуйста, введите сообщение для отзыва';
	@override String get pressBackAgainToExit => 'Нажмите \'Назад\' еще раз, чтобы выйти.';
	@override String get selectPaymentMethod => 'Выберите метод оплаты';
	@override String get filter => 'Фильтр';
	@override String get perMonth => '/1 Месяц';
	@override String searchHintWithAppName({required String appName}) => 'Искать что-либо в ${appName}...';
	@override String get propertyInfo => 'Информация о недвижимости';
	@override String get units => 'Блоки';
	@override String get depositPeriod => 'Период депозита';
	@override String get facilitiesList => 'Список удобств';
	@override String get facility => 'Удобство';
	@override String get amenity => 'Благоустройство';
	@override String get amenitiesList => 'Список благоустройств';
	@override String get addNewFacility => 'Добавить новое удобство';
	@override String get editFacility => 'Редактировать удобство';
	@override String get facilityName => 'Название удобства';
	@override String get amenityName => 'Название благоустройства';
	@override String get addNewAmenity => 'Добавить новое благоустройство';
	@override String get editAmenity => 'Редактировать благоустройство';
	@override String get family => 'Семья';
	@override String get lateFee => 'Штраф за просрочку';
	@override String get lateFeeAfterDays => '${_root.common.lateFee} Через (Дней)';
	@override String propertyPricing({required String propertyType}) => 'Цены ${propertyType}';
	@override String get thankYouSoMuchYouHaveJustPublishedYourProperty => 'Большое спасибо, вы только что опубликовали свою недвижимость';
	@override String get titleAndDescription => 'Заголовок и описание';
	@override String get rentPricing => 'Цены на аренду';
	@override String get step => 'Шаг';
	@override String get of => 'ИЗ';
	@override String get pricing => 'Цены';
	@override String get sameRentForAllUnit => 'Одинаковая аренда для всех блоков';
	@override String get unit => 'блок';
	@override String get pleaseSelectAnUnitFirst => 'Пожалуйста, выберите сначала блок.';
	@override String get saleAmount => 'Сумма продажи';
	@override String get selectCategory => 'Выберите категорию';
	@override String get pleaseSelectACategory => 'Пожалуйста, выберите категорию';
	@override String get pleaseEnterAdTitle => 'Пожалуйста, введите заголовок объявления';
	@override String get addCoverPhoto => 'Добавить обложку';
	@override String get findAProperty => 'Найти недвижимость';
	@override String get categories => 'Категории';
	@override String get recmmendedProperties => 'Рекомендованные объекты';
	@override String get recentSearch => 'Недавний поиск';
	@override String get pleaseEnterYourAccountNumber => 'Пожалуйста, введите номер вашего счета.';
	@override String get pleaseSelectALanguageToContinue => 'Пожалуйста, выберите язык, чтобы продолжить.';
	@override String get subscribe => 'Подписаться';
	@override String get noFacilitiesFound => 'Удобства не найдены!';
	@override String get invalidLaborDetailsPleaseTryAgain => 'Неверные данные рабочего, попробуйте снова';
	@override String get maintenanceWork => 'Работы по обслуживанию';
	@override String get selectLabor => 'Выберите рабочего';
	@override String get enterMaintenanceCost => 'Введите стоимость обслуживания';
	@override String get pleaseEnterMaintenanceCost => 'Пожалуйста, введите стоимость обслуживания';
	@override String get writeComment => 'Напишите комментарий';
	@override String get maintenancePending => 'Обслуживание в ожидании';
	@override String get yourEarnings => 'Ваш доход';
	@override String get totalPaid => 'Всего оплачено';
	@override String get linkANewBankAccount => 'Привязать новый банковский счет';
	@override String get payoutRequest => 'Запрос на выплату';
}

// Path: exceptions
class _Translations$exceptions$ru implements Translations$exceptions$en {
	_Translations$exceptions$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get somethingWentWrong => 'Что-то пошло не так, пожалуйста, попробуйте еще раз';
	@override String get noNidPassport => 'Изображение УДОЛ/Паспорта не предоставлено.';
	@override String get noRentPropertyFound => 'Не найдена недвижимость в аренде для этого арендатора.';
	@override String get noPropertyFoundWithKeyWord => 'Недвижимость не найдена!\nПожалуйста, попробуйте с другими ключевыми словами';
	@override String get noSubscriptionFoundRefreshPage => 'План подписки не найден!\nПожалуйста, обновите страницу и попробуйте еще раз.';
	@override String invalidApiDataRefreshPage({required String dataType}) => 'Неверные данные ${dataType}! Пожалуйста, обновите страницу и попробуйте еще раз.';
	@override String get invalidDownloadUrl => 'Неверный URL для скачивания!';
	@override String failedToSaveFile({required String error}) => 'Не удалось сохранить файл! ${error}';
	@override String errorOpeningFile({required String error}) => 'Ошибка при открытии файла! ${error}';
	@override String get noVehicleInfoProvided => 'Не предоставлена информация о транспортном средстве.';
	@override String get yourApplicationRejected => 'Ваша заявка была отклонена';
	@override late final _Translations$exceptions$noApplicationFoundHint$ru noApplicationFoundHint = _Translations$exceptions$noApplicationFoundHint$ru._(_root);
	@override late final _Translations$exceptions$noPropertyFoundHint$ru noPropertyFoundHint = _Translations$exceptions$noPropertyFoundHint$ru._(_root);
	@override String get noImageProvided => 'Изображение не предоставлено';
	@override late final _Translations$exceptions$noStatusMaintenantFound$ru noStatusMaintenantFound = _Translations$exceptions$noStatusMaintenantFound$ru._(_root);
	@override String get noDepositFound => 'Страховой депозит не найден!\nВы сможете увидеть страховые депозиты, когда они станут доступны';
	@override String get noRentPaymentFound => 'Оплата аренды не найдена!\nВы сможете увидеть платежи по аренде, когда они станут доступны';
	@override String get transactionSummaryApiException => 'Не удалось получить сводку транзакций.';
	@override String get noWithdrawRequestFound => 'Запросов не найдено!\nПожалуйста, попробуйте создать запрос на вывод средств, чтобы увидеть его здесь.';
	@override String get withdrawRequestNotApproved => 'Этот запрос на вывод средств не был одобрен!.';
	@override String get nonZeroError => 'Пожалуйста, введите действительную сумму, большую нуля.';
	@override String minAmountError({required String minValue}) => 'Сумма должна быть не менее ${minValue}.';
	@override String maxAmountError({required String maxValue}) => 'Сумма не должна превышать ${maxValue}.';
	@override String get selectPaymentMethodHint => 'Пожалуйста, сначала выберите способ оплаты.';
	@override late final _Translations$exceptions$noStatusRefundReqFound$ru noStatusRefundReqFound = _Translations$exceptions$noStatusRefundReqFound$ru._(_root);
	@override late final _Translations$exceptions$refundRequestHint$ru refundRequestHint = _Translations$exceptions$refundRequestHint$ru._(_root);
	@override String oneToTenRequiredField({required String value}) => 'Пожалуйста, выберите количество ${value}';
	@override String get invalidDateRange => 'Неверный диапазон дат.';
	@override String valueMustBeGreaterThanZero({required String value}) => '${value} должно быть больше нуля.';
	@override late final _Translations$exceptions$editProperty$ru editProperty = _Translations$exceptions$editProperty$ru._(_root);
	@override late final _Translations$exceptions$rentInvitation$ru rentInvitation = _Translations$exceptions$rentInvitation$ru._(_root);
	@override String get notenantFoundList => 'Арендаторы не найдены!\nПожалуйста, попробуйте добавить арендатора, чтобы увидеть его здесь.';
	@override String get noFeaturesProvided => 'Особенности не предоставлены.';
	@override String get noNotificationFound => 'Уведомления отсутствуют.\nВы сможете увидеть свои уведомления здесь, когда они станут доступны.';
	@override String get noFacilitiesFound => 'Удобства не найдены.';
	@override String get noAmenitiesFound => 'Благоустройства не найдены!';
	@override String get noLaborFound => 'Рабочие не найдены\nПожалуйста, попробуйте еще раз позже.';
	@override String get areYouSureYouWantToRemoveThisUnit => 'Вы уверены, что хотите удалить этот блок?';
}

// Path: prompt
class _Translations$prompt$ru implements Translations$prompt$en {
	_Translations$prompt$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$logout$ru logout = _Translations$prompt$logout$ru._(_root);
	@override late final _Translations$prompt$application$ru application = _Translations$prompt$application$ru._(_root);
	@override late final _Translations$prompt$labor$ru labor = _Translations$prompt$labor$ru._(_root);
	@override late final _Translations$prompt$maintenanceRequest$ru maintenanceRequest = _Translations$prompt$maintenanceRequest$ru._(_root);
	@override late final _Translations$prompt$withdrawMethod$ru withdrawMethod = _Translations$prompt$withdrawMethod$ru._(_root);
	@override late final _Translations$prompt$unsavedChanges$ru unsavedChanges = _Translations$prompt$unsavedChanges$ru._(_root);
	@override late final _Translations$prompt$property$ru property = _Translations$prompt$property$ru._(_root);
	@override late final _Translations$prompt$rentInvitation$ru rentInvitation = _Translations$prompt$rentInvitation$ru._(_root);
	@override late final _Translations$prompt$sessionExpired$ru sessionExpired = _Translations$prompt$sessionExpired$ru._(_root);
	@override late final _Translations$prompt$noInternet$ru noInternet = _Translations$prompt$noInternet$ru._(_root);
	@override late final _Translations$prompt$permissionHandler$ru permissionHandler = _Translations$prompt$permissionHandler$ru._(_root);
	@override late final _Translations$prompt$imagePicker$ru imagePicker = _Translations$prompt$imagePicker$ru._(_root);
	@override late final _Translations$prompt$verificationDialog$ru verificationDialog = _Translations$prompt$verificationDialog$ru._(_root);
	@override late final _Translations$prompt$notification$ru notification = _Translations$prompt$notification$ru._(_root);
	@override late final _Translations$prompt$genericDeletePrompt$ru genericDeletePrompt = _Translations$prompt$genericDeletePrompt$ru._(_root);
	@override late final _Translations$prompt$subscriptionModal$ru subscriptionModal = _Translations$prompt$subscriptionModal$ru._(_root);
}

// Path: form
class _Translations$form$ru implements Translations$form$en {
	_Translations$form$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$fullName$ru fullName = _Translations$form$fullName$ru._(_root);
	@override late final _Translations$form$email$ru email = _Translations$form$email$ru._(_root);
	@override late final _Translations$form$password$ru password = _Translations$form$password$ru._(_root);
	@override late final _Translations$form$confirmPassword$ru confirmPassword = _Translations$form$confirmPassword$ru._(_root);
	@override late final _Translations$form$mobileNumber$ru mobileNumber = _Translations$form$mobileNumber$ru._(_root);
	@override late final _Translations$form$address1$ru address1 = _Translations$form$address1$ru._(_root);
	@override late final _Translations$form$address2$ru address2 = _Translations$form$address2$ru._(_root);
	@override late final _Translations$form$postalCode$ru postalCode = _Translations$form$postalCode$ru._(_root);
	@override late final _Translations$form$city$ru city = _Translations$form$city$ru._(_root);
	@override late final _Translations$form$state$ru state = _Translations$form$state$ru._(_root);
	@override late final _Translations$form$country$ru country = _Translations$form$country$ru._(_root);
	@override late final _Translations$form$otp$ru otp = _Translations$form$otp$ru._(_root);
	@override late final _Translations$form$title$ru title = _Translations$form$title$ru._(_root);
	@override late final _Translations$form$date$ru date = _Translations$form$date$ru._(_root);
	@override late final _Translations$form$reason$ru reason = _Translations$form$reason$ru._(_root);
	@override late final _Translations$form$withdrawMethod$ru withdrawMethod = _Translations$form$withdrawMethod$ru._(_root);
	@override late final _Translations$form$fileField$ru fileField = _Translations$form$fileField$ru._(_root);
	@override late final _Translations$form$note$ru note = _Translations$form$note$ru._(_root);
	@override late final _Translations$form$gender$ru gender = _Translations$form$gender$ru._(_root);
	@override late final _Translations$form$anyField$ru anyField = _Translations$form$anyField$ru._(_root);
	@override late final _Translations$form$anyDropdown$ru anyDropdown = _Translations$form$anyDropdown$ru._(_root);
}

// Path: action
class _Translations$action$ru implements Translations$action$en {
	_Translations$action$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get next => 'Далее';
	@override String get getStarted => 'Начать';
	@override String get skip => 'Пропустить';
	@override String get select => 'Выбрать';
	@override String get save => 'Сохранить';
	@override String get signIn => 'Войти';
	@override String get signUp => 'Зарегистрироваться';
	@override String get kContinue => 'Продолжить';
	@override String get clearAll => 'Очистить все';
	@override String get cancelRenting => _root.common.cancelRenting;
	@override String get send => 'Отправить';
	@override String get pay => 'Оплатить';
	@override String get remove => 'Удалить';
	@override String get goBack => 'Назад';
	@override String get buyNow => 'Купить сейчас';
	@override String get no => 'Нет';
	@override String get open => 'Открыть';
	@override String get addProperty => 'Добавить недвижимость';
	@override String get process => 'Обработать';
	@override String get approve => 'Одобрить';
	@override String get reject => 'Отклонить';
	@override String get viewRent => 'Просмотреть аренду';
	@override String get openNavigationMenu => 'Открыть меню навигации';
	@override String get seeAll => 'Смотреть все';
	@override String get update => 'Обновить';
	@override String get printTransaction => 'Распечатать транзакцию';
	@override String get payoutRequest => 'Запрос на выплату';
	@override String get addNew => '+ Добавить новый';
	@override String get sendRequest => 'Отправить запрос';
	@override String get print => 'Распечатать';
	@override String get requestForRefund => 'Запрос на возврат средств';
	@override String get previous => 'Предыдущий';
	@override String get delete => 'Удалить';
	@override String get applyProperty => 'Подать заявку на недвижимость';
	@override String get viewApplication => 'Просмотреть заявку';
	@override String get inviteTenant => 'Пригласить арендатора';
	@override String get inviteRent => 'Пригласить к аренде';
	@override String get cancel => 'Отменить';
	@override String get accept => 'Принять';
	@override String get submit => 'Отправить';
	@override String get yes => 'Да';
	@override String get okay => 'ОК';
	@override String get confirm => 'Подтвердить';
	@override String get apply => 'Подать заявку';
	@override String get reset => 'Сбросить';
	@override String get retry => 'Повторить';
	@override String get viewAll => 'Просмотреть все';
	@override String get addMore => 'Добавить еще';
	@override String get done => 'Готово';
}

// Path: pages
class _Translations$pages$ru implements Translations$pages$en {
	_Translations$pages$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$language$ru language = _Translations$pages$language$ru._(_root);
	@override late final _Translations$pages$onboard$ru onboard = _Translations$pages$onboard$ru._(_root);
	@override late final _Translations$pages$signIn$ru signIn = _Translations$pages$signIn$ru._(_root);
	@override late final _Translations$pages$forgotPassword$ru forgotPassword = _Translations$pages$forgotPassword$ru._(_root);
	@override late final _Translations$pages$otpVerification$ru otpVerification = _Translations$pages$otpVerification$ru._(_root);
	@override late final _Translations$pages$resetPassword$ru resetPassword = _Translations$pages$resetPassword$ru._(_root);
	@override late final _Translations$pages$signUp$ru signUp = _Translations$pages$signUp$ru._(_root);
	@override late final _Translations$pages$welcome$ru welcome = _Translations$pages$welcome$ru._(_root);
	@override late final _Translations$pages$aboutUs$ru aboutUs = _Translations$pages$aboutUs$ru._(_root);
	@override late final _Translations$pages$termsAndConditions$ru termsAndConditions = _Translations$pages$termsAndConditions$ru._(_root);
	@override late final _Translations$pages$notificationList$ru notificationList = _Translations$pages$notificationList$ru._(_root);
	@override late final _Translations$pages$contactUs$ru contactUs = _Translations$pages$contactUs$ru._(_root);
	@override late final _Translations$pages$cancelRenting$ru cancelRenting = _Translations$pages$cancelRenting$ru._(_root);
	@override late final _Translations$pages$invoiceDetails$ru invoiceDetails = _Translations$pages$invoiceDetails$ru._(_root);
	@override late final _Translations$pages$offlinePayment$ru offlinePayment = _Translations$pages$offlinePayment$ru._(_root);
	@override late final _Translations$pages$paymentStatus$ru paymentStatus = _Translations$pages$paymentStatus$ru._(_root);
	@override late final _Translations$pages$propertyDetails$ru propertyDetails = _Translations$pages$propertyDetails$ru._(_root);
	@override late final _Translations$pages$search$ru search = _Translations$pages$search$ru._(_root);
	@override late final _Translations$pages$subscriptionPlan$ru subscriptionPlan = _Translations$pages$subscriptionPlan$ru._(_root);
	@override late final _Translations$pages$landlordMaintenanceReport$ru landlordMaintenanceReport = _Translations$pages$landlordMaintenanceReport$ru._(_root);
}

// Path: enums
class _Translations$enums$ru implements Translations$enums$en {
	_Translations$enums$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$enums$propertyStatus$ru propertyStatus = _Translations$enums$propertyStatus$ru._(_root);
	@override late final _Translations$enums$propertyType$ru propertyType = _Translations$enums$propertyType$ru._(_root);
	@override late final _Translations$enums$propertyCategory$ru propertyCategory = _Translations$enums$propertyCategory$ru._(_root);
	@override late final _Translations$enums$applicationStatus$ru applicationStatus = _Translations$enums$applicationStatus$ru._(_root);
	@override late final _Translations$enums$myRentStatus$ru myRentStatus = _Translations$enums$myRentStatus$ru._(_root);
	@override late final _Translations$enums$maintenanceStatus$ru maintenanceStatus = _Translations$enums$maintenanceStatus$ru._(_root);
	@override late final _Translations$enums$tenantProfileType$ru tenantProfileType = _Translations$enums$tenantProfileType$ru._(_root);
	@override late final _Translations$enums$tenantType$ru tenantType = _Translations$enums$tenantType$ru._(_root);
	@override late final _Translations$enums$paymentStatus$ru paymentStatus = _Translations$enums$paymentStatus$ru._(_root);
	@override late final _Translations$enums$paymentOptions$ru paymentOptions = _Translations$enums$paymentOptions$ru._(_root);
	@override late final _Translations$enums$paymentType$ru paymentType = _Translations$enums$paymentType$ru._(_root);
	@override late final _Translations$enums$gender$ru gender = _Translations$enums$gender$ru._(_root);
	@override late final _Translations$enums$ecRelation$ru ecRelation = _Translations$enums$ecRelation$ru._(_root);
	@override late final _Translations$enums$vehicleType$ru vehicleType = _Translations$enums$vehicleType$ru._(_root);
	@override late final _Translations$enums$sortBy$ru sortBy = _Translations$enums$sortBy$ru._(_root);
	@override late final _Translations$enums$residentialType$ru residentialType = _Translations$enums$residentialType$ru._(_root);
	@override late final _Translations$enums$floorRange$ru floorRange = _Translations$enums$floorRange$ru._(_root);
	@override late final _Translations$enums$furnishings$ru furnishings = _Translations$enums$furnishings$ru._(_root);
	@override late final _Translations$enums$commercialPropertyType$ru commercialPropertyType = _Translations$enums$commercialPropertyType$ru._(_root);
	@override late final _Translations$enums$landPropertyType$ru landPropertyType = _Translations$enums$landPropertyType$ru._(_root);
	@override late final _Translations$enums$minimumRentalPeriod$ru minimumRentalPeriod = _Translations$enums$minimumRentalPeriod$ru._(_root);
	@override late final _Translations$enums$dropdownDateFilter$ru dropdownDateFilter = _Translations$enums$dropdownDateFilter$ru._(_root);
	@override late final _Translations$enums$bungalowType$ru bungalowType = _Translations$enums$bungalowType$ru._(_root);
}

// Path: common.nomineeMobile
class _Translations$common$nomineeMobile$ru implements Translations$common$nomineeMobile$en {
	_Translations$common$nomineeMobile$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get short => '${_root.common.nominee} Моб. номер';
	@override String get full => '${_root.common.nominee} ${_root.common.mobileNumber}';
}

// Path: common.vehiclesInfo
class _Translations$common$vehiclesInfo$ru implements Translations$common$vehiclesInfo$en {
	_Translations$common$vehiclesInfo$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get plain => 'Информация о транспортных средствах';
	@override String get optional => 'Информация о транспортных средствах (${_root.common.optional})';
}

// Path: common.vehicleRegistrationNo
class _Translations$common$vehicleRegistrationNo$ru implements Translations$common$vehicleRegistrationNo$en {
	_Translations$common$vehicleRegistrationNo$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get normal => 'Регистрационный номер ТС';
	@override String get short => 'Рег. номер';
	@override String get alt => 'Номерной знак';
}

// Path: exceptions.noApplicationFoundHint
class _Translations$exceptions$noApplicationFoundHint$ru implements Translations$exceptions$noApplicationFoundHint$en {
	_Translations$exceptions$noApplicationFoundHint$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String template({required String subject}) => 'Заявки не найдены!\n${subject} будут отображены здесь, когда станут доступны.';
	@override late final _Translations$exceptions$noApplicationFoundHint$subjects$ru subjects = _Translations$exceptions$noApplicationFoundHint$subjects$ru._(_root);
}

// Path: exceptions.noPropertyFoundHint
class _Translations$exceptions$noPropertyFoundHint$ru implements Translations$exceptions$noPropertyFoundHint$en {
	_Translations$exceptions$noPropertyFoundHint$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get landlordHome => 'Недвижимость не найдена!\nПожалуйста, попробуйте добавить недвижимость, чтобы увидеть ее здесь.';
	@override String get tenantRecommended => 'Рекомендованные объекты не найдены\nПожалуйста, попробуйте позже.';
	@override String get tenantAllProperty => 'Недвижимость недоступна\nПожалуйста, попробуйте позже.';
}

// Path: exceptions.noStatusMaintenantFound
class _Translations$exceptions$noStatusMaintenantFound$ru implements Translations$exceptions$noStatusMaintenantFound$en {
	_Translations$exceptions$noStatusMaintenantFound$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Не найдено обслуживание со статусом ${status}.';
	@override String get tenant => 'Обслуживание не найдено! Вы можете создать запрос на обслуживание, чтобы увидеть его здесь.';
}

// Path: exceptions.noStatusRefundReqFound
class _Translations$exceptions$noStatusRefundReqFound$ru implements Translations$exceptions$noStatusRefundReqFound$en {
	_Translations$exceptions$noStatusRefundReqFound$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Не найдено запросов на возврат средств со статусом ${status}!\nВы сможете увидеть запрос на возврат средств здесь, когда он станет доступен.';
	@override String get tenant => 'Запросы на возврат средств не найдены!\nВы можете создать запрос на возврат средств, чтобы увидеть его здесь.';
}

// Path: exceptions.refundRequestHint
class _Translations$exceptions$refundRequestHint$ru implements Translations$exceptions$refundRequestHint$en {
	_Translations$exceptions$refundRequestHint$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get inTenantList => 'Арендатор одобрит возврат средств, когда получит деньги обратно';
	@override String get tenantReqSuccess => 'Мы рассмотрим запрос на возврат средств и одобрим его в течение 24 часов.';
}

// Path: exceptions.editProperty
class _Translations$exceptions$editProperty$ru implements Translations$exceptions$editProperty$en {
	_Translations$exceptions$editProperty$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get rentalChange => 'Изменяется арендная недвижимость. Изменение должно быть действительным (вступить в силу) только для арендного платежа за следующий месяц.';
	@override String get deleteOnRent => 'Ваша недвижимость уже сдана арендатору. Ее нельзя удалить, пока вы не удалите арендатора.';
	@override String get alreayRented => 'Эта недвижимость уже сдана в аренду. Пожалуйста, попробуйте еще раз позже.\nИли вы можете связаться с арендодателем для получения дополнительной информации.';
}

// Path: exceptions.rentInvitation
class _Translations$exceptions$rentInvitation$ru implements Translations$exceptions$rentInvitation$en {
	_Translations$exceptions$rentInvitation$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get landlordNoRentInvitation => 'Приглашения к аренде не найдены!\nПожалуйста, попробуйте создать приглашение к аренде, чтобы увидеть его здесь.';
	@override String get tenantNoRentInvitation => 'Приглашения к аренде не найдены!\nВы сможете увидеть приглашения к аренде здесь, когда они станут доступны.';
}

// Path: prompt.logout
class _Translations$prompt$logout$ru implements Translations$prompt$logout$en {
	_Translations$prompt$logout$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => _root.common.logout;
	@override String get message => 'Вы уверены, что хотите выйти?';
}

// Path: prompt.application
class _Translations$prompt$application$ru implements Translations$prompt$application$en {
	_Translations$prompt$application$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Почему вы отклоняете эту заявку?';
	@override late final _Translations$prompt$application$applicationSent$ru applicationSent = _Translations$prompt$application$applicationSent$ru._(_root);
}

// Path: prompt.labor
class _Translations$prompt$labor$ru implements Translations$prompt$labor$en {
	_Translations$prompt$labor$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$labor$delete$ru delete = _Translations$prompt$labor$delete$ru._(_root);
}

// Path: prompt.maintenanceRequest
class _Translations$prompt$maintenanceRequest$ru implements Translations$prompt$maintenanceRequest$en {
	_Translations$prompt$maintenanceRequest$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Почему этот запрос отклоняется?';
	@override String get processTitle => 'Вы уверены, что обрабатываете этот запрос на техническое обслуживание?';
	@override String get completeTitle => 'Работа завершена?';
}

// Path: prompt.withdrawMethod
class _Translations$prompt$withdrawMethod$ru implements Translations$prompt$withdrawMethod$en {
	_Translations$prompt$withdrawMethod$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get deleteTitle => 'Удалить метод вывода средств?';
	@override String get deleteDescription => 'Вы уверены, что хотите удалить этот метод вывода средств?';
}

// Path: prompt.unsavedChanges
class _Translations$prompt$unsavedChanges$ru implements Translations$prompt$unsavedChanges$en {
	_Translations$prompt$unsavedChanges$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Вы уверены, что хотите вернуться?';
	@override String get message => 'Измененные поля не будут сохранены!';
}

// Path: prompt.property
class _Translations$prompt$property$ru implements Translations$prompt$property$en {
	_Translations$prompt$property$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$property$delete$ru delete = _Translations$prompt$property$delete$ru._(_root);
}

// Path: prompt.rentInvitation
class _Translations$prompt$rentInvitation$ru implements Translations$prompt$rentInvitation$en {
	_Translations$prompt$rentInvitation$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$rentInvitation$landlordApprove$ru landlordApprove = _Translations$prompt$rentInvitation$landlordApprove$ru._(_root);
	@override late final _Translations$prompt$rentInvitation$tenantAccept$ru tenantAccept = _Translations$prompt$rentInvitation$tenantAccept$ru._(_root);
}

// Path: prompt.sessionExpired
class _Translations$prompt$sessionExpired$ru implements Translations$prompt$sessionExpired$en {
	_Translations$prompt$sessionExpired$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сессия истекла';
	@override String get message => 'Срок действия вашей сессии истек. Пожалуйста, войдите снова';
	@override String get action => 'Войти';
}

// Path: prompt.noInternet
class _Translations$prompt$noInternet$ru implements Translations$prompt$noInternet$en {
	_Translations$prompt$noInternet$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Нет подключения к Интернету';
	@override String get message => 'Пожалуйста, проверьте подключение к Wi-Fi или мобильной сети и повторите попытку';
	@override String get action => 'Повторить попытку';
}

// Path: prompt.permissionHandler
class _Translations$prompt$permissionHandler$ru implements Translations$prompt$permissionHandler$en {
	_Translations$prompt$permissionHandler$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Требуется разрешение!';
	@override String get message => 'Вам необходимо предоставить разрешения в настройках приложения. Хотите открыть настройки сейчас?';
}

// Path: prompt.imagePicker
class _Translations$prompt$imagePicker$ru implements Translations$prompt$imagePicker$en {
	_Translations$prompt$imagePicker$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Выберите вариант';
	@override String get gallery => 'Галерея';
	@override String get camera => 'Камера';
}

// Path: prompt.verificationDialog
class _Translations$prompt$verificationDialog$ru implements Translations$prompt$verificationDialog$en {
	_Translations$prompt$verificationDialog$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Подтвердите свой адрес электронной почты';
	@override String get message => 'Мы отправили электронное письмо с кодом подтверждения';
	@override String messageWithEmail({required String? email}) => '${_root.prompt.verificationDialog.message} на ${email}';
}

// Path: prompt.notification
class _Translations$prompt$notification$ru implements Translations$prompt$notification$en {
	_Translations$prompt$notification$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get clearTitle => 'Очистить уведомления?';
	@override String get clearMessage => 'Вы уверены, что хотите очистить все уведомления?';
}

// Path: prompt.genericDeletePrompt
class _Translations$prompt$genericDeletePrompt$ru implements Translations$prompt$genericDeletePrompt$en {
	_Translations$prompt$genericDeletePrompt$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String title({required String item}) => 'Вы хотите удалить этот ${item}';
}

// Path: prompt.subscriptionModal
class _Translations$prompt$subscriptionModal$ru implements Translations$prompt$subscriptionModal$en {
	_Translations$prompt$subscriptionModal$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Срок подписки истек!';
	@override String get message => 'Пожалуйста, подпишитесь, чтобы продолжить.';
}

// Path: form.fullName
class _Translations$form$fullName$ru implements Translations$form$fullName$en {
	_Translations$form$fullName$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.fullName;
	@override String get hint => 'Введите ${_root.common.fullName}';
	@override late final _Translations$form$fullName$errors$ru errors = _Translations$form$fullName$errors$ru._(_root);
}

// Path: form.email
class _Translations$form$email$ru implements Translations$form$email$en {
	_Translations$form$email$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.email;
	@override String get hint => 'Введите ${_root.common.email}';
	@override late final _Translations$form$email$errors$ru errors = _Translations$form$email$errors$ru._(_root);
}

// Path: form.password
class _Translations$form$password$ru implements Translations$form$password$en {
	_Translations$form$password$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.password;
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$password$errors$ru errors = _Translations$form$password$errors$ru._(_root);
}

// Path: form.confirmPassword
class _Translations$form$confirmPassword$ru implements Translations$form$confirmPassword$en {
	_Translations$form$confirmPassword$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get label => 'Подтвердите ${_root.common.password}';
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$confirmPassword$errors$ru errors = _Translations$form$confirmPassword$errors$ru._(_root);
}

// Path: form.mobileNumber
class _Translations$form$mobileNumber$ru implements Translations$form$mobileNumber$en {
	_Translations$form$mobileNumber$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.mobileNumber;
	@override String get hint => '(+60) 555-0123';
	@override late final _Translations$form$mobileNumber$errors$ru errors = _Translations$form$mobileNumber$errors$ru._(_root);
}

// Path: form.address1
class _Translations$form$address1$ru implements Translations$form$address1$en {
	_Translations$form$address1$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 1';
	@override String get hint => 'Номер дома и название улицы';
	@override late final _Translations$form$address1$errors$ru errors = _Translations$form$address1$errors$ru._(_root);
}

// Path: form.address2
class _Translations$form$address2$ru implements Translations$form$address2$en {
	_Translations$form$address2$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 2';
	@override String get hint => 'Квартира, люкс, блок и т.д.';
	@override late final _Translations$form$address2$errors$ru errors = _Translations$form$address2$errors$ru._(_root);
}

// Path: form.postalCode
class _Translations$form$postalCode$ru implements Translations$form$postalCode$en {
	_Translations$form$postalCode$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.postalCode;
	@override String get hint => 'Введите ${_root.common.postalCode}';
	@override late final _Translations$form$postalCode$errors$ru errors = _Translations$form$postalCode$errors$ru._(_root);
}

// Path: form.city
class _Translations$form$city$ru implements Translations$form$city$en {
	_Translations$form$city$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.city;
	@override String get hint => 'Введите название ${_root.common.city}.';
	@override late final _Translations$form$city$errors$ru errors = _Translations$form$city$errors$ru._(_root);
}

// Path: form.state
class _Translations$form$state$ru implements Translations$form$state$en {
	_Translations$form$state$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.state;
	@override String get hint => 'Введите название ${_root.common.state}.';
	@override late final _Translations$form$state$errors$ru errors = _Translations$form$state$errors$ru._(_root);
}

// Path: form.country
class _Translations$form$country$ru implements Translations$form$country$en {
	_Translations$form$country$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.country;
	@override String get hint => 'Выберите ${_root.common.country}.';
	@override late final _Translations$form$country$errors$ru errors = _Translations$form$country$errors$ru._(_root);
}

// Path: form.otp
class _Translations$form$otp$ru implements Translations$form$otp$en {
	_Translations$form$otp$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$otp$errors$ru errors = _Translations$form$otp$errors$ru._(_root);
}

// Path: form.title
class _Translations$form$title$ru implements Translations$form$title$en {
	_Translations$form$title$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get label => 'Заголовок';
	@override String get hint => 'Введите заголовок';
	@override late final _Translations$form$title$errors$ru errors = _Translations$form$title$errors$ru._(_root);
}

// Path: form.date
class _Translations$form$date$ru implements Translations$form$date$en {
	_Translations$form$date$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Выберите ${_root.form.date.label(label: label)}';
	@override late final _Translations$form$date$errors$ru errors = _Translations$form$date$errors$ru._(_root);
}

// Path: form.reason
class _Translations$form$reason$ru implements Translations$form$reason$en {
	_Translations$form$reason$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get label => 'Причина';
	@override String get hint => 'Введите причину';
	@override late final _Translations$form$reason$errors$ru errors = _Translations$form$reason$errors$ru._(_root);
}

// Path: form.withdrawMethod
class _Translations$form$withdrawMethod$ru implements Translations$form$withdrawMethod$en {
	_Translations$form$withdrawMethod$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.withdrawMethod;
	@override String get hint => 'Выберите ${_root.common.withdrawMethod}';
	@override late final _Translations$form$withdrawMethod$errors$ru errors = _Translations$form$withdrawMethod$errors$ru._(_root);
}

// Path: form.fileField
class _Translations$form$fileField$ru implements Translations$form$fileField$en {
	_Translations$form$fileField$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Загрузите ${label}';
	@override late final _Translations$form$fileField$errors$ru errors = _Translations$form$fileField$errors$ru._(_root);
}

// Path: form.note
class _Translations$form$note$ru implements Translations$form$note$en {
	_Translations$form$note$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String label({required String note}) => '${note}';
	@override String hint({required String note}) => 'Введите ${_root.form.note.label(note: note)}';
	@override late final _Translations$form$note$errors$ru errors = _Translations$form$note$errors$ru._(_root);
}

// Path: form.gender
class _Translations$form$gender$ru implements Translations$form$gender$en {
	_Translations$form$gender$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.gender;
	@override String get hint => 'Выберите ${_root.common.gender}';
	@override late final _Translations$form$gender$errors$ru errors = _Translations$form$gender$errors$ru._(_root);
}

// Path: form.anyField
class _Translations$form$anyField$ru implements Translations$form$anyField$en {
	_Translations$form$anyField$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Введите ${_root.form.anyField.label(label: label)}';
	@override late final _Translations$form$anyField$errors$ru errors = _Translations$form$anyField$errors$ru._(_root);
}

// Path: form.anyDropdown
class _Translations$form$anyDropdown$ru implements Translations$form$anyDropdown$en {
	_Translations$form$anyDropdown$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Выберите ${_root.form.anyDropdown.label(label: label)}';
	@override late final _Translations$form$anyDropdown$errors$ru errors = _Translations$form$anyDropdown$errors$ru._(_root);
}

// Path: pages.language
class _Translations$pages$language$ru implements Translations$pages$language$en {
	_Translations$pages$language$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => '${_root.action.select} ${_root.common.language}';
}

// Path: pages.onboard
class _Translations$pages$onboard$ru implements Translations$pages$onboard$en {
	_Translations$pages$onboard$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$ru onboardData = _Translations$pages$onboard$onboardData$ru._(_root);
}

// Path: pages.signIn
class _Translations$pages$signIn$ru implements Translations$pages$signIn$en {
	_Translations$pages$signIn$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'С возвращением';
	@override String get subtitle => 'Войдите сейчас, чтобы начать удивительное путешествие.';
	@override late final _Translations$pages$signIn$extra$ru extra = _Translations$pages$signIn$extra$ru._(_root);
}

// Path: pages.forgotPassword
class _Translations$pages$forgotPassword$ru implements Translations$pages$forgotPassword$en {
	_Translations$pages$forgotPassword$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Забыли пароль';
	@override String get subtitle => 'Введите свой адрес электронной почты, чтобы восстановить пароль.';
}

// Path: pages.otpVerification
class _Translations$pages$otpVerification$ru implements Translations$pages$otpVerification$en {
	_Translations$pages$otpVerification$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Верификация';
	@override String subtitle({required String email}) => '6-значный пин-код был отправлен на ваш адрес электронной почты. ${email}';
	@override late final _Translations$pages$otpVerification$extra$ru extra = _Translations$pages$otpVerification$extra$ru._(_root);
}

// Path: pages.resetPassword
class _Translations$pages$resetPassword$ru implements Translations$pages$resetPassword$en {
	_Translations$pages$resetPassword$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Сброс пароля';
	@override String get subtitle => 'Сбросьте свой пароль для восстановления и входа в ваш аккаунт';
	@override late final _Translations$pages$resetPassword$extra$ru extra = _Translations$pages$resetPassword$extra$ru._(_root);
}

// Path: pages.signUp
class _Translations$pages$signUp$ru implements Translations$pages$signUp$en {
	_Translations$pages$signUp$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Создать аккаунт';
	@override String get subtitle => 'Зарегистрируйтесь сейчас, чтобы начать удивительное путешествие';
	@override late final _Translations$pages$signUp$extra$ru extra = _Translations$pages$signUp$extra$ru._(_root);
}

// Path: pages.welcome
class _Translations$pages$welcome$ru implements Translations$pages$welcome$en {
	_Translations$pages$welcome$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Кто вы?';
	@override String get subtitle => 'Пожалуйста, выберите вариант ниже.';
	@override late final _Translations$pages$welcome$extra$ru extra = _Translations$pages$welcome$extra$ru._(_root);
}

// Path: pages.aboutUs
class _Translations$pages$aboutUs$ru implements Translations$pages$aboutUs$en {
	_Translations$pages$aboutUs$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.aboutUs;
}

// Path: pages.termsAndConditions
class _Translations$pages$termsAndConditions$ru implements Translations$pages$termsAndConditions$en {
	_Translations$pages$termsAndConditions$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.termsAndConditions;
}

// Path: pages.notificationList
class _Translations$pages$notificationList$ru implements Translations$pages$notificationList$en {
	_Translations$pages$notificationList$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Уведомления';
}

// Path: pages.contactUs
class _Translations$pages$contactUs$ru implements Translations$pages$contactUs$en {
	_Translations$pages$contactUs$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.contactUs;
	@override late final _Translations$pages$contactUs$extra$ru extra = _Translations$pages$contactUs$extra$ru._(_root);
}

// Path: pages.cancelRenting
class _Translations$pages$cancelRenting$ru implements Translations$pages$cancelRenting$en {
	_Translations$pages$cancelRenting$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.cancelRenting;
	@override String get title => 'Почему вы ${_root.common.cancelRenting}?';
	@override late final _Translations$pages$cancelRenting$form$ru form = _Translations$pages$cancelRenting$form$ru._(_root);
}

// Path: pages.invoiceDetails
class _Translations$pages$invoiceDetails$ru implements Translations$pages$invoiceDetails$en {
	_Translations$pages$invoiceDetails$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.viewDetails;
}

// Path: pages.offlinePayment
class _Translations$pages$offlinePayment$ru implements Translations$pages$offlinePayment$en {
	_Translations$pages$offlinePayment$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Оплата оффлайн';
	@override late final _Translations$pages$offlinePayment$form$ru form = _Translations$pages$offlinePayment$form$ru._(_root);
	@override late final _Translations$pages$offlinePayment$extra$ru extra = _Translations$pages$offlinePayment$extra$ru._(_root);
}

// Path: pages.paymentStatus
class _Translations$pages$paymentStatus$ru implements Translations$pages$paymentStatus$en {
	_Translations$pages$paymentStatus$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$paymentStatus$success$ru success = _Translations$pages$paymentStatus$success$ru._(_root);
	@override late final _Translations$pages$paymentStatus$fail$ru fail = _Translations$pages$paymentStatus$fail$ru._(_root);
}

// Path: pages.propertyDetails
class _Translations$pages$propertyDetails$ru implements Translations$pages$propertyDetails$en {
	_Translations$pages$propertyDetails$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$propertyDetails$extra$ru extra = _Translations$pages$propertyDetails$extra$ru._(_root);
}

// Path: pages.search
class _Translations$pages$search$ru implements Translations$pages$search$en {
	_Translations$pages$search$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Поиск';
	@override late final _Translations$pages$search$extra$ru extra = _Translations$pages$search$extra$ru._(_root);
}

// Path: pages.subscriptionPlan
class _Translations$pages$subscriptionPlan$ru implements Translations$pages$subscriptionPlan$en {
	_Translations$pages$subscriptionPlan$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Выберите свой план';
	@override late final _Translations$pages$subscriptionPlan$extra$ru extra = _Translations$pages$subscriptionPlan$extra$ru._(_root);
}

// Path: pages.landlordMaintenanceReport
class _Translations$pages$landlordMaintenanceReport$ru implements Translations$pages$landlordMaintenanceReport$en {
	_Translations$pages$landlordMaintenanceReport$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override TextSpan totalMaintenanceCost({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Общая стоимость обслуживания: '),
		amount,
	]);
	@override String get maintenancePending => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}';
	@override String get maintenanceProcessing => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}';
	@override String get maintenanceCompleted => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}';
	@override String get maintenanceRejected => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}';
}

// Path: enums.propertyStatus
class _Translations$enums$propertyStatus$ru implements Translations$enums$propertyStatus$en {
	_Translations$enums$propertyStatus$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get allProperty => 'Вся недвижимость';
	@override String get pending => 'Ожидает';
	@override String get active => 'Активно';
	@override String get inactive => 'Неактивно';
	@override String get rejected => 'Отклонено';
}

// Path: enums.propertyType
class _Translations$enums$propertyType$ru implements Translations$enums$propertyType$en {
	_Translations$enums$propertyType$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get rent => 'Аренда';
	@override String get sale => 'Продажа';
}

// Path: enums.propertyCategory
class _Translations$enums$propertyCategory$ru implements Translations$enums$propertyCategory$en {
	_Translations$enums$propertyCategory$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get apartment => 'Апартаменты';
	@override String get house => 'Дом';
	@override String get commercial => 'Коммерческая недвижимость';
	@override String get land => 'Земельный участок';
	@override String get room => 'Комната';
	@override String get unitOrFlat => 'Квартира / Юнит';
	@override String get bungalow => 'Бунгало';
	@override String get plot => 'Участок';
}

// Path: enums.applicationStatus
class _Translations$enums$applicationStatus$ru implements Translations$enums$applicationStatus$en {
	_Translations$enums$applicationStatus$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get all => 'Все';
	@override String get pending => 'Ожидает';
	@override String get processing => 'В обработке';
	@override String get approved => 'Одобрено';
	@override String get rejected => 'Отклонено';
}

// Path: enums.myRentStatus
class _Translations$enums$myRentStatus$ru implements Translations$enums$myRentStatus$en {
	_Translations$enums$myRentStatus$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get pending => 'Ожидает';
	@override String get processing => 'В обработке';
	@override String get active => 'Активно';
	@override String get expired => 'Истекший';
	@override String get cancelled => 'Отменено';
}

// Path: enums.maintenanceStatus
class _Translations$enums$maintenanceStatus$ru implements Translations$enums$maintenanceStatus$en {
	_Translations$enums$maintenanceStatus$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get pending => 'Ожидает';
	@override String get processing => 'В обработке';
	@override String get rejected => 'Отклонено';
	@override String get completed => 'Завершено';
}

// Path: enums.tenantProfileType
class _Translations$enums$tenantProfileType$ru implements Translations$enums$tenantProfileType$en {
	_Translations$enums$tenantProfileType$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get privateIndividual => 'Частное лицо (Индивидуальное)';
	@override String get company => 'Компания';
}

// Path: enums.tenantType
class _Translations$enums$tenantType$ru implements Translations$enums$tenantType$en {
	_Translations$enums$tenantType$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get newTenant => 'Новый арендатор';
	@override String get activeTenant => 'Действующий арендатор';
	@override String get expiredTenant => 'Срок аренды истек';
}

// Path: enums.paymentStatus
class _Translations$enums$paymentStatus$ru implements Translations$enums$paymentStatus$en {
	_Translations$enums$paymentStatus$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get all => 'Все';
	@override String get pending => 'Ожидает';
	@override String get paid => 'Оплачено';
	@override String get unpaid => 'Не оплачено';
	@override String get rejected => 'Отклонено';
	@override String get refund => 'Возврат';
}

// Path: enums.paymentOptions
class _Translations$enums$paymentOptions$ru implements Translations$enums$paymentOptions$en {
	_Translations$enums$paymentOptions$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get onlinePayment => 'Онлайн-платеж';
	@override String get offlinePayment => 'Офлайн-платеж';
}

// Path: enums.paymentType
class _Translations$enums$paymentType$ru implements Translations$enums$paymentType$en {
	_Translations$enums$paymentType$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get securityDeposit => 'Страховой депозит';
	@override String get rentPayment => 'Арендный платеж';
	@override String get subscription => 'Подписка';
}

// Path: enums.gender
class _Translations$enums$gender$ru implements Translations$enums$gender$en {
	_Translations$enums$gender$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get male => 'Мужской';
	@override String get female => 'Женский';
	@override String get other => 'Другой';
}

// Path: enums.ecRelation
class _Translations$enums$ecRelation$ru implements Translations$enums$ecRelation$en {
	_Translations$enums$ecRelation$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get wife => 'Жена';
	@override String get parent => 'Родитель';
	@override String get friend => 'Друг';
	@override String get brother => 'Брат';
	@override String get sister => 'Сестра';
	@override String get child => 'Ребенок';
}

// Path: enums.vehicleType
class _Translations$enums$vehicleType$ru implements Translations$enums$vehicleType$en {
	_Translations$enums$vehicleType$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get car => 'Автомобиль';
	@override String get motorcycles => 'Мотоциклы';
	@override String get lorry => 'Грузовик';
}

// Path: enums.sortBy
class _Translations$enums$sortBy$ru implements Translations$enums$sortBy$en {
	_Translations$enums$sortBy$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get lowToHigh => 'От низкого к высокому';
	@override String get highToLow => 'От высокого к низкому';
}

// Path: enums.residentialType
class _Translations$enums$residentialType$ru implements Translations$enums$residentialType$en {
	_Translations$enums$residentialType$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get flat => 'Квартира';
	@override String get apartment => 'Апартаменты';
	@override String get condominium => 'Кондоминиум';
	@override String get serviceResidence => 'Апартаменты с обслуживанием';
	@override String get studio => 'Студия';
	@override String get duplex => 'Дуплекс';
	@override String get townhouseCondo => 'Таунхаус (кондо)';
	@override String get condo => 'Кондо / Апартаменты с обслуживанием / Пентхаус';
	@override String get house => 'Дом';
	@override String get shoplot => 'Торговое помещение';
	@override String get sharing => 'Совместная аренда дома / Квартиры';
	@override String get others => 'Другое';
}

// Path: enums.floorRange
class _Translations$enums$floorRange$ru implements Translations$enums$floorRange$en {
	_Translations$enums$floorRange$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get high => 'Высокий';
	@override String get medium => 'Средний';
	@override String get low => 'Низкий';
}

// Path: enums.furnishings
class _Translations$enums$furnishings$ru implements Translations$enums$furnishings$en {
	_Translations$enums$furnishings$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get fullyFurnished => 'Полностью меблировано';
	@override String get partiallyFurnished => 'Частично меблировано';
	@override String get notFurnished => 'Без мебели';
}

// Path: enums.commercialPropertyType
class _Translations$enums$commercialPropertyType$ru implements Translations$enums$commercialPropertyType$en {
	_Translations$enums$commercialPropertyType$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get officeSpace => 'Офисное помещение';
	@override String get retailSpace => 'Торговое помещение';
	@override String get shopLot => 'Торговый лот';
	@override String get warehouseFactory => 'Склад / Фабрика';
	@override String get hotelResort => 'Отель / Курорт';
	@override String get sofo => 'Sofo (Офис с гибким назначением)';
	@override String get soho => 'Soho (Малый офис, домашний офис)';
	@override String get sovo => 'Sovo (Виртуальный офис с обслуживанием)';
	@override String get others => 'Другое';
}

// Path: enums.landPropertyType
class _Translations$enums$landPropertyType$ru implements Translations$enums$landPropertyType$en {
	_Translations$enums$landPropertyType$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get residential => 'Жилой';
	@override String get industrial => 'Промышленный';
	@override String get agricultural => 'Сельскохозяйственный';
	@override String get commercial => 'Коммерческий';
	@override String get mixedDevelopment => 'Смешанная застройка';
	@override String get others => 'Другое';
}

// Path: enums.minimumRentalPeriod
class _Translations$enums$minimumRentalPeriod$ru implements Translations$enums$minimumRentalPeriod$en {
	_Translations$enums$minimumRentalPeriod$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get sixMonths => '6 месяцев';
	@override String get oneYear => '1 год';
	@override String get oneAndHalfYears => '1,5 года';
	@override String get twoYears => '2 года';
	@override String get twoAndHalfYears => '2,5 года';
}

// Path: enums.dropdownDateFilter
class _Translations$enums$dropdownDateFilter$ru implements Translations$enums$dropdownDateFilter$en {
	_Translations$enums$dropdownDateFilter$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get daily => 'Ежедневно';
	@override String get weekly => 'Еженедельно';
	@override String get monthly => 'Ежемесячно';
	@override String get yearly => 'Ежегодно';
	@override String get custom => 'Пользовательский';
}

// Path: enums.bungalowType
class _Translations$enums$bungalowType$ru implements Translations$enums$bungalowType$en {
	_Translations$enums$bungalowType$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get modern => 'Современный';
	@override String get cottage => 'Коттедж';
	@override String get luxury => 'Люкс';
	@override String get ecoSmart => 'Эко / Умный';
	@override String get beachSide => 'Пляжный';
	@override String get others => 'Другое';
}

// Path: exceptions.noApplicationFoundHint.subjects
class _Translations$exceptions$noApplicationFoundHint$subjects$ru implements Translations$exceptions$noApplicationFoundHint$subjects$en {
	_Translations$exceptions$noApplicationFoundHint$subjects$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get tenant => 'Ваша заявка';
	@override String get landlord => 'Заявка арендатора';
}

// Path: prompt.application.applicationSent
class _Translations$prompt$application$applicationSent$ru implements Translations$prompt$application$applicationSent$en {
	_Translations$prompt$application$applicationSent$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get successfully => 'Заявка успешно отправлена!';
	@override String get sucessDescription => 'Вы можете увидеть эту заявку в списке своих заявок';
}

// Path: prompt.labor.delete
class _Translations$prompt$labor$delete$ru implements Translations$prompt$labor$delete$en {
	_Translations$prompt$labor$delete$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Удалить работника?';
	@override String get description => 'Вы уверены, что хотите удалить этого работника?';
}

// Path: prompt.property.delete
class _Translations$prompt$property$delete$ru implements Translations$prompt$property$delete$en {
	_Translations$prompt$property$delete$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Удалить объект недвижимости?';
	@override String get message => 'Вы уверены, что хотите удалить этот объект недвижимости?';
}

// Path: prompt.rentInvitation.landlordApprove
class _Translations$prompt$rentInvitation$landlordApprove$ru implements Translations$prompt$rentInvitation$landlordApprove$en {
	_Translations$prompt$rentInvitation$landlordApprove$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Вы уверены, что хотите одобрить эту аренду?';
	@override String get description => 'Убедитесь, что вы ознакомились с соглашением, подписанным арендатором.';
}

// Path: prompt.rentInvitation.tenantAccept
class _Translations$prompt$rentInvitation$tenantAccept$ru implements Translations$prompt$rentInvitation$tenantAccept$en {
	_Translations$prompt$rentInvitation$tenantAccept$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Вы уверены, что хотите принять это приглашение?';
	@override String get description => 'Убедитесь, что вы загрузили PDF-файл соглашения!';
}

// Path: form.fullName.errors
class _Translations$form$fullName$errors$ru implements Translations$form$fullName$errors$en {
	_Translations$form$fullName$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get required => 'Пожалуйста, введите ${_root.common.fullName}';
}

// Path: form.email.errors
class _Translations$form$email$errors$ru implements Translations$form$email$errors$en {
	_Translations$form$email$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get required => 'Пожалуйста, введите ваш адрес ${_root.common.email}';
	@override String get invalid => '⦸ Неверный адрес электронной почты, пожалуйста, попробуйте еще раз';
}

// Path: form.password.errors
class _Translations$form$password$errors$ru implements Translations$form$password$errors$en {
	_Translations$form$password$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get required => 'Пожалуйста, введите ваш ${_root.common.password}';
	@override String minLength({required Object count}) => 'Пароль должен содержать не менее ${count} символов!';
}

// Path: form.confirmPassword.errors
class _Translations$form$confirmPassword$errors$ru implements Translations$form$confirmPassword$errors$en {
	_Translations$form$confirmPassword$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get required => 'Пожалуйста, введите ваш ${_root.common.password}';
	@override String get notMatched => 'Пароль подтверждения не совпадает!';
}

// Path: form.mobileNumber.errors
class _Translations$form$mobileNumber$errors$ru implements Translations$form$mobileNumber$errors$en {
	_Translations$form$mobileNumber$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get required => 'Пожалуйста, введите ваш ${_root.common.mobileNumber}';
}

// Path: form.address1.errors
class _Translations$form$address1$errors$ru implements Translations$form$address1$errors$en {
	_Translations$form$address1$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get required => 'Пожалуйста, введите ваш ${_root.form.address1.label}';
}

// Path: form.address2.errors
class _Translations$form$address2$errors$ru implements Translations$form$address2$errors$en {
	_Translations$form$address2$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get required => 'Пожалуйста, введите ваш ${_root.form.address2.label}';
}

// Path: form.postalCode.errors
class _Translations$form$postalCode$errors$ru implements Translations$form$postalCode$errors$en {
	_Translations$form$postalCode$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get required => 'Пожалуйста, введите ваш ${_root.common.postalCode}';
}

// Path: form.city.errors
class _Translations$form$city$errors$ru implements Translations$form$city$errors$en {
	_Translations$form$city$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get required => 'Пожалуйста, введите название ${_root.common.city}.';
}

// Path: form.state.errors
class _Translations$form$state$errors$ru implements Translations$form$state$errors$en {
	_Translations$form$state$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get required => 'Пожалуйста, введите название ${_root.common.state}.';
}

// Path: form.country.errors
class _Translations$form$country$errors$ru implements Translations$form$country$errors$en {
	_Translations$form$country$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get required => 'Пожалуйста, выберите вашу ${_root.common.country}';
}

// Path: form.otp.errors
class _Translations$form$otp$errors$ru implements Translations$form$otp$errors$en {
	_Translations$form$otp$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get required => 'Пожалуйста, введите одноразовый пароль.';
	@override String get invalid => 'Пожалуйста, введите правильный одноразовый пароль.';
}

// Path: form.title.errors
class _Translations$form$title$errors$ru implements Translations$form$title$errors$en {
	_Translations$form$title$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get required => 'Пожалуйста, введите заголовок';
}

// Path: form.date.errors
class _Translations$form$date$errors$ru implements Translations$form$date$errors$en {
	_Translations$form$date$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Пожалуйста, выберите ${_root.form.date.label(label: label)}';
}

// Path: form.reason.errors
class _Translations$form$reason$errors$ru implements Translations$form$reason$errors$en {
	_Translations$form$reason$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get required => 'Пожалуйста, введите причину';
}

// Path: form.withdrawMethod.errors
class _Translations$form$withdrawMethod$errors$ru implements Translations$form$withdrawMethod$errors$en {
	_Translations$form$withdrawMethod$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get required => 'Пожалуйста, выберите ${_root.common.withdrawMethod}';
}

// Path: form.fileField.errors
class _Translations$form$fileField$errors$ru implements Translations$form$fileField$errors$en {
	_Translations$form$fileField$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Пожалуйста, выберите ${label}';
}

// Path: form.note.errors
class _Translations$form$note$errors$ru implements Translations$form$note$errors$en {
	_Translations$form$note$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String required({required String note}) => 'Пожалуйста, введите ${_root.form.note.label(note: note)}';
}

// Path: form.gender.errors
class _Translations$form$gender$errors$ru implements Translations$form$gender$errors$en {
	_Translations$form$gender$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get required => 'Пожалуйста, выберите ${_root.common.gender}';
}

// Path: form.anyField.errors
class _Translations$form$anyField$errors$ru implements Translations$form$anyField$errors$en {
	_Translations$form$anyField$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Пожалуйста, введите ${_root.form.anyField.label(label: label)}';
	@override String invalid({required String label}) => 'Пожалуйста, введите действительный ${_root.form.anyField.label(label: label)}';
}

// Path: form.anyDropdown.errors
class _Translations$form$anyDropdown$errors$ru implements Translations$form$anyDropdown$errors$en {
	_Translations$form$anyDropdown$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Пожалуйста, выберите ${_root.form.anyDropdown.label(label: label)}';
	@override String invalid({required String label}) => 'Пожалуйста, выберите действительный ${_root.form.anyDropdown.label(label: label)}';
}

// Path: pages.onboard.onboardData
class _Translations$pages$onboard$onboardData$ru implements Translations$pages$onboard$onboardData$en {
	_Translations$pages$onboard$onboardData$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$data1$ru data1 = _Translations$pages$onboard$onboardData$data1$ru._(_root);
	@override late final _Translations$pages$onboard$onboardData$data2$ru data2 = _Translations$pages$onboard$onboardData$data2$ru._(_root);
	@override late final _Translations$pages$onboard$onboardData$data3$ru data3 = _Translations$pages$onboard$onboardData$data3$ru._(_root);
}

// Path: pages.signIn.extra
class _Translations$pages$signIn$extra$ru implements Translations$pages$signIn$extra$en {
	_Translations$pages$signIn$extra$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get rememberMe => 'Запомнить меня';
	@override TextSpan signUpNavigator({required InlineSpanBuilder getStarted}) => TextSpan(children: [
		const TextSpan(text: 'Нет аккаунта? '),
		getStarted(_root.action.getStarted),
	]);
	@override String get forgotPassword => '${_root.common.forgotPassword}?';
}

// Path: pages.otpVerification.extra
class _Translations$pages$otpVerification$extra$ru implements Translations$pages$otpVerification$extra$en {
	_Translations$pages$otpVerification$extra$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$otpVerification$extra$codeResend$ru codeResend = _Translations$pages$otpVerification$extra$codeResend$ru._(_root);
}

// Path: pages.resetPassword.extra
class _Translations$pages$resetPassword$extra$ru implements Translations$pages$resetPassword$extra$en {
	_Translations$pages$resetPassword$extra$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$resetPassword$extra$dialog$ru dialog = _Translations$pages$resetPassword$extra$dialog$ru._(_root);
}

// Path: pages.signUp.extra
class _Translations$pages$signUp$extra$ru implements Translations$pages$signUp$extra$en {
	_Translations$pages$signUp$extra$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override TextSpan signInNavigator({required InlineSpanBuilder signIn}) => TextSpan(children: [
		const TextSpan(text: 'Уже есть аккаунт? '),
		signIn(_root.action.signIn),
	]);
}

// Path: pages.welcome.extra
class _Translations$pages$welcome$extra$ru implements Translations$pages$welcome$extra$en {
	_Translations$pages$welcome$extra$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get landlordTag => 'Управляйте собственной недвижимостью';
	@override String get tenantTag => 'Войдите в свой арендный аккаунт';
}

// Path: pages.contactUs.extra
class _Translations$pages$contactUs$extra$ru implements Translations$pages$contactUs$extra$en {
	_Translations$pages$contactUs$extra$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get messageHint => 'Сообщение...';
}

// Path: pages.cancelRenting.form
class _Translations$pages$cancelRenting$form$ru implements Translations$pages$cancelRenting$form$en {
	_Translations$pages$cancelRenting$form$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$cancelRenting$form$reason$ru reason = _Translations$pages$cancelRenting$form$reason$ru._(_root);
}

// Path: pages.offlinePayment.form
class _Translations$pages$offlinePayment$form$ru implements Translations$pages$offlinePayment$form$en {
	_Translations$pages$offlinePayment$form$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$offlinePayment$form$paymentNote$ru paymentNote = _Translations$pages$offlinePayment$form$paymentNote$ru._(_root);
}

// Path: pages.offlinePayment.extra
class _Translations$pages$offlinePayment$extra$ru implements Translations$pages$offlinePayment$extra$en {
	_Translations$pages$offlinePayment$extra$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override TextSpan payAmount({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Сумма к оплате: '),
		amount,
	]);
	@override String get accountHolderName => 'Имя владельца счета';
	@override String get accountNumber => 'Номер счета';
	@override String get swiftCode => 'SWIFT-код';
	@override String get branch => 'Отделение';
	@override TextSpan fileTypeHint({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [
		const TextSpan(text: 'Выберите только файлы формата '),
		fileType('JPG, PNG,PDF'),
		const TextSpan(text: ' или '),
		fileType('DOC'),
		const TextSpan(text: '. Размер файла '),
		fileSize('2000 KB'),
	]);
}

// Path: pages.paymentStatus.success
class _Translations$pages$paymentStatus$success$ru implements Translations$pages$paymentStatus$success$en {
	_Translations$pages$paymentStatus$success$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Просмотреть счет';
	@override String get title => _root.common.thankYou;
	@override String get description => 'Мы проверим платеж и одобрим его в течение 24 часов.';
}

// Path: pages.paymentStatus.fail
class _Translations$pages$paymentStatus$fail$ru implements Translations$pages$paymentStatus$fail$en {
	_Translations$pages$paymentStatus$fail$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Повторить попытку';
	@override String get title => 'Упс! Оплата не удалась';
	@override String get description => 'Ваша транзакция не удалась из-за технической ошибки.';
}

// Path: pages.propertyDetails.extra
class _Translations$pages$propertyDetails$extra$ru implements Translations$pages$propertyDetails$extra$en {
	_Translations$pages$propertyDetails$extra$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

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
		const TextSpan(text: 'Особенности '),
		fa('(Удобства и Благоустройство)'),
	]);
	@override String get selectRentalPeriod => 'Выберите период аренды';
	@override String get writeAReview => '+ Написать отзыв';
}

// Path: pages.search.extra
class _Translations$pages$search$extra$ru implements Translations$pages$search$extra$en {
	_Translations$pages$search$extra$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Искать участки, квартиры, комнаты...';
	@override String get noRecentSearch => 'У вас нет недавних поисковых запросов.';
}

// Path: pages.subscriptionPlan.extra
class _Translations$pages$subscriptionPlan$extra$ru implements Translations$pages$subscriptionPlan$extra$en {
	_Translations$pages$subscriptionPlan$extra$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get subscriptionPaymentSuccess => 'Оплата подписки прошла успешно.\nТеперь вы можете получить доступ к функциям подписки.';
}

// Path: pages.onboard.onboardData.data1
class _Translations$pages$onboard$onboardData$data1$ru implements Translations$pages$onboard$onboardData$data1$en {
	_Translations$pages$onboard$onboardData$data1$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Найдите свою недвижимость';
	@override String get description => 'Мы упростили поиск места, которое подходит вашей жизни — будь то комната, квартира или дом.';
}

// Path: pages.onboard.onboardData.data2
class _Translations$pages$onboard$onboardData$data2$ru implements Translations$pages$onboard$onboardData$data2$en {
	_Translations$pages$onboard$onboardData$data2$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Квартира в городе';
	@override String get description => 'Мы экономим ваше время, быстро подбирая вам идеальную недвижимость, прежде чем она исчезнет, чтобы вы могли наслаждаться своим новым домом или разместить свое объявление бесплатно.';
}

// Path: pages.onboard.onboardData.data3
class _Translations$pages$onboard$onboardData$data3$ru implements Translations$pages$onboard$onboardData$data3$en {
	_Translations$pages$onboard$onboardData$data3$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ваш комфортный дом';
	@override String get description => 'Если вы ищете место для жизни, ознакомьтесь с нашими домами в аренду. У нас есть широкий выбор домов по всей стране.';
}

// Path: pages.otpVerification.extra.codeResend
class _Translations$pages$otpVerification$extra$codeResend$ru implements Translations$pages$otpVerification$extra$codeResend$en {
	_Translations$pages$otpVerification$extra$codeResend$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String codeSendIn({required Object minutes, required Object seconds}) => 'Код отправлен через ${minutes}:${seconds}';
	@override TextSpan resendCode({required InlineSpanBuilder resendCode}) => TextSpan(children: [
		const TextSpan(text: ' '),
		resendCode('Отправить код повторно'),
		const TextSpan(text: ' '),
	]);
}

// Path: pages.resetPassword.extra.dialog
class _Translations$pages$resetPassword$extra$dialog$ru implements Translations$pages$resetPassword$extra$dialog$en {
	_Translations$pages$resetPassword$extra$dialog$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Успешно изменено!';
	@override String get subtitle => 'Войдите с вашим новым паролем.\n Перенаправляем вас на страницу входа...';
}

// Path: pages.cancelRenting.form.reason
class _Translations$pages$cancelRenting$form$reason$ru implements Translations$pages$cancelRenting$form$reason$en {
	_Translations$pages$cancelRenting$form$reason$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Напишите причину';
	@override late final _Translations$pages$cancelRenting$form$reason$errors$ru errors = _Translations$pages$cancelRenting$form$reason$errors$ru._(_root);
}

// Path: pages.offlinePayment.form.paymentNote
class _Translations$pages$offlinePayment$form$paymentNote$ru implements Translations$pages$offlinePayment$form$paymentNote$en {
	_Translations$pages$offlinePayment$form$paymentNote$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get label => 'Примечание к платежу (${_root.common.optional})';
	@override String get hint => 'Введите текст...';
}

// Path: pages.cancelRenting.form.reason.errors
class _Translations$pages$cancelRenting$form$reason$errors$ru implements Translations$pages$cancelRenting$form$reason$errors$en {
	_Translations$pages$cancelRenting$form$reason$errors$ru._(this._root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get required => 'Пожалуйста, введите причину отмены аренды';
}

/// The flat map containing all translations for locale <ru>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsRu {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.profile' => 'Профиль',
			'common.language' => 'Язык',
			'common.subscriptionPlan' => 'План Подписки',
			'common.contactUs' => 'Свяжитесь с нами',
			'common.termsAndConditions' => 'Условия и положения',
			'common.aboutUs' => 'О нас',
			'common.logout' => 'Выйти',
			'common.editProfile' => 'Редактировать профиль',
			'common.fullName' => 'Полное имя',
			'common.email' => 'Электронная почта',
			'common.mobileNumber' => 'Номер телефона',
			'common.address' => 'Адрес',
			'common.postalCode' => 'Почтовый индекс',
			'common.city' => 'Город',
			'common.country' => 'Страна',
			'common.state' => 'Регион/Область',
			'common.password' => 'Пароль',
			'common.forgotPassword' => 'Забыли пароль',
			'common.tenant' => 'Арендатор',
			'common.landlord' => 'Арендодатель',
			'common.cancelRenting' => 'Отменить аренду',
			'common.startDate' => 'Дата начала',
			'common.endDate' => 'Дата окончания',
			'common.fromDate' => 'С даты',
			'common.toDate' => 'По дату',
			'common.online' => 'Онлайн',
			'common.bankList' => 'Список банков',
			'common.withdrawMethod' => 'Метод вывода средств',
			'common.uploadPaymentReceipt' => 'Загрузить квитанцию об оплате',
			'common.offlinePaymentNote' => ({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [ const TextSpan(text: 'Примечание: '), note('Оплата требует ручного одобрения администратором в течение'), const TextSpan(text: ' '), duraion('24-48 часов.'), ]), 
			'common.reviews' => 'Отзывы',
			'common.description' => 'Описание',
			'common.about' => 'О проекте',
			'common.propertyTypes' => 'Типы недвижимости',
			'common.features' => 'Особенности',
			'common.floorPlans' => 'Планировки этажей',
			'common.buildingDetails' => 'Детали здания',
			'common.buildingName' => 'Название здания',
			'common.propertyAddress' => 'Адрес недвижимости',
			'common.completionYear' => 'Год постройки',
			'common.lotNumber' => 'Номер участка',
			'common.residentialType' => 'Тип жилья',
			'common.furnishings' => 'Меблировка',
			'common.floorRange' => 'Диапазон этажей',
			'common.bedrooms' => 'Спальни',
			'common.bathrooms' => 'Ванные комнаты',
			'common.propertySize' => 'Размер недвижимости',
			'common.rentalPeriod' => 'Период аренды',
			'common.securityDeposit' => 'Страховой депозит',
			'common.utilityBill' => 'Счет за коммунальные услуги',
			'common.facilities' => 'Удобства',
			'common.amenities' => 'Благоустройство',
			'common.expiringReason' => 'Причина истечения срока',
			'common.tenantDetails' => 'Данные арендатора',
			'common.typeOfTenant' => 'Тип арендатора',
			'common.tenantName' => 'Имя арендатора',
			'common.nidPassport' => 'УДОЛ/Паспорт',
			'common.nidPassportId' => '${_root.common.nidPassport} ID',
			'common.tenantId' => 'ID арендатора',
			'common.dateOfBirth' => 'Дата рождения',
			'common.gender' => 'Пол',
			'common.nominee' => 'Преемник',
			'common.name' => 'Имя',
			'common.optional' => 'Необязательно',
			'common.nomineeName' => '${_root.common.nominee} ${_root.common.name}',
			'common.nomineeEmail' => '${_root.common.nominee} ${_root.common.email}',
			'common.nomineeMobile.short' => '${_root.common.nominee} Моб. номер',
			'common.nomineeMobile.full' => '${_root.common.nominee} ${_root.common.mobileNumber}',
			'common.emergencyContact' => 'Контакт для экстренной связи',
			'common.relation' => 'Отношение',
			'common.relationWith' => '${_root.common.relation} С',
			'common.relationWithYou' => '${_root.common.relationWith} Вами',
			'common.company' => 'Компания',
			'common.companyName' => '${_root.common.company} ${_root.common.name}',
			'common.companySSMNo' => '${_root.common.company} Номер SSM',
			'common.workplace' => 'Место работы',
			'common.officePhoneNo' => 'Номер офисного телефона',
			'common.officeMobileNo' => 'Офисный ${_root.common.mobileNumber}',
			'common.vehicle' => 'Транспортное средство',
			'common.vehiclesInfo.plain' => 'Информация о транспортных средствах',
			'common.vehiclesInfo.optional' => 'Информация о транспортных средствах (${_root.common.optional})',
			'common.vehiclesType' => '${_root.common.vehicle} Тип',
			'common.vehicleRegistrationNo.normal' => 'Регистрационный номер ТС',
			'common.vehicleRegistrationNo.short' => 'Рег. номер',
			'common.vehicleRegistrationNo.alt' => 'Номерной знак',
			'common.vehicleBrand' => '${_root.common.vehicle} Марка',
			'common.rentProperty' => 'Арендовать недвижимость',
			'common.propertyDetails' => 'Детали недвижимости',
			'common.propertyId' => 'ID недвижимости',
			'common.propertyType' => 'Тип недвижимости',
			'common.propertyName' => 'Название недвижимости',
			'common.paymentDetails' => 'Детали платежа',
			'common.monthlyRent' => 'Ежемесячная аренда',
			'common.thisMonthPayment' => 'Платеж за этот месяц',
			'common.totalPaidRent' => 'Общая оплаченная аренда',
			'common.dueRent' => 'Просроченная аренда',
			'common.rentStartDate' => 'Аренда ${_root.common.startDate}',
			'common.rentEndDate' => 'Аренда ${_root.common.endDate}',
			'common.status' => 'Статус',
			'common.rentAgreementPdf' => 'Договор аренды PDF',
			'common.noFile' => 'Нет файла',
			'common.tenantImageOp' => 'Фото арендатора ${_root.common.optional}',
			'common.addNewVechicle' => 'Добавить новое транспортное средство',
			'common.uploadNidPassport' => 'Загрузить УДОЛ/Паспорт',
			'common.nidPassportUploadNote' => 'Принимаются только файлы-изображения. Ограничение файла до 2,5 МБ.',
			'common.search' => 'Поиск',
			'common.sortBy' => 'Сортировать по',
			'common.subscription' => 'Подписка',
			'common.downloading' => 'Загрузка...',
			'common.downloadSuccess' => 'Файл успешно загружен!',
			'common.addPropertyBannerTitle' => 'Хотите сдать свою недвижимость в аренду?',
			'common.application' => 'Заявка',
			'common.tenantHasPaidDeposit' => 'Арендатор оплатил депозит.',
			'common.askProcessingRentApplication' => 'Вы уверены, что хотите обработать этот запрос на аренду недвижимости?',
			'common.dateAndTime' => 'Дата и время',
			'common.applicationDetails' => 'Детали заявки',
			'common.depositStatus' => 'Статус депозита',
			'common.uploadRentAgreement' => 'Загрузить договор аренды',
			'common.uploadFilePDF' => 'Загрузить файл (PDF)',
			'common.askSelectRentAgreement' => 'Пожалуйста, выберите файл документа договора.',
			'common.landlordRentAgreementPDF' => 'Договор аренды арендодателя PDF',
			'common.tenantRentAgreementPDF' => 'Договор аренды арендатора PDF',
			'common.landlordApplicationApproveNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Примечание: '), note('Одобряйте заявку только после того, как арендатор внесет депозит.'), ]), 
			'common.reasonOfRejection' => 'Причина отказа',
			'common.youveRejectedThisApplication' => 'Вы отклонили эту заявку',
			'common.landlordDetails' => 'Данные арендодателя',
			'common.landlordName' => 'Имя арендодателя',
			'common.downloadRentAgreement' => 'Скачать договор аренды',
			'common.acceptTermsConditions' => ({required InlineSpanBuilder toc}) => TextSpan(children: [ const TextSpan(text: 'Принять '), toc('Условия и положения'), ]), 
			'common.tenantAgreementSignNote1' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Примечание: '), note('Пожалуйста, скачайте и прочтите договор. Отправьте подписанный договор арендодателю через WhatsApp или по электронной почте.'), ]), 
			'common.tenantAgreementSignNote2' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Примечание: '), note('Арендодатель одобряет заявку, когда арендатор оплачивает страховой депозит, коммунальные услуги и арендную плату за один месяц вперед.'), ]), 
			'common.completeRentAgreementPdf' => ({required InlineSpanBuilder complete}) => TextSpan(children: [ const TextSpan(text: 'Договор аренды (PDF) '), complete('Полный договор'), ]), 
			'common.tenantApplicationDepositNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Примечание: '), note('Арендодатель одобряет заявку, когда арендатор оплачивает страховой депозит, коммунальные услуги и арендную плату за один месяц вперед.'), ]), 
			'common.whatsapp' => 'Whatsapp',
			'common.applicationList' => 'Список заявок',
			'common.viewDetails' => 'Посмотреть детали',
			'common.searchHint' => '${_root.common.search}...',
			'common.home' => 'Главная',
			'common.dashboard' => 'Панель управления',
			'common.tenants' => 'Арендаторы',
			'common.maintenance' => 'Обслуживание',
			'common.maintenanceList' => 'Список обслуживания',
			'common.maintenanceReport' => 'Отчет об обслуживании',
			'common.labor' => 'Рабочий',
			'common.applications' => 'Заявки',
			'common.rentInvitation' => 'Приглашение к аренде',
			'common.payment' => 'Оплата',
			'common.rentPayment' => 'Оплата аренды',
			'common.depositUtilityPayment' => 'Депозит и оплата коммунальных услуг',
			'common.refundRequest' => 'Запрос на возврат средств',
			'common.withdrawRequest' => 'Запрос на вывод средств',
			'common.myProperty' => 'Моя недвижимость',
			'common.myRent' => 'Моя аренда',
			'common.wishlist' => 'Список желаемого',
			'common.properties' => 'Недвижимость',
			'common.allProperties' => 'Вся недвижимость',
			'common.totalPropery' => 'Всего недвижимости',
			'common.occupied' => 'Занято',
			'common.vacant' => 'Свободно',
			'common.accounting' => 'Бухгалтерия',
			'common.totalIncome' => 'Общий доход',
			'common.totalExpense' => 'Общие расходы',
			'common.currentBalance' => 'Текущий баланс',
			'common.totalWithdrawal' => 'Всего (выведено)',
			'common.totalProperties' => 'Всего недвижимости',
			'common.totalTenant' => 'Всего арендаторов',
			'common.totalRentPaid' => 'Общая оплаченная аренда',
			'common.totalRentDue' => 'Общая просроченная аренда',
			'common.totalApplication' => 'Всего заявок',
			'common.pendingApplication' => 'Ожидающие заявки',
			'common.processingApplication' => 'Обрабатываемые заявки',
			'common.approveApplication' => 'Одобренные заявки',
			'common.rejectApplication' => 'Отклоненные заявки',
			'common.maintenanceCost' => 'Стоимость обслуживания',
			'common.transactionSummary' => 'Сводка транзакций',
			'common.maintenanceRequest' => 'Запрос на обслуживание',
			'common.notifications' => 'Уведомления',
			'common.myProperties' => 'Моя недвижимость',
			'common.recommendationProperties' => 'Рекомендованные объекты',
			'common.laborList' => 'Список рабочих',
			'common.addLabor' => 'Добавить рабочего',
			'common.laborDetails' => 'Детали о рабочем',
			'common.laborSalary' => 'Зарплата рабочего',
			'common.editLabor' => 'Редактировать рабочего',
			'common.addNewLabor' => 'Добавить нового рабочего',
			'common.enterAmount' => 'Введите сумму',
			'common.maintenanceDetails' => 'Детали обслуживания',
			'common.laborName' => 'Имя рабочего',
			'common.comment' => 'Комментарий',
			'common.image' => 'Изображение',
			'common.complete' => 'Завершено',
			'common.details' => 'Детали',
			'common.title' => 'Заголовок',
			'common.date' => 'Дата',
			'common.reason' => 'Причина',
			'common.edit' => 'Редактировать',
			'common.property' => 'Недвижимость',
			'common.completeYourProfile' => 'Заполните свой профиль',
			'common.profileImage' => 'Изображение профиля',
			'common.imagePickHint' => 'Только изображения JPEG и PNG с максимальным размером 120x120 пикселей.',
			'common.invoiceId' => 'ID счета',
			'common.depositAmount' => 'Сумма депозита',
			'common.landlordPhone' => 'Телефон арендодателя',
			'common.rentalAdvance' => 'Аренда (аванс)',
			'common.totalAmount' => 'Общая сумма',
			'common.rentAmount' => 'Сумма аренды',
			'common.adminCharge' => 'Административный сбор',
			'common.editAccount' => 'Редактировать аккаунт',
			'common.addNewAccount' => 'Добавить новый аккаунт',
			'common.transactionId' => 'ID транзакции',
			'common.transactionType' => 'Тип транзакции',
			'common.requestDate' => 'Дата запроса',
			'common.amount' => 'Сумма',
			'common.fee' => 'Комиссия',
			'common.paymentStatus' => 'Статус платежа',
			'common.generatedTime' => 'Время генерации',
			'common.systemGeneratedReportHint' => ({required InlineSpan appName}) => TextSpan(children: [ const TextSpan(text: 'Это системно сгенерированный отчет '), appName, ]), 
			'common.withdrawHistory' => 'История вывода средств',
			'common.history' => 'История',
			'common.withdrawAmount' => 'Сумма вывода',
			'common.availableBalance' => 'Доступный баланс',
			'common.withdrawCharge' => 'Комиссия за вывод',
			'common.paymentMethod' => 'Метод оплаты',
			'common.requestSendSuccess' => 'Запрос успешно отправлен!',
			'common.paymentReceiptSubmitSuccess' => 'Квитанция об оплате успешно отправлена.',
			'common.refundReason' => 'Причина возврата средств',
			'common.note' => 'Примечание',
			'common.refundReceiveSuccess' => 'Возврат средств успешно получен.',
			'common.downloadPaymentReceipt' => 'Скачать квитанцию об оплате',
			'common.invoice' => 'Счет-фактура',
			'common.selectPropertyToSeeInvoice' => 'Выберите недвижимость, чтобы увидеть номер счета...',
			'common.bankAccName' => 'Имя владельца банковского счета',
			'common.bankName' => 'Название банка',
			'common.bankAccNum' => 'Номер банковского счета',
			'common.thankYou' => 'Спасибо!',
			'common.basicInfo' => 'Основная информация',
			'common.descriptionPricing' => 'Описание и цены',
			'common.contact' => 'Контакты',
			'common.photos' => 'Фотографии',
			'common.successfullySubmitted' => 'Успешно отправлено!',
			'common.editProperty' => 'Редактировать недвижимость',
			'common.addNewProperty' => 'Добавить новую недвижимость',
			'common.propertyManageRequestSuccess' => 'Ваше объявление было отправлено на проверку.',
			'common.postAnotherProperty' => 'Разместить еще одну недвижимость',
			'common.browseYourProperty' => 'Просмотреть вашу недвижимость',
			'common.stepIndicator' => ({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [ const TextSpan(text: 'Шаг '), step, const TextSpan(text: ' из '), totalSteps, ]), 
			'common.whatWouldYouLikeToPost' => 'Что бы вы хотели разместить?',
			'common.category' => 'Категория',
			'common.invalidCategory' => 'Неверная категория',
			'common.unitNumber' => 'Номер блока',
			'common.sqft' => 'кв.фут.',
			'common.propertySizeMustBeGreaterThan0' => 'Размер недвижимости должен быть больше нуля',
			'common.whatAreTheFacility' => 'Какие есть удобства?',
			'common.whatAreTheAmenity' => 'Какие есть благоустройства?',
			'common.parkingLot' => 'Парковочное место',
			'common.houseType' => 'Тип дома',
			'common.value' => 'Значение',
			'common.unitLotSize' => 'Размер блока / участка',
			'common.landSize' => 'Размер земли',
			'common.acres' => 'акр(ов)',
			'common.roomSize' => 'Размер комнаты',
			'common.askTenantPreference' => 'Каковы ваши предпочтения относительно арендатора?',
			'common.couple' => 'Пара',
			'common.describeTheProperty' => ({required String propertyType}) => 'Опишите ${propertyType}',
			'common.adTitle' => 'Заголовок объявления',
			'common.minimumRentalPeriod' => 'Минимальный период аренды',
			'common.whatsappNumber' => '${_root.common.whatsapp} Номер',
			'common.hideOrDisplayEmail' => 'Скрыть или показать адрес электронной почты',
			'common.thankYouForPostingProperty' => ({required String appName}) => 'Спасибо за размещение на ${appName}!',
			'common.propertyList' => 'Список недвижимости',
			'common.newInviteRent' => 'Новое приглашение к аренде',
			'common.rentAgreement' => 'Договор аренды',
			'common.rentDetails' => 'Детали аренды',
			'common.landlordRentInvitationPendingNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Примечание: '), note('Пожалуйста, дождитесь, пока арендатор примет приглашение.'), ]), 
			'common.rent' => 'Аренда',
			'common.editTenant' => 'Редактировать арендатора',
			'common.addNewTenant' => 'Добавить нового арендатора',
			'common.shareInstallLink' => 'Поделиться ссылкой для установки',
			'common.tenantList' => 'Список арендаторов',
			'common.editMaintenanceRequest' => 'Редактировать запрос на обслуживание',
			'common.addNewMaintenance' => 'Добавить новое обслуживание',
			'common.landlordId' => 'ID арендодателя',
			'common.tenantAgrementUnderReviewNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Примечание '), note('Ваш договор находится на рассмотрении. Пожалуйста, подождите, пока арендодатель одобрит вашу аренду.'), ]), 
			'common.editReview' => 'Редактировать отзыв',
			'common.writeAReview' => 'Написать отзыв',
			'common.selectRating' => 'Выберите рейтинг',
			'common.enterYourOpinion' => 'Введите ваше мнение',
			'common.askToEnterReviewMsg' => 'Пожалуйста, введите сообщение для отзыва',
			'common.pressBackAgainToExit' => 'Нажмите \'Назад\' еще раз, чтобы выйти.',
			'common.selectPaymentMethod' => 'Выберите метод оплаты',
			'common.filter' => 'Фильтр',
			'common.perMonth' => '/1 Месяц',
			'common.searchHintWithAppName' => ({required String appName}) => 'Искать что-либо в ${appName}...',
			'common.propertyInfo' => 'Информация о недвижимости',
			'common.units' => 'Блоки',
			'common.depositPeriod' => 'Период депозита',
			'common.facilitiesList' => 'Список удобств',
			'common.facility' => 'Удобство',
			'common.amenity' => 'Благоустройство',
			'common.amenitiesList' => 'Список благоустройств',
			'common.addNewFacility' => 'Добавить новое удобство',
			'common.editFacility' => 'Редактировать удобство',
			'common.facilityName' => 'Название удобства',
			'common.amenityName' => 'Название благоустройства',
			'common.addNewAmenity' => 'Добавить новое благоустройство',
			'common.editAmenity' => 'Редактировать благоустройство',
			'common.family' => 'Семья',
			'common.lateFee' => 'Штраф за просрочку',
			'common.lateFeeAfterDays' => '${_root.common.lateFee} Через (Дней)',
			'common.propertyPricing' => ({required String propertyType}) => 'Цены ${propertyType}',
			'common.thankYouSoMuchYouHaveJustPublishedYourProperty' => 'Большое спасибо, вы только что опубликовали свою недвижимость',
			'common.titleAndDescription' => 'Заголовок и описание',
			'common.rentPricing' => 'Цены на аренду',
			'common.step' => 'Шаг',
			'common.of' => 'ИЗ',
			'common.pricing' => 'Цены',
			'common.sameRentForAllUnit' => 'Одинаковая аренда для всех блоков',
			'common.unit' => 'блок',
			'common.pleaseSelectAnUnitFirst' => 'Пожалуйста, выберите сначала блок.',
			'common.saleAmount' => 'Сумма продажи',
			'common.selectCategory' => 'Выберите категорию',
			'common.pleaseSelectACategory' => 'Пожалуйста, выберите категорию',
			'common.pleaseEnterAdTitle' => 'Пожалуйста, введите заголовок объявления',
			'common.addCoverPhoto' => 'Добавить обложку',
			'common.findAProperty' => 'Найти недвижимость',
			'common.categories' => 'Категории',
			'common.recmmendedProperties' => 'Рекомендованные объекты',
			'common.recentSearch' => 'Недавний поиск',
			'common.pleaseEnterYourAccountNumber' => 'Пожалуйста, введите номер вашего счета.',
			'common.pleaseSelectALanguageToContinue' => 'Пожалуйста, выберите язык, чтобы продолжить.',
			'common.subscribe' => 'Подписаться',
			'common.noFacilitiesFound' => 'Удобства не найдены!',
			'common.invalidLaborDetailsPleaseTryAgain' => 'Неверные данные рабочего, попробуйте снова',
			'common.maintenanceWork' => 'Работы по обслуживанию',
			'common.selectLabor' => 'Выберите рабочего',
			'common.enterMaintenanceCost' => 'Введите стоимость обслуживания',
			'common.pleaseEnterMaintenanceCost' => 'Пожалуйста, введите стоимость обслуживания',
			'common.writeComment' => 'Напишите комментарий',
			'common.maintenancePending' => 'Обслуживание в ожидании',
			'common.yourEarnings' => 'Ваш доход',
			'common.totalPaid' => 'Всего оплачено',
			'common.linkANewBankAccount' => 'Привязать новый банковский счет',
			'common.payoutRequest' => 'Запрос на выплату',
			'exceptions.somethingWentWrong' => 'Что-то пошло не так, пожалуйста, попробуйте еще раз',
			'exceptions.noNidPassport' => 'Изображение УДОЛ/Паспорта не предоставлено.',
			'exceptions.noRentPropertyFound' => 'Не найдена недвижимость в аренде для этого арендатора.',
			'exceptions.noPropertyFoundWithKeyWord' => 'Недвижимость не найдена!\nПожалуйста, попробуйте с другими ключевыми словами',
			'exceptions.noSubscriptionFoundRefreshPage' => 'План подписки не найден!\nПожалуйста, обновите страницу и попробуйте еще раз.',
			'exceptions.invalidApiDataRefreshPage' => ({required String dataType}) => 'Неверные данные ${dataType}! Пожалуйста, обновите страницу и попробуйте еще раз.',
			'exceptions.invalidDownloadUrl' => 'Неверный URL для скачивания!',
			'exceptions.failedToSaveFile' => ({required String error}) => 'Не удалось сохранить файл! ${error}',
			'exceptions.errorOpeningFile' => ({required String error}) => 'Ошибка при открытии файла! ${error}',
			'exceptions.noVehicleInfoProvided' => 'Не предоставлена информация о транспортном средстве.',
			'exceptions.yourApplicationRejected' => 'Ваша заявка была отклонена',
			'exceptions.noApplicationFoundHint.template' => ({required String subject}) => 'Заявки не найдены!\n${subject} будут отображены здесь, когда станут доступны.',
			'exceptions.noApplicationFoundHint.subjects.tenant' => 'Ваша заявка',
			'exceptions.noApplicationFoundHint.subjects.landlord' => 'Заявка арендатора',
			'exceptions.noPropertyFoundHint.landlordHome' => 'Недвижимость не найдена!\nПожалуйста, попробуйте добавить недвижимость, чтобы увидеть ее здесь.',
			'exceptions.noPropertyFoundHint.tenantRecommended' => 'Рекомендованные объекты не найдены\nПожалуйста, попробуйте позже.',
			'exceptions.noPropertyFoundHint.tenantAllProperty' => 'Недвижимость недоступна\nПожалуйста, попробуйте позже.',
			'exceptions.noImageProvided' => 'Изображение не предоставлено',
			'exceptions.noStatusMaintenantFound.landlord' => ({required Object status}) => 'Не найдено обслуживание со статусом ${status}.',
			'exceptions.noStatusMaintenantFound.tenant' => 'Обслуживание не найдено! Вы можете создать запрос на обслуживание, чтобы увидеть его здесь.',
			'exceptions.noDepositFound' => 'Страховой депозит не найден!\nВы сможете увидеть страховые депозиты, когда они станут доступны',
			'exceptions.noRentPaymentFound' => 'Оплата аренды не найдена!\nВы сможете увидеть платежи по аренде, когда они станут доступны',
			'exceptions.transactionSummaryApiException' => 'Не удалось получить сводку транзакций.',
			'exceptions.noWithdrawRequestFound' => 'Запросов не найдено!\nПожалуйста, попробуйте создать запрос на вывод средств, чтобы увидеть его здесь.',
			'exceptions.withdrawRequestNotApproved' => 'Этот запрос на вывод средств не был одобрен!.',
			'exceptions.nonZeroError' => 'Пожалуйста, введите действительную сумму, большую нуля.',
			'exceptions.minAmountError' => ({required String minValue}) => 'Сумма должна быть не менее ${minValue}.',
			'exceptions.maxAmountError' => ({required String maxValue}) => 'Сумма не должна превышать ${maxValue}.',
			'exceptions.selectPaymentMethodHint' => 'Пожалуйста, сначала выберите способ оплаты.',
			'exceptions.noStatusRefundReqFound.landlord' => ({required Object status}) => 'Не найдено запросов на возврат средств со статусом ${status}!\nВы сможете увидеть запрос на возврат средств здесь, когда он станет доступен.',
			'exceptions.noStatusRefundReqFound.tenant' => 'Запросы на возврат средств не найдены!\nВы можете создать запрос на возврат средств, чтобы увидеть его здесь.',
			'exceptions.refundRequestHint.inTenantList' => 'Арендатор одобрит возврат средств, когда получит деньги обратно',
			'exceptions.refundRequestHint.tenantReqSuccess' => 'Мы рассмотрим запрос на возврат средств и одобрим его в течение 24 часов.',
			'exceptions.oneToTenRequiredField' => ({required String value}) => 'Пожалуйста, выберите количество ${value}',
			'exceptions.invalidDateRange' => 'Неверный диапазон дат.',
			'exceptions.valueMustBeGreaterThanZero' => ({required String value}) => '${value} должно быть больше нуля.',
			'exceptions.editProperty.rentalChange' => 'Изменяется арендная недвижимость. Изменение должно быть действительным (вступить в силу) только для арендного платежа за следующий месяц.',
			'exceptions.editProperty.deleteOnRent' => 'Ваша недвижимость уже сдана арендатору. Ее нельзя удалить, пока вы не удалите арендатора.',
			'exceptions.editProperty.alreayRented' => 'Эта недвижимость уже сдана в аренду. Пожалуйста, попробуйте еще раз позже.\nИли вы можете связаться с арендодателем для получения дополнительной информации.',
			'exceptions.rentInvitation.landlordNoRentInvitation' => 'Приглашения к аренде не найдены!\nПожалуйста, попробуйте создать приглашение к аренде, чтобы увидеть его здесь.',
			'exceptions.rentInvitation.tenantNoRentInvitation' => 'Приглашения к аренде не найдены!\nВы сможете увидеть приглашения к аренде здесь, когда они станут доступны.',
			'exceptions.notenantFoundList' => 'Арендаторы не найдены!\nПожалуйста, попробуйте добавить арендатора, чтобы увидеть его здесь.',
			'exceptions.noFeaturesProvided' => 'Особенности не предоставлены.',
			'exceptions.noNotificationFound' => 'Уведомления отсутствуют.\nВы сможете увидеть свои уведомления здесь, когда они станут доступны.',
			'exceptions.noFacilitiesFound' => 'Удобства не найдены.',
			'exceptions.noAmenitiesFound' => 'Благоустройства не найдены!',
			'exceptions.noLaborFound' => 'Рабочие не найдены\nПожалуйста, попробуйте еще раз позже.',
			'exceptions.areYouSureYouWantToRemoveThisUnit' => 'Вы уверены, что хотите удалить этот блок?',
			'prompt.logout.title' => _root.common.logout,
			'prompt.logout.message' => 'Вы уверены, что хотите выйти?',
			'prompt.application.rejectTitle' => 'Почему вы отклоняете эту заявку?',
			'prompt.application.applicationSent.successfully' => 'Заявка успешно отправлена!',
			'prompt.application.applicationSent.sucessDescription' => 'Вы можете увидеть эту заявку в списке своих заявок',
			'prompt.labor.delete.title' => 'Удалить работника?',
			'prompt.labor.delete.description' => 'Вы уверены, что хотите удалить этого работника?',
			'prompt.maintenanceRequest.rejectTitle' => 'Почему этот запрос отклоняется?',
			'prompt.maintenanceRequest.processTitle' => 'Вы уверены, что обрабатываете этот запрос на техническое обслуживание?',
			'prompt.maintenanceRequest.completeTitle' => 'Работа завершена?',
			'prompt.withdrawMethod.deleteTitle' => 'Удалить метод вывода средств?',
			'prompt.withdrawMethod.deleteDescription' => 'Вы уверены, что хотите удалить этот метод вывода средств?',
			'prompt.unsavedChanges.title' => 'Вы уверены, что хотите вернуться?',
			'prompt.unsavedChanges.message' => 'Измененные поля не будут сохранены!',
			'prompt.property.delete.title' => 'Удалить объект недвижимости?',
			'prompt.property.delete.message' => 'Вы уверены, что хотите удалить этот объект недвижимости?',
			'prompt.rentInvitation.landlordApprove.title' => 'Вы уверены, что хотите одобрить эту аренду?',
			'prompt.rentInvitation.landlordApprove.description' => 'Убедитесь, что вы ознакомились с соглашением, подписанным арендатором.',
			'prompt.rentInvitation.tenantAccept.title' => 'Вы уверены, что хотите принять это приглашение?',
			'prompt.rentInvitation.tenantAccept.description' => 'Убедитесь, что вы загрузили PDF-файл соглашения!',
			'prompt.sessionExpired.title' => 'Сессия истекла',
			'prompt.sessionExpired.message' => 'Срок действия вашей сессии истек. Пожалуйста, войдите снова',
			'prompt.sessionExpired.action' => 'Войти',
			'prompt.noInternet.title' => 'Нет подключения к Интернету',
			'prompt.noInternet.message' => 'Пожалуйста, проверьте подключение к Wi-Fi или мобильной сети и повторите попытку',
			'prompt.noInternet.action' => 'Повторить попытку',
			'prompt.permissionHandler.title' => 'Требуется разрешение!',
			'prompt.permissionHandler.message' => 'Вам необходимо предоставить разрешения в настройках приложения. Хотите открыть настройки сейчас?',
			'prompt.imagePicker.title' => 'Выберите вариант',
			'prompt.imagePicker.gallery' => 'Галерея',
			'prompt.imagePicker.camera' => 'Камера',
			'prompt.verificationDialog.title' => 'Подтвердите свой адрес электронной почты',
			'prompt.verificationDialog.message' => 'Мы отправили электронное письмо с кодом подтверждения',
			'prompt.verificationDialog.messageWithEmail' => ({required String? email}) => '${_root.prompt.verificationDialog.message} на ${email}',
			'prompt.notification.clearTitle' => 'Очистить уведомления?',
			'prompt.notification.clearMessage' => 'Вы уверены, что хотите очистить все уведомления?',
			'prompt.genericDeletePrompt.title' => ({required String item}) => 'Вы хотите удалить этот ${item}',
			'prompt.subscriptionModal.title' => 'Срок подписки истек!',
			'prompt.subscriptionModal.message' => 'Пожалуйста, подпишитесь, чтобы продолжить.',
			'form.fullName.label' => _root.common.fullName,
			'form.fullName.hint' => 'Введите ${_root.common.fullName}',
			'form.fullName.errors.required' => 'Пожалуйста, введите ${_root.common.fullName}',
			'form.email.label' => _root.common.email,
			'form.email.hint' => 'Введите ${_root.common.email}',
			'form.email.errors.required' => 'Пожалуйста, введите ваш адрес ${_root.common.email}',
			'form.email.errors.invalid' => '⦸ Неверный адрес электронной почты, пожалуйста, попробуйте еще раз',
			'form.password.label' => _root.common.password,
			'form.password.hint' => '* * * * * * * *',
			'form.password.errors.required' => 'Пожалуйста, введите ваш ${_root.common.password}',
			'form.password.errors.minLength' => ({required Object count}) => 'Пароль должен содержать не менее ${count} символов!',
			'form.confirmPassword.label' => 'Подтвердите ${_root.common.password}',
			'form.confirmPassword.hint' => '* * * * * * * *',
			'form.confirmPassword.errors.required' => 'Пожалуйста, введите ваш ${_root.common.password}',
			'form.confirmPassword.errors.notMatched' => 'Пароль подтверждения не совпадает!',
			'form.mobileNumber.label' => _root.common.mobileNumber,
			'form.mobileNumber.hint' => '(+60) 555-0123',
			'form.mobileNumber.errors.required' => 'Пожалуйста, введите ваш ${_root.common.mobileNumber}',
			'form.address1.label' => '${_root.common.address} 1',
			'form.address1.hint' => 'Номер дома и название улицы',
			'form.address1.errors.required' => 'Пожалуйста, введите ваш ${_root.form.address1.label}',
			'form.address2.label' => '${_root.common.address} 2',
			'form.address2.hint' => 'Квартира, люкс, блок и т.д.',
			'form.address2.errors.required' => 'Пожалуйста, введите ваш ${_root.form.address2.label}',
			'form.postalCode.label' => _root.common.postalCode,
			'form.postalCode.hint' => 'Введите ${_root.common.postalCode}',
			'form.postalCode.errors.required' => 'Пожалуйста, введите ваш ${_root.common.postalCode}',
			'form.city.label' => _root.common.city,
			'form.city.hint' => 'Введите название ${_root.common.city}.',
			'form.city.errors.required' => 'Пожалуйста, введите название ${_root.common.city}.',
			'form.state.label' => _root.common.state,
			'form.state.hint' => 'Введите название ${_root.common.state}.',
			'form.state.errors.required' => 'Пожалуйста, введите название ${_root.common.state}.',
			'form.country.label' => _root.common.country,
			'form.country.hint' => 'Выберите ${_root.common.country}.',
			'form.country.errors.required' => 'Пожалуйста, выберите вашу ${_root.common.country}',
			'form.otp.errors.required' => 'Пожалуйста, введите одноразовый пароль.',
			'form.otp.errors.invalid' => 'Пожалуйста, введите правильный одноразовый пароль.',
			'form.title.label' => 'Заголовок',
			'form.title.hint' => 'Введите заголовок',
			'form.title.errors.required' => 'Пожалуйста, введите заголовок',
			'form.date.label' => ({required String label}) => '${label}',
			'form.date.hint' => ({required String label}) => 'Выберите ${_root.form.date.label(label: label)}',
			'form.date.errors.required' => ({required String label}) => 'Пожалуйста, выберите ${_root.form.date.label(label: label)}',
			'form.reason.label' => 'Причина',
			'form.reason.hint' => 'Введите причину',
			'form.reason.errors.required' => 'Пожалуйста, введите причину',
			'form.withdrawMethod.label' => _root.common.withdrawMethod,
			'form.withdrawMethod.hint' => 'Выберите ${_root.common.withdrawMethod}',
			'form.withdrawMethod.errors.required' => 'Пожалуйста, выберите ${_root.common.withdrawMethod}',
			'form.fileField.label' => ({required String label}) => '${label}',
			'form.fileField.hint' => ({required String label}) => 'Загрузите ${label}',
			'form.fileField.errors.required' => ({required String label}) => 'Пожалуйста, выберите ${label}',
			'form.note.label' => ({required String note}) => '${note}',
			'form.note.hint' => ({required String note}) => 'Введите ${_root.form.note.label(note: note)}',
			'form.note.errors.required' => ({required String note}) => 'Пожалуйста, введите ${_root.form.note.label(note: note)}',
			'form.gender.label' => _root.common.gender,
			'form.gender.hint' => 'Выберите ${_root.common.gender}',
			'form.gender.errors.required' => 'Пожалуйста, выберите ${_root.common.gender}',
			'form.anyField.label' => ({required String label}) => '${label}',
			'form.anyField.hint' => ({required String label}) => 'Введите ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.required' => ({required String label}) => 'Пожалуйста, введите ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.invalid' => ({required String label}) => 'Пожалуйста, введите действительный ${_root.form.anyField.label(label: label)}',
			'form.anyDropdown.label' => ({required String label}) => '${label}',
			'form.anyDropdown.hint' => ({required String label}) => 'Выберите ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.required' => ({required String label}) => 'Пожалуйста, выберите ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.invalid' => ({required String label}) => 'Пожалуйста, выберите действительный ${_root.form.anyDropdown.label(label: label)}',
			'action.next' => 'Далее',
			'action.getStarted' => 'Начать',
			'action.skip' => 'Пропустить',
			'action.select' => 'Выбрать',
			'action.save' => 'Сохранить',
			'action.signIn' => 'Войти',
			'action.signUp' => 'Зарегистрироваться',
			'action.kContinue' => 'Продолжить',
			'action.clearAll' => 'Очистить все',
			'action.cancelRenting' => _root.common.cancelRenting,
			'action.send' => 'Отправить',
			'action.pay' => 'Оплатить',
			'action.remove' => 'Удалить',
			'action.goBack' => 'Назад',
			'action.buyNow' => 'Купить сейчас',
			_ => null,
		} ?? switch (path) {
			'action.no' => 'Нет',
			'action.open' => 'Открыть',
			'action.addProperty' => 'Добавить недвижимость',
			'action.process' => 'Обработать',
			'action.approve' => 'Одобрить',
			'action.reject' => 'Отклонить',
			'action.viewRent' => 'Просмотреть аренду',
			'action.openNavigationMenu' => 'Открыть меню навигации',
			'action.seeAll' => 'Смотреть все',
			'action.update' => 'Обновить',
			'action.printTransaction' => 'Распечатать транзакцию',
			'action.payoutRequest' => 'Запрос на выплату',
			'action.addNew' => '+ Добавить новый',
			'action.sendRequest' => 'Отправить запрос',
			'action.print' => 'Распечатать',
			'action.requestForRefund' => 'Запрос на возврат средств',
			'action.previous' => 'Предыдущий',
			'action.delete' => 'Удалить',
			'action.applyProperty' => 'Подать заявку на недвижимость',
			'action.viewApplication' => 'Просмотреть заявку',
			'action.inviteTenant' => 'Пригласить арендатора',
			'action.inviteRent' => 'Пригласить к аренде',
			'action.cancel' => 'Отменить',
			'action.accept' => 'Принять',
			'action.submit' => 'Отправить',
			'action.yes' => 'Да',
			'action.okay' => 'ОК',
			'action.confirm' => 'Подтвердить',
			'action.apply' => 'Подать заявку',
			'action.reset' => 'Сбросить',
			'action.retry' => 'Повторить',
			'action.viewAll' => 'Просмотреть все',
			'action.addMore' => 'Добавить еще',
			'action.done' => 'Готово',
			'pages.language.appbarTitle' => '${_root.action.select} ${_root.common.language}',
			'pages.onboard.onboardData.data1.title' => 'Найдите свою недвижимость',
			'pages.onboard.onboardData.data1.description' => 'Мы упростили поиск места, которое подходит вашей жизни — будь то комната, квартира или дом.',
			'pages.onboard.onboardData.data2.title' => 'Квартира в городе',
			'pages.onboard.onboardData.data2.description' => 'Мы экономим ваше время, быстро подбирая вам идеальную недвижимость, прежде чем она исчезнет, чтобы вы могли наслаждаться своим новым домом или разместить свое объявление бесплатно.',
			'pages.onboard.onboardData.data3.title' => 'Ваш комфортный дом',
			'pages.onboard.onboardData.data3.description' => 'Если вы ищете место для жизни, ознакомьтесь с нашими домами в аренду. У нас есть широкий выбор домов по всей стране.',
			'pages.signIn.title' => 'С возвращением',
			'pages.signIn.subtitle' => 'Войдите сейчас, чтобы начать удивительное путешествие.',
			'pages.signIn.extra.rememberMe' => 'Запомнить меня',
			'pages.signIn.extra.signUpNavigator' => ({required InlineSpanBuilder getStarted}) => TextSpan(children: [ const TextSpan(text: 'Нет аккаунта? '), getStarted(_root.action.getStarted), ]), 
			'pages.signIn.extra.forgotPassword' => '${_root.common.forgotPassword}?',
			'pages.forgotPassword.title' => 'Забыли пароль',
			'pages.forgotPassword.subtitle' => 'Введите свой адрес электронной почты, чтобы восстановить пароль.',
			'pages.otpVerification.title' => 'Верификация',
			'pages.otpVerification.subtitle' => ({required String email}) => '6-значный пин-код был отправлен на ваш адрес электронной почты. ${email}',
			'pages.otpVerification.extra.codeResend.codeSendIn' => ({required Object minutes, required Object seconds}) => 'Код отправлен через ${minutes}:${seconds}',
			'pages.otpVerification.extra.codeResend.resendCode' => ({required InlineSpanBuilder resendCode}) => TextSpan(children: [ const TextSpan(text: ' '), resendCode('Отправить код повторно'), const TextSpan(text: ' '), ]), 
			'pages.resetPassword.title' => 'Сброс пароля',
			'pages.resetPassword.subtitle' => 'Сбросьте свой пароль для восстановления и входа в ваш аккаунт',
			'pages.resetPassword.extra.dialog.title' => 'Успешно изменено!',
			'pages.resetPassword.extra.dialog.subtitle' => 'Войдите с вашим новым паролем.\n Перенаправляем вас на страницу входа...',
			'pages.signUp.title' => 'Создать аккаунт',
			'pages.signUp.subtitle' => 'Зарегистрируйтесь сейчас, чтобы начать удивительное путешествие',
			'pages.signUp.extra.signInNavigator' => ({required InlineSpanBuilder signIn}) => TextSpan(children: [ const TextSpan(text: 'Уже есть аккаунт? '), signIn(_root.action.signIn), ]), 
			'pages.welcome.title' => 'Кто вы?',
			'pages.welcome.subtitle' => 'Пожалуйста, выберите вариант ниже.',
			'pages.welcome.extra.landlordTag' => 'Управляйте собственной недвижимостью',
			'pages.welcome.extra.tenantTag' => 'Войдите в свой арендный аккаунт',
			'pages.aboutUs.appbarTitle' => _root.common.aboutUs,
			'pages.termsAndConditions.appbarTitle' => _root.common.termsAndConditions,
			'pages.notificationList.appbarTitle' => 'Уведомления',
			'pages.contactUs.appbarTitle' => _root.common.contactUs,
			'pages.contactUs.extra.messageHint' => 'Сообщение...',
			'pages.cancelRenting.appbarTitle' => _root.common.cancelRenting,
			'pages.cancelRenting.title' => 'Почему вы ${_root.common.cancelRenting}?',
			'pages.cancelRenting.form.reason.hint' => 'Напишите причину',
			'pages.cancelRenting.form.reason.errors.required' => 'Пожалуйста, введите причину отмены аренды',
			'pages.invoiceDetails.appbarTitle' => _root.common.viewDetails,
			'pages.offlinePayment.appbarTitle' => 'Оплата оффлайн',
			'pages.offlinePayment.form.paymentNote.label' => 'Примечание к платежу (${_root.common.optional})',
			'pages.offlinePayment.form.paymentNote.hint' => 'Введите текст...',
			'pages.offlinePayment.extra.payAmount' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Сумма к оплате: '), amount, ]), 
			'pages.offlinePayment.extra.accountHolderName' => 'Имя владельца счета',
			'pages.offlinePayment.extra.accountNumber' => 'Номер счета',
			'pages.offlinePayment.extra.swiftCode' => 'SWIFT-код',
			'pages.offlinePayment.extra.branch' => 'Отделение',
			'pages.offlinePayment.extra.fileTypeHint' => ({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [ const TextSpan(text: 'Выберите только файлы формата '), fileType('JPG, PNG,PDF'), const TextSpan(text: ' или '), fileType('DOC'), const TextSpan(text: '. Размер файла '), fileSize('2000 KB'), ]), 
			'pages.paymentStatus.success.actionButton' => 'Просмотреть счет',
			'pages.paymentStatus.success.title' => _root.common.thankYou,
			'pages.paymentStatus.success.description' => 'Мы проверим платеж и одобрим его в течение 24 часов.',
			'pages.paymentStatus.fail.actionButton' => 'Повторить попытку',
			'pages.paymentStatus.fail.title' => 'Упс! Оплата не удалась',
			'pages.paymentStatus.fail.description' => 'Ваша транзакция не удалась из-за технической ошибки.',
			'pages.propertyDetails.extra.landlord' => ({required InlineSpan landlordName}) => TextSpan(children: [ TextSpan(text: '${_root.common.landlord}: '), landlordName, ]), 
			'pages.propertyDetails.extra.ratingReviews' => ({required InlineSpan rating, required InlineSpanBuilder reviews}) => TextSpan(children: [ rating, const TextSpan(text: ' '), reviews(_root.common.reviews), ]), 
			'pages.propertyDetails.extra.features' => ({required InlineSpanBuilder fa}) => TextSpan(children: [ const TextSpan(text: 'Особенности '), fa('(Удобства и Благоустройство)'), ]), 
			'pages.propertyDetails.extra.selectRentalPeriod' => 'Выберите период аренды',
			'pages.propertyDetails.extra.writeAReview' => '+ Написать отзыв',
			'pages.search.appbarTitle' => 'Поиск',
			'pages.search.extra.hint' => 'Искать участки, квартиры, комнаты...',
			'pages.search.extra.noRecentSearch' => 'У вас нет недавних поисковых запросов.',
			'pages.subscriptionPlan.appbarTitle' => 'Выберите свой план',
			'pages.subscriptionPlan.extra.subscriptionPaymentSuccess' => 'Оплата подписки прошла успешно.\nТеперь вы можете получить доступ к функциям подписки.',
			'pages.landlordMaintenanceReport.totalMaintenanceCost' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Общая стоимость обслуживания: '), amount, ]), 
			'pages.landlordMaintenanceReport.maintenancePending' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}',
			'pages.landlordMaintenanceReport.maintenanceProcessing' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}',
			'pages.landlordMaintenanceReport.maintenanceCompleted' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}',
			'pages.landlordMaintenanceReport.maintenanceRejected' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}',
			'enums.propertyStatus.allProperty' => 'Вся недвижимость',
			'enums.propertyStatus.pending' => 'Ожидает',
			'enums.propertyStatus.active' => 'Активно',
			'enums.propertyStatus.inactive' => 'Неактивно',
			'enums.propertyStatus.rejected' => 'Отклонено',
			'enums.propertyType.rent' => 'Аренда',
			'enums.propertyType.sale' => 'Продажа',
			'enums.propertyCategory.apartment' => 'Апартаменты',
			'enums.propertyCategory.house' => 'Дом',
			'enums.propertyCategory.commercial' => 'Коммерческая недвижимость',
			'enums.propertyCategory.land' => 'Земельный участок',
			'enums.propertyCategory.room' => 'Комната',
			'enums.propertyCategory.unitOrFlat' => 'Квартира / Юнит',
			'enums.propertyCategory.bungalow' => 'Бунгало',
			'enums.propertyCategory.plot' => 'Участок',
			'enums.applicationStatus.all' => 'Все',
			'enums.applicationStatus.pending' => 'Ожидает',
			'enums.applicationStatus.processing' => 'В обработке',
			'enums.applicationStatus.approved' => 'Одобрено',
			'enums.applicationStatus.rejected' => 'Отклонено',
			'enums.myRentStatus.pending' => 'Ожидает',
			'enums.myRentStatus.processing' => 'В обработке',
			'enums.myRentStatus.active' => 'Активно',
			'enums.myRentStatus.expired' => 'Истекший',
			'enums.myRentStatus.cancelled' => 'Отменено',
			'enums.maintenanceStatus.pending' => 'Ожидает',
			'enums.maintenanceStatus.processing' => 'В обработке',
			'enums.maintenanceStatus.rejected' => 'Отклонено',
			'enums.maintenanceStatus.completed' => 'Завершено',
			'enums.tenantProfileType.privateIndividual' => 'Частное лицо (Индивидуальное)',
			'enums.tenantProfileType.company' => 'Компания',
			'enums.tenantType.newTenant' => 'Новый арендатор',
			'enums.tenantType.activeTenant' => 'Действующий арендатор',
			'enums.tenantType.expiredTenant' => 'Срок аренды истек',
			'enums.paymentStatus.all' => 'Все',
			'enums.paymentStatus.pending' => 'Ожидает',
			'enums.paymentStatus.paid' => 'Оплачено',
			'enums.paymentStatus.unpaid' => 'Не оплачено',
			'enums.paymentStatus.rejected' => 'Отклонено',
			'enums.paymentStatus.refund' => 'Возврат',
			'enums.paymentOptions.onlinePayment' => 'Онлайн-платеж',
			'enums.paymentOptions.offlinePayment' => 'Офлайн-платеж',
			'enums.paymentType.securityDeposit' => 'Страховой депозит',
			'enums.paymentType.rentPayment' => 'Арендный платеж',
			'enums.paymentType.subscription' => 'Подписка',
			'enums.gender.male' => 'Мужской',
			'enums.gender.female' => 'Женский',
			'enums.gender.other' => 'Другой',
			'enums.ecRelation.wife' => 'Жена',
			'enums.ecRelation.parent' => 'Родитель',
			'enums.ecRelation.friend' => 'Друг',
			'enums.ecRelation.brother' => 'Брат',
			'enums.ecRelation.sister' => 'Сестра',
			'enums.ecRelation.child' => 'Ребенок',
			'enums.vehicleType.car' => 'Автомобиль',
			'enums.vehicleType.motorcycles' => 'Мотоциклы',
			'enums.vehicleType.lorry' => 'Грузовик',
			'enums.sortBy.lowToHigh' => 'От низкого к высокому',
			'enums.sortBy.highToLow' => 'От высокого к низкому',
			'enums.residentialType.flat' => 'Квартира',
			'enums.residentialType.apartment' => 'Апартаменты',
			'enums.residentialType.condominium' => 'Кондоминиум',
			'enums.residentialType.serviceResidence' => 'Апартаменты с обслуживанием',
			'enums.residentialType.studio' => 'Студия',
			'enums.residentialType.duplex' => 'Дуплекс',
			'enums.residentialType.townhouseCondo' => 'Таунхаус (кондо)',
			'enums.residentialType.condo' => 'Кондо / Апартаменты с обслуживанием / Пентхаус',
			'enums.residentialType.house' => 'Дом',
			'enums.residentialType.shoplot' => 'Торговое помещение',
			'enums.residentialType.sharing' => 'Совместная аренда дома / Квартиры',
			'enums.residentialType.others' => 'Другое',
			'enums.floorRange.high' => 'Высокий',
			'enums.floorRange.medium' => 'Средний',
			'enums.floorRange.low' => 'Низкий',
			'enums.furnishings.fullyFurnished' => 'Полностью меблировано',
			'enums.furnishings.partiallyFurnished' => 'Частично меблировано',
			'enums.furnishings.notFurnished' => 'Без мебели',
			'enums.commercialPropertyType.officeSpace' => 'Офисное помещение',
			'enums.commercialPropertyType.retailSpace' => 'Торговое помещение',
			'enums.commercialPropertyType.shopLot' => 'Торговый лот',
			'enums.commercialPropertyType.warehouseFactory' => 'Склад / Фабрика',
			'enums.commercialPropertyType.hotelResort' => 'Отель / Курорт',
			'enums.commercialPropertyType.sofo' => 'Sofo (Офис с гибким назначением)',
			'enums.commercialPropertyType.soho' => 'Soho (Малый офис, домашний офис)',
			'enums.commercialPropertyType.sovo' => 'Sovo (Виртуальный офис с обслуживанием)',
			'enums.commercialPropertyType.others' => 'Другое',
			'enums.landPropertyType.residential' => 'Жилой',
			'enums.landPropertyType.industrial' => 'Промышленный',
			'enums.landPropertyType.agricultural' => 'Сельскохозяйственный',
			'enums.landPropertyType.commercial' => 'Коммерческий',
			'enums.landPropertyType.mixedDevelopment' => 'Смешанная застройка',
			'enums.landPropertyType.others' => 'Другое',
			'enums.minimumRentalPeriod.sixMonths' => '6 месяцев',
			'enums.minimumRentalPeriod.oneYear' => '1 год',
			'enums.minimumRentalPeriod.oneAndHalfYears' => '1,5 года',
			'enums.minimumRentalPeriod.twoYears' => '2 года',
			'enums.minimumRentalPeriod.twoAndHalfYears' => '2,5 года',
			'enums.dropdownDateFilter.daily' => 'Ежедневно',
			'enums.dropdownDateFilter.weekly' => 'Еженедельно',
			'enums.dropdownDateFilter.monthly' => 'Ежемесячно',
			'enums.dropdownDateFilter.yearly' => 'Ежегодно',
			'enums.dropdownDateFilter.custom' => 'Пользовательский',
			'enums.bungalowType.modern' => 'Современный',
			'enums.bungalowType.cottage' => 'Коттедж',
			'enums.bungalowType.luxury' => 'Люкс',
			'enums.bungalowType.ecoSmart' => 'Эко / Умный',
			'enums.bungalowType.beachSide' => 'Пляжный',
			'enums.bungalowType.others' => 'Другое',
			_ => null,
		};
	}
}
