import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sevapay_admin/views/user_detail_screen.dart';

import '../controllers/app_controller.dart';

class AllUsersScreen extends StatefulWidget {
  const AllUsersScreen({super.key});

  @override
  State<AllUsersScreen> createState() => _AllUsersScreenState();
}

class _AllUsersScreenState extends State<AllUsersScreen> {

  final Appcontroller controller = Get.find();
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Users"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              onChanged: controller.searchUsers,
              decoration: InputDecoration(
                hintText: "Search by name, email, contact...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),
        ),
      ),
      body: Obx((){
        if(controller.isLoading.value){
          return const Center(child: CircularProgressIndicator());
        }
        final users = controller.filteredUsers;
        if(users.isEmpty){
          return const Center(child: Text("No users found"));
        }
        return ListView.builder(itemCount: users.length, itemBuilder: (context, index){
          final user = users[index];
          return ListTile(
            leading: CircleAvatar(child: Icon(Icons.person),),
            title: Text(user.displayName),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user.contactNo),
                Text(user.email),
              ],
            ),
            onTap: (){
              controller.getUserById(user.id);
              Get.to(UserDetailScreen());
            },
          );
        });
      }),
    );
  }
}
