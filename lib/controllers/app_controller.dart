import 'dart:io';

import 'package:get/get.dart';
import 'package:sevapay_admin/model/cibil_link_model.dart';
import 'package:sevapay_admin/model/pending_withdrwal_model.dart';
import 'package:sevapay_admin/services/storage_services.dart';
import 'package:sevapay_admin/services/user_services.dart';

import '../model/ServiceLinkModel.dart';
import '../model/announcement_model.dart';
import '../model/app_user.dart';
import '../model/approved_model.dart';
import '../model/banner_model.dart';
import '../model/wallet_model.dart';
import '../services/announcement_services.dart';
import '../services/banner_services.dart';
import '../services/pendingwithdrawal_services.dart';
import '../services/service_link_services.dart';
import '../services/wallet_services.dart';

class Appcontroller extends GetxController {
  final UserServices _userService = UserServices();
  final WalletServices _walletService = WalletServices();
  final BannerServices _bannerService = BannerServices();
  final AnnouncementServices _announcementService = AnnouncementServices();
  final ServiceLinkServices _serviceLinkService = ServiceLinkServices();
  final PendingWithdrawalServices _pendingWithdrawalService =
      PendingWithdrawalServices();
  final StorageService _storageService = StorageService();

  final RxBool isLoading = false.obs;

  final RxList<AppUser> allUsers = <AppUser>[].obs;
  var filteredUsers = <AppUser>[].obs;
  final Rxn<AppUser> selectedUser = Rxn<AppUser>();
  final RxList<Wallet> allWallet = <Wallet>[].obs;
  final Rxn<Wallet> selectedWallet = Rxn<Wallet>();
  final RxList<PendingWithdrawalModel> allPendingWithdrawal =
      <PendingWithdrawalModel>[].obs;
  var filteredPendingWithdrawal = <PendingWithdrawalModel>[].obs;
  final RxList<BannerModel> allBanners = <BannerModel>[].obs;
  final RxList<BannerModel> selectedBanner = <BannerModel>[].obs;
  final RxList<BannerModel> mainBanner = <BannerModel>[].obs;
  final RxList<AnnouncementModel> allAnnouncements = <AnnouncementModel>[].obs;
  final Rxn<AnnouncementModel> latestAnnouncement = Rxn<AnnouncementModel>();
  final RxList<ServiceLinkModel> allServiceLink = <ServiceLinkModel>[].obs;
  final RxList<ApprovedWithdrawalRequestModel> allApprovedWithdrawal =
      <ApprovedWithdrawalRequestModel>[].obs;
  final RxList<RejectedWithdrawalRequestModel> allRejectedWithdrawal =
      <RejectedWithdrawalRequestModel>[].obs;
  final Rxn<CibilLinkModel> cibilLink = Rxn<CibilLinkModel>();

  final RxString selectedCategory = "".obs;
  final RxString selectedSubCategory = "".obs;
  final Rxn<ServiceLinkModel> selectedServiceLink = Rxn<ServiceLinkModel>();

  @override
  void onInit() {
    super.onInit();
    getAllUsers();
    ever(allUsers, (_) => filteredUsers.assignAll(allUsers));
    getAllWallet();
    fetchAllAnnouncements();
    getAllBanners().then((_) => getMainBanner());
    getServiceLink();
    getApprovedWithdrawals();
    getRejectedWithdrawals();
    getAllPendingWithdrawal();
    ever(allPendingWithdrawal, (_) {
      filteredPendingWithdrawal.assignAll(allPendingWithdrawal);
    });
    getCibilLink();
  }

  void getAllUsers() async {
    try {
      isLoading(true);
      allUsers.value = await _userService.getAllUsers();
      // filteredUsers.assignAll(allUsers);
    } finally {
      isLoading(false);
    }
  }

  void searchUsers(String query) {
    if (query.isEmpty) {
      filteredUsers.assignAll(allUsers);
    } else {
      filteredUsers.assignAll(
        allUsers.where(
          (user) =>
              user.displayName.toLowerCase().contains(query.toLowerCase()) ||
              user.email.toLowerCase().contains(query.toLowerCase()) ||
              user.contactNo.toLowerCase().contains(query.toLowerCase()) ||
              user.id.toLowerCase().contains(query.toLowerCase()),
        ),
      );
    }
  }

  void getUserById(String userId) {
    try {
      isLoading(true);
      selectedUser.value = allUsers.firstWhere((user) => user.id == userId);
    } finally {
      isLoading(false);
    }
  }

  String getUserName(String userId) {
    final user = allUsers.firstWhereOrNull((u) => u.id == userId);
    return user?.displayName ?? "Unknown User";
  }

  String getUserContact(String userId) =>
      allUsers.firstWhereOrNull((u) => u.id == userId)?.contactNo ?? "";

  String getUserEmail(String userId) =>
      allUsers.firstWhereOrNull((u) => u.id == userId)?.email ?? "";

  Future<void> getAllWallet() async {
    try {
      isLoading(true);
      allWallet.value = await _walletService.getAllWallets();
      getAllPendingWithdrawal();
    } finally {
      isLoading(false);
    }
  }

  void getWalletById(String walletId) {
    try {
      isLoading(true);
      selectedWallet.value = allWallet.firstWhere(
        (wallet) => wallet.walletId == walletId,
      );
    } finally {
      isLoading(false);
    }
  }

  Future<void> getAllPendingWithdrawal() async {
    try {
      isLoading(true);

      allPendingWithdrawal.assignAll(
        allWallet.expand(
          (wallet) => (wallet.transactions ?? [])
              .where(
                (txn) =>
                    txn.name == "Withdrawing money" && txn.status == "pending",
              )
              .map(
                (txn) => PendingWithdrawalModel(
                  walletId: wallet.walletId,
                  userId: wallet.walletId, // use correct field
                  transaction: txn,
                ),
              ),
        ),
      );
    } finally {
      isLoading(false);
    }
  }

  void searchPendingWithdrawal(String query) {
    if (query.isEmpty) {
      filteredPendingWithdrawal.assignAll(allPendingWithdrawal);
    } else {
      filteredPendingWithdrawal.assignAll(
        allPendingWithdrawal.where((w) {
          final userName = getUserName(w.userId).toLowerCase();
          final amount = w.transaction.amount.toString();
          final txnId = w.transaction.transactionId!.toLowerCase();
          final contact = getUserContact(
            w.userId,
          ).toLowerCase(); // if you have contact in user model
          final email = getUserEmail(
            w.userId,
          ).toLowerCase(); // if you have email in user model

          return userName.contains(query.toLowerCase()) ||
              contact.contains(query.toLowerCase()) ||
              amount.contains(query) ||
              txnId.contains(query) ||
              email.contains(query);
        }),
      );
    }
  }

  // Get all banners
  Future<void> getAllBanners() async {
    try {
      isLoading(true);
      allBanners.assignAll(await _bannerService.getAllBanners());
    } finally {
      isLoading(false);
    }
    print("Total banner = ${allBanners.length}");
  }

  Future<void> getMainBanner() async {
    try {
      isLoading(true);
      final filtered = allBanners
          .where((banner) => banner.category == 'App')
          .toList();
      mainBanner.assignAll(filtered);
    } finally {
      isLoading(false);
    }
    print("Total main = ${mainBanner.length}");
  }

  Future<void> fetchBannerByCategory(String category) async {
    try {
      isLoading(true);
      final filtered = allBanners
          .where((banner) => banner.category == category)
          .toList();
      selectedBanner.assignAll(filtered);
    } finally {
      isLoading.value = false;
    }
    print("Total banner = ${allBanners.length}");
  }

  // Add banner
  Future<void> addBanner(BannerModel banner) async {
    try {
      isLoading(true);
      await _bannerService.addBanner(banner);
      await getAllBanners(); // refresh list
    } finally {
      isLoading(false);
    }
  }

  // Delete banner
  Future<void> deleteBanner(String bannerId) async {
    try {
      isLoading(true);
      await _bannerService.deleteBanner(bannerId);
      await getAllBanners(); // refresh list
    } finally {
      isLoading(false);
    }
  }

  Future<void> saveAnnouncement(String text, String category) async {
    try {
      isLoading(true);
      final announcement = AnnouncementModel(
        id: category,
        text: text,
        category: category,
      );
      await _announcementService.upsertAnnouncement(announcement);
      await fetchAllAnnouncements();
      latestAnnouncement.value = await _announcementService
          .getAnnouncementByCategory(category);
    } finally {
      isLoading(false);
    }
  }

  Future<void> fetchAnnouncement(String category) async {
    try {
      isLoading(true);
      latestAnnouncement.value = allAnnouncements.firstWhere(
        (announcement) => announcement.category == category,
        orElse: () => AnnouncementModel(id: null, text: "", category: category),
      );
    } finally {
      isLoading(false);
    }
  }

  Future<void> fetchAllAnnouncements() async {
    try {
      isLoading(true);
      allAnnouncements.assignAll(
        await _announcementService.getAllAnnouncements(),
      );
    } finally {
      isLoading(false);
    }
  }

  Future<void> addServiceLink(ServiceLinkModel serviceLink) async {
    try {
      isLoading(true);
      await _serviceLinkService.addServiceLink(serviceLink);
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }

  Future<void> updateServiceLink(ServiceLinkModel serviceLink) async {
    try {
      isLoading(true);
      await _serviceLinkService.updateServiceLink(serviceLink);
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }

  Future<void> getServiceLink() async {
    try {
      isLoading(true);
      allServiceLink.assignAll(await _serviceLinkService.getServiceLink());
    } finally {
      isLoading(false);
    }
  }

  Future<void> getSpecificServiceLink(
    String category,
    String subCategory,
  ) async {
    try {
      isLoading(true);
      final match = allServiceLink.firstWhere(
        (link) => link.category == category && link.subCategory == subCategory,
        orElse: () => ServiceLinkModel(
          category: category,
          subCategory: subCategory,
          link: "", // default empty link
        ),
      );

      selectedServiceLink.value = match;
      print(selectedServiceLink.value!.link);
    } finally {
      isLoading(false);
    }
  }

  Future<void> approveWithdrawal(PendingWithdrawalModel request) async {
    try {
      isLoading(true);
      await _pendingWithdrawalService.approveWithdrawal(request);
      await getAllPendingWithdrawal();
    } finally {
      isLoading(false);
    }
  }

  Future<void> rejectWithdrawal(PendingWithdrawalModel request) async {
    try {
      isLoading(true);
      await _pendingWithdrawalService.rejectWithdrawal(request);
    } finally {
      isLoading(false);
    }
  }

  Future<void> getApprovedWithdrawals() async {
    try {
      isLoading(true);
      allApprovedWithdrawal.assignAll(
        await _pendingWithdrawalService.getApprovedWithdrawals(),
      );
    } finally {
      isLoading(false);
    }
  }

  Future<void> getRejectedWithdrawals() async {
    try {
      isLoading(true);
      allRejectedWithdrawal.assignAll(
        await _pendingWithdrawalService.getRejectedWithdrawals(),
      );
      // await getAllPendingWithdrawal();
    } finally {
      isLoading(false);
    }
  }

  Future<String> uploadImage(File file) async {
    try {
      isLoading(true);
      return await _storageService.uploadImage(file);
    } finally {
      isLoading(false);
    }
  }

  Future<void> addLink(CibilLinkModel cibilLink) async {
    try {
      isLoading(true);
      await _serviceLinkService.addCibilLink(cibilLink);
    } finally {
      isLoading(false);
    }
  }

  Future<void> updateLink(CibilLinkModel cibilLink) async {
    try {
      isLoading(true);
      await _serviceLinkService.updateCibilLink(cibilLink);
    } finally {
      isLoading(false);
    }
  }

  Future<void> getCibilLink() async {
    try {
      isLoading(true);
      cibilLink.value = await _serviceLinkService.getCibilLink();
    } finally {
      isLoading(false);
    }
  }
}
