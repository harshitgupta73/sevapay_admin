import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sevapay_admin/views/withdrawal_request_details.dart';

import '../controllers/app_controller.dart';

class AllPendingRequestScreen extends StatefulWidget {
  const AllPendingRequestScreen({super.key});

  @override
  State<AllPendingRequestScreen> createState() =>
      _AllPendingRequestScreenState();
}

class _AllPendingRequestScreenState extends State<AllPendingRequestScreen> {
  final Appcontroller controller = Get.find();
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("All Pending Requests"),bottom: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            controller: searchController,
            onChanged: controller.searchPendingWithdrawal,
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
      ),),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final requests = controller.allPendingWithdrawal;
        if (requests.isEmpty) {
          return const Center(child: Text("No requests found"));
        }
        return ListView.builder(
          itemCount: requests.length,
          itemBuilder: (context, index) {
            final request = requests[index];
            final userName = controller.getUserName(request.userId);

            return InkWell(
              onTap: () {
                controller.getUserById(
                  request.userId,
                ); // loads into selectedUser
                Get.to(() => WithdrawalDetailScreen(request: request));
              },
              child: Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(userName.isNotEmpty ? userName[0] : "?"),
                  ),
                  title: Text(userName),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Amount: ₹${request.transaction.amount}"),
                      Text("Txn ID: ${request.transaction.transactionId}"),
                      Text("Date: ${request.transaction.time}"),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
