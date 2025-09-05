import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sevapay_admin/controllers/app_controller.dart';

class RejectedWithdrawalsScreen extends StatelessWidget {
  final controller = Get.find<Appcontroller>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Rejected Withdrawals"),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.allRejectedWithdrawal.isEmpty) {
          return const Center(child: Text("No rejected withdrawals yet."));
        }

        return ListView.builder(
          itemCount: controller.allRejectedWithdrawal.length,
          itemBuilder: (context, index) {
            final request = controller.allRejectedWithdrawal[index];

            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                leading: const Icon(Icons.cancel, color: Colors.red),
                title: Text("₹ ${request.amount}"),
                subtitle: Text(
                  "User: ${request.userId}\nTxn: ${request.transactionId}\nReason: ${request.reason ?? 'N/A'}",
                ),
                trailing: Text(
                  "Rejected",
                  style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
