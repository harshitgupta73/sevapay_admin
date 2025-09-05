import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sevapay_admin/controllers/app_controller.dart';

class ApprovedWithdrawalsScreen extends StatelessWidget {
  final controller = Get.find<Appcontroller>();

  @override
  Widget build(BuildContext context) {
    // controller.getApprovedWithdrawals();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Approved Withdrawals"),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.allApprovedWithdrawal.isEmpty) {
          return const Center(child: Text("No approved withdrawals yet."));
        }

        return ListView.builder(
          itemCount: controller.allApprovedWithdrawal.length,
          itemBuilder: (context, index) {
            final request = controller.allApprovedWithdrawal[index];

            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                leading: const Icon(Icons.check_circle, color: Colors.green),
                title: Text("₹ ${request.amount}"),
                subtitle: Text("User: ${request.userId}\nTxn: ${request.transactionId}"),
                trailing: Text(
                  "Approved",
                  style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
