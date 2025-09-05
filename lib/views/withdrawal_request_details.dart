import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/app_controller.dart';
import '../model/pending_withdrwal_model.dart';

class WithdrawalDetailScreen extends StatelessWidget {
  final PendingWithdrawalModel request;
  final Appcontroller controller = Get.find<Appcontroller>();

  WithdrawalDetailScreen({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Withdrawal Request Details"),

      ),
      body: Obx(() {
        final user = controller.selectedUser.value;

        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (user == null) {
          return const Center(child: Text("User not found"));
        }

        return Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              // User Details
              Card(
                child: ListTile(
                  title: Text(user.displayName),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Email: ${user.email}"),
                      Text("Contact: ${user.contactNo}"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Bank Details (assuming part of user)
              Card(
                child: ListTile(
                  title: const Text("Bank Details"),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Bank Name: ${user.bankName ?? '-'}"),
                      Text("Account No: ${user.accountNo ?? '-'}"),
                      Text("IFSC: ${user.ifsc ?? '-'}"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Withdrawal Request Details
              Card(
                child: ListTile(
                  title: const Text("Withdrawal Request"),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Amount: ₹${request.transaction.amount}"),
                      Text("Txn ID: ${request.transaction.transactionId}"),
                      Text("Date: ${request.transaction.time}"),
                      Text("Status: ${request.transaction.status}"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Action Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () async {
                      controller.approveWithdrawal(request);
                      await controller.getAllWallet();
                      await controller.getAllPendingWithdrawal();
                      await controller.getApprovedWithdrawals();
                      Get.back();
                    },
                    icon: const Icon(Icons.check, color: Colors.white),
                    label: const Text(
                      "Approve",
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () async {
                      controller.rejectWithdrawal(request);
                      await controller.getAllWallet();
                      await controller.getAllPendingWithdrawal();
                      await controller.getRejectedWithdrawals();
                      Get.back();
                    },
                    icon: const Icon(Icons.close, color: Colors.white),
                    label: const Text(
                      "Reject",
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }
}
