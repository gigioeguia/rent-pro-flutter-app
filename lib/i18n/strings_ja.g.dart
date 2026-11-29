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
class TranslationsJa with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsJa({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ja,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ja>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsJa _root = this; // ignore: unused_field

	@override 
	TranslationsJa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsJa(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$ja common = _Translations$common$ja._(_root);
	@override late final _Translations$exceptions$ja exceptions = _Translations$exceptions$ja._(_root);
	@override late final _Translations$prompt$ja prompt = _Translations$prompt$ja._(_root);
	@override late final _Translations$form$ja form = _Translations$form$ja._(_root);
	@override late final _Translations$action$ja action = _Translations$action$ja._(_root);
	@override late final _Translations$pages$ja pages = _Translations$pages$ja._(_root);
	@override late final _Translations$enums$ja enums = _Translations$enums$ja._(_root);
}

// Path: common
class _Translations$common$ja implements Translations$common$en {
	_Translations$common$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get profile => 'プロフィール';
	@override String get language => '言語';
	@override String get subscriptionPlan => 'サブスクリプションプラン';
	@override String get contactUs => 'お問い合わせ';
	@override String get termsAndConditions => '利用規約と条件';
	@override String get aboutUs => '会社概要';
	@override String get logout => 'ログアウト';
	@override String get editProfile => 'プロフィールを編集';
	@override String get fullName => '氏名';
	@override String get email => 'メールアドレス';
	@override String get mobileNumber => '携帯電話番号';
	@override String get address => '住所';
	@override String get postalCode => '郵便番号';
	@override String get city => '市区町村';
	@override String get country => '国';
	@override String get state => '都道府県';
	@override String get password => 'パスワード';
	@override String get forgotPassword => 'パスワードを忘れた場合';
	@override String get tenant => '賃借人';
	@override String get landlord => '賃貸人';
	@override String get cancelRenting => '賃貸借契約をキャンセル';
	@override String get startDate => '開始日';
	@override String get endDate => '終了日';
	@override String get fromDate => '開始日';
	@override String get toDate => '終了日';
	@override String get online => 'オンライン';
	@override String get bankList => '銀行リスト';
	@override String get withdrawMethod => '出金方法';
	@override String get uploadPaymentReceipt => '支払い領収書をアップロード';
	@override TextSpan offlinePaymentNote({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [
		const TextSpan(text: '注記: '),
		note('支払いは、管理者が手動で承認する必要があります'),
		const TextSpan(text: ' '),
		duraion('24〜48時間以内。'),
	]);
	@override String get reviews => 'レビュー';
	@override String get description => '説明';
	@override String get about => '概要';
	@override String get propertyTypes => '物件の種類';
	@override String get features => '特徴';
	@override String get floorPlans => '間取り図';
	@override String get buildingDetails => '建物詳細';
	@override String get buildingName => '建物名';
	@override String get propertyAddress => '物件の住所';
	@override String get completionYear => '竣工年';
	@override String get lotNumber => '区画番号';
	@override String get residentialType => '居住タイプ';
	@override String get furnishings => '備品';
	@override String get floorRange => '階数';
	@override String get bedrooms => '寝室';
	@override String get bathrooms => '浴室';
	@override String get propertySize => '物件の広さ';
	@override String get rentalPeriod => '賃貸期間';
	@override String get securityDeposit => '敷金';
	@override String get utilityBill => '公共料金';
	@override String get facilities => '設備';
	@override String get amenities => 'アメニティ';
	@override String get expiringReason => '期限切れの理由';
	@override String get tenantDetails => '賃借人の詳細';
	@override String get typeOfTenant => '賃借人のタイプ';
	@override String get tenantName => '賃借人の氏名';
	@override String get nidPassport => 'NID/パスポート';
	@override String get nidPassportId => '${_root.common.nidPassport} ID';
	@override String get tenantId => '賃借人ID';
	@override String get dateOfBirth => '生年月日';
	@override String get gender => '性別';
	@override String get nominee => '被指名者';
	@override String get name => '氏名';
	@override String get optional => '任意';
	@override String get nomineeName => '${_root.common.nominee} ${_root.common.name}';
	@override String get nomineeEmail => '${_root.common.nominee} ${_root.common.email}';
	@override late final _Translations$common$nomineeMobile$ja nomineeMobile = _Translations$common$nomineeMobile$ja._(_root);
	@override String get emergencyContact => '緊急連絡先';
	@override String get relation => '関係';
	@override String get relationWith => '${_root.common.relation} との関係';
	@override String get relationWithYou => '${_root.common.relationWith} あなた';
	@override String get company => '会社';
	@override String get companyName => '${_root.common.company} ${_root.common.name}';
	@override String get companySSMNo => '${_root.common.company} SSM 番号.';
	@override String get workplace => '勤務先';
	@override String get officePhoneNo => 'オフィス電話番号';
	@override String get officeMobileNo => 'オフィス ${_root.common.mobileNumber}';
	@override String get vehicle => '車両';
	@override late final _Translations$common$vehiclesInfo$ja vehiclesInfo = _Translations$common$vehiclesInfo$ja._(_root);
	@override String get vehiclesType => '${_root.common.vehicle} 種類';
	@override late final _Translations$common$vehicleRegistrationNo$ja vehicleRegistrationNo = _Translations$common$vehicleRegistrationNo$ja._(_root);
	@override String get vehicleBrand => '${_root.common.vehicle} ブランド';
	@override String get rentProperty => '賃貸物件';
	@override String get propertyDetails => '物件の詳細';
	@override String get propertyId => '物件ID';
	@override String get propertyType => '物件のタイプ';
	@override String get propertyName => '物件名';
	@override String get paymentDetails => '支払い詳細';
	@override String get monthlyRent => '月額賃料';
	@override String get thisMonthPayment => '今月の支払い';
	@override String get totalPaidRent => '支払い済み賃料合計';
	@override String get dueRent => '未払い賃料';
	@override String get rentStartDate => '賃貸 ${_root.common.startDate}';
	@override String get rentEndDate => '賃貸 ${_root.common.endDate}';
	@override String get status => 'ステータス';
	@override String get rentAgreementPdf => '賃貸借契約書 PDF';
	@override String get noFile => 'ファイルなし';
	@override String get tenantImageOp => '賃借人の画像 ${_root.common.optional}';
	@override String get addNewVechicle => '新しい車両を追加';
	@override String get uploadNidPassport => 'NID/パスポートをアップロード';
	@override String get nidPassportUploadNote => '画像ファイルタイプのみ受け付けられます。ファイルの上限は2.5 MBです。';
	@override String get search => '検索';
	@override String get sortBy => '並び替え';
	@override String get subscription => 'サブスクリプション';
	@override String get downloading => 'ダウンロード中...';
	@override String get downloadSuccess => 'ファイルを正常にダウンロードしました！';
	@override String get addPropertyBannerTitle => 'あなたの物件を賃貸に出しませんか？';
	@override String get application => '申請';
	@override String get tenantHasPaidDeposit => '賃借人が敷金を支払いました。';
	@override String get askProcessingRentApplication => 'この賃貸物件の申請を処理してもよろしいですか？';
	@override String get dateAndTime => '日付と時刻';
	@override String get applicationDetails => '申請詳細';
	@override String get depositStatus => '敷金ステータス';
	@override String get uploadRentAgreement => '賃貸借契約書をアップロード';
	@override String get uploadFilePDF => 'ファイルをアップロード (PDF)';
	@override String get askSelectRentAgreement => '契約書ファイルを選択してください。';
	@override String get landlordRentAgreementPDF => '賃貸人 賃貸借契約書 PDF';
	@override String get tenantRentAgreementPDF => '賃借人 賃貸借契約書 PDF';
	@override TextSpan landlordApplicationApproveNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: '注記: '),
		note('賃借人が敷金を支払った後にのみ申請を承認してください。'),
	]);
	@override String get reasonOfRejection => '却下の理由';
	@override String get youveRejectedThisApplication => 'この申請を却下しました';
	@override String get landlordDetails => '賃貸人の詳細';
	@override String get landlordName => '賃貸人の氏名';
	@override String get downloadRentAgreement => '賃貸借契約書をダウンロード';
	@override TextSpan acceptTermsConditions({required InlineSpanBuilder toc}) => TextSpan(children: [
		toc('利用規約と条件'),
		const TextSpan(text: ' に同意する'),
	]);
	@override TextSpan tenantAgreementSignNote1({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: '注記: '),
		note('契約書をダウンロードして読み、署名済みの契約書をWhatsAppまたはメールで賃貸人に送付してください。'),
	]);
	@override TextSpan tenantAgreementSignNote2({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: '注記: '),
		note('賃借人が敷金、公共料金、および1ヶ月分の前払い賃料を支払ったときに、賃貸人は申請を承認します。'),
	]);
	@override TextSpan completeRentAgreementPdf({required InlineSpanBuilder complete}) => TextSpan(children: [
		const TextSpan(text: '賃貸借契約書 (PDF) '),
		complete('完全な契約書'),
	]);
	@override TextSpan tenantApplicationDepositNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: '注記: '),
		note('賃貸人が申請を承認するのは、賃借人が敷金、公共料金、および1ヶ月分の前払い賃料を支払った場合です。'),
	]);
	@override String get whatsapp => 'Whatsapp';
	@override String get applicationList => '申請リスト';
	@override String get viewDetails => '詳細を表示';
	@override String get searchHint => '${_root.common.search}...';
	@override String get home => 'ホーム';
	@override String get dashboard => 'ダッシュボード';
	@override String get tenants => '賃借人';
	@override String get maintenance => 'メンテナンス';
	@override String get maintenanceList => 'メンテナンスリスト';
	@override String get maintenanceReport => 'メンテナンスレポート';
	@override String get labor => '作業員';
	@override String get applications => '申請';
	@override String get rentInvitation => '賃貸招待';
	@override String get payment => '支払い';
	@override String get rentPayment => '賃料の支払い';
	@override String get depositUtilityPayment => '敷金と公共料金の支払い';
	@override String get refundRequest => '返金リクエスト';
	@override String get withdrawRequest => '出金リクエスト';
	@override String get myProperty => '自分の物件';
	@override String get myRent => '自分の賃貸物件';
	@override String get wishlist => 'お気に入り';
	@override String get properties => '物件';
	@override String get allProperties => 'すべての物件';
	@override String get totalPropery => '合計物件数';
	@override String get occupied => '占有中';
	@override String get vacant => '空室';
	@override String get accounting => '会計';
	@override String get totalIncome => '総収入';
	@override String get totalExpense => '総費用';
	@override String get currentBalance => '現在の残高';
	@override String get totalWithdrawal => '合計 (出金)';
	@override String get totalProperties => '合計物件数';
	@override String get totalTenant => '合計賃借人数';
	@override String get totalRentPaid => '支払い済み賃料合計';
	@override String get totalRentDue => '未払い賃料合計';
	@override String get totalApplication => '合計申請数';
	@override String get pendingApplication => '保留中の申請';
	@override String get processingApplication => '処理中の申請';
	@override String get approveApplication => '承認済み申請';
	@override String get rejectApplication => '却下済み申請';
	@override String get maintenanceCost => 'メンテナンス費用';
	@override String get transactionSummary => '取引概要';
	@override String get maintenanceRequest => 'メンテナンスリクエスト';
	@override String get notifications => '通知';
	@override String get myProperties => '自分の物件';
	@override String get recommendationProperties => 'おすすめ物件';
	@override String get laborList => '作業員リスト';
	@override String get addLabor => '作業員を追加';
	@override String get laborDetails => '作業員の詳細';
	@override String get laborSalary => '作業員の給与';
	@override String get editLabor => '作業員を編集';
	@override String get addNewLabor => '新しい作業員を追加';
	@override String get enterAmount => '金額を入力';
	@override String get maintenanceDetails => 'メンテナンスの詳細';
	@override String get laborName => '作業員の氏名';
	@override String get comment => 'コメント';
	@override String get image => '画像';
	@override String get complete => '完了';
	@override String get details => '詳細';
	@override String get title => 'タイトル';
	@override String get date => '日付';
	@override String get reason => '理由';
	@override String get edit => '編集';
	@override String get property => '物件';
	@override String get completeYourProfile => 'プロフィールを完成させる';
	@override String get profileImage => 'プロフィール画像';
	@override String get imagePickHint => '最大サイズ120x120ピクセルのJPEGおよびPNG画像のみ。';
	@override String get invoiceId => '請求書ID';
	@override String get depositAmount => '敷金';
	@override String get landlordPhone => '賃貸人の電話番号';
	@override String get rentalAdvance => '賃料 (前払い)';
	@override String get totalAmount => '合計金額';
	@override String get rentAmount => '賃料';
	@override String get adminCharge => '管理手数料';
	@override String get editAccount => 'アカウントを編集';
	@override String get addNewAccount => '新しいアカウントを追加';
	@override String get transactionId => '取引ID';
	@override String get transactionType => '取引タイプ';
	@override String get requestDate => 'リクエスト日';
	@override String get amount => '金額';
	@override String get fee => '手数料';
	@override String get paymentStatus => '支払いステータス';
	@override String get generatedTime => '生成時間';
	@override TextSpan systemGeneratedReportHint({required InlineSpan appName}) => TextSpan(children: [
		const TextSpan(text: 'これは '),
		appName,
		const TextSpan(text: ' のシステム生成レポートです'),
	]);
	@override String get withdrawHistory => '出金履歴';
	@override String get history => '履歴';
	@override String get withdrawAmount => '出金金額';
	@override String get availableBalance => '利用可能な残高';
	@override String get withdrawCharge => '出金手数料';
	@override String get paymentMethod => '支払い方法';
	@override String get requestSendSuccess => 'リクエストが正常に送信されました！';
	@override String get paymentReceiptSubmitSuccess => '支払い領収書が正常に提出されました。';
	@override String get refundReason => '返金理由';
	@override String get note => '注記';
	@override String get refundReceiveSuccess => '返金が正常に受け取られました。';
	@override String get downloadPaymentReceipt => '支払い領収書をダウンロード';
	@override String get invoice => '請求書';
	@override String get selectPropertyToSeeInvoice => '請求書番号を表示する物件を選択してください...';
	@override String get bankAccName => '銀行口座名';
	@override String get bankName => '銀行名';
	@override String get bankAccNum => '銀行口座番号';
	@override String get thankYou => 'ありがとうございます！';
	@override String get basicInfo => '基本情報';
	@override String get descriptionPricing => '説明と価格';
	@override String get contact => '連絡先';
	@override String get photos => '写真';
	@override String get successfullySubmitted => '正常に提出されました！';
	@override String get editProperty => '物件を編集';
	@override String get addNewProperty => '新しい物件を追加';
	@override String get propertyManageRequestSuccess => 'あなたの広告は審査のために提出されました。';
	@override String get postAnotherProperty => '別の物件を投稿';
	@override String get browseYourProperty => 'あなたの物件を閲覧';
	@override TextSpan stepIndicator({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [
		const TextSpan(text: 'ステップ '),
		step,
		const TextSpan(text: '/'),
		totalSteps,
	]);
	@override String get whatWouldYouLikeToPost => '何を投稿しますか？';
	@override String get category => 'カテゴリ';
	@override String get invalidCategory => '無効なカテゴリ';
	@override String get unitNumber => 'ユニット番号';
	@override String get sqft => '平方フィート.';
	@override String get propertySizeMustBeGreaterThan0 => '物件の広さはゼロより大きくする必要があります';
	@override String get whatAreTheFacility => '設備は何ですか？';
	@override String get whatAreTheAmenity => 'アメニティは何ですか？';
	@override String get parkingLot => '駐車場';
	@override String get houseType => '住宅タイプ';
	@override String get value => '値';
	@override String get unitLotSize => 'ユニット/区画の広さ';
	@override String get landSize => '土地の広さ';
	@override String get acres => 'エーカー';
	@override String get roomSize => '部屋の広さ';
	@override String get askTenantPreference => '賃借人の好みは何ですか？';
	@override String get couple => 'カップル';
	@override String describeTheProperty({required String propertyType}) => '${propertyType} を説明';
	@override String get adTitle => '広告タイトル';
	@override String get minimumRentalPeriod => '最低賃貸期間';
	@override String get whatsappNumber => '${_root.common.whatsapp} 番号';
	@override String get hideOrDisplayEmail => 'メールアドレスを非表示または表示';
	@override String thankYouForPostingProperty({required String appName}) => '${appName} にご投稿いただきありがとうございます！';
	@override String get propertyList => '物件リスト';
	@override String get newInviteRent => '新しい賃貸招待';
	@override String get rentAgreement => '賃貸借契約書';
	@override String get rentDetails => '賃貸詳細';
	@override TextSpan landlordRentInvitationPendingNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: '注記: '),
		note('賃借人が招待を承諾するまでお待ちください。'),
	]);
	@override String get rent => '賃料';
	@override String get editTenant => '賃借人を編集';
	@override String get addNewTenant => '新しい賃借人を追加';
	@override String get shareInstallLink => 'インストールリンクを共有';
	@override String get tenantList => '賃借人リスト';
	@override String get editMaintenanceRequest => 'メンテナンスリクエストを編集';
	@override String get addNewMaintenance => '新しいメンテナンスを追加';
	@override String get landlordId => '賃貸人ID';
	@override TextSpan tenantAgrementUnderReviewNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: '注記 '),
		note('あなたの契約書は審査中です。賃貸人が賃貸借契約を承認するまでお待ちください。'),
	]);
	@override String get editReview => 'レビューを編集';
	@override String get writeAReview => 'レビューを書く';
	@override String get selectRating => '評価を選択';
	@override String get enterYourOpinion => 'ご意見を入力';
	@override String get askToEnterReviewMsg => 'レビューメッセージを入力してください';
	@override String get pressBackAgainToExit => '終了するには、もう一度戻るを押してください。';
	@override String get selectPaymentMethod => '支払い方法を選択';
	@override String get filter => 'フィルター';
	@override String get perMonth => '/1ヶ月';
	@override String searchHintWithAppName({required String appName}) => '${appName} で何かを検索...';
	@override String get propertyInfo => '物件情報';
	@override String get units => 'ユニット';
	@override String get depositPeriod => '敷金期間';
	@override String get facilitiesList => '設備リスト';
	@override String get facility => '設備';
	@override String get amenity => 'アメニティ';
	@override String get amenitiesList => 'アメニティリスト';
	@override String get addNewFacility => '新しい設備を追加';
	@override String get editFacility => '設備を編集';
	@override String get facilityName => '設備名';
	@override String get amenityName => 'アメニティ名';
	@override String get addNewAmenity => '新しいアメニティを追加';
	@override String get editAmenity => 'アメニティを編集';
	@override String get family => '家族';
	@override String get lateFee => '延滞料金';
	@override String get lateFeeAfterDays => '${_root.common.lateFee} 後 (日)';
	@override String propertyPricing({required String propertyType}) => '${propertyType} の価格';
	@override String get thankYouSoMuchYouHaveJustPublishedYourProperty => '誠にありがとうございます。あなたの物件を公開しました';
	@override String get titleAndDescription => 'タイトルと説明';
	@override String get rentPricing => '賃貸価格';
	@override String get step => 'ステップ';
	@override String get of => 'の';
	@override String get pricing => '価格設定';
	@override String get sameRentForAllUnit => 'すべてのユニットで同じ賃料';
	@override String get unit => 'ユニット';
	@override String get pleaseSelectAnUnitFirst => '最初にユニットを選択してください。';
	@override String get saleAmount => '売却金額';
	@override String get selectCategory => 'カテゴリを選択';
	@override String get pleaseSelectACategory => 'カテゴリを選択してください';
	@override String get pleaseEnterAdTitle => '広告タイトルを入力してください';
	@override String get addCoverPhoto => 'カバー写真を追加';
	@override String get findAProperty => '物件を探す';
	@override String get categories => 'カテゴリ';
	@override String get recmmendedProperties => 'おすすめ物件';
	@override String get recentSearch => '最近の検索';
	@override String get pleaseEnterYourAccountNumber => '口座番号を入力してください。';
	@override String get pleaseSelectALanguageToContinue => '続行するために言語を選択してください。';
	@override String get subscribe => '購読';
	@override String get noFacilitiesFound => '設備が見つかりません！';
	@override String get invalidLaborDetailsPleaseTryAgain => '無効な作業員の詳細です。もう一度お試しください';
	@override String get maintenanceWork => 'メンテナンス作業';
	@override String get selectLabor => '作業員を選択';
	@override String get enterMaintenanceCost => 'メンテナンス費用を入力';
	@override String get pleaseEnterMaintenanceCost => 'メンテナンス費用を入力してください';
	@override String get writeComment => 'コメントを書く';
	@override String get maintenancePending => 'メンテナンス保留中';
	@override String get yourEarnings => 'あなたの収益';
	@override String get totalPaid => '支払い済み合計';
	@override String get linkANewBankAccount => '新しい銀行口座をリンク';
	@override String get payoutRequest => '支払いリクエスト';
}

// Path: exceptions
class _Translations$exceptions$ja implements Translations$exceptions$en {
	_Translations$exceptions$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get somethingWentWrong => '問題が発生しました。もう一度お試しください';
	@override String get noNidPassport => 'NID/パスポート画像が提供されていません。';
	@override String get noRentPropertyFound => 'この賃借人の賃貸物件が見つかりません。';
	@override String get noPropertyFoundWithKeyWord => '物件が見つかりません！\n別のキーワードでお試しください';
	@override String get noSubscriptionFoundRefreshPage => 'サブスクリプションプランが見つかりません！\nページを更新してもう一度お試しください。';
	@override String invalidApiDataRefreshPage({required String dataType}) => '無効な ${dataType} 情報です！ページを更新してもう一度お試しください。';
	@override String get invalidDownloadUrl => '無効なダウンロードURLです！';
	@override String failedToSaveFile({required String error}) => 'ファイルの保存に失敗しました！ ${error}';
	@override String errorOpeningFile({required String error}) => 'ファイルを開くエラーです！ ${error}';
	@override String get noVehicleInfoProvided => '車両情報が提供されていません。';
	@override String get yourApplicationRejected => 'あなたの申請は却下されました';
	@override late final _Translations$exceptions$noApplicationFoundHint$ja noApplicationFoundHint = _Translations$exceptions$noApplicationFoundHint$ja._(_root);
	@override late final _Translations$exceptions$noPropertyFoundHint$ja noPropertyFoundHint = _Translations$exceptions$noPropertyFoundHint$ja._(_root);
	@override String get noImageProvided => '画像が提供されていません';
	@override late final _Translations$exceptions$noStatusMaintenantFound$ja noStatusMaintenantFound = _Translations$exceptions$noStatusMaintenantFound$ja._(_root);
	@override String get noDepositFound => '敷金が見つかりません！\n利用可能になったときに敷金を確認できます';
	@override String get noRentPaymentFound => '賃料の支払いが見つかりません！\n利用可能になったときに賃料の支払いを確認できます';
	@override String get transactionSummaryApiException => '取引概要の取得に失敗しました。';
	@override String get noWithdrawRequestFound => 'リクエストが見つかりません！\nここに表示するには出金リクエストを作成してみてください。';
	@override String get withdrawRequestNotApproved => 'この出金リクエストは承認されていません！';
	@override String get nonZeroError => 'ゼロより大きい有効な金額を入力してください。';
	@override String minAmountError({required String minValue}) => '金額は ${minValue} 以上である必要があります。';
	@override String maxAmountError({required String maxValue}) => '金額は ${maxValue} を超えてはいけません。';
	@override String get selectPaymentMethodHint => '最初に支払い方法を選択してください。';
	@override late final _Translations$exceptions$noStatusRefundReqFound$ja noStatusRefundReqFound = _Translations$exceptions$noStatusRefundReqFound$ja._(_root);
	@override late final _Translations$exceptions$refundRequestHint$ja refundRequestHint = _Translations$exceptions$refundRequestHint$ja._(_root);
	@override String oneToTenRequiredField({required String value}) => '${value} の数を選択してください';
	@override String get invalidDateRange => '無効な日付範囲。';
	@override String valueMustBeGreaterThanZero({required String value}) => '${value} はゼロより大きくする必要があります。';
	@override late final _Translations$exceptions$editProperty$ja editProperty = _Translations$exceptions$editProperty$ja._(_root);
	@override late final _Translations$exceptions$rentInvitation$ja rentInvitation = _Translations$exceptions$rentInvitation$ja._(_root);
	@override String get notenantFoundList => '賃借人がいません！\nここに表示するには賃借人を追加してみてください。';
	@override String get noFeaturesProvided => '特徴が提供されていません。';
	@override String get noNotificationFound => '通知はありません。\n利用可能になったときにここに通知を確認できます。';
	@override String get noFacilitiesFound => '設備が見つかりません。';
	@override String get noAmenitiesFound => 'アメニティが見つかりません！';
	@override String get noLaborFound => '作業員が見つかりません\n後でもう一度お試しください。';
	@override String get areYouSureYouWantToRemoveThisUnit => 'このユニットを削除してもよろしいですか？';
}

// Path: prompt
class _Translations$prompt$ja implements Translations$prompt$en {
	_Translations$prompt$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$logout$ja logout = _Translations$prompt$logout$ja._(_root);
	@override late final _Translations$prompt$application$ja application = _Translations$prompt$application$ja._(_root);
	@override late final _Translations$prompt$labor$ja labor = _Translations$prompt$labor$ja._(_root);
	@override late final _Translations$prompt$maintenanceRequest$ja maintenanceRequest = _Translations$prompt$maintenanceRequest$ja._(_root);
	@override late final _Translations$prompt$withdrawMethod$ja withdrawMethod = _Translations$prompt$withdrawMethod$ja._(_root);
	@override late final _Translations$prompt$unsavedChanges$ja unsavedChanges = _Translations$prompt$unsavedChanges$ja._(_root);
	@override late final _Translations$prompt$property$ja property = _Translations$prompt$property$ja._(_root);
	@override late final _Translations$prompt$rentInvitation$ja rentInvitation = _Translations$prompt$rentInvitation$ja._(_root);
	@override late final _Translations$prompt$sessionExpired$ja sessionExpired = _Translations$prompt$sessionExpired$ja._(_root);
	@override late final _Translations$prompt$noInternet$ja noInternet = _Translations$prompt$noInternet$ja._(_root);
	@override late final _Translations$prompt$permissionHandler$ja permissionHandler = _Translations$prompt$permissionHandler$ja._(_root);
	@override late final _Translations$prompt$imagePicker$ja imagePicker = _Translations$prompt$imagePicker$ja._(_root);
	@override late final _Translations$prompt$verificationDialog$ja verificationDialog = _Translations$prompt$verificationDialog$ja._(_root);
	@override late final _Translations$prompt$notification$ja notification = _Translations$prompt$notification$ja._(_root);
	@override late final _Translations$prompt$genericDeletePrompt$ja genericDeletePrompt = _Translations$prompt$genericDeletePrompt$ja._(_root);
	@override late final _Translations$prompt$subscriptionModal$ja subscriptionModal = _Translations$prompt$subscriptionModal$ja._(_root);
}

// Path: form
class _Translations$form$ja implements Translations$form$en {
	_Translations$form$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$fullName$ja fullName = _Translations$form$fullName$ja._(_root);
	@override late final _Translations$form$email$ja email = _Translations$form$email$ja._(_root);
	@override late final _Translations$form$password$ja password = _Translations$form$password$ja._(_root);
	@override late final _Translations$form$confirmPassword$ja confirmPassword = _Translations$form$confirmPassword$ja._(_root);
	@override late final _Translations$form$mobileNumber$ja mobileNumber = _Translations$form$mobileNumber$ja._(_root);
	@override late final _Translations$form$address1$ja address1 = _Translations$form$address1$ja._(_root);
	@override late final _Translations$form$address2$ja address2 = _Translations$form$address2$ja._(_root);
	@override late final _Translations$form$postalCode$ja postalCode = _Translations$form$postalCode$ja._(_root);
	@override late final _Translations$form$city$ja city = _Translations$form$city$ja._(_root);
	@override late final _Translations$form$state$ja state = _Translations$form$state$ja._(_root);
	@override late final _Translations$form$country$ja country = _Translations$form$country$ja._(_root);
	@override late final _Translations$form$otp$ja otp = _Translations$form$otp$ja._(_root);
	@override late final _Translations$form$title$ja title = _Translations$form$title$ja._(_root);
	@override late final _Translations$form$date$ja date = _Translations$form$date$ja._(_root);
	@override late final _Translations$form$reason$ja reason = _Translations$form$reason$ja._(_root);
	@override late final _Translations$form$withdrawMethod$ja withdrawMethod = _Translations$form$withdrawMethod$ja._(_root);
	@override late final _Translations$form$fileField$ja fileField = _Translations$form$fileField$ja._(_root);
	@override late final _Translations$form$note$ja note = _Translations$form$note$ja._(_root);
	@override late final _Translations$form$gender$ja gender = _Translations$form$gender$ja._(_root);
	@override late final _Translations$form$anyField$ja anyField = _Translations$form$anyField$ja._(_root);
	@override late final _Translations$form$anyDropdown$ja anyDropdown = _Translations$form$anyDropdown$ja._(_root);
}

// Path: action
class _Translations$action$ja implements Translations$action$en {
	_Translations$action$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get next => '次へ';
	@override String get getStarted => '始める';
	@override String get skip => 'スキップ';
	@override String get select => '選択';
	@override String get save => '保存';
	@override String get signIn => 'サインイン';
	@override String get signUp => 'サインアップ';
	@override String get kContinue => '続行';
	@override String get clearAll => 'すべてクリア';
	@override String get cancelRenting => _root.common.cancelRenting;
	@override String get send => '送信';
	@override String get pay => '支払う';
	@override String get remove => '削除';
	@override String get goBack => '戻る';
	@override String get buyNow => '今すぐ購入';
	@override String get no => 'いいえ';
	@override String get open => '開く';
	@override String get addProperty => '物件を追加';
	@override String get process => '処理';
	@override String get approve => '承認';
	@override String get reject => '却下';
	@override String get viewRent => '賃貸を表示';
	@override String get openNavigationMenu => 'ナビゲーションメニューを開く';
	@override String get seeAll => 'すべて見る';
	@override String get update => '更新';
	@override String get printTransaction => '取引を印刷';
	@override String get payoutRequest => '支払いリクエスト';
	@override String get addNew => '+ 新規追加';
	@override String get sendRequest => 'リクエストを送信';
	@override String get print => '印刷';
	@override String get requestForRefund => '返金をリクエスト';
	@override String get previous => '前へ';
	@override String get delete => '削除';
	@override String get applyProperty => '物件を申請';
	@override String get viewApplication => '申請を表示';
	@override String get inviteTenant => '賃借人を招待';
	@override String get inviteRent => '賃貸を招待';
	@override String get cancel => 'キャンセル';
	@override String get accept => '承諾';
	@override String get submit => '提出';
	@override String get yes => 'はい';
	@override String get okay => 'OK';
	@override String get confirm => '確認';
	@override String get apply => '適用';
	@override String get reset => 'リセット';
	@override String get retry => '再試行';
	@override String get viewAll => 'すべて表示';
	@override String get addMore => 'さらに追加';
	@override String get done => '完了';
}

// Path: pages
class _Translations$pages$ja implements Translations$pages$en {
	_Translations$pages$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$language$ja language = _Translations$pages$language$ja._(_root);
	@override late final _Translations$pages$onboard$ja onboard = _Translations$pages$onboard$ja._(_root);
	@override late final _Translations$pages$signIn$ja signIn = _Translations$pages$signIn$ja._(_root);
	@override late final _Translations$pages$forgotPassword$ja forgotPassword = _Translations$pages$forgotPassword$ja._(_root);
	@override late final _Translations$pages$otpVerification$ja otpVerification = _Translations$pages$otpVerification$ja._(_root);
	@override late final _Translations$pages$resetPassword$ja resetPassword = _Translations$pages$resetPassword$ja._(_root);
	@override late final _Translations$pages$signUp$ja signUp = _Translations$pages$signUp$ja._(_root);
	@override late final _Translations$pages$welcome$ja welcome = _Translations$pages$welcome$ja._(_root);
	@override late final _Translations$pages$aboutUs$ja aboutUs = _Translations$pages$aboutUs$ja._(_root);
	@override late final _Translations$pages$termsAndConditions$ja termsAndConditions = _Translations$pages$termsAndConditions$ja._(_root);
	@override late final _Translations$pages$notificationList$ja notificationList = _Translations$pages$notificationList$ja._(_root);
	@override late final _Translations$pages$contactUs$ja contactUs = _Translations$pages$contactUs$ja._(_root);
	@override late final _Translations$pages$cancelRenting$ja cancelRenting = _Translations$pages$cancelRenting$ja._(_root);
	@override late final _Translations$pages$invoiceDetails$ja invoiceDetails = _Translations$pages$invoiceDetails$ja._(_root);
	@override late final _Translations$pages$offlinePayment$ja offlinePayment = _Translations$pages$offlinePayment$ja._(_root);
	@override late final _Translations$pages$paymentStatus$ja paymentStatus = _Translations$pages$paymentStatus$ja._(_root);
	@override late final _Translations$pages$propertyDetails$ja propertyDetails = _Translations$pages$propertyDetails$ja._(_root);
	@override late final _Translations$pages$search$ja search = _Translations$pages$search$ja._(_root);
	@override late final _Translations$pages$subscriptionPlan$ja subscriptionPlan = _Translations$pages$subscriptionPlan$ja._(_root);
	@override late final _Translations$pages$landlordMaintenanceReport$ja landlordMaintenanceReport = _Translations$pages$landlordMaintenanceReport$ja._(_root);
}

// Path: enums
class _Translations$enums$ja implements Translations$enums$en {
	_Translations$enums$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$enums$propertyStatus$ja propertyStatus = _Translations$enums$propertyStatus$ja._(_root);
	@override late final _Translations$enums$propertyType$ja propertyType = _Translations$enums$propertyType$ja._(_root);
	@override late final _Translations$enums$propertyCategory$ja propertyCategory = _Translations$enums$propertyCategory$ja._(_root);
	@override late final _Translations$enums$applicationStatus$ja applicationStatus = _Translations$enums$applicationStatus$ja._(_root);
	@override late final _Translations$enums$myRentStatus$ja myRentStatus = _Translations$enums$myRentStatus$ja._(_root);
	@override late final _Translations$enums$maintenanceStatus$ja maintenanceStatus = _Translations$enums$maintenanceStatus$ja._(_root);
	@override late final _Translations$enums$tenantProfileType$ja tenantProfileType = _Translations$enums$tenantProfileType$ja._(_root);
	@override late final _Translations$enums$tenantType$ja tenantType = _Translations$enums$tenantType$ja._(_root);
	@override late final _Translations$enums$paymentStatus$ja paymentStatus = _Translations$enums$paymentStatus$ja._(_root);
	@override late final _Translations$enums$paymentOptions$ja paymentOptions = _Translations$enums$paymentOptions$ja._(_root);
	@override late final _Translations$enums$paymentType$ja paymentType = _Translations$enums$paymentType$ja._(_root);
	@override late final _Translations$enums$gender$ja gender = _Translations$enums$gender$ja._(_root);
	@override late final _Translations$enums$ecRelation$ja ecRelation = _Translations$enums$ecRelation$ja._(_root);
	@override late final _Translations$enums$vehicleType$ja vehicleType = _Translations$enums$vehicleType$ja._(_root);
	@override late final _Translations$enums$sortBy$ja sortBy = _Translations$enums$sortBy$ja._(_root);
	@override late final _Translations$enums$residentialType$ja residentialType = _Translations$enums$residentialType$ja._(_root);
	@override late final _Translations$enums$floorRange$ja floorRange = _Translations$enums$floorRange$ja._(_root);
	@override late final _Translations$enums$furnishings$ja furnishings = _Translations$enums$furnishings$ja._(_root);
	@override late final _Translations$enums$commercialPropertyType$ja commercialPropertyType = _Translations$enums$commercialPropertyType$ja._(_root);
	@override late final _Translations$enums$landPropertyType$ja landPropertyType = _Translations$enums$landPropertyType$ja._(_root);
	@override late final _Translations$enums$minimumRentalPeriod$ja minimumRentalPeriod = _Translations$enums$minimumRentalPeriod$ja._(_root);
	@override late final _Translations$enums$dropdownDateFilter$ja dropdownDateFilter = _Translations$enums$dropdownDateFilter$ja._(_root);
	@override late final _Translations$enums$bungalowType$ja bungalowType = _Translations$enums$bungalowType$ja._(_root);
}

// Path: common.nomineeMobile
class _Translations$common$nomineeMobile$ja implements Translations$common$nomineeMobile$en {
	_Translations$common$nomineeMobile$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get short => '${_root.common.nominee} 携帯 番号.';
	@override String get full => '${_root.common.nominee} ${_root.common.mobileNumber}';
}

// Path: common.vehiclesInfo
class _Translations$common$vehiclesInfo$ja implements Translations$common$vehiclesInfo$en {
	_Translations$common$vehiclesInfo$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get plain => '車両情報';
	@override String get optional => '車両情報 (${_root.common.optional})';
}

// Path: common.vehicleRegistrationNo
class _Translations$common$vehicleRegistrationNo$ja implements Translations$common$vehicleRegistrationNo$en {
	_Translations$common$vehicleRegistrationNo$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get normal => '車両登録番号';
	@override String get short => '登録番号';
	@override String get alt => 'プレート番号';
}

// Path: exceptions.noApplicationFoundHint
class _Translations$exceptions$noApplicationFoundHint$ja implements Translations$exceptions$noApplicationFoundHint$en {
	_Translations$exceptions$noApplicationFoundHint$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String template({required String subject}) => '申請が見つかりません！\n${subject} は、利用可能になったときにここに表示されます。';
	@override late final _Translations$exceptions$noApplicationFoundHint$subjects$ja subjects = _Translations$exceptions$noApplicationFoundHint$subjects$ja._(_root);
}

// Path: exceptions.noPropertyFoundHint
class _Translations$exceptions$noPropertyFoundHint$ja implements Translations$exceptions$noPropertyFoundHint$en {
	_Translations$exceptions$noPropertyFoundHint$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get landlordHome => '物件が見つかりません！\nここに表示するには物件を追加してみてください。';
	@override String get tenantRecommended => 'おすすめ物件が見つかりません\n後でもう一度お試しください。';
	@override String get tenantAllProperty => '物件は利用できません\n後でもう一度お試しください。';
}

// Path: exceptions.noStatusMaintenantFound
class _Translations$exceptions$noStatusMaintenantFound$ja implements Translations$exceptions$noStatusMaintenantFound$en {
	_Translations$exceptions$noStatusMaintenantFound$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => '${status} のメンテナンスは見つかりません。';
	@override String get tenant => 'メンテナンスが見つかりません！ここに表示するにはメンテナンスリクエストを作成できます。';
}

// Path: exceptions.noStatusRefundReqFound
class _Translations$exceptions$noStatusRefundReqFound$ja implements Translations$exceptions$noStatusRefundReqFound$en {
	_Translations$exceptions$noStatusRefundReqFound$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => '${status} の返金リクエストは見つかりません！\n利用可能になったときにここに返金リクエストを確認できます。';
	@override String get tenant => '返金リクエストが見つかりません！ここに表示するには返金リクエストを作成できます。';
}

// Path: exceptions.refundRequestHint
class _Translations$exceptions$refundRequestHint$ja implements Translations$exceptions$refundRequestHint$en {
	_Translations$exceptions$refundRequestHint$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get inTenantList => '賃借人がお金を取り戻したときに返金を承認します';
	@override String get tenantReqSuccess => '返金リクエストを審査し、24時間以内に承認します。';
}

// Path: exceptions.editProperty
class _Translations$exceptions$editProperty$ja implements Translations$exceptions$editProperty$en {
	_Translations$exceptions$editProperty$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get rentalChange => '賃貸物件が変更されています。次月の賃料支払いにのみ有効 (効果的) である必要があります。';
	@override String get deleteOnRent => 'あなたの物件はすでに賃借人に賃貸されています。最初に賃借人を削除するまで削除できません';
	@override String get alreayRented => 'この物件はすでに賃貸されています。後でもう一度お試しください。\nまたは、詳細について賃貸人に連絡することができます。';
}

// Path: exceptions.rentInvitation
class _Translations$exceptions$rentInvitation$ja implements Translations$exceptions$rentInvitation$en {
	_Translations$exceptions$rentInvitation$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get landlordNoRentInvitation => '賃貸招待が見つかりません！\nここに表示するには賃貸招待を作成してみてください。';
	@override String get tenantNoRentInvitation => '賃貸招待が見つかりません！\n利用可能になったときにここに賃貸招待を確認できます。';
}

// Path: prompt.logout
class _Translations$prompt$logout$ja implements Translations$prompt$logout$en {
	_Translations$prompt$logout$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => _root.common.logout;
	@override String get message => 'ログアウトしてもよろしいですか？';
}

// Path: prompt.application
class _Translations$prompt$application$ja implements Translations$prompt$application$en {
	_Translations$prompt$application$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'この申請を却下する理由は何ですか？';
	@override late final _Translations$prompt$application$applicationSent$ja applicationSent = _Translations$prompt$application$applicationSent$ja._(_root);
}

// Path: prompt.labor
class _Translations$prompt$labor$ja implements Translations$prompt$labor$en {
	_Translations$prompt$labor$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$labor$delete$ja delete = _Translations$prompt$labor$delete$ja._(_root);
}

// Path: prompt.maintenanceRequest
class _Translations$prompt$maintenanceRequest$ja implements Translations$prompt$maintenanceRequest$en {
	_Translations$prompt$maintenanceRequest$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'このリクエストが却下される理由は何ですか？';
	@override String get processTitle => 'このメンテナンスリクエストを処理してもよろしいですか？';
	@override String get completeTitle => '作業は完了しましたか？';
}

// Path: prompt.withdrawMethod
class _Translations$prompt$withdrawMethod$ja implements Translations$prompt$withdrawMethod$en {
	_Translations$prompt$withdrawMethod$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get deleteTitle => '出金方法を削除しますか？';
	@override String get deleteDescription => 'この出金方法を削除してもよろしいですか？';
}

// Path: prompt.unsavedChanges
class _Translations$prompt$unsavedChanges$ja implements Translations$prompt$unsavedChanges$en {
	_Translations$prompt$unsavedChanges$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '戻ってもよろしいですか？';
	@override String get message => '変更されたフィールドは保存されません！';
}

// Path: prompt.property
class _Translations$prompt$property$ja implements Translations$prompt$property$en {
	_Translations$prompt$property$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$property$delete$ja delete = _Translations$prompt$property$delete$ja._(_root);
}

// Path: prompt.rentInvitation
class _Translations$prompt$rentInvitation$ja implements Translations$prompt$rentInvitation$en {
	_Translations$prompt$rentInvitation$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$rentInvitation$landlordApprove$ja landlordApprove = _Translations$prompt$rentInvitation$landlordApprove$ja._(_root);
	@override late final _Translations$prompt$rentInvitation$tenantAccept$ja tenantAccept = _Translations$prompt$rentInvitation$tenantAccept$ja._(_root);
}

// Path: prompt.sessionExpired
class _Translations$prompt$sessionExpired$ja implements Translations$prompt$sessionExpired$en {
	_Translations$prompt$sessionExpired$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'セッションの有効期限が切れました';
	@override String get message => 'セッションの有効期限が切れました。再度サインインしてください';
	@override String get action => 'サインイン';
}

// Path: prompt.noInternet
class _Translations$prompt$noInternet$ja implements Translations$prompt$noInternet$en {
	_Translations$prompt$noInternet$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'インターネット接続なし';
	@override String get message => 'Wi-Fiまたはモバイルネットワーク接続を確認して、もう一度お試しください';
	@override String get action => '再試行';
}

// Path: prompt.permissionHandler
class _Translations$prompt$permissionHandler$ja implements Translations$prompt$permissionHandler$en {
	_Translations$prompt$permissionHandler$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '権限が必要です！';
	@override String get message => 'アプリの設定で権限を付与する必要があります。今すぐ設定を開きますか？';
}

// Path: prompt.imagePicker
class _Translations$prompt$imagePicker$ja implements Translations$prompt$imagePicker$en {
	_Translations$prompt$imagePicker$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'オプションを選択';
	@override String get gallery => 'ギャラリー';
	@override String get camera => 'カメラ';
}

// Path: prompt.verificationDialog
class _Translations$prompt$verificationDialog$ja implements Translations$prompt$verificationDialog$en {
	_Translations$prompt$verificationDialog$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'メールアドレスを確認';
	@override String get message => '確認コードのメールを送信しました';
	@override String messageWithEmail({required String? email}) => '${_root.prompt.verificationDialog.message} を ${email} に';
}

// Path: prompt.notification
class _Translations$prompt$notification$ja implements Translations$prompt$notification$en {
	_Translations$prompt$notification$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get clearTitle => '通知をクリアしますか？';
	@override String get clearMessage => 'すべての通知をクリアしてもよろしいですか？';
}

// Path: prompt.genericDeletePrompt
class _Translations$prompt$genericDeletePrompt$ja implements Translations$prompt$genericDeletePrompt$en {
	_Translations$prompt$genericDeletePrompt$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String title({required String item}) => 'この ${item} を削除しますか';
}

// Path: prompt.subscriptionModal
class _Translations$prompt$subscriptionModal$ja implements Translations$prompt$subscriptionModal$en {
	_Translations$prompt$subscriptionModal$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'サブスクリプションの有効期限が切れました！';
	@override String get message => '続行するには購読してください。';
}

// Path: form.fullName
class _Translations$form$fullName$ja implements Translations$form$fullName$en {
	_Translations$form$fullName$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.fullName;
	@override String get hint => '${_root.common.fullName} を入力';
	@override late final _Translations$form$fullName$errors$ja errors = _Translations$form$fullName$errors$ja._(_root);
}

// Path: form.email
class _Translations$form$email$ja implements Translations$form$email$en {
	_Translations$form$email$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.email;
	@override String get hint => 'あなたの ${_root.common.email} を入力';
	@override late final _Translations$form$email$errors$ja errors = _Translations$form$email$errors$ja._(_root);
}

// Path: form.password
class _Translations$form$password$ja implements Translations$form$password$en {
	_Translations$form$password$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.password;
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$password$errors$ja errors = _Translations$form$password$errors$ja._(_root);
}

// Path: form.confirmPassword
class _Translations$form$confirmPassword$ja implements Translations$form$confirmPassword$en {
	_Translations$form$confirmPassword$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => '確認 ${_root.common.password}';
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$confirmPassword$errors$ja errors = _Translations$form$confirmPassword$errors$ja._(_root);
}

// Path: form.mobileNumber
class _Translations$form$mobileNumber$ja implements Translations$form$mobileNumber$en {
	_Translations$form$mobileNumber$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.mobileNumber;
	@override String get hint => '(+60) 555-0123';
	@override late final _Translations$form$mobileNumber$errors$ja errors = _Translations$form$mobileNumber$errors$ja._(_root);
}

// Path: form.address1
class _Translations$form$address1$ja implements Translations$form$address1$en {
	_Translations$form$address1$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 1';
	@override String get hint => '番地と通り名';
	@override late final _Translations$form$address1$errors$ja errors = _Translations$form$address1$errors$ja._(_root);
}

// Path: form.address2
class _Translations$form$address2$ja implements Translations$form$address2$en {
	_Translations$form$address2$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 2';
	@override String get hint => 'アパート、スイート、ユニットなど';
	@override late final _Translations$form$address2$errors$ja errors = _Translations$form$address2$errors$ja._(_root);
}

// Path: form.postalCode
class _Translations$form$postalCode$ja implements Translations$form$postalCode$en {
	_Translations$form$postalCode$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.postalCode;
	@override String get hint => '${_root.common.postalCode} を入力';
	@override late final _Translations$form$postalCode$errors$ja errors = _Translations$form$postalCode$errors$ja._(_root);
}

// Path: form.city
class _Translations$form$city$ja implements Translations$form$city$en {
	_Translations$form$city$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.city;
	@override String get hint => '${_root.common.city} 名を入力。';
	@override late final _Translations$form$city$errors$ja errors = _Translations$form$city$errors$ja._(_root);
}

// Path: form.state
class _Translations$form$state$ja implements Translations$form$state$en {
	_Translations$form$state$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.state;
	@override String get hint => '${_root.common.state} 名を入力。';
	@override late final _Translations$form$state$errors$ja errors = _Translations$form$state$errors$ja._(_root);
}

// Path: form.country
class _Translations$form$country$ja implements Translations$form$country$en {
	_Translations$form$country$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.country;
	@override String get hint => '${_root.common.country} を選択。';
	@override late final _Translations$form$country$errors$ja errors = _Translations$form$country$errors$ja._(_root);
}

// Path: form.otp
class _Translations$form$otp$ja implements Translations$form$otp$en {
	_Translations$form$otp$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$otp$errors$ja errors = _Translations$form$otp$errors$ja._(_root);
}

// Path: form.title
class _Translations$form$title$ja implements Translations$form$title$en {
	_Translations$form$title$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => 'タイトル';
	@override String get hint => 'タイトルを入力';
	@override late final _Translations$form$title$errors$ja errors = _Translations$form$title$errors$ja._(_root);
}

// Path: form.date
class _Translations$form$date$ja implements Translations$form$date$en {
	_Translations$form$date$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${_root.form.date.label(label: label)} を選択';
	@override late final _Translations$form$date$errors$ja errors = _Translations$form$date$errors$ja._(_root);
}

// Path: form.reason
class _Translations$form$reason$ja implements Translations$form$reason$en {
	_Translations$form$reason$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => '理由';
	@override String get hint => '理由を入力';
	@override late final _Translations$form$reason$errors$ja errors = _Translations$form$reason$errors$ja._(_root);
}

// Path: form.withdrawMethod
class _Translations$form$withdrawMethod$ja implements Translations$form$withdrawMethod$en {
	_Translations$form$withdrawMethod$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.withdrawMethod;
	@override String get hint => '${_root.common.withdrawMethod} を選択';
	@override late final _Translations$form$withdrawMethod$errors$ja errors = _Translations$form$withdrawMethod$errors$ja._(_root);
}

// Path: form.fileField
class _Translations$form$fileField$ja implements Translations$form$fileField$en {
	_Translations$form$fileField$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${label} をアップロード';
	@override late final _Translations$form$fileField$errors$ja errors = _Translations$form$fileField$errors$ja._(_root);
}

// Path: form.note
class _Translations$form$note$ja implements Translations$form$note$en {
	_Translations$form$note$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String label({required String note}) => '${note}';
	@override String hint({required String note}) => '${_root.form.note.label(note: note)} を入力';
	@override late final _Translations$form$note$errors$ja errors = _Translations$form$note$errors$ja._(_root);
}

// Path: form.gender
class _Translations$form$gender$ja implements Translations$form$gender$en {
	_Translations$form$gender$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.gender;
	@override String get hint => '${_root.common.gender} を選択';
	@override late final _Translations$form$gender$errors$ja errors = _Translations$form$gender$errors$ja._(_root);
}

// Path: form.anyField
class _Translations$form$anyField$ja implements Translations$form$anyField$en {
	_Translations$form$anyField$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${_root.form.anyField.label(label: label)} を入力';
	@override late final _Translations$form$anyField$errors$ja errors = _Translations$form$anyField$errors$ja._(_root);
}

// Path: form.anyDropdown
class _Translations$form$anyDropdown$ja implements Translations$form$anyDropdown$en {
	_Translations$form$anyDropdown$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => '${_root.form.anyDropdown.label(label: label)} を選択';
	@override late final _Translations$form$anyDropdown$errors$ja errors = _Translations$form$anyDropdown$errors$ja._(_root);
}

// Path: pages.language
class _Translations$pages$language$ja implements Translations$pages$language$en {
	_Translations$pages$language$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => '${_root.action.select} ${_root.common.language}';
}

// Path: pages.onboard
class _Translations$pages$onboard$ja implements Translations$pages$onboard$en {
	_Translations$pages$onboard$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$ja onboardData = _Translations$pages$onboard$onboardData$ja._(_root);
}

// Path: pages.signIn
class _Translations$pages$signIn$ja implements Translations$pages$signIn$en {
	_Translations$pages$signIn$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'おかえりなさい';
	@override String get subtitle => '今すぐサインインして、素晴らしい旅を始めましょう。';
	@override late final _Translations$pages$signIn$extra$ja extra = _Translations$pages$signIn$extra$ja._(_root);
}

// Path: pages.forgotPassword
class _Translations$pages$forgotPassword$ja implements Translations$pages$forgotPassword$en {
	_Translations$pages$forgotPassword$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'パスワードを忘れた場合';
	@override String get subtitle => 'パスワードを回復するためにメールアドレスを入力してください。';
}

// Path: pages.otpVerification
class _Translations$pages$otpVerification$ja implements Translations$pages$otpVerification$en {
	_Translations$pages$otpVerification$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '認証';
	@override String subtitle({required String email}) => '6桁のPINがあなたのメールアドレスに送信されました。 ${email}';
	@override late final _Translations$pages$otpVerification$extra$ja extra = _Translations$pages$otpVerification$extra$ja._(_root);
}

// Path: pages.resetPassword
class _Translations$pages$resetPassword$ja implements Translations$pages$resetPassword$en {
	_Translations$pages$resetPassword$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'パスワードをリセット';
	@override String get subtitle => 'アカウントを復旧してログインするためにパスワードをリセットしてください';
	@override late final _Translations$pages$resetPassword$extra$ja extra = _Translations$pages$resetPassword$extra$ja._(_root);
}

// Path: pages.signUp
class _Translations$pages$signUp$ja implements Translations$pages$signUp$en {
	_Translations$pages$signUp$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'アカウントを作成';
	@override String get subtitle => '今すぐサインアップして、素晴らしい旅を始めましょう';
	@override late final _Translations$pages$signUp$extra$ja extra = _Translations$pages$signUp$extra$ja._(_root);
}

// Path: pages.welcome
class _Translations$pages$welcome$ja implements Translations$pages$welcome$en {
	_Translations$pages$welcome$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'あなたは誰ですか？';
	@override String get subtitle => '以下のオプションを選択してください。';
	@override late final _Translations$pages$welcome$extra$ja extra = _Translations$pages$welcome$extra$ja._(_root);
}

// Path: pages.aboutUs
class _Translations$pages$aboutUs$ja implements Translations$pages$aboutUs$en {
	_Translations$pages$aboutUs$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.aboutUs;
}

// Path: pages.termsAndConditions
class _Translations$pages$termsAndConditions$ja implements Translations$pages$termsAndConditions$en {
	_Translations$pages$termsAndConditions$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.termsAndConditions;
}

// Path: pages.notificationList
class _Translations$pages$notificationList$ja implements Translations$pages$notificationList$en {
	_Translations$pages$notificationList$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => '通知';
}

// Path: pages.contactUs
class _Translations$pages$contactUs$ja implements Translations$pages$contactUs$en {
	_Translations$pages$contactUs$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.contactUs;
	@override late final _Translations$pages$contactUs$extra$ja extra = _Translations$pages$contactUs$extra$ja._(_root);
}

// Path: pages.cancelRenting
class _Translations$pages$cancelRenting$ja implements Translations$pages$cancelRenting$en {
	_Translations$pages$cancelRenting$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.cancelRenting;
	@override String get title => 'なぜ ${_root.common.cancelRenting} しますか？';
	@override late final _Translations$pages$cancelRenting$form$ja form = _Translations$pages$cancelRenting$form$ja._(_root);
}

// Path: pages.invoiceDetails
class _Translations$pages$invoiceDetails$ja implements Translations$pages$invoiceDetails$en {
	_Translations$pages$invoiceDetails$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.viewDetails;
}

// Path: pages.offlinePayment
class _Translations$pages$offlinePayment$ja implements Translations$pages$offlinePayment$en {
	_Translations$pages$offlinePayment$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'オフライン支払い';
	@override late final _Translations$pages$offlinePayment$form$ja form = _Translations$pages$offlinePayment$form$ja._(_root);
	@override late final _Translations$pages$offlinePayment$extra$ja extra = _Translations$pages$offlinePayment$extra$ja._(_root);
}

// Path: pages.paymentStatus
class _Translations$pages$paymentStatus$ja implements Translations$pages$paymentStatus$en {
	_Translations$pages$paymentStatus$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$paymentStatus$success$ja success = _Translations$pages$paymentStatus$success$ja._(_root);
	@override late final _Translations$pages$paymentStatus$fail$ja fail = _Translations$pages$paymentStatus$fail$ja._(_root);
}

// Path: pages.propertyDetails
class _Translations$pages$propertyDetails$ja implements Translations$pages$propertyDetails$en {
	_Translations$pages$propertyDetails$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$propertyDetails$extra$ja extra = _Translations$pages$propertyDetails$extra$ja._(_root);
}

// Path: pages.search
class _Translations$pages$search$ja implements Translations$pages$search$en {
	_Translations$pages$search$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => '検索';
	@override late final _Translations$pages$search$extra$ja extra = _Translations$pages$search$extra$ja._(_root);
}

// Path: pages.subscriptionPlan
class _Translations$pages$subscriptionPlan$ja implements Translations$pages$subscriptionPlan$en {
	_Translations$pages$subscriptionPlan$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'プランを選択';
	@override late final _Translations$pages$subscriptionPlan$extra$ja extra = _Translations$pages$subscriptionPlan$extra$ja._(_root);
}

// Path: pages.landlordMaintenanceReport
class _Translations$pages$landlordMaintenanceReport$ja implements Translations$pages$landlordMaintenanceReport$en {
	_Translations$pages$landlordMaintenanceReport$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override TextSpan totalMaintenanceCost({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: '総メンテナンス費用: '),
		amount,
	]);
	@override String get maintenancePending => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}';
	@override String get maintenanceProcessing => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}';
	@override String get maintenanceCompleted => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}';
	@override String get maintenanceRejected => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}';
}

// Path: enums.propertyStatus
class _Translations$enums$propertyStatus$ja implements Translations$enums$propertyStatus$en {
	_Translations$enums$propertyStatus$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get allProperty => 'すべての物件';
	@override String get pending => '保留中';
	@override String get active => 'アクティブ';
	@override String get inactive => '非アクティブ';
	@override String get rejected => '却下済み';
}

// Path: enums.propertyType
class _Translations$enums$propertyType$ja implements Translations$enums$propertyType$en {
	_Translations$enums$propertyType$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get rent => '賃貸';
	@override String get sale => '売買';
}

// Path: enums.propertyCategory
class _Translations$enums$propertyCategory$ja implements Translations$enums$propertyCategory$en {
	_Translations$enums$propertyCategory$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get apartment => 'アパート';
	@override String get house => '一戸建て';
	@override String get commercial => '商業用';
	@override String get land => '土地';
	@override String get room => '部屋';
	@override String get unitOrFlat => 'ユニット / フラット';
	@override String get bungalow => 'バンガロー';
	@override String get plot => '区画';
}

// Path: enums.applicationStatus
class _Translations$enums$applicationStatus$ja implements Translations$enums$applicationStatus$en {
	_Translations$enums$applicationStatus$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get all => 'すべて';
	@override String get pending => '保留中';
	@override String get processing => '処理中';
	@override String get approved => '承認済み';
	@override String get rejected => '却下済み';
}

// Path: enums.myRentStatus
class _Translations$enums$myRentStatus$ja implements Translations$enums$myRentStatus$en {
	_Translations$enums$myRentStatus$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get pending => '保留中';
	@override String get processing => '処理中';
	@override String get active => 'アクティブ';
	@override String get expired => '期限切れ';
	@override String get cancelled => 'キャンセル済み';
}

// Path: enums.maintenanceStatus
class _Translations$enums$maintenanceStatus$ja implements Translations$enums$maintenanceStatus$en {
	_Translations$enums$maintenanceStatus$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get pending => '保留中';
	@override String get processing => '処理中';
	@override String get rejected => '却下済み';
	@override String get completed => '完了';
}

// Path: enums.tenantProfileType
class _Translations$enums$tenantProfileType$ja implements Translations$enums$tenantProfileType$en {
	_Translations$enums$tenantProfileType$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get privateIndividual => '個人 (個人)';
	@override String get company => '会社';
}

// Path: enums.tenantType
class _Translations$enums$tenantType$ja implements Translations$enums$tenantType$en {
	_Translations$enums$tenantType$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get newTenant => '新規賃借人';
	@override String get activeTenant => '現賃借人';
	@override String get expiredTenant => '期限切れの賃借人';
}

// Path: enums.paymentStatus
class _Translations$enums$paymentStatus$ja implements Translations$enums$paymentStatus$en {
	_Translations$enums$paymentStatus$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get all => 'すべて';
	@override String get pending => '保留中';
	@override String get paid => '支払い済み';
	@override String get unpaid => '未払い';
	@override String get rejected => '却下済み';
	@override String get refund => '返金';
}

// Path: enums.paymentOptions
class _Translations$enums$paymentOptions$ja implements Translations$enums$paymentOptions$en {
	_Translations$enums$paymentOptions$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get onlinePayment => 'オンライン支払い';
	@override String get offlinePayment => 'オフライン支払い';
}

// Path: enums.paymentType
class _Translations$enums$paymentType$ja implements Translations$enums$paymentType$en {
	_Translations$enums$paymentType$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get securityDeposit => '敷金';
	@override String get rentPayment => '賃料の支払い';
	@override String get subscription => 'サブスクリプション';
}

// Path: enums.gender
class _Translations$enums$gender$ja implements Translations$enums$gender$en {
	_Translations$enums$gender$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get male => '男性';
	@override String get female => '女性';
	@override String get other => 'その他';
}

// Path: enums.ecRelation
class _Translations$enums$ecRelation$ja implements Translations$enums$ecRelation$en {
	_Translations$enums$ecRelation$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get wife => '妻';
	@override String get parent => '親';
	@override String get friend => '友人';
	@override String get brother => '兄弟';
	@override String get sister => '姉妹';
	@override String get child => '子供';
}

// Path: enums.vehicleType
class _Translations$enums$vehicleType$ja implements Translations$enums$vehicleType$en {
	_Translations$enums$vehicleType$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get car => '車';
	@override String get motorcycles => 'バイク';
	@override String get lorry => 'トラック';
}

// Path: enums.sortBy
class _Translations$enums$sortBy$ja implements Translations$enums$sortBy$en {
	_Translations$enums$sortBy$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get lowToHigh => '低から高';
	@override String get highToLow => '高から低';
}

// Path: enums.residentialType
class _Translations$enums$residentialType$ja implements Translations$enums$residentialType$en {
	_Translations$enums$residentialType$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get flat => 'フラット';
	@override String get apartment => 'アパート';
	@override String get condominium => 'コンドミニアム';
	@override String get serviceResidence => 'サービスレジデンス';
	@override String get studio => 'スタジオ';
	@override String get duplex => 'デュプレックス';
	@override String get townhouseCondo => 'タウンハウスコンド';
	@override String get condo => 'コンド / サービスレジデンス / ペントハウス';
	@override String get house => '一戸建て';
	@override String get shoplot => '店舗区画';
	@override String get sharing => '一戸建て / フラットの共有';
	@override String get others => 'その他';
}

// Path: enums.floorRange
class _Translations$enums$floorRange$ja implements Translations$enums$floorRange$en {
	_Translations$enums$floorRange$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get high => '高層';
	@override String get medium => '中層';
	@override String get low => '低層';
}

// Path: enums.furnishings
class _Translations$enums$furnishings$ja implements Translations$enums$furnishings$en {
	_Translations$enums$furnishings$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get fullyFurnished => '家具完備';
	@override String get partiallyFurnished => '一部家具付き';
	@override String get notFurnished => '家具なし';
}

// Path: enums.commercialPropertyType
class _Translations$enums$commercialPropertyType$ja implements Translations$enums$commercialPropertyType$en {
	_Translations$enums$commercialPropertyType$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get officeSpace => 'オフィススペース';
	@override String get retailSpace => '小売スペース';
	@override String get shopLot => '店舗区画';
	@override String get warehouseFactory => '倉庫 / 工場';
	@override String get hotelResort => 'ホテル / リゾート';
	@override String get sofo => 'SOHO (スモールオフィス / ホームオフィス)';
	@override String get soho => 'SOHO (スモールオフィス / ホームオフィス)';
	@override String get sovo => 'SOVO (スモールオフィス / バーチャルオフィス)';
	@override String get others => 'その他';
}

// Path: enums.landPropertyType
class _Translations$enums$landPropertyType$ja implements Translations$enums$landPropertyType$en {
	_Translations$enums$landPropertyType$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get residential => '居住用';
	@override String get industrial => '工業用';
	@override String get agricultural => '農業用';
	@override String get commercial => '商業用';
	@override String get mixedDevelopment => '複合開発';
	@override String get others => 'その他';
}

// Path: enums.minimumRentalPeriod
class _Translations$enums$minimumRentalPeriod$ja implements Translations$enums$minimumRentalPeriod$en {
	_Translations$enums$minimumRentalPeriod$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get sixMonths => '6ヶ月';
	@override String get oneYear => '1年';
	@override String get oneAndHalfYears => '1.5年';
	@override String get twoYears => '2年';
	@override String get twoAndHalfYears => '2.5年';
}

// Path: enums.dropdownDateFilter
class _Translations$enums$dropdownDateFilter$ja implements Translations$enums$dropdownDateFilter$en {
	_Translations$enums$dropdownDateFilter$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get daily => '日次';
	@override String get weekly => '週次';
	@override String get monthly => '月次';
	@override String get yearly => '年次';
	@override String get custom => 'カスタム';
}

// Path: enums.bungalowType
class _Translations$enums$bungalowType$ja implements Translations$enums$bungalowType$en {
	_Translations$enums$bungalowType$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get modern => 'モダン';
	@override String get cottage => 'コテージ';
	@override String get luxury => 'ラグジュアリー';
	@override String get ecoSmart => 'エコ / スマート';
	@override String get beachSide => 'ビーチサイド';
	@override String get others => 'その他';
}

// Path: exceptions.noApplicationFoundHint.subjects
class _Translations$exceptions$noApplicationFoundHint$subjects$ja implements Translations$exceptions$noApplicationFoundHint$subjects$en {
	_Translations$exceptions$noApplicationFoundHint$subjects$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get tenant => 'あなたの申請';
	@override String get landlord => '賃借人の申請';
}

// Path: prompt.application.applicationSent
class _Translations$prompt$application$applicationSent$ja implements Translations$prompt$application$applicationSent$en {
	_Translations$prompt$application$applicationSent$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get successfully => '申請が正常に送信されました！';
	@override String get sucessDescription => 'この申請はあなたの申請リストで確認できます';
}

// Path: prompt.labor.delete
class _Translations$prompt$labor$delete$ja implements Translations$prompt$labor$delete$en {
	_Translations$prompt$labor$delete$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '作業員を削除しますか？';
	@override String get description => 'この作業員を削除してもよろしいですか？';
}

// Path: prompt.property.delete
class _Translations$prompt$property$delete$ja implements Translations$prompt$property$delete$en {
	_Translations$prompt$property$delete$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '物件を削除しますか？';
	@override String get message => 'この物件を削除してもよろしいですか？';
}

// Path: prompt.rentInvitation.landlordApprove
class _Translations$prompt$rentInvitation$landlordApprove$ja implements Translations$prompt$rentInvitation$landlordApprove$en {
	_Translations$prompt$rentInvitation$landlordApprove$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'この賃貸借契約を承認してもよろしいですか？';
	@override String get description => '賃借人が署名した契約書を確認したことを確認してください。';
}

// Path: prompt.rentInvitation.tenantAccept
class _Translations$prompt$rentInvitation$tenantAccept$ja implements Translations$prompt$rentInvitation$tenantAccept$en {
	_Translations$prompt$rentInvitation$tenantAccept$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'この招待を承諾してもよろしいですか？';
	@override String get description => '契約書PDFファイルをダウンロードしたことを確認してください！';
}

// Path: form.fullName.errors
class _Translations$form$fullName$errors$ja implements Translations$form$fullName$errors$en {
	_Translations$form$fullName$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => 'あなたの ${_root.common.fullName} を入力してください';
}

// Path: form.email.errors
class _Translations$form$email$errors$ja implements Translations$form$email$errors$en {
	_Translations$form$email$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => 'あなたの ${_root.common.email} アドレスを入力してください';
	@override String get invalid => '⦸ 無効なメールアドレスです。もう一度お試しください';
}

// Path: form.password.errors
class _Translations$form$password$errors$ja implements Translations$form$password$errors$en {
	_Translations$form$password$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => 'あなたの ${_root.common.password} を入力してください';
	@override String minLength({required Object count}) => 'パスワードは ${count} 文字以上である必要があります！';
}

// Path: form.confirmPassword.errors
class _Translations$form$confirmPassword$errors$ja implements Translations$form$confirmPassword$errors$en {
	_Translations$form$confirmPassword$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => 'あなたの ${_root.common.password} を入力してください';
	@override String get notMatched => '確認パスワードが一致しません！';
}

// Path: form.mobileNumber.errors
class _Translations$form$mobileNumber$errors$ja implements Translations$form$mobileNumber$errors$en {
	_Translations$form$mobileNumber$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => 'あなたの ${_root.common.mobileNumber} を入力してください';
}

// Path: form.address1.errors
class _Translations$form$address1$errors$ja implements Translations$form$address1$errors$en {
	_Translations$form$address1$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => 'あなたの ${_root.form.address1.label} を入力してください';
}

// Path: form.address2.errors
class _Translations$form$address2$errors$ja implements Translations$form$address2$errors$en {
	_Translations$form$address2$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => 'あなたの ${_root.form.address2.label} を入力してください';
}

// Path: form.postalCode.errors
class _Translations$form$postalCode$errors$ja implements Translations$form$postalCode$errors$en {
	_Translations$form$postalCode$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => 'あなたの ${_root.common.postalCode} を入力してください';
}

// Path: form.city.errors
class _Translations$form$city$errors$ja implements Translations$form$city$errors$en {
	_Translations$form$city$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => 'あなたの ${_root.common.city} 名を入力してください。';
}

// Path: form.state.errors
class _Translations$form$state$errors$ja implements Translations$form$state$errors$en {
	_Translations$form$state$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => 'あなたの ${_root.common.state} 名を入力してください。';
}

// Path: form.country.errors
class _Translations$form$country$errors$ja implements Translations$form$country$errors$en {
	_Translations$form$country$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => 'あなたの ${_root.common.country} を選択してください';
}

// Path: form.otp.errors
class _Translations$form$otp$errors$ja implements Translations$form$otp$errors$en {
	_Translations$form$otp$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => 'OTPを入力してください。';
	@override String get invalid => '正しいOTPを入力してください。';
}

// Path: form.title.errors
class _Translations$form$title$errors$ja implements Translations$form$title$errors$en {
	_Translations$form$title$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => 'タイトルを入力してください';
}

// Path: form.date.errors
class _Translations$form$date$errors$ja implements Translations$form$date$errors$en {
	_Translations$form$date$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => '${_root.form.date.label(label: label)} を選択してください';
}

// Path: form.reason.errors
class _Translations$form$reason$errors$ja implements Translations$form$reason$errors$en {
	_Translations$form$reason$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => '理由を入力してください';
}

// Path: form.withdrawMethod.errors
class _Translations$form$withdrawMethod$errors$ja implements Translations$form$withdrawMethod$errors$en {
	_Translations$form$withdrawMethod$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => '${_root.common.withdrawMethod} を選択してください';
}

// Path: form.fileField.errors
class _Translations$form$fileField$errors$ja implements Translations$form$fileField$errors$en {
	_Translations$form$fileField$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => '${label} を選択してください';
}

// Path: form.note.errors
class _Translations$form$note$errors$ja implements Translations$form$note$errors$en {
	_Translations$form$note$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String required({required String note}) => '${_root.form.note.label(note: note)} を入力してください';
}

// Path: form.gender.errors
class _Translations$form$gender$errors$ja implements Translations$form$gender$errors$en {
	_Translations$form$gender$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => '${_root.common.gender} を選択してください';
}

// Path: form.anyField.errors
class _Translations$form$anyField$errors$ja implements Translations$form$anyField$errors$en {
	_Translations$form$anyField$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => '${_root.form.anyField.label(label: label)} を入力してください';
	@override String invalid({required String label}) => '有効な ${_root.form.anyField.label(label: label)} を入力してください';
}

// Path: form.anyDropdown.errors
class _Translations$form$anyDropdown$errors$ja implements Translations$form$anyDropdown$errors$en {
	_Translations$form$anyDropdown$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => '${_root.form.anyDropdown.label(label: label)} を選択してください';
	@override String invalid({required String label}) => '有効な ${_root.form.anyDropdown.label(label: label)} を選択してください';
}

// Path: pages.onboard.onboardData
class _Translations$pages$onboard$onboardData$ja implements Translations$pages$onboard$onboardData$en {
	_Translations$pages$onboard$onboardData$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$data1$ja data1 = _Translations$pages$onboard$onboardData$data1$ja._(_root);
	@override late final _Translations$pages$onboard$onboardData$data2$ja data2 = _Translations$pages$onboard$onboardData$data2$ja._(_root);
	@override late final _Translations$pages$onboard$onboardData$data3$ja data3 = _Translations$pages$onboard$onboardData$data3$ja._(_root);
}

// Path: pages.signIn.extra
class _Translations$pages$signIn$extra$ja implements Translations$pages$signIn$extra$en {
	_Translations$pages$signIn$extra$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get rememberMe => 'ログイン情報を記憶';
	@override TextSpan signUpNavigator({required InlineSpanBuilder getStarted}) => TextSpan(children: [
		const TextSpan(text: 'アカウントをお持ちではありませんか？ '),
		getStarted(_root.action.getStarted),
	]);
	@override String get forgotPassword => '${_root.common.forgotPassword}?';
}

// Path: pages.otpVerification.extra
class _Translations$pages$otpVerification$extra$ja implements Translations$pages$otpVerification$extra$en {
	_Translations$pages$otpVerification$extra$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$otpVerification$extra$codeResend$ja codeResend = _Translations$pages$otpVerification$extra$codeResend$ja._(_root);
}

// Path: pages.resetPassword.extra
class _Translations$pages$resetPassword$extra$ja implements Translations$pages$resetPassword$extra$en {
	_Translations$pages$resetPassword$extra$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$resetPassword$extra$dialog$ja dialog = _Translations$pages$resetPassword$extra$dialog$ja._(_root);
}

// Path: pages.signUp.extra
class _Translations$pages$signUp$extra$ja implements Translations$pages$signUp$extra$en {
	_Translations$pages$signUp$extra$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override TextSpan signInNavigator({required InlineSpanBuilder signIn}) => TextSpan(children: [
		const TextSpan(text: 'アカウントをお持ちですか？ '),
		signIn(_root.action.signIn),
	]);
}

// Path: pages.welcome.extra
class _Translations$pages$welcome$extra$ja implements Translations$pages$welcome$extra$en {
	_Translations$pages$welcome$extra$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get landlordTag => '自分の物件を管理する';
	@override String get tenantTag => '賃貸アカウントにログインする';
}

// Path: pages.contactUs.extra
class _Translations$pages$contactUs$extra$ja implements Translations$pages$contactUs$extra$en {
	_Translations$pages$contactUs$extra$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get messageHint => 'メッセージ...';
}

// Path: pages.cancelRenting.form
class _Translations$pages$cancelRenting$form$ja implements Translations$pages$cancelRenting$form$en {
	_Translations$pages$cancelRenting$form$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$cancelRenting$form$reason$ja reason = _Translations$pages$cancelRenting$form$reason$ja._(_root);
}

// Path: pages.offlinePayment.form
class _Translations$pages$offlinePayment$form$ja implements Translations$pages$offlinePayment$form$en {
	_Translations$pages$offlinePayment$form$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$offlinePayment$form$paymentNote$ja paymentNote = _Translations$pages$offlinePayment$form$paymentNote$ja._(_root);
}

// Path: pages.offlinePayment.extra
class _Translations$pages$offlinePayment$extra$ja implements Translations$pages$offlinePayment$extra$en {
	_Translations$pages$offlinePayment$extra$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override TextSpan payAmount({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: '支払い金額: '),
		amount,
	]);
	@override String get accountHolderName => '口座名義';
	@override String get accountNumber => '口座番号';
	@override String get swiftCode => 'SWIFTコード';
	@override String get branch => '支店';
	@override TextSpan fileTypeHint({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [
		const TextSpan(text: 'ファイル形式は '),
		fileType('JPG, PNG,PDF'),
		const TextSpan(text: ' または '),
		fileType('DOC'),
		const TextSpan(text: ' のみを選択してください。ファイルサイズは '),
		fileSize('2000 KB'),
		const TextSpan(text: ' まで'),
	]);
}

// Path: pages.paymentStatus.success
class _Translations$pages$paymentStatus$success$ja implements Translations$pages$paymentStatus$success$en {
	_Translations$pages$paymentStatus$success$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get actionButton => '請求書を見る';
	@override String get title => _root.common.thankYou;
	@override String get description => 'お支払いを審査し、24時間以内に承認します。';
}

// Path: pages.paymentStatus.fail
class _Translations$pages$paymentStatus$fail$ja implements Translations$pages$paymentStatus$fail$en {
	_Translations$pages$paymentStatus$fail$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get actionButton => '再試行';
	@override String get title => 'おっと！支払いに失敗しました';
	@override String get description => '技術的なエラーにより、取引が失敗しました。';
}

// Path: pages.propertyDetails.extra
class _Translations$pages$propertyDetails$extra$ja implements Translations$pages$propertyDetails$extra$en {
	_Translations$pages$propertyDetails$extra$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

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
		const TextSpan(text: '特徴 '),
		fa('(設備とアメニティ)'),
	]);
	@override String get selectRentalPeriod => '賃貸期間を選択';
	@override String get writeAReview => '+ レビューを書く';
}

// Path: pages.search.extra
class _Translations$pages$search$extra$ja implements Translations$pages$search$extra$en {
	_Translations$pages$search$extra$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get hint => '区画、マンション、部屋を検索...';
	@override String get noRecentSearch => '最近の検索履歴はありません。';
}

// Path: pages.subscriptionPlan.extra
class _Translations$pages$subscriptionPlan$extra$ja implements Translations$pages$subscriptionPlan$extra$en {
	_Translations$pages$subscriptionPlan$extra$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get subscriptionPaymentSuccess => 'サブスクリプションの支払いが完了しました。\n購読した機能にアクセスできるようになりました。';
}

// Path: pages.onboard.onboardData.data1
class _Translations$pages$onboard$onboardData$data1$ja implements Translations$pages$onboard$onboardData$data1$en {
	_Translations$pages$onboard$onboardData$data1$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'あなたの物件を見つける';
	@override String get description => 'お部屋、アパート、一戸建てなど、あなたの生活に合った場所を簡単に見つけられるようにしました。';
}

// Path: pages.onboard.onboardData.data2
class _Translations$pages$onboard$onboardData$data2$ja implements Translations$pages$onboard$onboardData$data2$en {
	_Translations$pages$onboard$onboardData$data2$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '街中のアパート';
	@override String get description => '完璧な物件がなくなる前にすぐに見つけ、時間を節約することで、新しい家を楽しんだり、無料で自分の物件を掲載したりできます。';
}

// Path: pages.onboard.onboardData.data3
class _Translations$pages$onboard$onboardData$data3$ja implements Translations$pages$onboard$onboardData$data3$en {
	_Translations$pages$onboard$onboardData$data3$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'あなたの快適な家';
	@override String get description => '住む場所を探しているなら、弊社の賃貸住宅をご覧ください。全国各地から選べる幅広い一戸建てをご用意しています。';
}

// Path: pages.otpVerification.extra.codeResend
class _Translations$pages$otpVerification$extra$codeResend$ja implements Translations$pages$otpVerification$extra$codeResend$en {
	_Translations$pages$otpVerification$extra$codeResend$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String codeSendIn({required Object minutes, required Object seconds}) => 'コード送信まで ${minutes}:${seconds}';
	@override TextSpan resendCode({required InlineSpanBuilder resendCode}) => TextSpan(children: [
		const TextSpan(text: ' '),
		resendCode('コードを再送信'),
		const TextSpan(text: ' '),
	]);
}

// Path: pages.resetPassword.extra.dialog
class _Translations$pages$resetPassword$extra$dialog$ja implements Translations$pages$resetPassword$extra$dialog$en {
	_Translations$pages$resetPassword$extra$dialog$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '変更が完了しました！';
	@override String get subtitle => '新しいパスワードでサインインしてください。\n サインインにリダイレクトしています...';
}

// Path: pages.cancelRenting.form.reason
class _Translations$pages$cancelRenting$form$reason$ja implements Translations$pages$cancelRenting$form$reason$en {
	_Translations$pages$cancelRenting$form$reason$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get hint => '理由を記入';
	@override late final _Translations$pages$cancelRenting$form$reason$errors$ja errors = _Translations$pages$cancelRenting$form$reason$errors$ja._(_root);
}

// Path: pages.offlinePayment.form.paymentNote
class _Translations$pages$offlinePayment$form$paymentNote$ja implements Translations$pages$offlinePayment$form$paymentNote$en {
	_Translations$pages$offlinePayment$form$paymentNote$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => '支払いメモ (${_root.common.optional})';
	@override String get hint => 'テキストを入力...';
}

// Path: pages.cancelRenting.form.reason.errors
class _Translations$pages$cancelRenting$form$reason$errors$ja implements Translations$pages$cancelRenting$form$reason$errors$en {
	_Translations$pages$cancelRenting$form$reason$errors$ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => '賃貸キャンセル理由を入力してください';
}

/// The flat map containing all translations for locale <ja>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsJa {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.profile' => 'プロフィール',
			'common.language' => '言語',
			'common.subscriptionPlan' => 'サブスクリプションプラン',
			'common.contactUs' => 'お問い合わせ',
			'common.termsAndConditions' => '利用規約と条件',
			'common.aboutUs' => '会社概要',
			'common.logout' => 'ログアウト',
			'common.editProfile' => 'プロフィールを編集',
			'common.fullName' => '氏名',
			'common.email' => 'メールアドレス',
			'common.mobileNumber' => '携帯電話番号',
			'common.address' => '住所',
			'common.postalCode' => '郵便番号',
			'common.city' => '市区町村',
			'common.country' => '国',
			'common.state' => '都道府県',
			'common.password' => 'パスワード',
			'common.forgotPassword' => 'パスワードを忘れた場合',
			'common.tenant' => '賃借人',
			'common.landlord' => '賃貸人',
			'common.cancelRenting' => '賃貸借契約をキャンセル',
			'common.startDate' => '開始日',
			'common.endDate' => '終了日',
			'common.fromDate' => '開始日',
			'common.toDate' => '終了日',
			'common.online' => 'オンライン',
			'common.bankList' => '銀行リスト',
			'common.withdrawMethod' => '出金方法',
			'common.uploadPaymentReceipt' => '支払い領収書をアップロード',
			'common.offlinePaymentNote' => ({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [ const TextSpan(text: '注記: '), note('支払いは、管理者が手動で承認する必要があります'), const TextSpan(text: ' '), duraion('24〜48時間以内。'), ]), 
			'common.reviews' => 'レビュー',
			'common.description' => '説明',
			'common.about' => '概要',
			'common.propertyTypes' => '物件の種類',
			'common.features' => '特徴',
			'common.floorPlans' => '間取り図',
			'common.buildingDetails' => '建物詳細',
			'common.buildingName' => '建物名',
			'common.propertyAddress' => '物件の住所',
			'common.completionYear' => '竣工年',
			'common.lotNumber' => '区画番号',
			'common.residentialType' => '居住タイプ',
			'common.furnishings' => '備品',
			'common.floorRange' => '階数',
			'common.bedrooms' => '寝室',
			'common.bathrooms' => '浴室',
			'common.propertySize' => '物件の広さ',
			'common.rentalPeriod' => '賃貸期間',
			'common.securityDeposit' => '敷金',
			'common.utilityBill' => '公共料金',
			'common.facilities' => '設備',
			'common.amenities' => 'アメニティ',
			'common.expiringReason' => '期限切れの理由',
			'common.tenantDetails' => '賃借人の詳細',
			'common.typeOfTenant' => '賃借人のタイプ',
			'common.tenantName' => '賃借人の氏名',
			'common.nidPassport' => 'NID/パスポート',
			'common.nidPassportId' => '${_root.common.nidPassport} ID',
			'common.tenantId' => '賃借人ID',
			'common.dateOfBirth' => '生年月日',
			'common.gender' => '性別',
			'common.nominee' => '被指名者',
			'common.name' => '氏名',
			'common.optional' => '任意',
			'common.nomineeName' => '${_root.common.nominee} ${_root.common.name}',
			'common.nomineeEmail' => '${_root.common.nominee} ${_root.common.email}',
			'common.nomineeMobile.short' => '${_root.common.nominee} 携帯 番号.',
			'common.nomineeMobile.full' => '${_root.common.nominee} ${_root.common.mobileNumber}',
			'common.emergencyContact' => '緊急連絡先',
			'common.relation' => '関係',
			'common.relationWith' => '${_root.common.relation} との関係',
			'common.relationWithYou' => '${_root.common.relationWith} あなた',
			'common.company' => '会社',
			'common.companyName' => '${_root.common.company} ${_root.common.name}',
			'common.companySSMNo' => '${_root.common.company} SSM 番号.',
			'common.workplace' => '勤務先',
			'common.officePhoneNo' => 'オフィス電話番号',
			'common.officeMobileNo' => 'オフィス ${_root.common.mobileNumber}',
			'common.vehicle' => '車両',
			'common.vehiclesInfo.plain' => '車両情報',
			'common.vehiclesInfo.optional' => '車両情報 (${_root.common.optional})',
			'common.vehiclesType' => '${_root.common.vehicle} 種類',
			'common.vehicleRegistrationNo.normal' => '車両登録番号',
			'common.vehicleRegistrationNo.short' => '登録番号',
			'common.vehicleRegistrationNo.alt' => 'プレート番号',
			'common.vehicleBrand' => '${_root.common.vehicle} ブランド',
			'common.rentProperty' => '賃貸物件',
			'common.propertyDetails' => '物件の詳細',
			'common.propertyId' => '物件ID',
			'common.propertyType' => '物件のタイプ',
			'common.propertyName' => '物件名',
			'common.paymentDetails' => '支払い詳細',
			'common.monthlyRent' => '月額賃料',
			'common.thisMonthPayment' => '今月の支払い',
			'common.totalPaidRent' => '支払い済み賃料合計',
			'common.dueRent' => '未払い賃料',
			'common.rentStartDate' => '賃貸 ${_root.common.startDate}',
			'common.rentEndDate' => '賃貸 ${_root.common.endDate}',
			'common.status' => 'ステータス',
			'common.rentAgreementPdf' => '賃貸借契約書 PDF',
			'common.noFile' => 'ファイルなし',
			'common.tenantImageOp' => '賃借人の画像 ${_root.common.optional}',
			'common.addNewVechicle' => '新しい車両を追加',
			'common.uploadNidPassport' => 'NID/パスポートをアップロード',
			'common.nidPassportUploadNote' => '画像ファイルタイプのみ受け付けられます。ファイルの上限は2.5 MBです。',
			'common.search' => '検索',
			'common.sortBy' => '並び替え',
			'common.subscription' => 'サブスクリプション',
			'common.downloading' => 'ダウンロード中...',
			'common.downloadSuccess' => 'ファイルを正常にダウンロードしました！',
			'common.addPropertyBannerTitle' => 'あなたの物件を賃貸に出しませんか？',
			'common.application' => '申請',
			'common.tenantHasPaidDeposit' => '賃借人が敷金を支払いました。',
			'common.askProcessingRentApplication' => 'この賃貸物件の申請を処理してもよろしいですか？',
			'common.dateAndTime' => '日付と時刻',
			'common.applicationDetails' => '申請詳細',
			'common.depositStatus' => '敷金ステータス',
			'common.uploadRentAgreement' => '賃貸借契約書をアップロード',
			'common.uploadFilePDF' => 'ファイルをアップロード (PDF)',
			'common.askSelectRentAgreement' => '契約書ファイルを選択してください。',
			'common.landlordRentAgreementPDF' => '賃貸人 賃貸借契約書 PDF',
			'common.tenantRentAgreementPDF' => '賃借人 賃貸借契約書 PDF',
			'common.landlordApplicationApproveNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: '注記: '), note('賃借人が敷金を支払った後にのみ申請を承認してください。'), ]), 
			'common.reasonOfRejection' => '却下の理由',
			'common.youveRejectedThisApplication' => 'この申請を却下しました',
			'common.landlordDetails' => '賃貸人の詳細',
			'common.landlordName' => '賃貸人の氏名',
			'common.downloadRentAgreement' => '賃貸借契約書をダウンロード',
			'common.acceptTermsConditions' => ({required InlineSpanBuilder toc}) => TextSpan(children: [ toc('利用規約と条件'), const TextSpan(text: ' に同意する'), ]), 
			'common.tenantAgreementSignNote1' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: '注記: '), note('契約書をダウンロードして読み、署名済みの契約書をWhatsAppまたはメールで賃貸人に送付してください。'), ]), 
			'common.tenantAgreementSignNote2' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: '注記: '), note('賃借人が敷金、公共料金、および1ヶ月分の前払い賃料を支払ったときに、賃貸人は申請を承認します。'), ]), 
			'common.completeRentAgreementPdf' => ({required InlineSpanBuilder complete}) => TextSpan(children: [ const TextSpan(text: '賃貸借契約書 (PDF) '), complete('完全な契約書'), ]), 
			'common.tenantApplicationDepositNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: '注記: '), note('賃貸人が申請を承認するのは、賃借人が敷金、公共料金、および1ヶ月分の前払い賃料を支払った場合です。'), ]), 
			'common.whatsapp' => 'Whatsapp',
			'common.applicationList' => '申請リスト',
			'common.viewDetails' => '詳細を表示',
			'common.searchHint' => '${_root.common.search}...',
			'common.home' => 'ホーム',
			'common.dashboard' => 'ダッシュボード',
			'common.tenants' => '賃借人',
			'common.maintenance' => 'メンテナンス',
			'common.maintenanceList' => 'メンテナンスリスト',
			'common.maintenanceReport' => 'メンテナンスレポート',
			'common.labor' => '作業員',
			'common.applications' => '申請',
			'common.rentInvitation' => '賃貸招待',
			'common.payment' => '支払い',
			'common.rentPayment' => '賃料の支払い',
			'common.depositUtilityPayment' => '敷金と公共料金の支払い',
			'common.refundRequest' => '返金リクエスト',
			'common.withdrawRequest' => '出金リクエスト',
			'common.myProperty' => '自分の物件',
			'common.myRent' => '自分の賃貸物件',
			'common.wishlist' => 'お気に入り',
			'common.properties' => '物件',
			'common.allProperties' => 'すべての物件',
			'common.totalPropery' => '合計物件数',
			'common.occupied' => '占有中',
			'common.vacant' => '空室',
			'common.accounting' => '会計',
			'common.totalIncome' => '総収入',
			'common.totalExpense' => '総費用',
			'common.currentBalance' => '現在の残高',
			'common.totalWithdrawal' => '合計 (出金)',
			'common.totalProperties' => '合計物件数',
			'common.totalTenant' => '合計賃借人数',
			'common.totalRentPaid' => '支払い済み賃料合計',
			'common.totalRentDue' => '未払い賃料合計',
			'common.totalApplication' => '合計申請数',
			'common.pendingApplication' => '保留中の申請',
			'common.processingApplication' => '処理中の申請',
			'common.approveApplication' => '承認済み申請',
			'common.rejectApplication' => '却下済み申請',
			'common.maintenanceCost' => 'メンテナンス費用',
			'common.transactionSummary' => '取引概要',
			'common.maintenanceRequest' => 'メンテナンスリクエスト',
			'common.notifications' => '通知',
			'common.myProperties' => '自分の物件',
			'common.recommendationProperties' => 'おすすめ物件',
			'common.laborList' => '作業員リスト',
			'common.addLabor' => '作業員を追加',
			'common.laborDetails' => '作業員の詳細',
			'common.laborSalary' => '作業員の給与',
			'common.editLabor' => '作業員を編集',
			'common.addNewLabor' => '新しい作業員を追加',
			'common.enterAmount' => '金額を入力',
			'common.maintenanceDetails' => 'メンテナンスの詳細',
			'common.laborName' => '作業員の氏名',
			'common.comment' => 'コメント',
			'common.image' => '画像',
			'common.complete' => '完了',
			'common.details' => '詳細',
			'common.title' => 'タイトル',
			'common.date' => '日付',
			'common.reason' => '理由',
			'common.edit' => '編集',
			'common.property' => '物件',
			'common.completeYourProfile' => 'プロフィールを完成させる',
			'common.profileImage' => 'プロフィール画像',
			'common.imagePickHint' => '最大サイズ120x120ピクセルのJPEGおよびPNG画像のみ。',
			'common.invoiceId' => '請求書ID',
			'common.depositAmount' => '敷金',
			'common.landlordPhone' => '賃貸人の電話番号',
			'common.rentalAdvance' => '賃料 (前払い)',
			'common.totalAmount' => '合計金額',
			'common.rentAmount' => '賃料',
			'common.adminCharge' => '管理手数料',
			'common.editAccount' => 'アカウントを編集',
			'common.addNewAccount' => '新しいアカウントを追加',
			'common.transactionId' => '取引ID',
			'common.transactionType' => '取引タイプ',
			'common.requestDate' => 'リクエスト日',
			'common.amount' => '金額',
			'common.fee' => '手数料',
			'common.paymentStatus' => '支払いステータス',
			'common.generatedTime' => '生成時間',
			'common.systemGeneratedReportHint' => ({required InlineSpan appName}) => TextSpan(children: [ const TextSpan(text: 'これは '), appName, const TextSpan(text: ' のシステム生成レポートです'), ]), 
			'common.withdrawHistory' => '出金履歴',
			'common.history' => '履歴',
			'common.withdrawAmount' => '出金金額',
			'common.availableBalance' => '利用可能な残高',
			'common.withdrawCharge' => '出金手数料',
			'common.paymentMethod' => '支払い方法',
			'common.requestSendSuccess' => 'リクエストが正常に送信されました！',
			'common.paymentReceiptSubmitSuccess' => '支払い領収書が正常に提出されました。',
			'common.refundReason' => '返金理由',
			'common.note' => '注記',
			'common.refundReceiveSuccess' => '返金が正常に受け取られました。',
			'common.downloadPaymentReceipt' => '支払い領収書をダウンロード',
			'common.invoice' => '請求書',
			'common.selectPropertyToSeeInvoice' => '請求書番号を表示する物件を選択してください...',
			'common.bankAccName' => '銀行口座名',
			'common.bankName' => '銀行名',
			'common.bankAccNum' => '銀行口座番号',
			'common.thankYou' => 'ありがとうございます！',
			'common.basicInfo' => '基本情報',
			'common.descriptionPricing' => '説明と価格',
			'common.contact' => '連絡先',
			'common.photos' => '写真',
			'common.successfullySubmitted' => '正常に提出されました！',
			'common.editProperty' => '物件を編集',
			'common.addNewProperty' => '新しい物件を追加',
			'common.propertyManageRequestSuccess' => 'あなたの広告は審査のために提出されました。',
			'common.postAnotherProperty' => '別の物件を投稿',
			'common.browseYourProperty' => 'あなたの物件を閲覧',
			'common.stepIndicator' => ({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [ const TextSpan(text: 'ステップ '), step, const TextSpan(text: '/'), totalSteps, ]), 
			'common.whatWouldYouLikeToPost' => '何を投稿しますか？',
			'common.category' => 'カテゴリ',
			'common.invalidCategory' => '無効なカテゴリ',
			'common.unitNumber' => 'ユニット番号',
			'common.sqft' => '平方フィート.',
			'common.propertySizeMustBeGreaterThan0' => '物件の広さはゼロより大きくする必要があります',
			'common.whatAreTheFacility' => '設備は何ですか？',
			'common.whatAreTheAmenity' => 'アメニティは何ですか？',
			'common.parkingLot' => '駐車場',
			'common.houseType' => '住宅タイプ',
			'common.value' => '値',
			'common.unitLotSize' => 'ユニット/区画の広さ',
			'common.landSize' => '土地の広さ',
			'common.acres' => 'エーカー',
			'common.roomSize' => '部屋の広さ',
			'common.askTenantPreference' => '賃借人の好みは何ですか？',
			'common.couple' => 'カップル',
			'common.describeTheProperty' => ({required String propertyType}) => '${propertyType} を説明',
			'common.adTitle' => '広告タイトル',
			'common.minimumRentalPeriod' => '最低賃貸期間',
			'common.whatsappNumber' => '${_root.common.whatsapp} 番号',
			'common.hideOrDisplayEmail' => 'メールアドレスを非表示または表示',
			'common.thankYouForPostingProperty' => ({required String appName}) => '${appName} にご投稿いただきありがとうございます！',
			'common.propertyList' => '物件リスト',
			'common.newInviteRent' => '新しい賃貸招待',
			'common.rentAgreement' => '賃貸借契約書',
			'common.rentDetails' => '賃貸詳細',
			'common.landlordRentInvitationPendingNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: '注記: '), note('賃借人が招待を承諾するまでお待ちください。'), ]), 
			'common.rent' => '賃料',
			'common.editTenant' => '賃借人を編集',
			'common.addNewTenant' => '新しい賃借人を追加',
			'common.shareInstallLink' => 'インストールリンクを共有',
			'common.tenantList' => '賃借人リスト',
			'common.editMaintenanceRequest' => 'メンテナンスリクエストを編集',
			'common.addNewMaintenance' => '新しいメンテナンスを追加',
			'common.landlordId' => '賃貸人ID',
			'common.tenantAgrementUnderReviewNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: '注記 '), note('あなたの契約書は審査中です。賃貸人が賃貸借契約を承認するまでお待ちください。'), ]), 
			'common.editReview' => 'レビューを編集',
			'common.writeAReview' => 'レビューを書く',
			'common.selectRating' => '評価を選択',
			'common.enterYourOpinion' => 'ご意見を入力',
			'common.askToEnterReviewMsg' => 'レビューメッセージを入力してください',
			'common.pressBackAgainToExit' => '終了するには、もう一度戻るを押してください。',
			'common.selectPaymentMethod' => '支払い方法を選択',
			'common.filter' => 'フィルター',
			'common.perMonth' => '/1ヶ月',
			'common.searchHintWithAppName' => ({required String appName}) => '${appName} で何かを検索...',
			'common.propertyInfo' => '物件情報',
			'common.units' => 'ユニット',
			'common.depositPeriod' => '敷金期間',
			'common.facilitiesList' => '設備リスト',
			'common.facility' => '設備',
			'common.amenity' => 'アメニティ',
			'common.amenitiesList' => 'アメニティリスト',
			'common.addNewFacility' => '新しい設備を追加',
			'common.editFacility' => '設備を編集',
			'common.facilityName' => '設備名',
			'common.amenityName' => 'アメニティ名',
			'common.addNewAmenity' => '新しいアメニティを追加',
			'common.editAmenity' => 'アメニティを編集',
			'common.family' => '家族',
			'common.lateFee' => '延滞料金',
			'common.lateFeeAfterDays' => '${_root.common.lateFee} 後 (日)',
			'common.propertyPricing' => ({required String propertyType}) => '${propertyType} の価格',
			'common.thankYouSoMuchYouHaveJustPublishedYourProperty' => '誠にありがとうございます。あなたの物件を公開しました',
			'common.titleAndDescription' => 'タイトルと説明',
			'common.rentPricing' => '賃貸価格',
			'common.step' => 'ステップ',
			'common.of' => 'の',
			'common.pricing' => '価格設定',
			'common.sameRentForAllUnit' => 'すべてのユニットで同じ賃料',
			'common.unit' => 'ユニット',
			'common.pleaseSelectAnUnitFirst' => '最初にユニットを選択してください。',
			'common.saleAmount' => '売却金額',
			'common.selectCategory' => 'カテゴリを選択',
			'common.pleaseSelectACategory' => 'カテゴリを選択してください',
			'common.pleaseEnterAdTitle' => '広告タイトルを入力してください',
			'common.addCoverPhoto' => 'カバー写真を追加',
			'common.findAProperty' => '物件を探す',
			'common.categories' => 'カテゴリ',
			'common.recmmendedProperties' => 'おすすめ物件',
			'common.recentSearch' => '最近の検索',
			'common.pleaseEnterYourAccountNumber' => '口座番号を入力してください。',
			'common.pleaseSelectALanguageToContinue' => '続行するために言語を選択してください。',
			'common.subscribe' => '購読',
			'common.noFacilitiesFound' => '設備が見つかりません！',
			'common.invalidLaborDetailsPleaseTryAgain' => '無効な作業員の詳細です。もう一度お試しください',
			'common.maintenanceWork' => 'メンテナンス作業',
			'common.selectLabor' => '作業員を選択',
			'common.enterMaintenanceCost' => 'メンテナンス費用を入力',
			'common.pleaseEnterMaintenanceCost' => 'メンテナンス費用を入力してください',
			'common.writeComment' => 'コメントを書く',
			'common.maintenancePending' => 'メンテナンス保留中',
			'common.yourEarnings' => 'あなたの収益',
			'common.totalPaid' => '支払い済み合計',
			'common.linkANewBankAccount' => '新しい銀行口座をリンク',
			'common.payoutRequest' => '支払いリクエスト',
			'exceptions.somethingWentWrong' => '問題が発生しました。もう一度お試しください',
			'exceptions.noNidPassport' => 'NID/パスポート画像が提供されていません。',
			'exceptions.noRentPropertyFound' => 'この賃借人の賃貸物件が見つかりません。',
			'exceptions.noPropertyFoundWithKeyWord' => '物件が見つかりません！\n別のキーワードでお試しください',
			'exceptions.noSubscriptionFoundRefreshPage' => 'サブスクリプションプランが見つかりません！\nページを更新してもう一度お試しください。',
			'exceptions.invalidApiDataRefreshPage' => ({required String dataType}) => '無効な ${dataType} 情報です！ページを更新してもう一度お試しください。',
			'exceptions.invalidDownloadUrl' => '無効なダウンロードURLです！',
			'exceptions.failedToSaveFile' => ({required String error}) => 'ファイルの保存に失敗しました！ ${error}',
			'exceptions.errorOpeningFile' => ({required String error}) => 'ファイルを開くエラーです！ ${error}',
			'exceptions.noVehicleInfoProvided' => '車両情報が提供されていません。',
			'exceptions.yourApplicationRejected' => 'あなたの申請は却下されました',
			'exceptions.noApplicationFoundHint.template' => ({required String subject}) => '申請が見つかりません！\n${subject} は、利用可能になったときにここに表示されます。',
			'exceptions.noApplicationFoundHint.subjects.tenant' => 'あなたの申請',
			'exceptions.noApplicationFoundHint.subjects.landlord' => '賃借人の申請',
			'exceptions.noPropertyFoundHint.landlordHome' => '物件が見つかりません！\nここに表示するには物件を追加してみてください。',
			'exceptions.noPropertyFoundHint.tenantRecommended' => 'おすすめ物件が見つかりません\n後でもう一度お試しください。',
			'exceptions.noPropertyFoundHint.tenantAllProperty' => '物件は利用できません\n後でもう一度お試しください。',
			'exceptions.noImageProvided' => '画像が提供されていません',
			'exceptions.noStatusMaintenantFound.landlord' => ({required Object status}) => '${status} のメンテナンスは見つかりません。',
			'exceptions.noStatusMaintenantFound.tenant' => 'メンテナンスが見つかりません！ここに表示するにはメンテナンスリクエストを作成できます。',
			'exceptions.noDepositFound' => '敷金が見つかりません！\n利用可能になったときに敷金を確認できます',
			'exceptions.noRentPaymentFound' => '賃料の支払いが見つかりません！\n利用可能になったときに賃料の支払いを確認できます',
			'exceptions.transactionSummaryApiException' => '取引概要の取得に失敗しました。',
			'exceptions.noWithdrawRequestFound' => 'リクエストが見つかりません！\nここに表示するには出金リクエストを作成してみてください。',
			'exceptions.withdrawRequestNotApproved' => 'この出金リクエストは承認されていません！',
			'exceptions.nonZeroError' => 'ゼロより大きい有効な金額を入力してください。',
			'exceptions.minAmountError' => ({required String minValue}) => '金額は ${minValue} 以上である必要があります。',
			'exceptions.maxAmountError' => ({required String maxValue}) => '金額は ${maxValue} を超えてはいけません。',
			'exceptions.selectPaymentMethodHint' => '最初に支払い方法を選択してください。',
			'exceptions.noStatusRefundReqFound.landlord' => ({required Object status}) => '${status} の返金リクエストは見つかりません！\n利用可能になったときにここに返金リクエストを確認できます。',
			'exceptions.noStatusRefundReqFound.tenant' => '返金リクエストが見つかりません！ここに表示するには返金リクエストを作成できます。',
			'exceptions.refundRequestHint.inTenantList' => '賃借人がお金を取り戻したときに返金を承認します',
			'exceptions.refundRequestHint.tenantReqSuccess' => '返金リクエストを審査し、24時間以内に承認します。',
			'exceptions.oneToTenRequiredField' => ({required String value}) => '${value} の数を選択してください',
			'exceptions.invalidDateRange' => '無効な日付範囲。',
			'exceptions.valueMustBeGreaterThanZero' => ({required String value}) => '${value} はゼロより大きくする必要があります。',
			'exceptions.editProperty.rentalChange' => '賃貸物件が変更されています。次月の賃料支払いにのみ有効 (効果的) である必要があります。',
			'exceptions.editProperty.deleteOnRent' => 'あなたの物件はすでに賃借人に賃貸されています。最初に賃借人を削除するまで削除できません',
			'exceptions.editProperty.alreayRented' => 'この物件はすでに賃貸されています。後でもう一度お試しください。\nまたは、詳細について賃貸人に連絡することができます。',
			'exceptions.rentInvitation.landlordNoRentInvitation' => '賃貸招待が見つかりません！\nここに表示するには賃貸招待を作成してみてください。',
			'exceptions.rentInvitation.tenantNoRentInvitation' => '賃貸招待が見つかりません！\n利用可能になったときにここに賃貸招待を確認できます。',
			'exceptions.notenantFoundList' => '賃借人がいません！\nここに表示するには賃借人を追加してみてください。',
			'exceptions.noFeaturesProvided' => '特徴が提供されていません。',
			'exceptions.noNotificationFound' => '通知はありません。\n利用可能になったときにここに通知を確認できます。',
			'exceptions.noFacilitiesFound' => '設備が見つかりません。',
			'exceptions.noAmenitiesFound' => 'アメニティが見つかりません！',
			'exceptions.noLaborFound' => '作業員が見つかりません\n後でもう一度お試しください。',
			'exceptions.areYouSureYouWantToRemoveThisUnit' => 'このユニットを削除してもよろしいですか？',
			'prompt.logout.title' => _root.common.logout,
			'prompt.logout.message' => 'ログアウトしてもよろしいですか？',
			'prompt.application.rejectTitle' => 'この申請を却下する理由は何ですか？',
			'prompt.application.applicationSent.successfully' => '申請が正常に送信されました！',
			'prompt.application.applicationSent.sucessDescription' => 'この申請はあなたの申請リストで確認できます',
			'prompt.labor.delete.title' => '作業員を削除しますか？',
			'prompt.labor.delete.description' => 'この作業員を削除してもよろしいですか？',
			'prompt.maintenanceRequest.rejectTitle' => 'このリクエストが却下される理由は何ですか？',
			'prompt.maintenanceRequest.processTitle' => 'このメンテナンスリクエストを処理してもよろしいですか？',
			'prompt.maintenanceRequest.completeTitle' => '作業は完了しましたか？',
			'prompt.withdrawMethod.deleteTitle' => '出金方法を削除しますか？',
			'prompt.withdrawMethod.deleteDescription' => 'この出金方法を削除してもよろしいですか？',
			'prompt.unsavedChanges.title' => '戻ってもよろしいですか？',
			'prompt.unsavedChanges.message' => '変更されたフィールドは保存されません！',
			'prompt.property.delete.title' => '物件を削除しますか？',
			'prompt.property.delete.message' => 'この物件を削除してもよろしいですか？',
			'prompt.rentInvitation.landlordApprove.title' => 'この賃貸借契約を承認してもよろしいですか？',
			'prompt.rentInvitation.landlordApprove.description' => '賃借人が署名した契約書を確認したことを確認してください。',
			'prompt.rentInvitation.tenantAccept.title' => 'この招待を承諾してもよろしいですか？',
			'prompt.rentInvitation.tenantAccept.description' => '契約書PDFファイルをダウンロードしたことを確認してください！',
			'prompt.sessionExpired.title' => 'セッションの有効期限が切れました',
			'prompt.sessionExpired.message' => 'セッションの有効期限が切れました。再度サインインしてください',
			'prompt.sessionExpired.action' => 'サインイン',
			'prompt.noInternet.title' => 'インターネット接続なし',
			'prompt.noInternet.message' => 'Wi-Fiまたはモバイルネットワーク接続を確認して、もう一度お試しください',
			'prompt.noInternet.action' => '再試行',
			'prompt.permissionHandler.title' => '権限が必要です！',
			'prompt.permissionHandler.message' => 'アプリの設定で権限を付与する必要があります。今すぐ設定を開きますか？',
			'prompt.imagePicker.title' => 'オプションを選択',
			'prompt.imagePicker.gallery' => 'ギャラリー',
			'prompt.imagePicker.camera' => 'カメラ',
			'prompt.verificationDialog.title' => 'メールアドレスを確認',
			'prompt.verificationDialog.message' => '確認コードのメールを送信しました',
			'prompt.verificationDialog.messageWithEmail' => ({required String? email}) => '${_root.prompt.verificationDialog.message} を ${email} に',
			'prompt.notification.clearTitle' => '通知をクリアしますか？',
			'prompt.notification.clearMessage' => 'すべての通知をクリアしてもよろしいですか？',
			'prompt.genericDeletePrompt.title' => ({required String item}) => 'この ${item} を削除しますか',
			'prompt.subscriptionModal.title' => 'サブスクリプションの有効期限が切れました！',
			'prompt.subscriptionModal.message' => '続行するには購読してください。',
			'form.fullName.label' => _root.common.fullName,
			'form.fullName.hint' => '${_root.common.fullName} を入力',
			'form.fullName.errors.required' => 'あなたの ${_root.common.fullName} を入力してください',
			'form.email.label' => _root.common.email,
			'form.email.hint' => 'あなたの ${_root.common.email} を入力',
			'form.email.errors.required' => 'あなたの ${_root.common.email} アドレスを入力してください',
			'form.email.errors.invalid' => '⦸ 無効なメールアドレスです。もう一度お試しください',
			'form.password.label' => _root.common.password,
			'form.password.hint' => '* * * * * * * *',
			'form.password.errors.required' => 'あなたの ${_root.common.password} を入力してください',
			'form.password.errors.minLength' => ({required Object count}) => 'パスワードは ${count} 文字以上である必要があります！',
			'form.confirmPassword.label' => '確認 ${_root.common.password}',
			'form.confirmPassword.hint' => '* * * * * * * *',
			'form.confirmPassword.errors.required' => 'あなたの ${_root.common.password} を入力してください',
			'form.confirmPassword.errors.notMatched' => '確認パスワードが一致しません！',
			'form.mobileNumber.label' => _root.common.mobileNumber,
			'form.mobileNumber.hint' => '(+60) 555-0123',
			'form.mobileNumber.errors.required' => 'あなたの ${_root.common.mobileNumber} を入力してください',
			'form.address1.label' => '${_root.common.address} 1',
			'form.address1.hint' => '番地と通り名',
			'form.address1.errors.required' => 'あなたの ${_root.form.address1.label} を入力してください',
			'form.address2.label' => '${_root.common.address} 2',
			'form.address2.hint' => 'アパート、スイート、ユニットなど',
			'form.address2.errors.required' => 'あなたの ${_root.form.address2.label} を入力してください',
			'form.postalCode.label' => _root.common.postalCode,
			'form.postalCode.hint' => '${_root.common.postalCode} を入力',
			'form.postalCode.errors.required' => 'あなたの ${_root.common.postalCode} を入力してください',
			'form.city.label' => _root.common.city,
			'form.city.hint' => '${_root.common.city} 名を入力。',
			'form.city.errors.required' => 'あなたの ${_root.common.city} 名を入力してください。',
			'form.state.label' => _root.common.state,
			'form.state.hint' => '${_root.common.state} 名を入力。',
			'form.state.errors.required' => 'あなたの ${_root.common.state} 名を入力してください。',
			'form.country.label' => _root.common.country,
			'form.country.hint' => '${_root.common.country} を選択。',
			'form.country.errors.required' => 'あなたの ${_root.common.country} を選択してください',
			'form.otp.errors.required' => 'OTPを入力してください。',
			'form.otp.errors.invalid' => '正しいOTPを入力してください。',
			'form.title.label' => 'タイトル',
			'form.title.hint' => 'タイトルを入力',
			'form.title.errors.required' => 'タイトルを入力してください',
			'form.date.label' => ({required String label}) => '${label}',
			'form.date.hint' => ({required String label}) => '${_root.form.date.label(label: label)} を選択',
			'form.date.errors.required' => ({required String label}) => '${_root.form.date.label(label: label)} を選択してください',
			'form.reason.label' => '理由',
			'form.reason.hint' => '理由を入力',
			'form.reason.errors.required' => '理由を入力してください',
			'form.withdrawMethod.label' => _root.common.withdrawMethod,
			'form.withdrawMethod.hint' => '${_root.common.withdrawMethod} を選択',
			'form.withdrawMethod.errors.required' => '${_root.common.withdrawMethod} を選択してください',
			'form.fileField.label' => ({required String label}) => '${label}',
			'form.fileField.hint' => ({required String label}) => '${label} をアップロード',
			'form.fileField.errors.required' => ({required String label}) => '${label} を選択してください',
			'form.note.label' => ({required String note}) => '${note}',
			'form.note.hint' => ({required String note}) => '${_root.form.note.label(note: note)} を入力',
			'form.note.errors.required' => ({required String note}) => '${_root.form.note.label(note: note)} を入力してください',
			'form.gender.label' => _root.common.gender,
			'form.gender.hint' => '${_root.common.gender} を選択',
			'form.gender.errors.required' => '${_root.common.gender} を選択してください',
			'form.anyField.label' => ({required String label}) => '${label}',
			'form.anyField.hint' => ({required String label}) => '${_root.form.anyField.label(label: label)} を入力',
			'form.anyField.errors.required' => ({required String label}) => '${_root.form.anyField.label(label: label)} を入力してください',
			'form.anyField.errors.invalid' => ({required String label}) => '有効な ${_root.form.anyField.label(label: label)} を入力してください',
			'form.anyDropdown.label' => ({required String label}) => '${label}',
			'form.anyDropdown.hint' => ({required String label}) => '${_root.form.anyDropdown.label(label: label)} を選択',
			'form.anyDropdown.errors.required' => ({required String label}) => '${_root.form.anyDropdown.label(label: label)} を選択してください',
			'form.anyDropdown.errors.invalid' => ({required String label}) => '有効な ${_root.form.anyDropdown.label(label: label)} を選択してください',
			'action.next' => '次へ',
			'action.getStarted' => '始める',
			'action.skip' => 'スキップ',
			'action.select' => '選択',
			'action.save' => '保存',
			'action.signIn' => 'サインイン',
			'action.signUp' => 'サインアップ',
			'action.kContinue' => '続行',
			'action.clearAll' => 'すべてクリア',
			'action.cancelRenting' => _root.common.cancelRenting,
			'action.send' => '送信',
			'action.pay' => '支払う',
			'action.remove' => '削除',
			'action.goBack' => '戻る',
			'action.buyNow' => '今すぐ購入',
			_ => null,
		} ?? switch (path) {
			'action.no' => 'いいえ',
			'action.open' => '開く',
			'action.addProperty' => '物件を追加',
			'action.process' => '処理',
			'action.approve' => '承認',
			'action.reject' => '却下',
			'action.viewRent' => '賃貸を表示',
			'action.openNavigationMenu' => 'ナビゲーションメニューを開く',
			'action.seeAll' => 'すべて見る',
			'action.update' => '更新',
			'action.printTransaction' => '取引を印刷',
			'action.payoutRequest' => '支払いリクエスト',
			'action.addNew' => '+ 新規追加',
			'action.sendRequest' => 'リクエストを送信',
			'action.print' => '印刷',
			'action.requestForRefund' => '返金をリクエスト',
			'action.previous' => '前へ',
			'action.delete' => '削除',
			'action.applyProperty' => '物件を申請',
			'action.viewApplication' => '申請を表示',
			'action.inviteTenant' => '賃借人を招待',
			'action.inviteRent' => '賃貸を招待',
			'action.cancel' => 'キャンセル',
			'action.accept' => '承諾',
			'action.submit' => '提出',
			'action.yes' => 'はい',
			'action.okay' => 'OK',
			'action.confirm' => '確認',
			'action.apply' => '適用',
			'action.reset' => 'リセット',
			'action.retry' => '再試行',
			'action.viewAll' => 'すべて表示',
			'action.addMore' => 'さらに追加',
			'action.done' => '完了',
			'pages.language.appbarTitle' => '${_root.action.select} ${_root.common.language}',
			'pages.onboard.onboardData.data1.title' => 'あなたの物件を見つける',
			'pages.onboard.onboardData.data1.description' => 'お部屋、アパート、一戸建てなど、あなたの生活に合った場所を簡単に見つけられるようにしました。',
			'pages.onboard.onboardData.data2.title' => '街中のアパート',
			'pages.onboard.onboardData.data2.description' => '完璧な物件がなくなる前にすぐに見つけ、時間を節約することで、新しい家を楽しんだり、無料で自分の物件を掲載したりできます。',
			'pages.onboard.onboardData.data3.title' => 'あなたの快適な家',
			'pages.onboard.onboardData.data3.description' => '住む場所を探しているなら、弊社の賃貸住宅をご覧ください。全国各地から選べる幅広い一戸建てをご用意しています。',
			'pages.signIn.title' => 'おかえりなさい',
			'pages.signIn.subtitle' => '今すぐサインインして、素晴らしい旅を始めましょう。',
			'pages.signIn.extra.rememberMe' => 'ログイン情報を記憶',
			'pages.signIn.extra.signUpNavigator' => ({required InlineSpanBuilder getStarted}) => TextSpan(children: [ const TextSpan(text: 'アカウントをお持ちではありませんか？ '), getStarted(_root.action.getStarted), ]), 
			'pages.signIn.extra.forgotPassword' => '${_root.common.forgotPassword}?',
			'pages.forgotPassword.title' => 'パスワードを忘れた場合',
			'pages.forgotPassword.subtitle' => 'パスワードを回復するためにメールアドレスを入力してください。',
			'pages.otpVerification.title' => '認証',
			'pages.otpVerification.subtitle' => ({required String email}) => '6桁のPINがあなたのメールアドレスに送信されました。 ${email}',
			'pages.otpVerification.extra.codeResend.codeSendIn' => ({required Object minutes, required Object seconds}) => 'コード送信まで ${minutes}:${seconds}',
			'pages.otpVerification.extra.codeResend.resendCode' => ({required InlineSpanBuilder resendCode}) => TextSpan(children: [ const TextSpan(text: ' '), resendCode('コードを再送信'), const TextSpan(text: ' '), ]), 
			'pages.resetPassword.title' => 'パスワードをリセット',
			'pages.resetPassword.subtitle' => 'アカウントを復旧してログインするためにパスワードをリセットしてください',
			'pages.resetPassword.extra.dialog.title' => '変更が完了しました！',
			'pages.resetPassword.extra.dialog.subtitle' => '新しいパスワードでサインインしてください。\n サインインにリダイレクトしています...',
			'pages.signUp.title' => 'アカウントを作成',
			'pages.signUp.subtitle' => '今すぐサインアップして、素晴らしい旅を始めましょう',
			'pages.signUp.extra.signInNavigator' => ({required InlineSpanBuilder signIn}) => TextSpan(children: [ const TextSpan(text: 'アカウントをお持ちですか？ '), signIn(_root.action.signIn), ]), 
			'pages.welcome.title' => 'あなたは誰ですか？',
			'pages.welcome.subtitle' => '以下のオプションを選択してください。',
			'pages.welcome.extra.landlordTag' => '自分の物件を管理する',
			'pages.welcome.extra.tenantTag' => '賃貸アカウントにログインする',
			'pages.aboutUs.appbarTitle' => _root.common.aboutUs,
			'pages.termsAndConditions.appbarTitle' => _root.common.termsAndConditions,
			'pages.notificationList.appbarTitle' => '通知',
			'pages.contactUs.appbarTitle' => _root.common.contactUs,
			'pages.contactUs.extra.messageHint' => 'メッセージ...',
			'pages.cancelRenting.appbarTitle' => _root.common.cancelRenting,
			'pages.cancelRenting.title' => 'なぜ ${_root.common.cancelRenting} しますか？',
			'pages.cancelRenting.form.reason.hint' => '理由を記入',
			'pages.cancelRenting.form.reason.errors.required' => '賃貸キャンセル理由を入力してください',
			'pages.invoiceDetails.appbarTitle' => _root.common.viewDetails,
			'pages.offlinePayment.appbarTitle' => 'オフライン支払い',
			'pages.offlinePayment.form.paymentNote.label' => '支払いメモ (${_root.common.optional})',
			'pages.offlinePayment.form.paymentNote.hint' => 'テキストを入力...',
			'pages.offlinePayment.extra.payAmount' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: '支払い金額: '), amount, ]), 
			'pages.offlinePayment.extra.accountHolderName' => '口座名義',
			'pages.offlinePayment.extra.accountNumber' => '口座番号',
			'pages.offlinePayment.extra.swiftCode' => 'SWIFTコード',
			'pages.offlinePayment.extra.branch' => '支店',
			'pages.offlinePayment.extra.fileTypeHint' => ({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [ const TextSpan(text: 'ファイル形式は '), fileType('JPG, PNG,PDF'), const TextSpan(text: ' または '), fileType('DOC'), const TextSpan(text: ' のみを選択してください。ファイルサイズは '), fileSize('2000 KB'), const TextSpan(text: ' まで'), ]), 
			'pages.paymentStatus.success.actionButton' => '請求書を見る',
			'pages.paymentStatus.success.title' => _root.common.thankYou,
			'pages.paymentStatus.success.description' => 'お支払いを審査し、24時間以内に承認します。',
			'pages.paymentStatus.fail.actionButton' => '再試行',
			'pages.paymentStatus.fail.title' => 'おっと！支払いに失敗しました',
			'pages.paymentStatus.fail.description' => '技術的なエラーにより、取引が失敗しました。',
			'pages.propertyDetails.extra.landlord' => ({required InlineSpan landlordName}) => TextSpan(children: [ TextSpan(text: '${_root.common.landlord}: '), landlordName, ]), 
			'pages.propertyDetails.extra.ratingReviews' => ({required InlineSpan rating, required InlineSpanBuilder reviews}) => TextSpan(children: [ rating, const TextSpan(text: ' '), reviews(_root.common.reviews), ]), 
			'pages.propertyDetails.extra.features' => ({required InlineSpanBuilder fa}) => TextSpan(children: [ const TextSpan(text: '特徴 '), fa('(設備とアメニティ)'), ]), 
			'pages.propertyDetails.extra.selectRentalPeriod' => '賃貸期間を選択',
			'pages.propertyDetails.extra.writeAReview' => '+ レビューを書く',
			'pages.search.appbarTitle' => '検索',
			'pages.search.extra.hint' => '区画、マンション、部屋を検索...',
			'pages.search.extra.noRecentSearch' => '最近の検索履歴はありません。',
			'pages.subscriptionPlan.appbarTitle' => 'プランを選択',
			'pages.subscriptionPlan.extra.subscriptionPaymentSuccess' => 'サブスクリプションの支払いが完了しました。\n購読した機能にアクセスできるようになりました。',
			'pages.landlordMaintenanceReport.totalMaintenanceCost' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: '総メンテナンス費用: '), amount, ]), 
			'pages.landlordMaintenanceReport.maintenancePending' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}',
			'pages.landlordMaintenanceReport.maintenanceProcessing' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}',
			'pages.landlordMaintenanceReport.maintenanceCompleted' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}',
			'pages.landlordMaintenanceReport.maintenanceRejected' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}',
			'enums.propertyStatus.allProperty' => 'すべての物件',
			'enums.propertyStatus.pending' => '保留中',
			'enums.propertyStatus.active' => 'アクティブ',
			'enums.propertyStatus.inactive' => '非アクティブ',
			'enums.propertyStatus.rejected' => '却下済み',
			'enums.propertyType.rent' => '賃貸',
			'enums.propertyType.sale' => '売買',
			'enums.propertyCategory.apartment' => 'アパート',
			'enums.propertyCategory.house' => '一戸建て',
			'enums.propertyCategory.commercial' => '商業用',
			'enums.propertyCategory.land' => '土地',
			'enums.propertyCategory.room' => '部屋',
			'enums.propertyCategory.unitOrFlat' => 'ユニット / フラット',
			'enums.propertyCategory.bungalow' => 'バンガロー',
			'enums.propertyCategory.plot' => '区画',
			'enums.applicationStatus.all' => 'すべて',
			'enums.applicationStatus.pending' => '保留中',
			'enums.applicationStatus.processing' => '処理中',
			'enums.applicationStatus.approved' => '承認済み',
			'enums.applicationStatus.rejected' => '却下済み',
			'enums.myRentStatus.pending' => '保留中',
			'enums.myRentStatus.processing' => '処理中',
			'enums.myRentStatus.active' => 'アクティブ',
			'enums.myRentStatus.expired' => '期限切れ',
			'enums.myRentStatus.cancelled' => 'キャンセル済み',
			'enums.maintenanceStatus.pending' => '保留中',
			'enums.maintenanceStatus.processing' => '処理中',
			'enums.maintenanceStatus.rejected' => '却下済み',
			'enums.maintenanceStatus.completed' => '完了',
			'enums.tenantProfileType.privateIndividual' => '個人 (個人)',
			'enums.tenantProfileType.company' => '会社',
			'enums.tenantType.newTenant' => '新規賃借人',
			'enums.tenantType.activeTenant' => '現賃借人',
			'enums.tenantType.expiredTenant' => '期限切れの賃借人',
			'enums.paymentStatus.all' => 'すべて',
			'enums.paymentStatus.pending' => '保留中',
			'enums.paymentStatus.paid' => '支払い済み',
			'enums.paymentStatus.unpaid' => '未払い',
			'enums.paymentStatus.rejected' => '却下済み',
			'enums.paymentStatus.refund' => '返金',
			'enums.paymentOptions.onlinePayment' => 'オンライン支払い',
			'enums.paymentOptions.offlinePayment' => 'オフライン支払い',
			'enums.paymentType.securityDeposit' => '敷金',
			'enums.paymentType.rentPayment' => '賃料の支払い',
			'enums.paymentType.subscription' => 'サブスクリプション',
			'enums.gender.male' => '男性',
			'enums.gender.female' => '女性',
			'enums.gender.other' => 'その他',
			'enums.ecRelation.wife' => '妻',
			'enums.ecRelation.parent' => '親',
			'enums.ecRelation.friend' => '友人',
			'enums.ecRelation.brother' => '兄弟',
			'enums.ecRelation.sister' => '姉妹',
			'enums.ecRelation.child' => '子供',
			'enums.vehicleType.car' => '車',
			'enums.vehicleType.motorcycles' => 'バイク',
			'enums.vehicleType.lorry' => 'トラック',
			'enums.sortBy.lowToHigh' => '低から高',
			'enums.sortBy.highToLow' => '高から低',
			'enums.residentialType.flat' => 'フラット',
			'enums.residentialType.apartment' => 'アパート',
			'enums.residentialType.condominium' => 'コンドミニアム',
			'enums.residentialType.serviceResidence' => 'サービスレジデンス',
			'enums.residentialType.studio' => 'スタジオ',
			'enums.residentialType.duplex' => 'デュプレックス',
			'enums.residentialType.townhouseCondo' => 'タウンハウスコンド',
			'enums.residentialType.condo' => 'コンド / サービスレジデンス / ペントハウス',
			'enums.residentialType.house' => '一戸建て',
			'enums.residentialType.shoplot' => '店舗区画',
			'enums.residentialType.sharing' => '一戸建て / フラットの共有',
			'enums.residentialType.others' => 'その他',
			'enums.floorRange.high' => '高層',
			'enums.floorRange.medium' => '中層',
			'enums.floorRange.low' => '低層',
			'enums.furnishings.fullyFurnished' => '家具完備',
			'enums.furnishings.partiallyFurnished' => '一部家具付き',
			'enums.furnishings.notFurnished' => '家具なし',
			'enums.commercialPropertyType.officeSpace' => 'オフィススペース',
			'enums.commercialPropertyType.retailSpace' => '小売スペース',
			'enums.commercialPropertyType.shopLot' => '店舗区画',
			'enums.commercialPropertyType.warehouseFactory' => '倉庫 / 工場',
			'enums.commercialPropertyType.hotelResort' => 'ホテル / リゾート',
			'enums.commercialPropertyType.sofo' => 'SOHO (スモールオフィス / ホームオフィス)',
			'enums.commercialPropertyType.soho' => 'SOHO (スモールオフィス / ホームオフィス)',
			'enums.commercialPropertyType.sovo' => 'SOVO (スモールオフィス / バーチャルオフィス)',
			'enums.commercialPropertyType.others' => 'その他',
			'enums.landPropertyType.residential' => '居住用',
			'enums.landPropertyType.industrial' => '工業用',
			'enums.landPropertyType.agricultural' => '農業用',
			'enums.landPropertyType.commercial' => '商業用',
			'enums.landPropertyType.mixedDevelopment' => '複合開発',
			'enums.landPropertyType.others' => 'その他',
			'enums.minimumRentalPeriod.sixMonths' => '6ヶ月',
			'enums.minimumRentalPeriod.oneYear' => '1年',
			'enums.minimumRentalPeriod.oneAndHalfYears' => '1.5年',
			'enums.minimumRentalPeriod.twoYears' => '2年',
			'enums.minimumRentalPeriod.twoAndHalfYears' => '2.5年',
			'enums.dropdownDateFilter.daily' => '日次',
			'enums.dropdownDateFilter.weekly' => '週次',
			'enums.dropdownDateFilter.monthly' => '月次',
			'enums.dropdownDateFilter.yearly' => '年次',
			'enums.dropdownDateFilter.custom' => 'カスタム',
			'enums.bungalowType.modern' => 'モダン',
			'enums.bungalowType.cottage' => 'コテージ',
			'enums.bungalowType.luxury' => 'ラグジュアリー',
			'enums.bungalowType.ecoSmart' => 'エコ / スマート',
			'enums.bungalowType.beachSide' => 'ビーチサイド',
			'enums.bungalowType.others' => 'その他',
			_ => null,
		};
	}
}
