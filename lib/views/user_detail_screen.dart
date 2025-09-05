import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';
import '../model/app_user.dart';

class UserDetailScreen extends StatefulWidget {
  const UserDetailScreen({super.key});

  @override
  State<UserDetailScreen> createState() => _UserDetailScreenState();
}

class _UserDetailScreenState extends State<UserDetailScreen>
    with SingleTickerProviderStateMixin {
  final Appcontroller controller = Get.find();

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final AppUser? user = controller.selectedUser.value;

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text("User Not Found")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(user.displayName),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.person), text: "Profile"),
            Tab(icon: Icon(Icons.account_balance), text: "Bank"),
            Tab(icon: Icon(Icons.badge), text: "KYC"),
            Tab(icon: Icon(Icons.info), text: "Meta"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildProfileTab(user),
          _buildBankTab(user),
          _buildKycTab(user),
          _buildMetaTab(user),
        ],
      ),
    );
  }

  Widget _buildProfileTab(AppUser user) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Center(
          child: CircleAvatar(
            radius: 50,
            backgroundImage: user.profileImageUrl != null
                ? NetworkImage(user.profileImageUrl!)
                : null,
            child: user.profileImageUrl == null
                ? const Icon(Icons.person, size: 50)
                : null,
          ),
        ),
        const SizedBox(height: 16),
        _buildInfoTile("Name", user.displayName),
        _buildInfoTile("Email", user.email),
        _buildInfoTile("Contact No", user.contactNo),
        _buildInfoTile("Address", user.address ?? "Not provided"),
      ],
    );
  }

  Widget _buildBankTab(AppUser user) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildInfoTile("Account No", user.accountNo ?? "Not provided"),
        _buildInfoTile("IFSC Code", user.ifsc ?? "Not provided"),
        _buildInfoTile("Bank Name", user.bankName ?? "Not provided"),
        _buildInfoTile("Branch Name", user.branchName ?? "Not provided"),
      ],
    );
  }

  Widget _buildKycTab(AppUser user) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildInfoTile("Aadhaar No", user.aadhaarNo ?? "Not provided"),
        _buildInfoTile("PAN No", user.panNo ?? "Not provided"),
      ],
    );
  }

  Widget _buildMetaTab(AppUser user) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildInfoTile("Created At", user.createdAt.toLocal().toString()),
        _buildInfoTile("Updated At", user.updatedAt.toLocal().toString()),
        _buildInfoTile("User ID", user.id),
      ],
    );
  }

  Widget _buildInfoTile(String title, String value) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value),
      ),
    );
  }
}
