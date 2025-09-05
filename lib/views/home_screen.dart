import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sevapay_admin/views/ApprovedScreens.dart';
import 'package:sevapay_admin/views/RejectedScreens.dart';
import 'package:sevapay_admin/views/add_cibil_link_page.dart';
import 'package:sevapay_admin/views/all_pending_request_screen.dart';
import 'package:sevapay_admin/views/all_users_screen.dart';
import 'package:sevapay_admin/views/sub_category_screen.dart';
import '../controllers/app_controller.dart';
import '../data/AppData.dart';
import '../model/section_data.dart';
import 'banner_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final Appcontroller controller = Get.find();
  @override
  Widget build(BuildContext context) {
    final sections = AppData.getSections();

    return Scaffold(

      appBar: AppBar(
        title: const Text("Admin Dashboard"),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            SizedBox(
              height: 120,
              child: DrawerHeader(
                decoration: BoxDecoration(color: Colors.blue),
                child: Text(
                  "Admin Panel",
                  style: TextStyle(color: Colors.white, fontSize: 26,fontWeight: FontWeight.bold),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.dashboard),
              title: const Text("Dashboard"),
              onTap: () {
                Get.to(HomeScreen());
              },
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text("All Users"),
              onTap: () => Get.to(AllUsersScreen()),
            ),
            ListTile(
              leading: const Icon(Icons.account_balance_wallet),
              title: const Text("Pending Withdrawals"),
              onTap: () {
                Get.to(AllPendingRequestScreen());
              },
            ),
            ListTile(
              leading: const Icon(Icons.image),
              title: const Text("Manage Banners"),
              onTap: (){
                Get.to(BannerScreen());
              },
            ),
            // ListTile(
            //   leading: const Icon(Icons.announcement),
            //   title: const Text("Announcements"),
            //   onTap: () {
            //     Get.to(AnnouncementScreen());
            //   },
            // ),
            ListTile(
              leading: const Icon(Icons.done_outline),
              title: const Text("Approved Requests"),
              onTap: () {
                Get.to(ApprovedWithdrawalsScreen());
              },
            ),

            ListTile(
              leading: const Icon(Icons.cancel_rounded),
              title: const Text("Rejected Requests"),
              onTap: () {
                Get.to(RejectedWithdrawalsScreen());
              },
            ),

            const Divider(),

            ListTile(
              leading: ShaderMask(
                shaderCallback: (Rect bounds) {
                  return const LinearGradient(
                    colors: [Colors.red, Colors.blue, Colors.green],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ).createShader(bounds);
                },
                blendMode: BlendMode.srcIn,
                child: const Icon(
                  Icons.speed,
                  size: 32,
                  color: Colors
                      .white, // Must be white to show full gradient
                ),
              ),
              title: const Text("Check Cibil Score link"),
              onTap: () {
                Get.to(AddCibilLinkPage());
              },
            ),

            ...buildListTiles(sections),
          ],
        ),
      ),
      body: Obx(
          ()=> Padding(
          padding: const EdgeInsets.all(16.0),
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              _buildDashboardCard(
                title: "Total Users",
                value: controller.allUsers.length.toString(),
                icon: Icons.people,
                color: Colors.blue,
                onTap: () {
                  Get.to(AllUsersScreen());
                },
              ),
              _buildDashboardCard(
                title: "Pending Withdrawals",
                value: controller.allPendingWithdrawal.length.toString(),
                icon: Icons.account_balance_wallet,
                color: Colors.orange,
                onTap: () {
                  Get.to(AllPendingRequestScreen());
                },
              ),
              _buildDashboardCard(
                title: "Total Balance",
                value: "₹5,20,000",
                icon: Icons.currency_rupee,
                color: Colors.green,
              ),
              // _buildDashboardCard(
              //   title: "Active Announcements",
              //   value: "1",
              //   icon: Icons.announcement,
              //   color: Colors.purple,
              //   onTap: () {
              //     Get.to(AnnouncementScreen());
              //   },
              // ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDashboardCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Card(
        color: color.withOpacity(0.4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 30),
              const SizedBox(height: 12),
              Text(title, style: const TextStyle(fontSize: 16,color: Colors.white),textAlign: TextAlign.center,),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> buildListTiles(List<SectionData> sections) {
    final List<Widget> tiles = [];
    for (var section in sections) {
        tiles.add(
          ListTile(
            leading: Icon(section.sectionIcon, color: section.color),
            title: Text(section.title),
            onTap: () {
              // Get.to(AllUsersScreen());
              controller.selectedCategory.value = section.title;
              Get.to(SubCategoryScreen(section));
            },
          ),
        );
    }
    return tiles;
  }
}
