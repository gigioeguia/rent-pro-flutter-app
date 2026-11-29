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
class TranslationsId with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsId({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.id,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <id>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key);

	late final TranslationsId _root = this; // ignore: unused_field

	@override 
	TranslationsId $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsId(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$id common = _Translations$common$id._(_root);
	@override late final _Translations$exceptions$id exceptions = _Translations$exceptions$id._(_root);
	@override late final _Translations$prompt$id prompt = _Translations$prompt$id._(_root);
	@override late final _Translations$form$id form = _Translations$form$id._(_root);
	@override late final _Translations$action$id action = _Translations$action$id._(_root);
	@override late final _Translations$pages$id pages = _Translations$pages$id._(_root);
	@override late final _Translations$enums$id enums = _Translations$enums$id._(_root);
}

// Path: common
class _Translations$common$id implements Translations$common$en {
	_Translations$common$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get profile => 'Profil';
	@override String get language => 'Bahasa';
	@override String get subscriptionPlan => 'Paket Langganan';
	@override String get contactUs => 'Hubungi Kami';
	@override String get termsAndConditions => 'Syarat & Ketentuan';
	@override String get aboutUs => 'Tentang Kami';
	@override String get logout => 'Keluar';
	@override String get editProfile => 'Edit Profil';
	@override String get fullName => 'Nama Lengkap';
	@override String get email => 'Email';
	@override String get mobileNumber => 'Nomor Ponsel';
	@override String get address => 'Alamat';
	@override String get postalCode => 'Kode Pos';
	@override String get city => 'Kota';
	@override String get country => 'Negara';
	@override String get state => 'Provinsi';
	@override String get password => 'Kata Sandi';
	@override String get forgotPassword => 'Lupa kata sandi';
	@override String get tenant => 'Penyewa';
	@override String get landlord => 'Pemilik';
	@override String get cancelRenting => 'Batalkan Sewa';
	@override String get startDate => 'Tanggal Mulai';
	@override String get endDate => 'Tanggal Berakhir';
	@override String get fromDate => 'Dari Tanggal';
	@override String get toDate => 'Sampai Tanggal';
	@override String get online => 'Online';
	@override String get bankList => 'Daftar Bank';
	@override String get withdrawMethod => 'Metode Penarikan';
	@override String get uploadPaymentReceipt => 'Unggah Bukti Pembayaran';
	@override TextSpan offlinePaymentNote({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [
		const TextSpan(text: 'Catatan: '),
		note('Pembayaran memerlukan persetujuan manual dari admin dalam'),
		const TextSpan(text: ' '),
		duraion('24~48 jam.'),
	]);
	@override String get reviews => 'Ulasan';
	@override String get description => 'Deskripsi';
	@override String get about => 'Tentang';
	@override String get propertyTypes => 'Jenis Properti';
	@override String get features => 'Fitur';
	@override String get floorPlans => 'Denah Lantai';
	@override String get buildingDetails => 'Detail Bangunan';
	@override String get buildingName => 'Nama Bangunan';
	@override String get propertyAddress => 'Alamat Properti';
	@override String get completionYear => 'Tahun Selesai';
	@override String get lotNumber => 'Nomor Lot';
	@override String get residentialType => 'Jenis Hunian';
	@override String get furnishings => 'Perabotan';
	@override String get floorRange => 'Kisaran Lantai';
	@override String get bedrooms => 'Kamar Tidur';
	@override String get bathrooms => 'Kamar Mandi';
	@override String get propertySize => 'Ukuran Properti';
	@override String get rentalPeriod => 'Periode Sewa';
	@override String get securityDeposit => 'Uang Jaminan';
	@override String get utilityBill => 'Tagihan Utilitas';
	@override String get facilities => 'Fasilitas';
	@override String get amenities => 'Aksesori';
	@override String get expiringReason => 'Alasan Kedaluwarsa';
	@override String get tenantDetails => 'Detail Penyewa';
	@override String get typeOfTenant => 'Jenis Penyewa';
	@override String get tenantName => 'Nama Penyewa';
	@override String get nidPassport => 'KTP/Paspor';
	@override String get nidPassportId => 'ID ${_root.common.nidPassport}';
	@override String get tenantId => 'ID Penyewa';
	@override String get dateOfBirth => 'Tanggal Lahir';
	@override String get gender => 'Jenis Kelamin';
	@override String get nominee => 'Penerima Manfaat';
	@override String get name => 'Nama';
	@override String get optional => 'Opsional';
	@override String get nomineeName => '${_root.common.nominee} ${_root.common.name}';
	@override String get nomineeEmail => '${_root.common.nominee} ${_root.common.email}';
	@override late final _Translations$common$nomineeMobile$id nomineeMobile = _Translations$common$nomineeMobile$id._(_root);
	@override String get emergencyContact => 'Kontak Darurat';
	@override String get relation => 'Hubungan';
	@override String get relationWith => 'Hubungan Dengan';
	@override String get relationWithYou => 'Hubungan Dengan Anda';
	@override String get company => 'Perusahaan';
	@override String get companyName => 'Nama ${_root.common.company}';
	@override String get companySSMNo => 'No. SSM ${_root.common.company}';
	@override String get workplace => 'Tempat Kerja';
	@override String get officePhoneNo => 'Nomor Telepon Kantor';
	@override String get officeMobileNo => 'Nomor ${_root.common.mobileNumber} Kantor';
	@override String get vehicle => 'Kendaraan';
	@override late final _Translations$common$vehiclesInfo$id vehiclesInfo = _Translations$common$vehiclesInfo$id._(_root);
	@override String get vehiclesType => 'Jenis ${_root.common.vehicle}';
	@override late final _Translations$common$vehicleRegistrationNo$id vehicleRegistrationNo = _Translations$common$vehicleRegistrationNo$id._(_root);
	@override String get vehicleBrand => 'Merek ${_root.common.vehicle}';
	@override String get rentProperty => 'Sewa Properti';
	@override String get propertyDetails => 'Detail Properti';
	@override String get propertyId => 'ID Properti';
	@override String get propertyType => 'Jenis Properti';
	@override String get propertyName => 'Nama Properti';
	@override String get paymentDetails => 'Detail Pembayaran';
	@override String get monthlyRent => 'Sewa Bulanan';
	@override String get thisMonthPayment => 'Pembayaran Bulan Ini';
	@override String get totalPaidRent => 'Total Sewa Terbayar';
	@override String get dueRent => 'Sewa Tertunggak';
	@override String get rentStartDate => '${_root.common.startDate} Sewa';
	@override String get rentEndDate => '${_root.common.endDate} Sewa';
	@override String get status => 'Status';
	@override String get rentAgreementPdf => 'PDF Perjanjian Sewa';
	@override String get noFile => 'Tidak Ada Berkas';
	@override String get tenantImageOp => 'Gambar Penyewa ${_root.common.optional}';
	@override String get addNewVechicle => 'Tambah Kendaraan Baru';
	@override String get uploadNidPassport => 'Unggah KTP/Paspor';
	@override String get nidPassportUploadNote => 'Hanya berkas gambar yang diterima. Batas berkas hingga 2.5 MB.';
	@override String get search => 'Cari';
	@override String get sortBy => 'Urutkan Berdasarkan';
	@override String get subscription => 'Langganan';
	@override String get downloading => 'Mengunduh...';
	@override String get downloadSuccess => 'Berkas berhasil diunduh!';
	@override String get addPropertyBannerTitle => 'Ingin Menyewakan Properti Anda?';
	@override String get application => 'Aplikasi';
	@override String get tenantHasPaidDeposit => 'Penyewa telah membayar deposit.';
	@override String get askProcessingRentApplication => 'Apakah Anda yakin memproses permintaan sewa properti ini?';
	@override String get dateAndTime => 'Tanggal & Waktu';
	@override String get applicationDetails => 'Detail Aplikasi';
	@override String get depositStatus => 'Status Deposit';
	@override String get uploadRentAgreement => 'Unggah Perjanjian Sewa';
	@override String get uploadFilePDF => 'Unggah Berkas (PDF)';
	@override String get askSelectRentAgreement => 'Pilih berkas dokumen perjanjian.';
	@override String get landlordRentAgreementPDF => 'PDF Perjanjian Sewa Pemilik';
	@override String get tenantRentAgreementPDF => 'PDF Perjanjian Sewa Penyewa';
	@override TextSpan landlordApplicationApproveNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Catatan: '),
		note('Hanya setujui aplikasi setelah penyewa melakukan pembayaran deposit.'),
	]);
	@override String get reasonOfRejection => 'Alasan Penolakan';
	@override String get youveRejectedThisApplication => 'Anda telah menolak aplikasi ini';
	@override String get landlordDetails => 'Detail Pemilik';
	@override String get landlordName => 'Nama Pemilik';
	@override String get downloadRentAgreement => 'Unduh Perjanjian Sewa';
	@override TextSpan acceptTermsConditions({required InlineSpanBuilder toc}) => TextSpan(children: [
		const TextSpan(text: 'Setujui '),
		toc('Syarat & Ketentuan'),
	]);
	@override TextSpan tenantAgreementSignNote1({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Catatan: '),
		note('Silakan unduh dan baca perjanjian. Kirim perjanjian yang telah ditandatangani kepada pemilik melalui WhatsApp atau email.'),
	]);
	@override TextSpan tenantAgreementSignNote2({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Catatan: '),
		note('Pemilik menyetujui aplikasi, ketika penyewa membayar uang jaminan, utilitas, dan pembayaran sewa satu bulan di muka.'),
	]);
	@override TextSpan completeRentAgreementPdf({required InlineSpanBuilder complete}) => TextSpan(children: [
		const TextSpan(text: 'Perjanjian Sewa (PDF) '),
		complete('Perjanjian Lengkap'),
	]);
	@override TextSpan tenantApplicationDepositNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Catatan: '),
		note('Pemilik menyetujui aplikasi, ketika penyewa membayar uang jaminan, utilitas, dan pembayaran sewa satu bulan di muka.'),
	]);
	@override String get whatsapp => 'Whatsapp';
	@override String get applicationList => 'Daftar Aplikasi';
	@override String get viewDetails => 'Lihat Detail';
	@override String get searchHint => '${_root.common.search}...';
	@override String get home => 'Beranda';
	@override String get dashboard => 'Dasbor';
	@override String get tenants => 'Penyewa';
	@override String get maintenance => 'Perawatan';
	@override String get maintenanceList => 'Daftar Perawatan';
	@override String get maintenanceReport => 'Laporan Perawatan';
	@override String get labor => 'Tenaga Kerja';
	@override String get applications => 'Aplikasi';
	@override String get rentInvitation => 'Undangan Sewa';
	@override String get payment => 'Pembayaran';
	@override String get rentPayment => 'Pembayaran Sewa';
	@override String get depositUtilityPayment => 'Pembayaran Deposit & Utilitas';
	@override String get refundRequest => 'Permintaan Pengembalian Dana';
	@override String get withdrawRequest => 'Permintaan Penarikan';
	@override String get myProperty => 'Properti Saya';
	@override String get myRent => 'Sewa Saya';
	@override String get wishlist => 'Daftar Keinginan';
	@override String get properties => 'Properti';
	@override String get allProperties => 'Semua Properti';
	@override String get totalPropery => 'Total Properti';
	@override String get occupied => 'Terisi';
	@override String get vacant => 'Kosong';
	@override String get accounting => 'Akuntansi';
	@override String get totalIncome => 'Total Pendapatan';
	@override String get totalExpense => 'Total Pengeluaran';
	@override String get currentBalance => 'Saldo Saat Ini';
	@override String get totalWithdrawal => 'Total (Penarikan)';
	@override String get totalProperties => 'Total Properti';
	@override String get totalTenant => 'Total Penyewa';
	@override String get totalRentPaid => 'Total Sewa Terbayar';
	@override String get totalRentDue => 'Total Sewa Tertunggak';
	@override String get totalApplication => 'Total Aplikasi';
	@override String get pendingApplication => 'Aplikasi Tertunda';
	@override String get processingApplication => 'Aplikasi Diproses';
	@override String get approveApplication => 'Aplikasi Disetujui';
	@override String get rejectApplication => 'Aplikasi Ditolak';
	@override String get maintenanceCost => 'Biaya Perawatan';
	@override String get transactionSummary => 'Ringkasan Transaksi';
	@override String get maintenanceRequest => 'Permintaan Perawatan';
	@override String get notifications => 'Pemberitahuan';
	@override String get myProperties => 'Properti Saya';
	@override String get recommendationProperties => 'Properti Rekomendasi';
	@override String get laborList => 'Daftar Tenaga Kerja';
	@override String get addLabor => 'Tambah Tenaga Kerja';
	@override String get laborDetails => 'Detail Tenaga Kerja';
	@override String get laborSalary => 'Gaji Tenaga Kerja';
	@override String get editLabor => 'Edit Tenaga Kerja';
	@override String get addNewLabor => 'Tambah Tenaga Kerja Baru';
	@override String get enterAmount => 'Masukkan Jumlah';
	@override String get maintenanceDetails => 'Detail Perawatan';
	@override String get laborName => 'Nama Tenaga Kerja';
	@override String get comment => 'Komentar';
	@override String get image => 'Gambar';
	@override String get complete => 'Selesai';
	@override String get details => 'Detail';
	@override String get title => 'Judul';
	@override String get date => 'Tanggal';
	@override String get reason => 'Alasan';
	@override String get edit => 'Edit';
	@override String get property => 'Properti';
	@override String get completeYourProfile => 'Lengkapi Profil Anda';
	@override String get profileImage => 'Gambar Profil';
	@override String get imagePickHint => 'Hanya gambar JPEG & PNG dengan ukuran maks 120x120 piksel.';
	@override String get invoiceId => 'ID Faktur';
	@override String get depositAmount => 'Jumlah Deposit';
	@override String get landlordPhone => 'Telepon Pemilik';
	@override String get rentalAdvance => 'Sewa (Muka)';
	@override String get totalAmount => 'Total Jumlah';
	@override String get rentAmount => 'Jumlah Sewa';
	@override String get adminCharge => 'Biaya Admin';
	@override String get editAccount => 'Edit Akun';
	@override String get addNewAccount => 'Tambah Akun Baru';
	@override String get transactionId => 'ID Transaksi';
	@override String get transactionType => 'Jenis Transaksi';
	@override String get requestDate => 'Tanggal Permintaan';
	@override String get amount => 'Jumlah';
	@override String get fee => 'Biaya';
	@override String get paymentStatus => 'Status Pembayaran';
	@override String get generatedTime => 'Waktu Dibuat';
	@override TextSpan systemGeneratedReportHint({required InlineSpan appName}) => TextSpan(children: [
		const TextSpan(text: 'Ini adalah laporan yang dibuat oleh sistem dari '),
		appName,
	]);
	@override String get withdrawHistory => 'Riwayat Penarikan';
	@override String get history => 'Riwayat';
	@override String get withdrawAmount => 'Jumlah Penarikan';
	@override String get availableBalance => 'Saldo Tersedia';
	@override String get withdrawCharge => 'Biaya Penarikan';
	@override String get paymentMethod => 'Metode Pembayaran';
	@override String get requestSendSuccess => 'Permintaan berhasil dikirim!';
	@override String get paymentReceiptSubmitSuccess => 'Bukti pembayaran berhasil dikirimkan.';
	@override String get refundReason => 'Alasan Pengembalian Dana';
	@override String get note => 'Catatan';
	@override String get refundReceiveSuccess => 'Pengembalian dana berhasil diterima.';
	@override String get downloadPaymentReceipt => 'Unduh Bukti Pembayaran';
	@override String get invoice => 'Faktur';
	@override String get selectPropertyToSeeInvoice => 'Pilih properti untuk melihat nomor faktur...';
	@override String get bankAccName => 'Nama Akun Bank';
	@override String get bankName => 'Nama Bank';
	@override String get bankAccNum => 'Nomor Akun Bank';
	@override String get thankYou => 'Terima Kasih!';
	@override String get basicInfo => 'Informasi Dasar';
	@override String get descriptionPricing => 'Deskripsi & Harga';
	@override String get contact => 'Kontak';
	@override String get photos => 'Foto';
	@override String get successfullySubmitted => 'Berhasil dikirimkan!';
	@override String get editProperty => 'Edit Properti';
	@override String get addNewProperty => 'Tambah Properti Baru';
	@override String get propertyManageRequestSuccess => 'Iklan Anda telah dikirimkan untuk ditinjau.';
	@override String get postAnotherProperty => 'Posting Properti Lain';
	@override String get browseYourProperty => 'Jelajahi Properti Anda';
	@override TextSpan stepIndicator({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [
		const TextSpan(text: 'Langkah '),
		step,
		const TextSpan(text: ' dari '),
		totalSteps,
	]);
	@override String get whatWouldYouLikeToPost => 'Apa yang Ingin Anda Posting?';
	@override String get category => 'Kategori';
	@override String get invalidCategory => 'Kategori Tidak Valid';
	@override String get unitNumber => 'Nomor Unit';
	@override String get sqft => 'kaki persegi';
	@override String get propertySizeMustBeGreaterThan0 => 'Ukuran properti harus lebih besar dari nol';
	@override String get whatAreTheFacility => 'Apa saja fasilitasnya?';
	@override String get whatAreTheAmenity => 'Apa saja aksesoriya?';
	@override String get parkingLot => 'Tempat Parkir';
	@override String get houseType => 'Jenis Rumah';
	@override String get value => 'Nilai';
	@override String get unitLotSize => 'Ukuran Unit / Lot';
	@override String get landSize => 'Ukuran Tanah';
	@override String get acres => 'ekar';
	@override String get roomSize => 'Ukuran Kamar';
	@override String get askTenantPreference => 'Apa preferensi penyewa Anda?';
	@override String get couple => 'Pasangan';
	@override String describeTheProperty({required String propertyType}) => 'Jelaskan ${propertyType}';
	@override String get adTitle => 'Judul Iklan';
	@override String get minimumRentalPeriod => 'Periode Sewa Minimum';
	@override String get whatsappNumber => 'Nomor ${_root.common.whatsapp}';
	@override String get hideOrDisplayEmail => 'Sembunyikan atau tampilkan alamat email';
	@override String thankYouForPostingProperty({required String appName}) => 'Terima kasih telah memposting di ${appName}!';
	@override String get propertyList => 'Daftar Properti';
	@override String get newInviteRent => 'Undangan Sewa Baru';
	@override String get rentAgreement => 'Perjanjian Sewa';
	@override String get rentDetails => 'Detail Sewa';
	@override TextSpan landlordRentInvitationPendingNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Catatan: '),
		note('Mohon tunggu penyewa menerima undangan.'),
	]);
	@override String get rent => 'Sewa';
	@override String get editTenant => 'Edit Penyewa';
	@override String get addNewTenant => 'Tambah Penyewa Baru';
	@override String get shareInstallLink => 'Bagikan Tautan Instalasi';
	@override String get tenantList => 'Daftar Penyewa';
	@override String get editMaintenanceRequest => 'Edit Permintaan Perawatan';
	@override String get addNewMaintenance => 'Tambah Perawatan Baru';
	@override String get landlordId => 'ID Pemilik';
	@override TextSpan tenantAgrementUnderReviewNote({required InlineSpanBuilder note}) => TextSpan(children: [
		const TextSpan(text: 'Catatan '),
		note('Perjanjian Anda sedang ditinjau. Mohon tunggu sampai pemilik menyetujui sewa Anda.'),
	]);
	@override String get editReview => 'Edit Ulasan';
	@override String get writeAReview => 'Tulis ulasan';
	@override String get selectRating => 'Pilih Peringkat';
	@override String get enterYourOpinion => 'Masukkan Pendapat Anda';
	@override String get askToEnterReviewMsg => 'Masukkan pesan ulasan';
	@override String get pressBackAgainToExit => 'Tekan kembali lagi untuk keluar.';
	@override String get selectPaymentMethod => 'Pilih Metode Pembayaran';
	@override String get filter => 'Filter';
	@override String get perMonth => '/1 Bulan';
	@override String searchHintWithAppName({required String appName}) => 'Cari apa pun di ${appName}...';
	@override String get propertyInfo => 'Info Properti';
	@override String get units => 'Unit';
	@override String get depositPeriod => 'Periode Deposit';
	@override String get facilitiesList => 'Daftar Fasilitas';
	@override String get facility => 'Fasilitas';
	@override String get amenity => 'Aksesori';
	@override String get amenitiesList => 'Daftar Aksesori';
	@override String get addNewFacility => 'Tambah Fasilitas Baru';
	@override String get editFacility => 'Edit Fasilitas';
	@override String get facilityName => 'Nama Fasilitas';
	@override String get amenityName => 'Nama Aksesori';
	@override String get addNewAmenity => 'Tambah Aksesori Baru';
	@override String get editAmenity => 'Edit Aksesori';
	@override String get family => 'Keluarga';
	@override String get lateFee => 'Denda Keterlambatan';
	@override String get lateFeeAfterDays => '${_root.common.lateFee} Setelah (Hari)';
	@override String propertyPricing({required String propertyType}) => 'Harga ${propertyType}';
	@override String get thankYouSoMuchYouHaveJustPublishedYourProperty => 'Terima kasih banyak, Anda baru saja mempublikasikan properti Anda';
	@override String get titleAndDescription => 'Judul & Deskripsi';
	@override String get rentPricing => 'Harga Sewa';
	@override String get step => 'Langkah';
	@override String get of => 'DARI';
	@override String get pricing => 'Harga';
	@override String get sameRentForAllUnit => 'Sewa yang sama untuk semua unit';
	@override String get unit => 'unit';
	@override String get pleaseSelectAnUnitFirst => 'Pilih unit terlebih dahulu.';
	@override String get saleAmount => 'Jumlah Penjualan';
	@override String get selectCategory => 'Pilih Kategori';
	@override String get pleaseSelectACategory => 'Pilih kategori';
	@override String get pleaseEnterAdTitle => 'Masukkan judul iklan';
	@override String get addCoverPhoto => 'Tambah Foto Sampul';
	@override String get findAProperty => 'Temukan properti';
	@override String get categories => 'Kategori';
	@override String get recmmendedProperties => 'Properti yang Direkomendasikan';
	@override String get recentSearch => 'Pencarian Terbaru';
	@override String get pleaseEnterYourAccountNumber => 'Masukkan nomor akun Anda.';
	@override String get pleaseSelectALanguageToContinue => 'Pilih bahasa untuk melanjutkan.';
	@override String get subscribe => 'Berlangganan';
	@override String get noFacilitiesFound => 'Tidak ada fasilitas yang ditemukan!';
	@override String get invalidLaborDetailsPleaseTryAgain => 'Detail tenaga kerja tidak valid, coba lagi';
	@override String get maintenanceWork => 'Pekerjaan perawatan';
	@override String get selectLabor => 'Pilih Tenaga Kerja';
	@override String get enterMaintenanceCost => 'Masukkan biaya perawatan';
	@override String get pleaseEnterMaintenanceCost => 'Masukkan biaya perawatan';
	@override String get writeComment => 'Tulis komentar';
	@override String get maintenancePending => 'Perawatan Tertunda';
	@override String get yourEarnings => 'Penghasilan Anda';
	@override String get totalPaid => 'Total Terbayar';
	@override String get linkANewBankAccount => 'Hubungkan akun bank baru';
	@override String get payoutRequest => 'Permintaan Pembayaran';
}

// Path: exceptions
class _Translations$exceptions$id implements Translations$exceptions$en {
	_Translations$exceptions$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get somethingWentWrong => 'Terjadi kesalahan, coba lagi';
	@override String get noNidPassport => 'Tidak ada gambar KTP/Paspor yang diberikan.';
	@override String get noRentPropertyFound => 'Tidak ada properti sewa ditemukan untuk penyewa ini.';
	@override String get noPropertyFoundWithKeyWord => 'Tidak ada properti ditemukan!\nCoba dengan kata kunci berbeda';
	@override String get noSubscriptionFoundRefreshPage => 'Tidak ada paket langganan ditemukan!\nSegarkan halaman dan coba lagi.';
	@override String invalidApiDataRefreshPage({required String dataType}) => 'Info ${dataType} tidak valid! Segarkan halaman dan coba lagi.';
	@override String get invalidDownloadUrl => 'URL unduhan tidak valid!';
	@override String failedToSaveFile({required String error}) => 'Gagal menyimpan berkas! ${error}';
	@override String errorOpeningFile({required String error}) => 'Kesalahan saat membuka berkas! ${error}';
	@override String get noVehicleInfoProvided => 'Tidak ada informasi kendaraan yang diberikan.';
	@override String get yourApplicationRejected => 'Aplikasi Anda telah ditolak';
	@override late final _Translations$exceptions$noApplicationFoundHint$id noApplicationFoundHint = _Translations$exceptions$noApplicationFoundHint$id._(_root);
	@override late final _Translations$exceptions$noPropertyFoundHint$id noPropertyFoundHint = _Translations$exceptions$noPropertyFoundHint$id._(_root);
	@override String get noImageProvided => 'Tidak Ada Gambar Diberikan';
	@override late final _Translations$exceptions$noStatusMaintenantFound$id noStatusMaintenantFound = _Translations$exceptions$noStatusMaintenantFound$id._(_root);
	@override String get noDepositFound => 'Tidak ada uang jaminan ditemukan!\nAnda dapat melihat uang jaminan jika tersedia';
	@override String get noRentPaymentFound => 'Tidak ada pembayaran sewa ditemukan!\nAnda dapat melihat pembayaran sewa jika tersedia';
	@override String get transactionSummaryApiException => 'Gagal mendapatkan ringkasan transaksi.';
	@override String get noWithdrawRequestFound => 'Tidak ada permintaan ditemukan!\nCoba buat permintaan penarikan untuk melihatnya di sini.';
	@override String get withdrawRequestNotApproved => 'Permintaan penarikan ini belum disetujui!.';
	@override String get nonZeroError => 'Masukkan jumlah yang valid lebih besar dari nol.';
	@override String minAmountError({required String minValue}) => 'Jumlah harus minimal ${minValue}.';
	@override String maxAmountError({required String maxValue}) => 'Jumlah tidak boleh melebihi ${maxValue}.';
	@override String get selectPaymentMethodHint => 'Pilih metode pembayaran terlebih dahulu.';
	@override late final _Translations$exceptions$noStatusRefundReqFound$id noStatusRefundReqFound = _Translations$exceptions$noStatusRefundReqFound$id._(_root);
	@override late final _Translations$exceptions$refundRequestHint$id refundRequestHint = _Translations$exceptions$refundRequestHint$id._(_root);
	@override String oneToTenRequiredField({required String value}) => 'Pilih jumlah ${value}';
	@override String get invalidDateRange => 'Rentang tanggal tidak valid.';
	@override String valueMustBeGreaterThanZero({required String value}) => '${value} harus lebih besar dari nol.';
	@override late final _Translations$exceptions$editProperty$id editProperty = _Translations$exceptions$editProperty$id._(_root);
	@override late final _Translations$exceptions$rentInvitation$id rentInvitation = _Translations$exceptions$rentInvitation$id._(_root);
	@override String get notenantFoundList => 'Tidak ada penyewa!\nCoba tambahkan penyewa untuk dilihat di sini.';
	@override String get noFeaturesProvided => 'Tidak ada fitur yang diberikan.';
	@override String get noNotificationFound => 'Tidak ada pemberitahuan tersedia.\nAnda dapat melihat pemberitahuan Anda di sini jika tersedia.';
	@override String get noFacilitiesFound => 'Tidak ada fasilitas ditemukan.';
	@override String get noAmenitiesFound => 'Tidak ada aksesori ditemukan!';
	@override String get noLaborFound => 'Tidak ada tenaga kerja ditemukan\nCoba lagi nanti.';
	@override String get areYouSureYouWantToRemoveThisUnit => 'Apakah Anda yakin ingin menghapus unit ini?';
}

// Path: prompt
class _Translations$prompt$id implements Translations$prompt$en {
	_Translations$prompt$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$logout$id logout = _Translations$prompt$logout$id._(_root);
	@override late final _Translations$prompt$application$id application = _Translations$prompt$application$id._(_root);
	@override late final _Translations$prompt$labor$id labor = _Translations$prompt$labor$id._(_root);
	@override late final _Translations$prompt$maintenanceRequest$id maintenanceRequest = _Translations$prompt$maintenanceRequest$id._(_root);
	@override late final _Translations$prompt$withdrawMethod$id withdrawMethod = _Translations$prompt$withdrawMethod$id._(_root);
	@override late final _Translations$prompt$unsavedChanges$id unsavedChanges = _Translations$prompt$unsavedChanges$id._(_root);
	@override late final _Translations$prompt$property$id property = _Translations$prompt$property$id._(_root);
	@override late final _Translations$prompt$rentInvitation$id rentInvitation = _Translations$prompt$rentInvitation$id._(_root);
	@override late final _Translations$prompt$sessionExpired$id sessionExpired = _Translations$prompt$sessionExpired$id._(_root);
	@override late final _Translations$prompt$noInternet$id noInternet = _Translations$prompt$noInternet$id._(_root);
	@override late final _Translations$prompt$permissionHandler$id permissionHandler = _Translations$prompt$permissionHandler$id._(_root);
	@override late final _Translations$prompt$imagePicker$id imagePicker = _Translations$prompt$imagePicker$id._(_root);
	@override late final _Translations$prompt$verificationDialog$id verificationDialog = _Translations$prompt$verificationDialog$id._(_root);
	@override late final _Translations$prompt$notification$id notification = _Translations$prompt$notification$id._(_root);
	@override late final _Translations$prompt$genericDeletePrompt$id genericDeletePrompt = _Translations$prompt$genericDeletePrompt$id._(_root);
	@override late final _Translations$prompt$subscriptionModal$id subscriptionModal = _Translations$prompt$subscriptionModal$id._(_root);
}

// Path: form
class _Translations$form$id implements Translations$form$en {
	_Translations$form$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$fullName$id fullName = _Translations$form$fullName$id._(_root);
	@override late final _Translations$form$email$id email = _Translations$form$email$id._(_root);
	@override late final _Translations$form$password$id password = _Translations$form$password$id._(_root);
	@override late final _Translations$form$confirmPassword$id confirmPassword = _Translations$form$confirmPassword$id._(_root);
	@override late final _Translations$form$mobileNumber$id mobileNumber = _Translations$form$mobileNumber$id._(_root);
	@override late final _Translations$form$address1$id address1 = _Translations$form$address1$id._(_root);
	@override late final _Translations$form$address2$id address2 = _Translations$form$address2$id._(_root);
	@override late final _Translations$form$postalCode$id postalCode = _Translations$form$postalCode$id._(_root);
	@override late final _Translations$form$city$id city = _Translations$form$city$id._(_root);
	@override late final _Translations$form$state$id state = _Translations$form$state$id._(_root);
	@override late final _Translations$form$country$id country = _Translations$form$country$id._(_root);
	@override late final _Translations$form$otp$id otp = _Translations$form$otp$id._(_root);
	@override late final _Translations$form$title$id title = _Translations$form$title$id._(_root);
	@override late final _Translations$form$date$id date = _Translations$form$date$id._(_root);
	@override late final _Translations$form$reason$id reason = _Translations$form$reason$id._(_root);
	@override late final _Translations$form$withdrawMethod$id withdrawMethod = _Translations$form$withdrawMethod$id._(_root);
	@override late final _Translations$form$fileField$id fileField = _Translations$form$fileField$id._(_root);
	@override late final _Translations$form$note$id note = _Translations$form$note$id._(_root);
	@override late final _Translations$form$gender$id gender = _Translations$form$gender$id._(_root);
	@override late final _Translations$form$anyField$id anyField = _Translations$form$anyField$id._(_root);
	@override late final _Translations$form$anyDropdown$id anyDropdown = _Translations$form$anyDropdown$id._(_root);
}

// Path: action
class _Translations$action$id implements Translations$action$en {
	_Translations$action$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get next => 'Berikutnya';
	@override String get getStarted => 'Mulai';
	@override String get skip => 'Lewati';
	@override String get select => 'Pilih';
	@override String get save => 'Simpan';
	@override String get signIn => 'Masuk';
	@override String get signUp => 'Daftar';
	@override String get kContinue => 'Lanjutkan';
	@override String get clearAll => 'Bersihkan Semua';
	@override String get cancelRenting => _root.common.cancelRenting;
	@override String get send => 'Kirim';
	@override String get pay => 'Bayar';
	@override String get remove => 'Hapus';
	@override String get goBack => 'Kembali';
	@override String get buyNow => 'Beli Sekarang';
	@override String get no => 'Tidak';
	@override String get open => 'Buka';
	@override String get addProperty => 'Tambah Properti';
	@override String get process => 'Proses';
	@override String get approve => 'Setujui';
	@override String get reject => 'Tolak';
	@override String get viewRent => 'Lihat Sewa';
	@override String get openNavigationMenu => 'Buka menu navigasi';
	@override String get seeAll => 'Lihat Semua';
	@override String get update => 'Perbarui';
	@override String get printTransaction => 'Cetak Transaksi';
	@override String get payoutRequest => 'Permintaan Pembayaran';
	@override String get addNew => '+ Tambah Baru';
	@override String get sendRequest => 'Kirim Permintaan';
	@override String get print => 'Cetak';
	@override String get requestForRefund => 'Minta Pengembalian Dana';
	@override String get previous => 'Sebelumnya';
	@override String get delete => 'Hapus';
	@override String get applyProperty => 'Ajukan Properti';
	@override String get viewApplication => 'Lihat Aplikasi';
	@override String get inviteTenant => 'Undang Penyewa';
	@override String get inviteRent => 'Undang Sewa';
	@override String get cancel => 'Batal';
	@override String get accept => 'Terima';
	@override String get submit => 'Kirim';
	@override String get yes => 'Ya';
	@override String get okay => 'Oke';
	@override String get confirm => 'Konfirmasi';
	@override String get apply => 'Terapkan';
	@override String get reset => 'Setel Ulang';
	@override String get retry => 'Coba Lagi';
	@override String get viewAll => 'Lihat Semua';
	@override String get addMore => 'Tambah Lagi';
	@override String get done => 'Selesai';
}

// Path: pages
class _Translations$pages$id implements Translations$pages$en {
	_Translations$pages$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$language$id language = _Translations$pages$language$id._(_root);
	@override late final _Translations$pages$onboard$id onboard = _Translations$pages$onboard$id._(_root);
	@override late final _Translations$pages$signIn$id signIn = _Translations$pages$signIn$id._(_root);
	@override late final _Translations$pages$forgotPassword$id forgotPassword = _Translations$pages$forgotPassword$id._(_root);
	@override late final _Translations$pages$otpVerification$id otpVerification = _Translations$pages$otpVerification$id._(_root);
	@override late final _Translations$pages$resetPassword$id resetPassword = _Translations$pages$resetPassword$id._(_root);
	@override late final _Translations$pages$signUp$id signUp = _Translations$pages$signUp$id._(_root);
	@override late final _Translations$pages$welcome$id welcome = _Translations$pages$welcome$id._(_root);
	@override late final _Translations$pages$aboutUs$id aboutUs = _Translations$pages$aboutUs$id._(_root);
	@override late final _Translations$pages$termsAndConditions$id termsAndConditions = _Translations$pages$termsAndConditions$id._(_root);
	@override late final _Translations$pages$notificationList$id notificationList = _Translations$pages$notificationList$id._(_root);
	@override late final _Translations$pages$contactUs$id contactUs = _Translations$pages$contactUs$id._(_root);
	@override late final _Translations$pages$cancelRenting$id cancelRenting = _Translations$pages$cancelRenting$id._(_root);
	@override late final _Translations$pages$invoiceDetails$id invoiceDetails = _Translations$pages$invoiceDetails$id._(_root);
	@override late final _Translations$pages$offlinePayment$id offlinePayment = _Translations$pages$offlinePayment$id._(_root);
	@override late final _Translations$pages$paymentStatus$id paymentStatus = _Translations$pages$paymentStatus$id._(_root);
	@override late final _Translations$pages$propertyDetails$id propertyDetails = _Translations$pages$propertyDetails$id._(_root);
	@override late final _Translations$pages$search$id search = _Translations$pages$search$id._(_root);
	@override late final _Translations$pages$subscriptionPlan$id subscriptionPlan = _Translations$pages$subscriptionPlan$id._(_root);
	@override late final _Translations$pages$landlordMaintenanceReport$id landlordMaintenanceReport = _Translations$pages$landlordMaintenanceReport$id._(_root);
}

// Path: enums
class _Translations$enums$id implements Translations$enums$en {
	_Translations$enums$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$enums$propertyStatus$id propertyStatus = _Translations$enums$propertyStatus$id._(_root);
	@override late final _Translations$enums$propertyType$id propertyType = _Translations$enums$propertyType$id._(_root);
	@override late final _Translations$enums$propertyCategory$id propertyCategory = _Translations$enums$propertyCategory$id._(_root);
	@override late final _Translations$enums$applicationStatus$id applicationStatus = _Translations$enums$applicationStatus$id._(_root);
	@override late final _Translations$enums$myRentStatus$id myRentStatus = _Translations$enums$myRentStatus$id._(_root);
	@override late final _Translations$enums$maintenanceStatus$id maintenanceStatus = _Translations$enums$maintenanceStatus$id._(_root);
	@override late final _Translations$enums$tenantProfileType$id tenantProfileType = _Translations$enums$tenantProfileType$id._(_root);
	@override late final _Translations$enums$tenantType$id tenantType = _Translations$enums$tenantType$id._(_root);
	@override late final _Translations$enums$paymentStatus$id paymentStatus = _Translations$enums$paymentStatus$id._(_root);
	@override late final _Translations$enums$paymentOptions$id paymentOptions = _Translations$enums$paymentOptions$id._(_root);
	@override late final _Translations$enums$paymentType$id paymentType = _Translations$enums$paymentType$id._(_root);
	@override late final _Translations$enums$gender$id gender = _Translations$enums$gender$id._(_root);
	@override late final _Translations$enums$ecRelation$id ecRelation = _Translations$enums$ecRelation$id._(_root);
	@override late final _Translations$enums$vehicleType$id vehicleType = _Translations$enums$vehicleType$id._(_root);
	@override late final _Translations$enums$sortBy$id sortBy = _Translations$enums$sortBy$id._(_root);
	@override late final _Translations$enums$residentialType$id residentialType = _Translations$enums$residentialType$id._(_root);
	@override late final _Translations$enums$floorRange$id floorRange = _Translations$enums$floorRange$id._(_root);
	@override late final _Translations$enums$furnishings$id furnishings = _Translations$enums$furnishings$id._(_root);
	@override late final _Translations$enums$commercialPropertyType$id commercialPropertyType = _Translations$enums$commercialPropertyType$id._(_root);
	@override late final _Translations$enums$landPropertyType$id landPropertyType = _Translations$enums$landPropertyType$id._(_root);
	@override late final _Translations$enums$minimumRentalPeriod$id minimumRentalPeriod = _Translations$enums$minimumRentalPeriod$id._(_root);
	@override late final _Translations$enums$dropdownDateFilter$id dropdownDateFilter = _Translations$enums$dropdownDateFilter$id._(_root);
	@override late final _Translations$enums$bungalowType$id bungalowType = _Translations$enums$bungalowType$id._(_root);
}

// Path: common.nomineeMobile
class _Translations$common$nomineeMobile$id implements Translations$common$nomineeMobile$en {
	_Translations$common$nomineeMobile$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get short => 'No. Ponsel ${_root.common.nominee}';
	@override String get full => '${_root.common.nominee} ${_root.common.mobileNumber}';
}

// Path: common.vehiclesInfo
class _Translations$common$vehiclesInfo$id implements Translations$common$vehiclesInfo$en {
	_Translations$common$vehiclesInfo$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get plain => 'Informasi Kendaraan';
	@override String get optional => 'Informasi Kendaraan (${_root.common.optional})';
}

// Path: common.vehicleRegistrationNo
class _Translations$common$vehicleRegistrationNo$id implements Translations$common$vehicleRegistrationNo$en {
	_Translations$common$vehicleRegistrationNo$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get normal => 'No. Registrasi Kendaraan';
	@override String get short => 'No. Registrasi';
	@override String get alt => 'No. Plat';
}

// Path: exceptions.noApplicationFoundHint
class _Translations$exceptions$noApplicationFoundHint$id implements Translations$exceptions$noApplicationFoundHint$en {
	_Translations$exceptions$noApplicationFoundHint$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String template({required String subject}) => 'Tidak ada aplikasi ditemukan!\n${subject} akan ditampilkan di sini jika tersedia.';
	@override late final _Translations$exceptions$noApplicationFoundHint$subjects$id subjects = _Translations$exceptions$noApplicationFoundHint$subjects$id._(_root);
}

// Path: exceptions.noPropertyFoundHint
class _Translations$exceptions$noPropertyFoundHint$id implements Translations$exceptions$noPropertyFoundHint$en {
	_Translations$exceptions$noPropertyFoundHint$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get landlordHome => 'Tidak ada properti ditemukan!\nCoba tambahkan properti untuk dilihat di sini.';
	@override String get tenantRecommended => 'Tidak ada Properti Rekomendasi ditemukan\nCoba lagi nanti.';
	@override String get tenantAllProperty => 'Properti tidak tersedia\nCoba lagi nanti.';
}

// Path: exceptions.noStatusMaintenantFound
class _Translations$exceptions$noStatusMaintenantFound$id implements Translations$exceptions$noStatusMaintenantFound$en {
	_Translations$exceptions$noStatusMaintenantFound$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Tidak ada perawatan ${status} ditemukan.';
	@override String get tenant => 'Tidak ada perawatan ditemukan! Anda dapat membuat permintaan perawatan untuk melihatnya di sini.';
}

// Path: exceptions.noStatusRefundReqFound
class _Translations$exceptions$noStatusRefundReqFound$id implements Translations$exceptions$noStatusRefundReqFound$en {
	_Translations$exceptions$noStatusRefundReqFound$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String landlord({required Object status}) => 'Tidak ada permintaan pengembalian dana ${status} ditemukan!\nAnda dapat melihat permintaan pengembalian dana di sini jika tersedia.';
	@override String get tenant => 'Tidak ada permintaan pengembalian dana ditemukan!\nAnda dapat membuat permintaan pengembalian dana untuk melihatnya di sini.';
}

// Path: exceptions.refundRequestHint
class _Translations$exceptions$refundRequestHint$id implements Translations$exceptions$refundRequestHint$en {
	_Translations$exceptions$refundRequestHint$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get inTenantList => 'Penyewa akan menyetujui pengembalian dana ketika dia mendapatkan uangnya kembali';
	@override String get tenantReqSuccess => 'Kami akan meninjau permintaan Pengembalian Dana & menyetujuinya dalam 24 jam.';
}

// Path: exceptions.editProperty
class _Translations$exceptions$editProperty$id implements Translations$exceptions$editProperty$en {
	_Translations$exceptions$editProperty$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get rentalChange => 'Properti sewa sedang berubah. Hanya berlaku (efektif) untuk pembayaran sewa bulan berikutnya.';
	@override String get deleteOnRent => 'Properti Anda sudah disewa oleh penyewa. Tidak dapat menghapusnya sampai penyewa dihapus terlebih dahulu';
	@override String get alreayRented => 'Properti ini sudah disewa. Coba lagi nanti.\nAtau Anda dapat menghubungi pemilik untuk informasi lebih lanjut.';
}

// Path: exceptions.rentInvitation
class _Translations$exceptions$rentInvitation$id implements Translations$exceptions$rentInvitation$en {
	_Translations$exceptions$rentInvitation$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get landlordNoRentInvitation => 'Tidak ada undangan sewa ditemukan!\nCoba buat undangan sewa untuk melihatnya di sini.';
	@override String get tenantNoRentInvitation => 'Tidak ada undangan sewa ditemukan!\nAnda dapat melihat undangan sewa di sini jika tersedia.';
}

// Path: prompt.logout
class _Translations$prompt$logout$id implements Translations$prompt$logout$en {
	_Translations$prompt$logout$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => _root.common.logout;
	@override String get message => 'Apakah Anda yakin ingin keluar?';
}

// Path: prompt.application
class _Translations$prompt$application$id implements Translations$prompt$application$en {
	_Translations$prompt$application$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Mengapa Anda menolak aplikasi ini?';
	@override late final _Translations$prompt$application$applicationSent$id applicationSent = _Translations$prompt$application$applicationSent$id._(_root);
}

// Path: prompt.labor
class _Translations$prompt$labor$id implements Translations$prompt$labor$en {
	_Translations$prompt$labor$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$labor$delete$id delete = _Translations$prompt$labor$delete$id._(_root);
}

// Path: prompt.maintenanceRequest
class _Translations$prompt$maintenanceRequest$id implements Translations$prompt$maintenanceRequest$en {
	_Translations$prompt$maintenanceRequest$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get rejectTitle => 'Mengapa permintaan ini ditolak?';
	@override String get processTitle => 'Apakah Anda yakin Memproses permintaan Perawatan ini?';
	@override String get completeTitle => 'Pekerjaan selesai?';
}

// Path: prompt.withdrawMethod
class _Translations$prompt$withdrawMethod$id implements Translations$prompt$withdrawMethod$en {
	_Translations$prompt$withdrawMethod$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get deleteTitle => 'Hapus Metode Penarikan?';
	@override String get deleteDescription => 'Apakah Anda yakin ingin menghapus metode penarikan ini?';
}

// Path: prompt.unsavedChanges
class _Translations$prompt$unsavedChanges$id implements Translations$prompt$unsavedChanges$en {
	_Translations$prompt$unsavedChanges$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Apakah Anda yakin ingin kembali?';
	@override String get message => 'Bidang yang diubah tidak akan disimpan!';
}

// Path: prompt.property
class _Translations$prompt$property$id implements Translations$prompt$property$en {
	_Translations$prompt$property$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$property$delete$id delete = _Translations$prompt$property$delete$id._(_root);
}

// Path: prompt.rentInvitation
class _Translations$prompt$rentInvitation$id implements Translations$prompt$rentInvitation$en {
	_Translations$prompt$rentInvitation$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$prompt$rentInvitation$landlordApprove$id landlordApprove = _Translations$prompt$rentInvitation$landlordApprove$id._(_root);
	@override late final _Translations$prompt$rentInvitation$tenantAccept$id tenantAccept = _Translations$prompt$rentInvitation$tenantAccept$id._(_root);
}

// Path: prompt.sessionExpired
class _Translations$prompt$sessionExpired$id implements Translations$prompt$sessionExpired$en {
	_Translations$prompt$sessionExpired$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sesi kedaluwarsa';
	@override String get message => 'Sesi Anda telah kedaluwarsa. Silakan masuk kembali';
	@override String get action => 'Masuk';
}

// Path: prompt.noInternet
class _Translations$prompt$noInternet$id implements Translations$prompt$noInternet$en {
	_Translations$prompt$noInternet$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tidak Ada Koneksi Internet';
	@override String get message => 'Silakan periksa koneksi jaringan Wi-Fi/seluler Anda dan coba lagi';
	@override String get action => 'Coba Lagi';
}

// Path: prompt.permissionHandler
class _Translations$prompt$permissionHandler$id implements Translations$prompt$permissionHandler$en {
	_Translations$prompt$permissionHandler$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Izin diperlukan!';
	@override String get message => 'Anda perlu memberikan izin di pengaturan aplikasi. Apakah Anda ingin membuka pengaturan sekarang?';
}

// Path: prompt.imagePicker
class _Translations$prompt$imagePicker$id implements Translations$prompt$imagePicker$en {
	_Translations$prompt$imagePicker$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pilih Opsi';
	@override String get gallery => 'Galeri';
	@override String get camera => 'Kamera';
}

// Path: prompt.verificationDialog
class _Translations$prompt$verificationDialog$id implements Translations$prompt$verificationDialog$en {
	_Translations$prompt$verificationDialog$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Verifikasi Email Anda';
	@override String get message => 'Kami telah mengirim email kode verifikasi';
	@override String messageWithEmail({required String? email}) => '${_root.prompt.verificationDialog.message} ke ${email}';
}

// Path: prompt.notification
class _Translations$prompt$notification$id implements Translations$prompt$notification$en {
	_Translations$prompt$notification$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get clearTitle => 'Bersihkan notifikasi?';
	@override String get clearMessage => 'Apakah Anda yakin ingin membersihkan semua notifikasi?';
}

// Path: prompt.genericDeletePrompt
class _Translations$prompt$genericDeletePrompt$id implements Translations$prompt$genericDeletePrompt$en {
	_Translations$prompt$genericDeletePrompt$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String title({required String item}) => 'Apakah Anda ingin menghapus ${item} ini';
}

// Path: prompt.subscriptionModal
class _Translations$prompt$subscriptionModal$id implements Translations$prompt$subscriptionModal$en {
	_Translations$prompt$subscriptionModal$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Langganan Kedaluwarsa!';
	@override String get message => 'Silakan berlangganan untuk melanjutkan.';
}

// Path: form.fullName
class _Translations$form$fullName$id implements Translations$form$fullName$en {
	_Translations$form$fullName$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.fullName;
	@override String get hint => 'Masukkan ${_root.common.fullName}';
	@override late final _Translations$form$fullName$errors$id errors = _Translations$form$fullName$errors$id._(_root);
}

// Path: form.email
class _Translations$form$email$id implements Translations$form$email$en {
	_Translations$form$email$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.email;
	@override String get hint => 'Masukkan ${_root.common.email} Anda';
	@override late final _Translations$form$email$errors$id errors = _Translations$form$email$errors$id._(_root);
}

// Path: form.password
class _Translations$form$password$id implements Translations$form$password$en {
	_Translations$form$password$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.password;
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$password$errors$id errors = _Translations$form$password$errors$id._(_root);
}

// Path: form.confirmPassword
class _Translations$form$confirmPassword$id implements Translations$form$confirmPassword$en {
	_Translations$form$confirmPassword$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get label => 'Konfirmasi ${_root.common.password}';
	@override String get hint => '* * * * * * * *';
	@override late final _Translations$form$confirmPassword$errors$id errors = _Translations$form$confirmPassword$errors$id._(_root);
}

// Path: form.mobileNumber
class _Translations$form$mobileNumber$id implements Translations$form$mobileNumber$en {
	_Translations$form$mobileNumber$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.mobileNumber;
	@override String get hint => '(+60) 555-0123';
	@override late final _Translations$form$mobileNumber$errors$id errors = _Translations$form$mobileNumber$errors$id._(_root);
}

// Path: form.address1
class _Translations$form$address1$id implements Translations$form$address1$en {
	_Translations$form$address1$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 1';
	@override String get hint => 'Nomor rumah dan nama jalan';
	@override late final _Translations$form$address1$errors$id errors = _Translations$form$address1$errors$id._(_root);
}

// Path: form.address2
class _Translations$form$address2$id implements Translations$form$address2$en {
	_Translations$form$address2$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get label => '${_root.common.address} 2';
	@override String get hint => 'Apartemen, suite, unit, dll';
	@override late final _Translations$form$address2$errors$id errors = _Translations$form$address2$errors$id._(_root);
}

// Path: form.postalCode
class _Translations$form$postalCode$id implements Translations$form$postalCode$en {
	_Translations$form$postalCode$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.postalCode;
	@override String get hint => 'Masukkan ${_root.common.postalCode}';
	@override late final _Translations$form$postalCode$errors$id errors = _Translations$form$postalCode$errors$id._(_root);
}

// Path: form.city
class _Translations$form$city$id implements Translations$form$city$en {
	_Translations$form$city$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.city;
	@override String get hint => 'Masukkan nama ${_root.common.city}.';
	@override late final _Translations$form$city$errors$id errors = _Translations$form$city$errors$id._(_root);
}

// Path: form.state
class _Translations$form$state$id implements Translations$form$state$en {
	_Translations$form$state$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.state;
	@override String get hint => 'Masukkan nama ${_root.common.state}.';
	@override late final _Translations$form$state$errors$id errors = _Translations$form$state$errors$id._(_root);
}

// Path: form.country
class _Translations$form$country$id implements Translations$form$country$en {
	_Translations$form$country$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.country;
	@override String get hint => 'Pilih ${_root.common.country}.';
	@override late final _Translations$form$country$errors$id errors = _Translations$form$country$errors$id._(_root);
}

// Path: form.otp
class _Translations$form$otp$id implements Translations$form$otp$en {
	_Translations$form$otp$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$form$otp$errors$id errors = _Translations$form$otp$errors$id._(_root);
}

// Path: form.title
class _Translations$form$title$id implements Translations$form$title$en {
	_Translations$form$title$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get label => 'Judul';
	@override String get hint => 'Masukkan judul';
	@override late final _Translations$form$title$errors$id errors = _Translations$form$title$errors$id._(_root);
}

// Path: form.date
class _Translations$form$date$id implements Translations$form$date$en {
	_Translations$form$date$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Pilih ${_root.form.date.label(label: label)}';
	@override late final _Translations$form$date$errors$id errors = _Translations$form$date$errors$id._(_root);
}

// Path: form.reason
class _Translations$form$reason$id implements Translations$form$reason$en {
	_Translations$form$reason$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get label => 'Alasan';
	@override String get hint => 'Masukkan alasan';
	@override late final _Translations$form$reason$errors$id errors = _Translations$form$reason$errors$id._(_root);
}

// Path: form.withdrawMethod
class _Translations$form$withdrawMethod$id implements Translations$form$withdrawMethod$en {
	_Translations$form$withdrawMethod$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.withdrawMethod;
	@override String get hint => 'Pilih ${_root.common.withdrawMethod}';
	@override late final _Translations$form$withdrawMethod$errors$id errors = _Translations$form$withdrawMethod$errors$id._(_root);
}

// Path: form.fileField
class _Translations$form$fileField$id implements Translations$form$fileField$en {
	_Translations$form$fileField$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Unggah ${label}';
	@override late final _Translations$form$fileField$errors$id errors = _Translations$form$fileField$errors$id._(_root);
}

// Path: form.note
class _Translations$form$note$id implements Translations$form$note$en {
	_Translations$form$note$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String label({required String note}) => '${note}';
	@override String hint({required String note}) => 'Masukkan ${_root.form.note.label(note: note)}';
	@override late final _Translations$form$note$errors$id errors = _Translations$form$note$errors$id._(_root);
}

// Path: form.gender
class _Translations$form$gender$id implements Translations$form$gender$en {
	_Translations$form$gender$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get label => _root.common.gender;
	@override String get hint => 'Pilih ${_root.common.gender}';
	@override late final _Translations$form$gender$errors$id errors = _Translations$form$gender$errors$id._(_root);
}

// Path: form.anyField
class _Translations$form$anyField$id implements Translations$form$anyField$en {
	_Translations$form$anyField$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Masukkan ${_root.form.anyField.label(label: label)}';
	@override late final _Translations$form$anyField$errors$id errors = _Translations$form$anyField$errors$id._(_root);
}

// Path: form.anyDropdown
class _Translations$form$anyDropdown$id implements Translations$form$anyDropdown$en {
	_Translations$form$anyDropdown$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String label({required String label}) => '${label}';
	@override String hint({required String label}) => 'Pilih ${_root.form.anyDropdown.label(label: label)}';
	@override late final _Translations$form$anyDropdown$errors$id errors = _Translations$form$anyDropdown$errors$id._(_root);
}

// Path: pages.language
class _Translations$pages$language$id implements Translations$pages$language$en {
	_Translations$pages$language$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => '${_root.action.select} ${_root.common.language}';
}

// Path: pages.onboard
class _Translations$pages$onboard$id implements Translations$pages$onboard$en {
	_Translations$pages$onboard$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$id onboardData = _Translations$pages$onboard$onboardData$id._(_root);
}

// Path: pages.signIn
class _Translations$pages$signIn$id implements Translations$pages$signIn$en {
	_Translations$pages$signIn$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Selamat Datang Kembali';
	@override String get subtitle => 'Masuk sekarang untuk memulai perjalanan yang menakjubkan.';
	@override late final _Translations$pages$signIn$extra$id extra = _Translations$pages$signIn$extra$id._(_root);
}

// Path: pages.forgotPassword
class _Translations$pages$forgotPassword$id implements Translations$pages$forgotPassword$en {
	_Translations$pages$forgotPassword$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Lupa kata sandi';
	@override String get subtitle => 'Masukkan Alamat email Anda untuk memulihkan kata sandi Anda.';
}

// Path: pages.otpVerification
class _Translations$pages$otpVerification$id implements Translations$pages$otpVerification$en {
	_Translations$pages$otpVerification$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Verifikasi';
	@override String subtitle({required String email}) => 'Pin 6 digit telah dikirim ke alamat email Anda. ${email}';
	@override late final _Translations$pages$otpVerification$extra$id extra = _Translations$pages$otpVerification$extra$id._(_root);
}

// Path: pages.resetPassword
class _Translations$pages$resetPassword$id implements Translations$pages$resetPassword$en {
	_Translations$pages$resetPassword$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Atur ulang kata sandi';
	@override String get subtitle => 'Atur ulang kata sandi Anda untuk pemulihan dan masuk ke akun Anda';
	@override late final _Translations$pages$resetPassword$extra$id extra = _Translations$pages$resetPassword$extra$id._(_root);
}

// Path: pages.signUp
class _Translations$pages$signUp$id implements Translations$pages$signUp$en {
	_Translations$pages$signUp$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Buat Akun';
	@override String get subtitle => 'Daftar sekarang untuk memulai perjalanan yang menakjubkan';
	@override late final _Translations$pages$signUp$extra$id extra = _Translations$pages$signUp$extra$id._(_root);
}

// Path: pages.welcome
class _Translations$pages$welcome$id implements Translations$pages$welcome$en {
	_Translations$pages$welcome$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Siapa Anda?';
	@override String get subtitle => 'Silakan pilih opsi di bawah ini.';
	@override late final _Translations$pages$welcome$extra$id extra = _Translations$pages$welcome$extra$id._(_root);
}

// Path: pages.aboutUs
class _Translations$pages$aboutUs$id implements Translations$pages$aboutUs$en {
	_Translations$pages$aboutUs$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.aboutUs;
}

// Path: pages.termsAndConditions
class _Translations$pages$termsAndConditions$id implements Translations$pages$termsAndConditions$en {
	_Translations$pages$termsAndConditions$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.termsAndConditions;
}

// Path: pages.notificationList
class _Translations$pages$notificationList$id implements Translations$pages$notificationList$en {
	_Translations$pages$notificationList$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Pemberitahuan';
}

// Path: pages.contactUs
class _Translations$pages$contactUs$id implements Translations$pages$contactUs$en {
	_Translations$pages$contactUs$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.contactUs;
	@override late final _Translations$pages$contactUs$extra$id extra = _Translations$pages$contactUs$extra$id._(_root);
}

// Path: pages.cancelRenting
class _Translations$pages$cancelRenting$id implements Translations$pages$cancelRenting$en {
	_Translations$pages$cancelRenting$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.cancelRenting;
	@override String get title => 'Mengapa Anda ${_root.common.cancelRenting}?';
	@override late final _Translations$pages$cancelRenting$form$id form = _Translations$pages$cancelRenting$form$id._(_root);
}

// Path: pages.invoiceDetails
class _Translations$pages$invoiceDetails$id implements Translations$pages$invoiceDetails$en {
	_Translations$pages$invoiceDetails$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => _root.common.viewDetails;
}

// Path: pages.offlinePayment
class _Translations$pages$offlinePayment$id implements Translations$pages$offlinePayment$en {
	_Translations$pages$offlinePayment$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Pembayaran Offline';
	@override late final _Translations$pages$offlinePayment$form$id form = _Translations$pages$offlinePayment$form$id._(_root);
	@override late final _Translations$pages$offlinePayment$extra$id extra = _Translations$pages$offlinePayment$extra$id._(_root);
}

// Path: pages.paymentStatus
class _Translations$pages$paymentStatus$id implements Translations$pages$paymentStatus$en {
	_Translations$pages$paymentStatus$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$paymentStatus$success$id success = _Translations$pages$paymentStatus$success$id._(_root);
	@override late final _Translations$pages$paymentStatus$fail$id fail = _Translations$pages$paymentStatus$fail$id._(_root);
}

// Path: pages.propertyDetails
class _Translations$pages$propertyDetails$id implements Translations$pages$propertyDetails$en {
	_Translations$pages$propertyDetails$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$propertyDetails$extra$id extra = _Translations$pages$propertyDetails$extra$id._(_root);
}

// Path: pages.search
class _Translations$pages$search$id implements Translations$pages$search$en {
	_Translations$pages$search$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Cari';
	@override late final _Translations$pages$search$extra$id extra = _Translations$pages$search$extra$id._(_root);
}

// Path: pages.subscriptionPlan
class _Translations$pages$subscriptionPlan$id implements Translations$pages$subscriptionPlan$en {
	_Translations$pages$subscriptionPlan$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get appbarTitle => 'Pilih Paket Anda';
	@override late final _Translations$pages$subscriptionPlan$extra$id extra = _Translations$pages$subscriptionPlan$extra$id._(_root);
}

// Path: pages.landlordMaintenanceReport
class _Translations$pages$landlordMaintenanceReport$id implements Translations$pages$landlordMaintenanceReport$en {
	_Translations$pages$landlordMaintenanceReport$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override TextSpan totalMaintenanceCost({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Total Biaya Perawatan: '),
		amount,
	]);
	@override String get maintenancePending => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}';
	@override String get maintenanceProcessing => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}';
	@override String get maintenanceCompleted => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}';
	@override String get maintenanceRejected => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}';
}

// Path: enums.propertyStatus
class _Translations$enums$propertyStatus$id implements Translations$enums$propertyStatus$en {
	_Translations$enums$propertyStatus$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get allProperty => 'Semua Properti';
	@override String get pending => 'Tertunda';
	@override String get active => 'Aktif';
	@override String get inactive => 'Nonaktif';
	@override String get rejected => 'Ditolak';
}

// Path: enums.propertyType
class _Translations$enums$propertyType$id implements Translations$enums$propertyType$en {
	_Translations$enums$propertyType$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get rent => 'Sewa';
	@override String get sale => 'Jual';
}

// Path: enums.propertyCategory
class _Translations$enums$propertyCategory$id implements Translations$enums$propertyCategory$en {
	_Translations$enums$propertyCategory$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get apartment => 'Apartemen';
	@override String get house => 'Rumah';
	@override String get commercial => 'Komersial';
	@override String get land => 'Tanah';
	@override String get room => 'Kamar';
	@override String get unitOrFlat => 'Unit / Flat';
	@override String get bungalow => 'Bungalow';
	@override String get plot => 'Kavling';
}

// Path: enums.applicationStatus
class _Translations$enums$applicationStatus$id implements Translations$enums$applicationStatus$en {
	_Translations$enums$applicationStatus$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get all => 'Semua';
	@override String get pending => 'Tertunda';
	@override String get processing => 'Diproses';
	@override String get approved => 'Disetujui';
	@override String get rejected => 'Ditolak';
}

// Path: enums.myRentStatus
class _Translations$enums$myRentStatus$id implements Translations$enums$myRentStatus$en {
	_Translations$enums$myRentStatus$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get pending => 'Tertunda';
	@override String get processing => 'Diproses';
	@override String get active => 'Aktif';
	@override String get expired => 'Kedaluwarsa';
	@override String get cancelled => 'Dibatalkan';
}

// Path: enums.maintenanceStatus
class _Translations$enums$maintenanceStatus$id implements Translations$enums$maintenanceStatus$en {
	_Translations$enums$maintenanceStatus$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get pending => 'Tertunda';
	@override String get processing => 'Diproses';
	@override String get rejected => 'Ditolak';
	@override String get completed => 'Selesai';
}

// Path: enums.tenantProfileType
class _Translations$enums$tenantProfileType$id implements Translations$enums$tenantProfileType$en {
	_Translations$enums$tenantProfileType$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get privateIndividual => 'Pribadi (Perorangan)';
	@override String get company => 'Perusahaan';
}

// Path: enums.tenantType
class _Translations$enums$tenantType$id implements Translations$enums$tenantType$en {
	_Translations$enums$tenantType$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get newTenant => 'Penyewa Baru';
	@override String get activeTenant => 'Penyewa Aktif';
	@override String get expiredTenant => 'Penyewa Kedaluwarsa';
}

// Path: enums.paymentStatus
class _Translations$enums$paymentStatus$id implements Translations$enums$paymentStatus$en {
	_Translations$enums$paymentStatus$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get all => 'Semua';
	@override String get pending => 'Tertunda';
	@override String get paid => 'Dibayar';
	@override String get unpaid => 'Belum Dibayar';
	@override String get rejected => 'Ditolak';
	@override String get refund => 'Pengembalian Dana';
}

// Path: enums.paymentOptions
class _Translations$enums$paymentOptions$id implements Translations$enums$paymentOptions$en {
	_Translations$enums$paymentOptions$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get onlinePayment => 'Pembayaran Online';
	@override String get offlinePayment => 'Pembayaran Offline';
}

// Path: enums.paymentType
class _Translations$enums$paymentType$id implements Translations$enums$paymentType$en {
	_Translations$enums$paymentType$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get securityDeposit => 'Uang Jaminan';
	@override String get rentPayment => 'Pembayaran Sewa';
	@override String get subscription => 'Langganan';
}

// Path: enums.gender
class _Translations$enums$gender$id implements Translations$enums$gender$en {
	_Translations$enums$gender$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get male => 'Laki-laki';
	@override String get female => 'Perempuan';
	@override String get other => 'Lainnya';
}

// Path: enums.ecRelation
class _Translations$enums$ecRelation$id implements Translations$enums$ecRelation$en {
	_Translations$enums$ecRelation$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get wife => 'Istri';
	@override String get parent => 'Orang Tua';
	@override String get friend => 'Teman';
	@override String get brother => 'Saudara Laki-laki';
	@override String get sister => 'Saudara Perempuan';
	@override String get child => 'Anak';
}

// Path: enums.vehicleType
class _Translations$enums$vehicleType$id implements Translations$enums$vehicleType$en {
	_Translations$enums$vehicleType$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get car => 'Mobil';
	@override String get motorcycles => 'Sepeda Motor';
	@override String get lorry => 'Truk';
}

// Path: enums.sortBy
class _Translations$enums$sortBy$id implements Translations$enums$sortBy$en {
	_Translations$enums$sortBy$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get lowToHigh => 'Rendah ke Tinggi';
	@override String get highToLow => 'Tinggi ke Rendah';
}

// Path: enums.residentialType
class _Translations$enums$residentialType$id implements Translations$enums$residentialType$en {
	_Translations$enums$residentialType$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get flat => 'Flat';
	@override String get apartment => 'Apartemen';
	@override String get condominium => 'Kondominium';
	@override String get serviceResidence => 'Hunian Layanan';
	@override String get studio => 'Studio';
	@override String get duplex => 'Dupleks';
	@override String get townhouseCondo => 'Kondominium Rumah Kota';
	@override String get condo => 'Kondominium / Hunian layanan / Penthouse';
	@override String get house => 'Rumah';
	@override String get shoplot => 'Ruko';
	@override String get sharing => 'Berbagi rumah / Flat';
	@override String get others => 'Lainnya';
}

// Path: enums.floorRange
class _Translations$enums$floorRange$id implements Translations$enums$floorRange$en {
	_Translations$enums$floorRange$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get high => 'Tinggi';
	@override String get medium => 'Sedang';
	@override String get low => 'Rendah';
}

// Path: enums.furnishings
class _Translations$enums$furnishings$id implements Translations$enums$furnishings$en {
	_Translations$enums$furnishings$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get fullyFurnished => 'Berperabotan Lengkap';
	@override String get partiallyFurnished => 'Berperabotan Sebagian';
	@override String get notFurnished => 'Tidak Berperabotan';
}

// Path: enums.commercialPropertyType
class _Translations$enums$commercialPropertyType$id implements Translations$enums$commercialPropertyType$en {
	_Translations$enums$commercialPropertyType$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get officeSpace => 'Ruang Kantor';
	@override String get retailSpace => 'Ruang Ritel';
	@override String get shopLot => 'Ruko';
	@override String get warehouseFactory => 'Gudang / Pabrik';
	@override String get hotelResort => 'Hotel / Resor';
	@override String get sofo => 'Sofo';
	@override String get soho => 'Soho';
	@override String get sovo => 'Sovo';
	@override String get others => 'Lainnya';
}

// Path: enums.landPropertyType
class _Translations$enums$landPropertyType$id implements Translations$enums$landPropertyType$en {
	_Translations$enums$landPropertyType$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get residential => 'Hunian';
	@override String get industrial => 'Industri';
	@override String get agricultural => 'Pertanian';
	@override String get commercial => 'Komersial';
	@override String get mixedDevelopment => 'Pengembangan Campuran';
	@override String get others => 'Lainnya';
}

// Path: enums.minimumRentalPeriod
class _Translations$enums$minimumRentalPeriod$id implements Translations$enums$minimumRentalPeriod$en {
	_Translations$enums$minimumRentalPeriod$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get sixMonths => '6 Bulan';
	@override String get oneYear => '1 Tahun';
	@override String get oneAndHalfYears => '1,5 Tahun';
	@override String get twoYears => '2 Tahun';
	@override String get twoAndHalfYears => '2,5 Tahun';
}

// Path: enums.dropdownDateFilter
class _Translations$enums$dropdownDateFilter$id implements Translations$enums$dropdownDateFilter$en {
	_Translations$enums$dropdownDateFilter$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get daily => 'Harian';
	@override String get weekly => 'Mingguan';
	@override String get monthly => 'Bulanan';
	@override String get yearly => 'Tahunan';
	@override String get custom => 'Kustom';
}

// Path: enums.bungalowType
class _Translations$enums$bungalowType$id implements Translations$enums$bungalowType$en {
	_Translations$enums$bungalowType$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get modern => 'Modern';
	@override String get cottage => 'Pondok';
	@override String get luxury => 'Mewah';
	@override String get ecoSmart => 'Eko / Pintar';
	@override String get beachSide => 'Tepi Pantai';
	@override String get others => 'Lainnya';
}

// Path: exceptions.noApplicationFoundHint.subjects
class _Translations$exceptions$noApplicationFoundHint$subjects$id implements Translations$exceptions$noApplicationFoundHint$subjects$en {
	_Translations$exceptions$noApplicationFoundHint$subjects$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get tenant => 'Aplikasi Anda';
	@override String get landlord => 'Aplikasi Penyewa';
}

// Path: prompt.application.applicationSent
class _Translations$prompt$application$applicationSent$id implements Translations$prompt$application$applicationSent$en {
	_Translations$prompt$application$applicationSent$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get successfully => 'Aplikasi berhasil dikirim!';
	@override String get sucessDescription => 'Anda dapat melihat aplikasi ini di daftar aplikasi Anda';
}

// Path: prompt.labor.delete
class _Translations$prompt$labor$delete$id implements Translations$prompt$labor$delete$en {
	_Translations$prompt$labor$delete$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hapus Tenaga Kerja?';
	@override String get description => 'Apakah Anda yakin ingin menghapus tenaga kerja ini?';
}

// Path: prompt.property.delete
class _Translations$prompt$property$delete$id implements Translations$prompt$property$delete$en {
	_Translations$prompt$property$delete$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hapus Properti?';
	@override String get message => 'Apakah Anda yakin ingin menghapus properti ini?';
}

// Path: prompt.rentInvitation.landlordApprove
class _Translations$prompt$rentInvitation$landlordApprove$id implements Translations$prompt$rentInvitation$landlordApprove$en {
	_Translations$prompt$rentInvitation$landlordApprove$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Apakah Anda yakin ingin menyetujui sewa ini?';
	@override String get description => 'Pastikan Anda telah meninjau perjanjian yang ditandatangani oleh penyewa.';
}

// Path: prompt.rentInvitation.tenantAccept
class _Translations$prompt$rentInvitation$tenantAccept$id implements Translations$prompt$rentInvitation$tenantAccept$en {
	_Translations$prompt$rentInvitation$tenantAccept$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Apakah Anda yakin ingin menerima undangan ini?';
	@override String get description => 'Pastikan Anda telah mengunduh berkas PDF perjanjian!';
}

// Path: form.fullName.errors
class _Translations$form$fullName$errors$id implements Translations$form$fullName$errors$en {
	_Translations$form$fullName$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get required => 'Masukkan ${_root.common.fullName} Anda';
}

// Path: form.email.errors
class _Translations$form$email$errors$id implements Translations$form$email$errors$en {
	_Translations$form$email$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get required => 'Masukkan alamat ${_root.common.email} Anda';
	@override String get invalid => '⦸ Email Tidak Valid, Coba Lagi';
}

// Path: form.password.errors
class _Translations$form$password$errors$id implements Translations$form$password$errors$en {
	_Translations$form$password$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get required => 'Masukkan ${_root.common.password} Anda';
	@override String minLength({required Object count}) => 'Kata sandi harus minimal ${count} karakter!';
}

// Path: form.confirmPassword.errors
class _Translations$form$confirmPassword$errors$id implements Translations$form$confirmPassword$errors$en {
	_Translations$form$confirmPassword$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get required => 'Masukkan ${_root.common.password} Anda';
	@override String get notMatched => 'Konfirmasi kata sandi tidak cocok!';
}

// Path: form.mobileNumber.errors
class _Translations$form$mobileNumber$errors$id implements Translations$form$mobileNumber$errors$en {
	_Translations$form$mobileNumber$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get required => 'Masukkan ${_root.common.mobileNumber} Anda';
}

// Path: form.address1.errors
class _Translations$form$address1$errors$id implements Translations$form$address1$errors$en {
	_Translations$form$address1$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get required => 'Masukkan ${_root.form.address1.label} Anda';
}

// Path: form.address2.errors
class _Translations$form$address2$errors$id implements Translations$form$address2$errors$en {
	_Translations$form$address2$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get required => 'Masukkan ${_root.form.address2.label} Anda';
}

// Path: form.postalCode.errors
class _Translations$form$postalCode$errors$id implements Translations$form$postalCode$errors$en {
	_Translations$form$postalCode$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get required => 'Masukkan ${_root.common.postalCode} Anda';
}

// Path: form.city.errors
class _Translations$form$city$errors$id implements Translations$form$city$errors$en {
	_Translations$form$city$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get required => 'Masukkan nama ${_root.common.city} Anda.';
}

// Path: form.state.errors
class _Translations$form$state$errors$id implements Translations$form$state$errors$en {
	_Translations$form$state$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get required => 'Masukkan nama ${_root.common.state} Anda.';
}

// Path: form.country.errors
class _Translations$form$country$errors$id implements Translations$form$country$errors$en {
	_Translations$form$country$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get required => 'Pilih ${_root.common.country} Anda';
}

// Path: form.otp.errors
class _Translations$form$otp$errors$id implements Translations$form$otp$errors$en {
	_Translations$form$otp$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get required => 'Masukkan OTP.';
	@override String get invalid => 'Masukkan OTP yang benar.';
}

// Path: form.title.errors
class _Translations$form$title$errors$id implements Translations$form$title$errors$en {
	_Translations$form$title$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get required => 'Masukkan judul';
}

// Path: form.date.errors
class _Translations$form$date$errors$id implements Translations$form$date$errors$en {
	_Translations$form$date$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Pilih ${_root.form.date.label(label: label)}';
}

// Path: form.reason.errors
class _Translations$form$reason$errors$id implements Translations$form$reason$errors$en {
	_Translations$form$reason$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get required => 'Masukkan alasan';
}

// Path: form.withdrawMethod.errors
class _Translations$form$withdrawMethod$errors$id implements Translations$form$withdrawMethod$errors$en {
	_Translations$form$withdrawMethod$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get required => 'Pilih ${_root.common.withdrawMethod}';
}

// Path: form.fileField.errors
class _Translations$form$fileField$errors$id implements Translations$form$fileField$errors$en {
	_Translations$form$fileField$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Pilih ${label}';
}

// Path: form.note.errors
class _Translations$form$note$errors$id implements Translations$form$note$errors$en {
	_Translations$form$note$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String required({required String note}) => 'Masukkan ${_root.form.note.label(note: note)}';
}

// Path: form.gender.errors
class _Translations$form$gender$errors$id implements Translations$form$gender$errors$en {
	_Translations$form$gender$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get required => 'Pilih ${_root.common.gender}';
}

// Path: form.anyField.errors
class _Translations$form$anyField$errors$id implements Translations$form$anyField$errors$en {
	_Translations$form$anyField$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Masukkan ${_root.form.anyField.label(label: label)}';
	@override String invalid({required String label}) => 'Masukkan ${_root.form.anyField.label(label: label)} yang valid';
}

// Path: form.anyDropdown.errors
class _Translations$form$anyDropdown$errors$id implements Translations$form$anyDropdown$errors$en {
	_Translations$form$anyDropdown$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String required({required String label}) => 'Pilih ${_root.form.anyDropdown.label(label: label)}';
	@override String invalid({required String label}) => 'Pilih ${_root.form.anyDropdown.label(label: label)} yang valid';
}

// Path: pages.onboard.onboardData
class _Translations$pages$onboard$onboardData$id implements Translations$pages$onboard$onboardData$en {
	_Translations$pages$onboard$onboardData$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$onboard$onboardData$data1$id data1 = _Translations$pages$onboard$onboardData$data1$id._(_root);
	@override late final _Translations$pages$onboard$onboardData$data2$id data2 = _Translations$pages$onboard$onboardData$data2$id._(_root);
	@override late final _Translations$pages$onboard$onboardData$data3$id data3 = _Translations$pages$onboard$onboardData$data3$id._(_root);
}

// Path: pages.signIn.extra
class _Translations$pages$signIn$extra$id implements Translations$pages$signIn$extra$en {
	_Translations$pages$signIn$extra$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get rememberMe => 'Ingat Saya';
	@override TextSpan signUpNavigator({required InlineSpanBuilder getStarted}) => TextSpan(children: [
		const TextSpan(text: 'Belum punya akun? '),
		getStarted(_root.action.getStarted),
	]);
	@override String get forgotPassword => '${_root.common.forgotPassword}?';
}

// Path: pages.otpVerification.extra
class _Translations$pages$otpVerification$extra$id implements Translations$pages$otpVerification$extra$en {
	_Translations$pages$otpVerification$extra$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$otpVerification$extra$codeResend$id codeResend = _Translations$pages$otpVerification$extra$codeResend$id._(_root);
}

// Path: pages.resetPassword.extra
class _Translations$pages$resetPassword$extra$id implements Translations$pages$resetPassword$extra$en {
	_Translations$pages$resetPassword$extra$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$resetPassword$extra$dialog$id dialog = _Translations$pages$resetPassword$extra$dialog$id._(_root);
}

// Path: pages.signUp.extra
class _Translations$pages$signUp$extra$id implements Translations$pages$signUp$extra$en {
	_Translations$pages$signUp$extra$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override TextSpan signInNavigator({required InlineSpanBuilder signIn}) => TextSpan(children: [
		const TextSpan(text: 'Sudah punya akun? '),
		signIn(_root.action.signIn),
	]);
}

// Path: pages.welcome.extra
class _Translations$pages$welcome$extra$id implements Translations$pages$welcome$extra$en {
	_Translations$pages$welcome$extra$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get landlordTag => 'Kelola properti Anda sendiri';
	@override String get tenantTag => 'Masuk ke akun sewa Anda';
}

// Path: pages.contactUs.extra
class _Translations$pages$contactUs$extra$id implements Translations$pages$contactUs$extra$en {
	_Translations$pages$contactUs$extra$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get messageHint => 'Pesan...';
}

// Path: pages.cancelRenting.form
class _Translations$pages$cancelRenting$form$id implements Translations$pages$cancelRenting$form$en {
	_Translations$pages$cancelRenting$form$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$cancelRenting$form$reason$id reason = _Translations$pages$cancelRenting$form$reason$id._(_root);
}

// Path: pages.offlinePayment.form
class _Translations$pages$offlinePayment$form$id implements Translations$pages$offlinePayment$form$en {
	_Translations$pages$offlinePayment$form$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override late final _Translations$pages$offlinePayment$form$paymentNote$id paymentNote = _Translations$pages$offlinePayment$form$paymentNote$id._(_root);
}

// Path: pages.offlinePayment.extra
class _Translations$pages$offlinePayment$extra$id implements Translations$pages$offlinePayment$extra$en {
	_Translations$pages$offlinePayment$extra$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override TextSpan payAmount({required InlineSpan amount}) => TextSpan(children: [
		const TextSpan(text: 'Jumlah Bayar: '),
		amount,
	]);
	@override String get accountHolderName => 'Nama Pemegang Akun';
	@override String get accountNumber => 'Nomor Akun';
	@override String get swiftCode => 'Kode Swift';
	@override String get branch => 'Cabang';
	@override TextSpan fileTypeHint({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [
		const TextSpan(text: 'Pilih hanya berkas format '),
		fileType('JPG, PNG,PDF'),
		const TextSpan(text: ' Atau '),
		fileType('DOC'),
		const TextSpan(text: '. Ukuran berkas '),
		fileSize('2000 KB'),
	]);
}

// Path: pages.paymentStatus.success
class _Translations$pages$paymentStatus$success$id implements Translations$pages$paymentStatus$success$en {
	_Translations$pages$paymentStatus$success$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Lihat Faktur';
	@override String get title => _root.common.thankYou;
	@override String get description => 'Kami akan meninjau pembayaran & menyetujuinya dalam 24 jam.';
}

// Path: pages.paymentStatus.fail
class _Translations$pages$paymentStatus$fail$id implements Translations$pages$paymentStatus$fail$en {
	_Translations$pages$paymentStatus$fail$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get actionButton => 'Coba Lagi';
	@override String get title => 'Ups! Pembayaran Gagal';
	@override String get description => 'Transaksi Anda gagal karena adanya kesalahan teknis.';
}

// Path: pages.propertyDetails.extra
class _Translations$pages$propertyDetails$extra$id implements Translations$pages$propertyDetails$extra$en {
	_Translations$pages$propertyDetails$extra$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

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
		const TextSpan(text: 'Fitur '),
		fa('(Fasilitas & Aksesori)'),
	]);
	@override String get selectRentalPeriod => 'Pilih Periode Sewa';
	@override String get writeAReview => '+ Tulis ulasan';
}

// Path: pages.search.extra
class _Translations$pages$search$extra$id implements Translations$pages$search$extra$en {
	_Translations$pages$search$extra$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Cari bidang tanah, apartemen, kamar...';
	@override String get noRecentSearch => 'Anda tidak memiliki pencarian terbaru.';
}

// Path: pages.subscriptionPlan.extra
class _Translations$pages$subscriptionPlan$extra$id implements Translations$pages$subscriptionPlan$extra$en {
	_Translations$pages$subscriptionPlan$extra$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get subscriptionPaymentSuccess => 'Pembayaran langganan berhasil.\nAnda dapat mengakses fitur yang dilanggan sekarang.';
}

// Path: pages.onboard.onboardData.data1
class _Translations$pages$onboard$onboardData$data1$id implements Translations$pages$onboard$onboardData$data1$en {
	_Translations$pages$onboard$onboardData$data1$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Temukan Properti Anda';
	@override String get description => 'Kami membuatnya mudah untuk menemukan tempat yang sesuai dengan hidup Anda — baik itu kamar, apartemen, atau rumah.';
}

// Path: pages.onboard.onboardData.data2
class _Translations$pages$onboard$onboardData$data2$id implements Translations$pages$onboard$onboardData$data2$en {
	_Translations$pages$onboard$onboardData$data2$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Apartemen Di Kota';
	@override String get description => 'Kami menghemat waktu Anda dengan segera mencocokkan Anda dengan properti sempurna sebelum hilang sehingga Anda dapat menikmati rumah baru Anda, atau daftarkan properti Anda sendiri secara gratis.';
}

// Path: pages.onboard.onboardData.data3
class _Translations$pages$onboard$onboardData$data3$id implements Translations$pages$onboard$onboardData$data3$en {
	_Translations$pages$onboard$onboardData$data3$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rumah Kenyamanan Anda';
	@override String get description => 'Jika Anda mencari tempat tinggal, lihatlah rumah sewa kami. Kami memiliki beragam rumah untuk Anda pilih dari seluruh negeri.';
}

// Path: pages.otpVerification.extra.codeResend
class _Translations$pages$otpVerification$extra$codeResend$id implements Translations$pages$otpVerification$extra$codeResend$en {
	_Translations$pages$otpVerification$extra$codeResend$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String codeSendIn({required Object minutes, required Object seconds}) => 'Kode dikirim dalam ${minutes}:${seconds}';
	@override TextSpan resendCode({required InlineSpanBuilder resendCode}) => TextSpan(children: [
		const TextSpan(text: ' '),
		resendCode('Kirim ulang kode'),
		const TextSpan(text: ' '),
	]);
}

// Path: pages.resetPassword.extra.dialog
class _Translations$pages$resetPassword$extra$dialog$id implements Translations$pages$resetPassword$extra$dialog$en {
	_Translations$pages$resetPassword$extra$dialog$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Berhasil diubah!';
	@override String get subtitle => 'Masuk dengan kata sandi baru Anda.\n Mengarahkan Anda ke Masuk...';
}

// Path: pages.cancelRenting.form.reason
class _Translations$pages$cancelRenting$form$reason$id implements Translations$pages$cancelRenting$form$reason$en {
	_Translations$pages$cancelRenting$form$reason$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Tulis alasan';
	@override late final _Translations$pages$cancelRenting$form$reason$errors$id errors = _Translations$pages$cancelRenting$form$reason$errors$id._(_root);
}

// Path: pages.offlinePayment.form.paymentNote
class _Translations$pages$offlinePayment$form$paymentNote$id implements Translations$pages$offlinePayment$form$paymentNote$en {
	_Translations$pages$offlinePayment$form$paymentNote$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get label => 'Catatan Pembayaran (${_root.common.optional})';
	@override String get hint => 'Masukkan beberapa teks...';
}

// Path: pages.cancelRenting.form.reason.errors
class _Translations$pages$cancelRenting$form$reason$errors$id implements Translations$pages$cancelRenting$form$reason$errors$en {
	_Translations$pages$cancelRenting$form$reason$errors$id._(this._root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get required => 'Masukkan alasan pembatalan sewa';
}

/// The flat map containing all translations for locale <id>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsId {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.profile' => 'Profil',
			'common.language' => 'Bahasa',
			'common.subscriptionPlan' => 'Paket Langganan',
			'common.contactUs' => 'Hubungi Kami',
			'common.termsAndConditions' => 'Syarat & Ketentuan',
			'common.aboutUs' => 'Tentang Kami',
			'common.logout' => 'Keluar',
			'common.editProfile' => 'Edit Profil',
			'common.fullName' => 'Nama Lengkap',
			'common.email' => 'Email',
			'common.mobileNumber' => 'Nomor Ponsel',
			'common.address' => 'Alamat',
			'common.postalCode' => 'Kode Pos',
			'common.city' => 'Kota',
			'common.country' => 'Negara',
			'common.state' => 'Provinsi',
			'common.password' => 'Kata Sandi',
			'common.forgotPassword' => 'Lupa kata sandi',
			'common.tenant' => 'Penyewa',
			'common.landlord' => 'Pemilik',
			'common.cancelRenting' => 'Batalkan Sewa',
			'common.startDate' => 'Tanggal Mulai',
			'common.endDate' => 'Tanggal Berakhir',
			'common.fromDate' => 'Dari Tanggal',
			'common.toDate' => 'Sampai Tanggal',
			'common.online' => 'Online',
			'common.bankList' => 'Daftar Bank',
			'common.withdrawMethod' => 'Metode Penarikan',
			'common.uploadPaymentReceipt' => 'Unggah Bukti Pembayaran',
			'common.offlinePaymentNote' => ({required InlineSpanBuilder note, required InlineSpanBuilder duraion}) => TextSpan(children: [ const TextSpan(text: 'Catatan: '), note('Pembayaran memerlukan persetujuan manual dari admin dalam'), const TextSpan(text: ' '), duraion('24~48 jam.'), ]), 
			'common.reviews' => 'Ulasan',
			'common.description' => 'Deskripsi',
			'common.about' => 'Tentang',
			'common.propertyTypes' => 'Jenis Properti',
			'common.features' => 'Fitur',
			'common.floorPlans' => 'Denah Lantai',
			'common.buildingDetails' => 'Detail Bangunan',
			'common.buildingName' => 'Nama Bangunan',
			'common.propertyAddress' => 'Alamat Properti',
			'common.completionYear' => 'Tahun Selesai',
			'common.lotNumber' => 'Nomor Lot',
			'common.residentialType' => 'Jenis Hunian',
			'common.furnishings' => 'Perabotan',
			'common.floorRange' => 'Kisaran Lantai',
			'common.bedrooms' => 'Kamar Tidur',
			'common.bathrooms' => 'Kamar Mandi',
			'common.propertySize' => 'Ukuran Properti',
			'common.rentalPeriod' => 'Periode Sewa',
			'common.securityDeposit' => 'Uang Jaminan',
			'common.utilityBill' => 'Tagihan Utilitas',
			'common.facilities' => 'Fasilitas',
			'common.amenities' => 'Aksesori',
			'common.expiringReason' => 'Alasan Kedaluwarsa',
			'common.tenantDetails' => 'Detail Penyewa',
			'common.typeOfTenant' => 'Jenis Penyewa',
			'common.tenantName' => 'Nama Penyewa',
			'common.nidPassport' => 'KTP/Paspor',
			'common.nidPassportId' => 'ID ${_root.common.nidPassport}',
			'common.tenantId' => 'ID Penyewa',
			'common.dateOfBirth' => 'Tanggal Lahir',
			'common.gender' => 'Jenis Kelamin',
			'common.nominee' => 'Penerima Manfaat',
			'common.name' => 'Nama',
			'common.optional' => 'Opsional',
			'common.nomineeName' => '${_root.common.nominee} ${_root.common.name}',
			'common.nomineeEmail' => '${_root.common.nominee} ${_root.common.email}',
			'common.nomineeMobile.short' => 'No. Ponsel ${_root.common.nominee}',
			'common.nomineeMobile.full' => '${_root.common.nominee} ${_root.common.mobileNumber}',
			'common.emergencyContact' => 'Kontak Darurat',
			'common.relation' => 'Hubungan',
			'common.relationWith' => 'Hubungan Dengan',
			'common.relationWithYou' => 'Hubungan Dengan Anda',
			'common.company' => 'Perusahaan',
			'common.companyName' => 'Nama ${_root.common.company}',
			'common.companySSMNo' => 'No. SSM ${_root.common.company}',
			'common.workplace' => 'Tempat Kerja',
			'common.officePhoneNo' => 'Nomor Telepon Kantor',
			'common.officeMobileNo' => 'Nomor ${_root.common.mobileNumber} Kantor',
			'common.vehicle' => 'Kendaraan',
			'common.vehiclesInfo.plain' => 'Informasi Kendaraan',
			'common.vehiclesInfo.optional' => 'Informasi Kendaraan (${_root.common.optional})',
			'common.vehiclesType' => 'Jenis ${_root.common.vehicle}',
			'common.vehicleRegistrationNo.normal' => 'No. Registrasi Kendaraan',
			'common.vehicleRegistrationNo.short' => 'No. Registrasi',
			'common.vehicleRegistrationNo.alt' => 'No. Plat',
			'common.vehicleBrand' => 'Merek ${_root.common.vehicle}',
			'common.rentProperty' => 'Sewa Properti',
			'common.propertyDetails' => 'Detail Properti',
			'common.propertyId' => 'ID Properti',
			'common.propertyType' => 'Jenis Properti',
			'common.propertyName' => 'Nama Properti',
			'common.paymentDetails' => 'Detail Pembayaran',
			'common.monthlyRent' => 'Sewa Bulanan',
			'common.thisMonthPayment' => 'Pembayaran Bulan Ini',
			'common.totalPaidRent' => 'Total Sewa Terbayar',
			'common.dueRent' => 'Sewa Tertunggak',
			'common.rentStartDate' => '${_root.common.startDate} Sewa',
			'common.rentEndDate' => '${_root.common.endDate} Sewa',
			'common.status' => 'Status',
			'common.rentAgreementPdf' => 'PDF Perjanjian Sewa',
			'common.noFile' => 'Tidak Ada Berkas',
			'common.tenantImageOp' => 'Gambar Penyewa ${_root.common.optional}',
			'common.addNewVechicle' => 'Tambah Kendaraan Baru',
			'common.uploadNidPassport' => 'Unggah KTP/Paspor',
			'common.nidPassportUploadNote' => 'Hanya berkas gambar yang diterima. Batas berkas hingga 2.5 MB.',
			'common.search' => 'Cari',
			'common.sortBy' => 'Urutkan Berdasarkan',
			'common.subscription' => 'Langganan',
			'common.downloading' => 'Mengunduh...',
			'common.downloadSuccess' => 'Berkas berhasil diunduh!',
			'common.addPropertyBannerTitle' => 'Ingin Menyewakan Properti Anda?',
			'common.application' => 'Aplikasi',
			'common.tenantHasPaidDeposit' => 'Penyewa telah membayar deposit.',
			'common.askProcessingRentApplication' => 'Apakah Anda yakin memproses permintaan sewa properti ini?',
			'common.dateAndTime' => 'Tanggal & Waktu',
			'common.applicationDetails' => 'Detail Aplikasi',
			'common.depositStatus' => 'Status Deposit',
			'common.uploadRentAgreement' => 'Unggah Perjanjian Sewa',
			'common.uploadFilePDF' => 'Unggah Berkas (PDF)',
			'common.askSelectRentAgreement' => 'Pilih berkas dokumen perjanjian.',
			'common.landlordRentAgreementPDF' => 'PDF Perjanjian Sewa Pemilik',
			'common.tenantRentAgreementPDF' => 'PDF Perjanjian Sewa Penyewa',
			'common.landlordApplicationApproveNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Catatan: '), note('Hanya setujui aplikasi setelah penyewa melakukan pembayaran deposit.'), ]), 
			'common.reasonOfRejection' => 'Alasan Penolakan',
			'common.youveRejectedThisApplication' => 'Anda telah menolak aplikasi ini',
			'common.landlordDetails' => 'Detail Pemilik',
			'common.landlordName' => 'Nama Pemilik',
			'common.downloadRentAgreement' => 'Unduh Perjanjian Sewa',
			'common.acceptTermsConditions' => ({required InlineSpanBuilder toc}) => TextSpan(children: [ const TextSpan(text: 'Setujui '), toc('Syarat & Ketentuan'), ]), 
			'common.tenantAgreementSignNote1' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Catatan: '), note('Silakan unduh dan baca perjanjian. Kirim perjanjian yang telah ditandatangani kepada pemilik melalui WhatsApp atau email.'), ]), 
			'common.tenantAgreementSignNote2' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Catatan: '), note('Pemilik menyetujui aplikasi, ketika penyewa membayar uang jaminan, utilitas, dan pembayaran sewa satu bulan di muka.'), ]), 
			'common.completeRentAgreementPdf' => ({required InlineSpanBuilder complete}) => TextSpan(children: [ const TextSpan(text: 'Perjanjian Sewa (PDF) '), complete('Perjanjian Lengkap'), ]), 
			'common.tenantApplicationDepositNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Catatan: '), note('Pemilik menyetujui aplikasi, ketika penyewa membayar uang jaminan, utilitas, dan pembayaran sewa satu bulan di muka.'), ]), 
			'common.whatsapp' => 'Whatsapp',
			'common.applicationList' => 'Daftar Aplikasi',
			'common.viewDetails' => 'Lihat Detail',
			'common.searchHint' => '${_root.common.search}...',
			'common.home' => 'Beranda',
			'common.dashboard' => 'Dasbor',
			'common.tenants' => 'Penyewa',
			'common.maintenance' => 'Perawatan',
			'common.maintenanceList' => 'Daftar Perawatan',
			'common.maintenanceReport' => 'Laporan Perawatan',
			'common.labor' => 'Tenaga Kerja',
			'common.applications' => 'Aplikasi',
			'common.rentInvitation' => 'Undangan Sewa',
			'common.payment' => 'Pembayaran',
			'common.rentPayment' => 'Pembayaran Sewa',
			'common.depositUtilityPayment' => 'Pembayaran Deposit & Utilitas',
			'common.refundRequest' => 'Permintaan Pengembalian Dana',
			'common.withdrawRequest' => 'Permintaan Penarikan',
			'common.myProperty' => 'Properti Saya',
			'common.myRent' => 'Sewa Saya',
			'common.wishlist' => 'Daftar Keinginan',
			'common.properties' => 'Properti',
			'common.allProperties' => 'Semua Properti',
			'common.totalPropery' => 'Total Properti',
			'common.occupied' => 'Terisi',
			'common.vacant' => 'Kosong',
			'common.accounting' => 'Akuntansi',
			'common.totalIncome' => 'Total Pendapatan',
			'common.totalExpense' => 'Total Pengeluaran',
			'common.currentBalance' => 'Saldo Saat Ini',
			'common.totalWithdrawal' => 'Total (Penarikan)',
			'common.totalProperties' => 'Total Properti',
			'common.totalTenant' => 'Total Penyewa',
			'common.totalRentPaid' => 'Total Sewa Terbayar',
			'common.totalRentDue' => 'Total Sewa Tertunggak',
			'common.totalApplication' => 'Total Aplikasi',
			'common.pendingApplication' => 'Aplikasi Tertunda',
			'common.processingApplication' => 'Aplikasi Diproses',
			'common.approveApplication' => 'Aplikasi Disetujui',
			'common.rejectApplication' => 'Aplikasi Ditolak',
			'common.maintenanceCost' => 'Biaya Perawatan',
			'common.transactionSummary' => 'Ringkasan Transaksi',
			'common.maintenanceRequest' => 'Permintaan Perawatan',
			'common.notifications' => 'Pemberitahuan',
			'common.myProperties' => 'Properti Saya',
			'common.recommendationProperties' => 'Properti Rekomendasi',
			'common.laborList' => 'Daftar Tenaga Kerja',
			'common.addLabor' => 'Tambah Tenaga Kerja',
			'common.laborDetails' => 'Detail Tenaga Kerja',
			'common.laborSalary' => 'Gaji Tenaga Kerja',
			'common.editLabor' => 'Edit Tenaga Kerja',
			'common.addNewLabor' => 'Tambah Tenaga Kerja Baru',
			'common.enterAmount' => 'Masukkan Jumlah',
			'common.maintenanceDetails' => 'Detail Perawatan',
			'common.laborName' => 'Nama Tenaga Kerja',
			'common.comment' => 'Komentar',
			'common.image' => 'Gambar',
			'common.complete' => 'Selesai',
			'common.details' => 'Detail',
			'common.title' => 'Judul',
			'common.date' => 'Tanggal',
			'common.reason' => 'Alasan',
			'common.edit' => 'Edit',
			'common.property' => 'Properti',
			'common.completeYourProfile' => 'Lengkapi Profil Anda',
			'common.profileImage' => 'Gambar Profil',
			'common.imagePickHint' => 'Hanya gambar JPEG & PNG dengan ukuran maks 120x120 piksel.',
			'common.invoiceId' => 'ID Faktur',
			'common.depositAmount' => 'Jumlah Deposit',
			'common.landlordPhone' => 'Telepon Pemilik',
			'common.rentalAdvance' => 'Sewa (Muka)',
			'common.totalAmount' => 'Total Jumlah',
			'common.rentAmount' => 'Jumlah Sewa',
			'common.adminCharge' => 'Biaya Admin',
			'common.editAccount' => 'Edit Akun',
			'common.addNewAccount' => 'Tambah Akun Baru',
			'common.transactionId' => 'ID Transaksi',
			'common.transactionType' => 'Jenis Transaksi',
			'common.requestDate' => 'Tanggal Permintaan',
			'common.amount' => 'Jumlah',
			'common.fee' => 'Biaya',
			'common.paymentStatus' => 'Status Pembayaran',
			'common.generatedTime' => 'Waktu Dibuat',
			'common.systemGeneratedReportHint' => ({required InlineSpan appName}) => TextSpan(children: [ const TextSpan(text: 'Ini adalah laporan yang dibuat oleh sistem dari '), appName, ]), 
			'common.withdrawHistory' => 'Riwayat Penarikan',
			'common.history' => 'Riwayat',
			'common.withdrawAmount' => 'Jumlah Penarikan',
			'common.availableBalance' => 'Saldo Tersedia',
			'common.withdrawCharge' => 'Biaya Penarikan',
			'common.paymentMethod' => 'Metode Pembayaran',
			'common.requestSendSuccess' => 'Permintaan berhasil dikirim!',
			'common.paymentReceiptSubmitSuccess' => 'Bukti pembayaran berhasil dikirimkan.',
			'common.refundReason' => 'Alasan Pengembalian Dana',
			'common.note' => 'Catatan',
			'common.refundReceiveSuccess' => 'Pengembalian dana berhasil diterima.',
			'common.downloadPaymentReceipt' => 'Unduh Bukti Pembayaran',
			'common.invoice' => 'Faktur',
			'common.selectPropertyToSeeInvoice' => 'Pilih properti untuk melihat nomor faktur...',
			'common.bankAccName' => 'Nama Akun Bank',
			'common.bankName' => 'Nama Bank',
			'common.bankAccNum' => 'Nomor Akun Bank',
			'common.thankYou' => 'Terima Kasih!',
			'common.basicInfo' => 'Informasi Dasar',
			'common.descriptionPricing' => 'Deskripsi & Harga',
			'common.contact' => 'Kontak',
			'common.photos' => 'Foto',
			'common.successfullySubmitted' => 'Berhasil dikirimkan!',
			'common.editProperty' => 'Edit Properti',
			'common.addNewProperty' => 'Tambah Properti Baru',
			'common.propertyManageRequestSuccess' => 'Iklan Anda telah dikirimkan untuk ditinjau.',
			'common.postAnotherProperty' => 'Posting Properti Lain',
			'common.browseYourProperty' => 'Jelajahi Properti Anda',
			'common.stepIndicator' => ({required InlineSpan step, required InlineSpan totalSteps}) => TextSpan(children: [ const TextSpan(text: 'Langkah '), step, const TextSpan(text: ' dari '), totalSteps, ]), 
			'common.whatWouldYouLikeToPost' => 'Apa yang Ingin Anda Posting?',
			'common.category' => 'Kategori',
			'common.invalidCategory' => 'Kategori Tidak Valid',
			'common.unitNumber' => 'Nomor Unit',
			'common.sqft' => 'kaki persegi',
			'common.propertySizeMustBeGreaterThan0' => 'Ukuran properti harus lebih besar dari nol',
			'common.whatAreTheFacility' => 'Apa saja fasilitasnya?',
			'common.whatAreTheAmenity' => 'Apa saja aksesoriya?',
			'common.parkingLot' => 'Tempat Parkir',
			'common.houseType' => 'Jenis Rumah',
			'common.value' => 'Nilai',
			'common.unitLotSize' => 'Ukuran Unit / Lot',
			'common.landSize' => 'Ukuran Tanah',
			'common.acres' => 'ekar',
			'common.roomSize' => 'Ukuran Kamar',
			'common.askTenantPreference' => 'Apa preferensi penyewa Anda?',
			'common.couple' => 'Pasangan',
			'common.describeTheProperty' => ({required String propertyType}) => 'Jelaskan ${propertyType}',
			'common.adTitle' => 'Judul Iklan',
			'common.minimumRentalPeriod' => 'Periode Sewa Minimum',
			'common.whatsappNumber' => 'Nomor ${_root.common.whatsapp}',
			'common.hideOrDisplayEmail' => 'Sembunyikan atau tampilkan alamat email',
			'common.thankYouForPostingProperty' => ({required String appName}) => 'Terima kasih telah memposting di ${appName}!',
			'common.propertyList' => 'Daftar Properti',
			'common.newInviteRent' => 'Undangan Sewa Baru',
			'common.rentAgreement' => 'Perjanjian Sewa',
			'common.rentDetails' => 'Detail Sewa',
			'common.landlordRentInvitationPendingNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Catatan: '), note('Mohon tunggu penyewa menerima undangan.'), ]), 
			'common.rent' => 'Sewa',
			'common.editTenant' => 'Edit Penyewa',
			'common.addNewTenant' => 'Tambah Penyewa Baru',
			'common.shareInstallLink' => 'Bagikan Tautan Instalasi',
			'common.tenantList' => 'Daftar Penyewa',
			'common.editMaintenanceRequest' => 'Edit Permintaan Perawatan',
			'common.addNewMaintenance' => 'Tambah Perawatan Baru',
			'common.landlordId' => 'ID Pemilik',
			'common.tenantAgrementUnderReviewNote' => ({required InlineSpanBuilder note}) => TextSpan(children: [ const TextSpan(text: 'Catatan '), note('Perjanjian Anda sedang ditinjau. Mohon tunggu sampai pemilik menyetujui sewa Anda.'), ]), 
			'common.editReview' => 'Edit Ulasan',
			'common.writeAReview' => 'Tulis ulasan',
			'common.selectRating' => 'Pilih Peringkat',
			'common.enterYourOpinion' => 'Masukkan Pendapat Anda',
			'common.askToEnterReviewMsg' => 'Masukkan pesan ulasan',
			'common.pressBackAgainToExit' => 'Tekan kembali lagi untuk keluar.',
			'common.selectPaymentMethod' => 'Pilih Metode Pembayaran',
			'common.filter' => 'Filter',
			'common.perMonth' => '/1 Bulan',
			'common.searchHintWithAppName' => ({required String appName}) => 'Cari apa pun di ${appName}...',
			'common.propertyInfo' => 'Info Properti',
			'common.units' => 'Unit',
			'common.depositPeriod' => 'Periode Deposit',
			'common.facilitiesList' => 'Daftar Fasilitas',
			'common.facility' => 'Fasilitas',
			'common.amenity' => 'Aksesori',
			'common.amenitiesList' => 'Daftar Aksesori',
			'common.addNewFacility' => 'Tambah Fasilitas Baru',
			'common.editFacility' => 'Edit Fasilitas',
			'common.facilityName' => 'Nama Fasilitas',
			'common.amenityName' => 'Nama Aksesori',
			'common.addNewAmenity' => 'Tambah Aksesori Baru',
			'common.editAmenity' => 'Edit Aksesori',
			'common.family' => 'Keluarga',
			'common.lateFee' => 'Denda Keterlambatan',
			'common.lateFeeAfterDays' => '${_root.common.lateFee} Setelah (Hari)',
			'common.propertyPricing' => ({required String propertyType}) => 'Harga ${propertyType}',
			'common.thankYouSoMuchYouHaveJustPublishedYourProperty' => 'Terima kasih banyak, Anda baru saja mempublikasikan properti Anda',
			'common.titleAndDescription' => 'Judul & Deskripsi',
			'common.rentPricing' => 'Harga Sewa',
			'common.step' => 'Langkah',
			'common.of' => 'DARI',
			'common.pricing' => 'Harga',
			'common.sameRentForAllUnit' => 'Sewa yang sama untuk semua unit',
			'common.unit' => 'unit',
			'common.pleaseSelectAnUnitFirst' => 'Pilih unit terlebih dahulu.',
			'common.saleAmount' => 'Jumlah Penjualan',
			'common.selectCategory' => 'Pilih Kategori',
			'common.pleaseSelectACategory' => 'Pilih kategori',
			'common.pleaseEnterAdTitle' => 'Masukkan judul iklan',
			'common.addCoverPhoto' => 'Tambah Foto Sampul',
			'common.findAProperty' => 'Temukan properti',
			'common.categories' => 'Kategori',
			'common.recmmendedProperties' => 'Properti yang Direkomendasikan',
			'common.recentSearch' => 'Pencarian Terbaru',
			'common.pleaseEnterYourAccountNumber' => 'Masukkan nomor akun Anda.',
			'common.pleaseSelectALanguageToContinue' => 'Pilih bahasa untuk melanjutkan.',
			'common.subscribe' => 'Berlangganan',
			'common.noFacilitiesFound' => 'Tidak ada fasilitas yang ditemukan!',
			'common.invalidLaborDetailsPleaseTryAgain' => 'Detail tenaga kerja tidak valid, coba lagi',
			'common.maintenanceWork' => 'Pekerjaan perawatan',
			'common.selectLabor' => 'Pilih Tenaga Kerja',
			'common.enterMaintenanceCost' => 'Masukkan biaya perawatan',
			'common.pleaseEnterMaintenanceCost' => 'Masukkan biaya perawatan',
			'common.writeComment' => 'Tulis komentar',
			'common.maintenancePending' => 'Perawatan Tertunda',
			'common.yourEarnings' => 'Penghasilan Anda',
			'common.totalPaid' => 'Total Terbayar',
			'common.linkANewBankAccount' => 'Hubungkan akun bank baru',
			'common.payoutRequest' => 'Permintaan Pembayaran',
			'exceptions.somethingWentWrong' => 'Terjadi kesalahan, coba lagi',
			'exceptions.noNidPassport' => 'Tidak ada gambar KTP/Paspor yang diberikan.',
			'exceptions.noRentPropertyFound' => 'Tidak ada properti sewa ditemukan untuk penyewa ini.',
			'exceptions.noPropertyFoundWithKeyWord' => 'Tidak ada properti ditemukan!\nCoba dengan kata kunci berbeda',
			'exceptions.noSubscriptionFoundRefreshPage' => 'Tidak ada paket langganan ditemukan!\nSegarkan halaman dan coba lagi.',
			'exceptions.invalidApiDataRefreshPage' => ({required String dataType}) => 'Info ${dataType} tidak valid! Segarkan halaman dan coba lagi.',
			'exceptions.invalidDownloadUrl' => 'URL unduhan tidak valid!',
			'exceptions.failedToSaveFile' => ({required String error}) => 'Gagal menyimpan berkas! ${error}',
			'exceptions.errorOpeningFile' => ({required String error}) => 'Kesalahan saat membuka berkas! ${error}',
			'exceptions.noVehicleInfoProvided' => 'Tidak ada informasi kendaraan yang diberikan.',
			'exceptions.yourApplicationRejected' => 'Aplikasi Anda telah ditolak',
			'exceptions.noApplicationFoundHint.template' => ({required String subject}) => 'Tidak ada aplikasi ditemukan!\n${subject} akan ditampilkan di sini jika tersedia.',
			'exceptions.noApplicationFoundHint.subjects.tenant' => 'Aplikasi Anda',
			'exceptions.noApplicationFoundHint.subjects.landlord' => 'Aplikasi Penyewa',
			'exceptions.noPropertyFoundHint.landlordHome' => 'Tidak ada properti ditemukan!\nCoba tambahkan properti untuk dilihat di sini.',
			'exceptions.noPropertyFoundHint.tenantRecommended' => 'Tidak ada Properti Rekomendasi ditemukan\nCoba lagi nanti.',
			'exceptions.noPropertyFoundHint.tenantAllProperty' => 'Properti tidak tersedia\nCoba lagi nanti.',
			'exceptions.noImageProvided' => 'Tidak Ada Gambar Diberikan',
			'exceptions.noStatusMaintenantFound.landlord' => ({required Object status}) => 'Tidak ada perawatan ${status} ditemukan.',
			'exceptions.noStatusMaintenantFound.tenant' => 'Tidak ada perawatan ditemukan! Anda dapat membuat permintaan perawatan untuk melihatnya di sini.',
			'exceptions.noDepositFound' => 'Tidak ada uang jaminan ditemukan!\nAnda dapat melihat uang jaminan jika tersedia',
			'exceptions.noRentPaymentFound' => 'Tidak ada pembayaran sewa ditemukan!\nAnda dapat melihat pembayaran sewa jika tersedia',
			'exceptions.transactionSummaryApiException' => 'Gagal mendapatkan ringkasan transaksi.',
			'exceptions.noWithdrawRequestFound' => 'Tidak ada permintaan ditemukan!\nCoba buat permintaan penarikan untuk melihatnya di sini.',
			'exceptions.withdrawRequestNotApproved' => 'Permintaan penarikan ini belum disetujui!.',
			'exceptions.nonZeroError' => 'Masukkan jumlah yang valid lebih besar dari nol.',
			'exceptions.minAmountError' => ({required String minValue}) => 'Jumlah harus minimal ${minValue}.',
			'exceptions.maxAmountError' => ({required String maxValue}) => 'Jumlah tidak boleh melebihi ${maxValue}.',
			'exceptions.selectPaymentMethodHint' => 'Pilih metode pembayaran terlebih dahulu.',
			'exceptions.noStatusRefundReqFound.landlord' => ({required Object status}) => 'Tidak ada permintaan pengembalian dana ${status} ditemukan!\nAnda dapat melihat permintaan pengembalian dana di sini jika tersedia.',
			'exceptions.noStatusRefundReqFound.tenant' => 'Tidak ada permintaan pengembalian dana ditemukan!\nAnda dapat membuat permintaan pengembalian dana untuk melihatnya di sini.',
			'exceptions.refundRequestHint.inTenantList' => 'Penyewa akan menyetujui pengembalian dana ketika dia mendapatkan uangnya kembali',
			'exceptions.refundRequestHint.tenantReqSuccess' => 'Kami akan meninjau permintaan Pengembalian Dana & menyetujuinya dalam 24 jam.',
			'exceptions.oneToTenRequiredField' => ({required String value}) => 'Pilih jumlah ${value}',
			'exceptions.invalidDateRange' => 'Rentang tanggal tidak valid.',
			'exceptions.valueMustBeGreaterThanZero' => ({required String value}) => '${value} harus lebih besar dari nol.',
			'exceptions.editProperty.rentalChange' => 'Properti sewa sedang berubah. Hanya berlaku (efektif) untuk pembayaran sewa bulan berikutnya.',
			'exceptions.editProperty.deleteOnRent' => 'Properti Anda sudah disewa oleh penyewa. Tidak dapat menghapusnya sampai penyewa dihapus terlebih dahulu',
			'exceptions.editProperty.alreayRented' => 'Properti ini sudah disewa. Coba lagi nanti.\nAtau Anda dapat menghubungi pemilik untuk informasi lebih lanjut.',
			'exceptions.rentInvitation.landlordNoRentInvitation' => 'Tidak ada undangan sewa ditemukan!\nCoba buat undangan sewa untuk melihatnya di sini.',
			'exceptions.rentInvitation.tenantNoRentInvitation' => 'Tidak ada undangan sewa ditemukan!\nAnda dapat melihat undangan sewa di sini jika tersedia.',
			'exceptions.notenantFoundList' => 'Tidak ada penyewa!\nCoba tambahkan penyewa untuk dilihat di sini.',
			'exceptions.noFeaturesProvided' => 'Tidak ada fitur yang diberikan.',
			'exceptions.noNotificationFound' => 'Tidak ada pemberitahuan tersedia.\nAnda dapat melihat pemberitahuan Anda di sini jika tersedia.',
			'exceptions.noFacilitiesFound' => 'Tidak ada fasilitas ditemukan.',
			'exceptions.noAmenitiesFound' => 'Tidak ada aksesori ditemukan!',
			'exceptions.noLaborFound' => 'Tidak ada tenaga kerja ditemukan\nCoba lagi nanti.',
			'exceptions.areYouSureYouWantToRemoveThisUnit' => 'Apakah Anda yakin ingin menghapus unit ini?',
			'prompt.logout.title' => _root.common.logout,
			'prompt.logout.message' => 'Apakah Anda yakin ingin keluar?',
			'prompt.application.rejectTitle' => 'Mengapa Anda menolak aplikasi ini?',
			'prompt.application.applicationSent.successfully' => 'Aplikasi berhasil dikirim!',
			'prompt.application.applicationSent.sucessDescription' => 'Anda dapat melihat aplikasi ini di daftar aplikasi Anda',
			'prompt.labor.delete.title' => 'Hapus Tenaga Kerja?',
			'prompt.labor.delete.description' => 'Apakah Anda yakin ingin menghapus tenaga kerja ini?',
			'prompt.maintenanceRequest.rejectTitle' => 'Mengapa permintaan ini ditolak?',
			'prompt.maintenanceRequest.processTitle' => 'Apakah Anda yakin Memproses permintaan Perawatan ini?',
			'prompt.maintenanceRequest.completeTitle' => 'Pekerjaan selesai?',
			'prompt.withdrawMethod.deleteTitle' => 'Hapus Metode Penarikan?',
			'prompt.withdrawMethod.deleteDescription' => 'Apakah Anda yakin ingin menghapus metode penarikan ini?',
			'prompt.unsavedChanges.title' => 'Apakah Anda yakin ingin kembali?',
			'prompt.unsavedChanges.message' => 'Bidang yang diubah tidak akan disimpan!',
			'prompt.property.delete.title' => 'Hapus Properti?',
			'prompt.property.delete.message' => 'Apakah Anda yakin ingin menghapus properti ini?',
			'prompt.rentInvitation.landlordApprove.title' => 'Apakah Anda yakin ingin menyetujui sewa ini?',
			'prompt.rentInvitation.landlordApprove.description' => 'Pastikan Anda telah meninjau perjanjian yang ditandatangani oleh penyewa.',
			'prompt.rentInvitation.tenantAccept.title' => 'Apakah Anda yakin ingin menerima undangan ini?',
			'prompt.rentInvitation.tenantAccept.description' => 'Pastikan Anda telah mengunduh berkas PDF perjanjian!',
			'prompt.sessionExpired.title' => 'Sesi kedaluwarsa',
			'prompt.sessionExpired.message' => 'Sesi Anda telah kedaluwarsa. Silakan masuk kembali',
			'prompt.sessionExpired.action' => 'Masuk',
			'prompt.noInternet.title' => 'Tidak Ada Koneksi Internet',
			'prompt.noInternet.message' => 'Silakan periksa koneksi jaringan Wi-Fi/seluler Anda dan coba lagi',
			'prompt.noInternet.action' => 'Coba Lagi',
			'prompt.permissionHandler.title' => 'Izin diperlukan!',
			'prompt.permissionHandler.message' => 'Anda perlu memberikan izin di pengaturan aplikasi. Apakah Anda ingin membuka pengaturan sekarang?',
			'prompt.imagePicker.title' => 'Pilih Opsi',
			'prompt.imagePicker.gallery' => 'Galeri',
			'prompt.imagePicker.camera' => 'Kamera',
			'prompt.verificationDialog.title' => 'Verifikasi Email Anda',
			'prompt.verificationDialog.message' => 'Kami telah mengirim email kode verifikasi',
			'prompt.verificationDialog.messageWithEmail' => ({required String? email}) => '${_root.prompt.verificationDialog.message} ke ${email}',
			'prompt.notification.clearTitle' => 'Bersihkan notifikasi?',
			'prompt.notification.clearMessage' => 'Apakah Anda yakin ingin membersihkan semua notifikasi?',
			'prompt.genericDeletePrompt.title' => ({required String item}) => 'Apakah Anda ingin menghapus ${item} ini',
			'prompt.subscriptionModal.title' => 'Langganan Kedaluwarsa!',
			'prompt.subscriptionModal.message' => 'Silakan berlangganan untuk melanjutkan.',
			'form.fullName.label' => _root.common.fullName,
			'form.fullName.hint' => 'Masukkan ${_root.common.fullName}',
			'form.fullName.errors.required' => 'Masukkan ${_root.common.fullName} Anda',
			'form.email.label' => _root.common.email,
			'form.email.hint' => 'Masukkan ${_root.common.email} Anda',
			'form.email.errors.required' => 'Masukkan alamat ${_root.common.email} Anda',
			'form.email.errors.invalid' => '⦸ Email Tidak Valid, Coba Lagi',
			'form.password.label' => _root.common.password,
			'form.password.hint' => '* * * * * * * *',
			'form.password.errors.required' => 'Masukkan ${_root.common.password} Anda',
			'form.password.errors.minLength' => ({required Object count}) => 'Kata sandi harus minimal ${count} karakter!',
			'form.confirmPassword.label' => 'Konfirmasi ${_root.common.password}',
			'form.confirmPassword.hint' => '* * * * * * * *',
			'form.confirmPassword.errors.required' => 'Masukkan ${_root.common.password} Anda',
			'form.confirmPassword.errors.notMatched' => 'Konfirmasi kata sandi tidak cocok!',
			'form.mobileNumber.label' => _root.common.mobileNumber,
			'form.mobileNumber.hint' => '(+60) 555-0123',
			'form.mobileNumber.errors.required' => 'Masukkan ${_root.common.mobileNumber} Anda',
			'form.address1.label' => '${_root.common.address} 1',
			'form.address1.hint' => 'Nomor rumah dan nama jalan',
			'form.address1.errors.required' => 'Masukkan ${_root.form.address1.label} Anda',
			'form.address2.label' => '${_root.common.address} 2',
			'form.address2.hint' => 'Apartemen, suite, unit, dll',
			'form.address2.errors.required' => 'Masukkan ${_root.form.address2.label} Anda',
			'form.postalCode.label' => _root.common.postalCode,
			'form.postalCode.hint' => 'Masukkan ${_root.common.postalCode}',
			'form.postalCode.errors.required' => 'Masukkan ${_root.common.postalCode} Anda',
			'form.city.label' => _root.common.city,
			'form.city.hint' => 'Masukkan nama ${_root.common.city}.',
			'form.city.errors.required' => 'Masukkan nama ${_root.common.city} Anda.',
			'form.state.label' => _root.common.state,
			'form.state.hint' => 'Masukkan nama ${_root.common.state}.',
			'form.state.errors.required' => 'Masukkan nama ${_root.common.state} Anda.',
			'form.country.label' => _root.common.country,
			'form.country.hint' => 'Pilih ${_root.common.country}.',
			'form.country.errors.required' => 'Pilih ${_root.common.country} Anda',
			'form.otp.errors.required' => 'Masukkan OTP.',
			'form.otp.errors.invalid' => 'Masukkan OTP yang benar.',
			'form.title.label' => 'Judul',
			'form.title.hint' => 'Masukkan judul',
			'form.title.errors.required' => 'Masukkan judul',
			'form.date.label' => ({required String label}) => '${label}',
			'form.date.hint' => ({required String label}) => 'Pilih ${_root.form.date.label(label: label)}',
			'form.date.errors.required' => ({required String label}) => 'Pilih ${_root.form.date.label(label: label)}',
			'form.reason.label' => 'Alasan',
			'form.reason.hint' => 'Masukkan alasan',
			'form.reason.errors.required' => 'Masukkan alasan',
			'form.withdrawMethod.label' => _root.common.withdrawMethod,
			'form.withdrawMethod.hint' => 'Pilih ${_root.common.withdrawMethod}',
			'form.withdrawMethod.errors.required' => 'Pilih ${_root.common.withdrawMethod}',
			'form.fileField.label' => ({required String label}) => '${label}',
			'form.fileField.hint' => ({required String label}) => 'Unggah ${label}',
			'form.fileField.errors.required' => ({required String label}) => 'Pilih ${label}',
			'form.note.label' => ({required String note}) => '${note}',
			'form.note.hint' => ({required String note}) => 'Masukkan ${_root.form.note.label(note: note)}',
			'form.note.errors.required' => ({required String note}) => 'Masukkan ${_root.form.note.label(note: note)}',
			'form.gender.label' => _root.common.gender,
			'form.gender.hint' => 'Pilih ${_root.common.gender}',
			'form.gender.errors.required' => 'Pilih ${_root.common.gender}',
			'form.anyField.label' => ({required String label}) => '${label}',
			'form.anyField.hint' => ({required String label}) => 'Masukkan ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.required' => ({required String label}) => 'Masukkan ${_root.form.anyField.label(label: label)}',
			'form.anyField.errors.invalid' => ({required String label}) => 'Masukkan ${_root.form.anyField.label(label: label)} yang valid',
			'form.anyDropdown.label' => ({required String label}) => '${label}',
			'form.anyDropdown.hint' => ({required String label}) => 'Pilih ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.required' => ({required String label}) => 'Pilih ${_root.form.anyDropdown.label(label: label)}',
			'form.anyDropdown.errors.invalid' => ({required String label}) => 'Pilih ${_root.form.anyDropdown.label(label: label)} yang valid',
			'action.next' => 'Berikutnya',
			'action.getStarted' => 'Mulai',
			'action.skip' => 'Lewati',
			'action.select' => 'Pilih',
			'action.save' => 'Simpan',
			'action.signIn' => 'Masuk',
			'action.signUp' => 'Daftar',
			'action.kContinue' => 'Lanjutkan',
			'action.clearAll' => 'Bersihkan Semua',
			'action.cancelRenting' => _root.common.cancelRenting,
			'action.send' => 'Kirim',
			'action.pay' => 'Bayar',
			'action.remove' => 'Hapus',
			'action.goBack' => 'Kembali',
			'action.buyNow' => 'Beli Sekarang',
			_ => null,
		} ?? switch (path) {
			'action.no' => 'Tidak',
			'action.open' => 'Buka',
			'action.addProperty' => 'Tambah Properti',
			'action.process' => 'Proses',
			'action.approve' => 'Setujui',
			'action.reject' => 'Tolak',
			'action.viewRent' => 'Lihat Sewa',
			'action.openNavigationMenu' => 'Buka menu navigasi',
			'action.seeAll' => 'Lihat Semua',
			'action.update' => 'Perbarui',
			'action.printTransaction' => 'Cetak Transaksi',
			'action.payoutRequest' => 'Permintaan Pembayaran',
			'action.addNew' => '+ Tambah Baru',
			'action.sendRequest' => 'Kirim Permintaan',
			'action.print' => 'Cetak',
			'action.requestForRefund' => 'Minta Pengembalian Dana',
			'action.previous' => 'Sebelumnya',
			'action.delete' => 'Hapus',
			'action.applyProperty' => 'Ajukan Properti',
			'action.viewApplication' => 'Lihat Aplikasi',
			'action.inviteTenant' => 'Undang Penyewa',
			'action.inviteRent' => 'Undang Sewa',
			'action.cancel' => 'Batal',
			'action.accept' => 'Terima',
			'action.submit' => 'Kirim',
			'action.yes' => 'Ya',
			'action.okay' => 'Oke',
			'action.confirm' => 'Konfirmasi',
			'action.apply' => 'Terapkan',
			'action.reset' => 'Setel Ulang',
			'action.retry' => 'Coba Lagi',
			'action.viewAll' => 'Lihat Semua',
			'action.addMore' => 'Tambah Lagi',
			'action.done' => 'Selesai',
			'pages.language.appbarTitle' => '${_root.action.select} ${_root.common.language}',
			'pages.onboard.onboardData.data1.title' => 'Temukan Properti Anda',
			'pages.onboard.onboardData.data1.description' => 'Kami membuatnya mudah untuk menemukan tempat yang sesuai dengan hidup Anda — baik itu kamar, apartemen, atau rumah.',
			'pages.onboard.onboardData.data2.title' => 'Apartemen Di Kota',
			'pages.onboard.onboardData.data2.description' => 'Kami menghemat waktu Anda dengan segera mencocokkan Anda dengan properti sempurna sebelum hilang sehingga Anda dapat menikmati rumah baru Anda, atau daftarkan properti Anda sendiri secara gratis.',
			'pages.onboard.onboardData.data3.title' => 'Rumah Kenyamanan Anda',
			'pages.onboard.onboardData.data3.description' => 'Jika Anda mencari tempat tinggal, lihatlah rumah sewa kami. Kami memiliki beragam rumah untuk Anda pilih dari seluruh negeri.',
			'pages.signIn.title' => 'Selamat Datang Kembali',
			'pages.signIn.subtitle' => 'Masuk sekarang untuk memulai perjalanan yang menakjubkan.',
			'pages.signIn.extra.rememberMe' => 'Ingat Saya',
			'pages.signIn.extra.signUpNavigator' => ({required InlineSpanBuilder getStarted}) => TextSpan(children: [ const TextSpan(text: 'Belum punya akun? '), getStarted(_root.action.getStarted), ]), 
			'pages.signIn.extra.forgotPassword' => '${_root.common.forgotPassword}?',
			'pages.forgotPassword.title' => 'Lupa kata sandi',
			'pages.forgotPassword.subtitle' => 'Masukkan Alamat email Anda untuk memulihkan kata sandi Anda.',
			'pages.otpVerification.title' => 'Verifikasi',
			'pages.otpVerification.subtitle' => ({required String email}) => 'Pin 6 digit telah dikirim ke alamat email Anda. ${email}',
			'pages.otpVerification.extra.codeResend.codeSendIn' => ({required Object minutes, required Object seconds}) => 'Kode dikirim dalam ${minutes}:${seconds}',
			'pages.otpVerification.extra.codeResend.resendCode' => ({required InlineSpanBuilder resendCode}) => TextSpan(children: [ const TextSpan(text: ' '), resendCode('Kirim ulang kode'), const TextSpan(text: ' '), ]), 
			'pages.resetPassword.title' => 'Atur ulang kata sandi',
			'pages.resetPassword.subtitle' => 'Atur ulang kata sandi Anda untuk pemulihan dan masuk ke akun Anda',
			'pages.resetPassword.extra.dialog.title' => 'Berhasil diubah!',
			'pages.resetPassword.extra.dialog.subtitle' => 'Masuk dengan kata sandi baru Anda.\n Mengarahkan Anda ke Masuk...',
			'pages.signUp.title' => 'Buat Akun',
			'pages.signUp.subtitle' => 'Daftar sekarang untuk memulai perjalanan yang menakjubkan',
			'pages.signUp.extra.signInNavigator' => ({required InlineSpanBuilder signIn}) => TextSpan(children: [ const TextSpan(text: 'Sudah punya akun? '), signIn(_root.action.signIn), ]), 
			'pages.welcome.title' => 'Siapa Anda?',
			'pages.welcome.subtitle' => 'Silakan pilih opsi di bawah ini.',
			'pages.welcome.extra.landlordTag' => 'Kelola properti Anda sendiri',
			'pages.welcome.extra.tenantTag' => 'Masuk ke akun sewa Anda',
			'pages.aboutUs.appbarTitle' => _root.common.aboutUs,
			'pages.termsAndConditions.appbarTitle' => _root.common.termsAndConditions,
			'pages.notificationList.appbarTitle' => 'Pemberitahuan',
			'pages.contactUs.appbarTitle' => _root.common.contactUs,
			'pages.contactUs.extra.messageHint' => 'Pesan...',
			'pages.cancelRenting.appbarTitle' => _root.common.cancelRenting,
			'pages.cancelRenting.title' => 'Mengapa Anda ${_root.common.cancelRenting}?',
			'pages.cancelRenting.form.reason.hint' => 'Tulis alasan',
			'pages.cancelRenting.form.reason.errors.required' => 'Masukkan alasan pembatalan sewa',
			'pages.invoiceDetails.appbarTitle' => _root.common.viewDetails,
			'pages.offlinePayment.appbarTitle' => 'Pembayaran Offline',
			'pages.offlinePayment.form.paymentNote.label' => 'Catatan Pembayaran (${_root.common.optional})',
			'pages.offlinePayment.form.paymentNote.hint' => 'Masukkan beberapa teks...',
			'pages.offlinePayment.extra.payAmount' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Jumlah Bayar: '), amount, ]), 
			'pages.offlinePayment.extra.accountHolderName' => 'Nama Pemegang Akun',
			'pages.offlinePayment.extra.accountNumber' => 'Nomor Akun',
			'pages.offlinePayment.extra.swiftCode' => 'Kode Swift',
			'pages.offlinePayment.extra.branch' => 'Cabang',
			'pages.offlinePayment.extra.fileTypeHint' => ({required InlineSpanBuilder fileType, required InlineSpanBuilder fileSize}) => TextSpan(children: [ const TextSpan(text: 'Pilih hanya berkas format '), fileType('JPG, PNG,PDF'), const TextSpan(text: ' Atau '), fileType('DOC'), const TextSpan(text: '. Ukuran berkas '), fileSize('2000 KB'), ]), 
			'pages.paymentStatus.success.actionButton' => 'Lihat Faktur',
			'pages.paymentStatus.success.title' => _root.common.thankYou,
			'pages.paymentStatus.success.description' => 'Kami akan meninjau pembayaran & menyetujuinya dalam 24 jam.',
			'pages.paymentStatus.fail.actionButton' => 'Coba Lagi',
			'pages.paymentStatus.fail.title' => 'Ups! Pembayaran Gagal',
			'pages.paymentStatus.fail.description' => 'Transaksi Anda gagal karena adanya kesalahan teknis.',
			'pages.propertyDetails.extra.landlord' => ({required InlineSpan landlordName}) => TextSpan(children: [ TextSpan(text: '${_root.common.landlord}: '), landlordName, ]), 
			'pages.propertyDetails.extra.ratingReviews' => ({required InlineSpan rating, required InlineSpanBuilder reviews}) => TextSpan(children: [ rating, const TextSpan(text: ' '), reviews(_root.common.reviews), ]), 
			'pages.propertyDetails.extra.features' => ({required InlineSpanBuilder fa}) => TextSpan(children: [ const TextSpan(text: 'Fitur '), fa('(Fasilitas & Aksesori)'), ]), 
			'pages.propertyDetails.extra.selectRentalPeriod' => 'Pilih Periode Sewa',
			'pages.propertyDetails.extra.writeAReview' => '+ Tulis ulasan',
			'pages.search.appbarTitle' => 'Cari',
			'pages.search.extra.hint' => 'Cari bidang tanah, apartemen, kamar...',
			'pages.search.extra.noRecentSearch' => 'Anda tidak memiliki pencarian terbaru.',
			'pages.subscriptionPlan.appbarTitle' => 'Pilih Paket Anda',
			'pages.subscriptionPlan.extra.subscriptionPaymentSuccess' => 'Pembayaran langganan berhasil.\nAnda dapat mengakses fitur yang dilanggan sekarang.',
			'pages.landlordMaintenanceReport.totalMaintenanceCost' => ({required InlineSpan amount}) => TextSpan(children: [ const TextSpan(text: 'Total Biaya Perawatan: '), amount, ]), 
			'pages.landlordMaintenanceReport.maintenancePending' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.pending}',
			'pages.landlordMaintenanceReport.maintenanceProcessing' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.processing}',
			'pages.landlordMaintenanceReport.maintenanceCompleted' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.completed}',
			'pages.landlordMaintenanceReport.maintenanceRejected' => '${_root.common.maintenance} ${_root.enums.maintenanceStatus.rejected}',
			'enums.propertyStatus.allProperty' => 'Semua Properti',
			'enums.propertyStatus.pending' => 'Tertunda',
			'enums.propertyStatus.active' => 'Aktif',
			'enums.propertyStatus.inactive' => 'Nonaktif',
			'enums.propertyStatus.rejected' => 'Ditolak',
			'enums.propertyType.rent' => 'Sewa',
			'enums.propertyType.sale' => 'Jual',
			'enums.propertyCategory.apartment' => 'Apartemen',
			'enums.propertyCategory.house' => 'Rumah',
			'enums.propertyCategory.commercial' => 'Komersial',
			'enums.propertyCategory.land' => 'Tanah',
			'enums.propertyCategory.room' => 'Kamar',
			'enums.propertyCategory.unitOrFlat' => 'Unit / Flat',
			'enums.propertyCategory.bungalow' => 'Bungalow',
			'enums.propertyCategory.plot' => 'Kavling',
			'enums.applicationStatus.all' => 'Semua',
			'enums.applicationStatus.pending' => 'Tertunda',
			'enums.applicationStatus.processing' => 'Diproses',
			'enums.applicationStatus.approved' => 'Disetujui',
			'enums.applicationStatus.rejected' => 'Ditolak',
			'enums.myRentStatus.pending' => 'Tertunda',
			'enums.myRentStatus.processing' => 'Diproses',
			'enums.myRentStatus.active' => 'Aktif',
			'enums.myRentStatus.expired' => 'Kedaluwarsa',
			'enums.myRentStatus.cancelled' => 'Dibatalkan',
			'enums.maintenanceStatus.pending' => 'Tertunda',
			'enums.maintenanceStatus.processing' => 'Diproses',
			'enums.maintenanceStatus.rejected' => 'Ditolak',
			'enums.maintenanceStatus.completed' => 'Selesai',
			'enums.tenantProfileType.privateIndividual' => 'Pribadi (Perorangan)',
			'enums.tenantProfileType.company' => 'Perusahaan',
			'enums.tenantType.newTenant' => 'Penyewa Baru',
			'enums.tenantType.activeTenant' => 'Penyewa Aktif',
			'enums.tenantType.expiredTenant' => 'Penyewa Kedaluwarsa',
			'enums.paymentStatus.all' => 'Semua',
			'enums.paymentStatus.pending' => 'Tertunda',
			'enums.paymentStatus.paid' => 'Dibayar',
			'enums.paymentStatus.unpaid' => 'Belum Dibayar',
			'enums.paymentStatus.rejected' => 'Ditolak',
			'enums.paymentStatus.refund' => 'Pengembalian Dana',
			'enums.paymentOptions.onlinePayment' => 'Pembayaran Online',
			'enums.paymentOptions.offlinePayment' => 'Pembayaran Offline',
			'enums.paymentType.securityDeposit' => 'Uang Jaminan',
			'enums.paymentType.rentPayment' => 'Pembayaran Sewa',
			'enums.paymentType.subscription' => 'Langganan',
			'enums.gender.male' => 'Laki-laki',
			'enums.gender.female' => 'Perempuan',
			'enums.gender.other' => 'Lainnya',
			'enums.ecRelation.wife' => 'Istri',
			'enums.ecRelation.parent' => 'Orang Tua',
			'enums.ecRelation.friend' => 'Teman',
			'enums.ecRelation.brother' => 'Saudara Laki-laki',
			'enums.ecRelation.sister' => 'Saudara Perempuan',
			'enums.ecRelation.child' => 'Anak',
			'enums.vehicleType.car' => 'Mobil',
			'enums.vehicleType.motorcycles' => 'Sepeda Motor',
			'enums.vehicleType.lorry' => 'Truk',
			'enums.sortBy.lowToHigh' => 'Rendah ke Tinggi',
			'enums.sortBy.highToLow' => 'Tinggi ke Rendah',
			'enums.residentialType.flat' => 'Flat',
			'enums.residentialType.apartment' => 'Apartemen',
			'enums.residentialType.condominium' => 'Kondominium',
			'enums.residentialType.serviceResidence' => 'Hunian Layanan',
			'enums.residentialType.studio' => 'Studio',
			'enums.residentialType.duplex' => 'Dupleks',
			'enums.residentialType.townhouseCondo' => 'Kondominium Rumah Kota',
			'enums.residentialType.condo' => 'Kondominium / Hunian layanan / Penthouse',
			'enums.residentialType.house' => 'Rumah',
			'enums.residentialType.shoplot' => 'Ruko',
			'enums.residentialType.sharing' => 'Berbagi rumah / Flat',
			'enums.residentialType.others' => 'Lainnya',
			'enums.floorRange.high' => 'Tinggi',
			'enums.floorRange.medium' => 'Sedang',
			'enums.floorRange.low' => 'Rendah',
			'enums.furnishings.fullyFurnished' => 'Berperabotan Lengkap',
			'enums.furnishings.partiallyFurnished' => 'Berperabotan Sebagian',
			'enums.furnishings.notFurnished' => 'Tidak Berperabotan',
			'enums.commercialPropertyType.officeSpace' => 'Ruang Kantor',
			'enums.commercialPropertyType.retailSpace' => 'Ruang Ritel',
			'enums.commercialPropertyType.shopLot' => 'Ruko',
			'enums.commercialPropertyType.warehouseFactory' => 'Gudang / Pabrik',
			'enums.commercialPropertyType.hotelResort' => 'Hotel / Resor',
			'enums.commercialPropertyType.sofo' => 'Sofo',
			'enums.commercialPropertyType.soho' => 'Soho',
			'enums.commercialPropertyType.sovo' => 'Sovo',
			'enums.commercialPropertyType.others' => 'Lainnya',
			'enums.landPropertyType.residential' => 'Hunian',
			'enums.landPropertyType.industrial' => 'Industri',
			'enums.landPropertyType.agricultural' => 'Pertanian',
			'enums.landPropertyType.commercial' => 'Komersial',
			'enums.landPropertyType.mixedDevelopment' => 'Pengembangan Campuran',
			'enums.landPropertyType.others' => 'Lainnya',
			'enums.minimumRentalPeriod.sixMonths' => '6 Bulan',
			'enums.minimumRentalPeriod.oneYear' => '1 Tahun',
			'enums.minimumRentalPeriod.oneAndHalfYears' => '1,5 Tahun',
			'enums.minimumRentalPeriod.twoYears' => '2 Tahun',
			'enums.minimumRentalPeriod.twoAndHalfYears' => '2,5 Tahun',
			'enums.dropdownDateFilter.daily' => 'Harian',
			'enums.dropdownDateFilter.weekly' => 'Mingguan',
			'enums.dropdownDateFilter.monthly' => 'Bulanan',
			'enums.dropdownDateFilter.yearly' => 'Tahunan',
			'enums.dropdownDateFilter.custom' => 'Kustom',
			'enums.bungalowType.modern' => 'Modern',
			'enums.bungalowType.cottage' => 'Pondok',
			'enums.bungalowType.luxury' => 'Mewah',
			'enums.bungalowType.ecoSmart' => 'Eko / Pintar',
			'enums.bungalowType.beachSide' => 'Tepi Pantai',
			'enums.bungalowType.others' => 'Lainnya',
			_ => null,
		};
	}
}
