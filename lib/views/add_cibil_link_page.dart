import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/app_controller.dart';
import '../model/cibil_link_model.dart';

class AddCibilLinkPage extends StatefulWidget {
  const AddCibilLinkPage({super.key});

  @override
  State<AddCibilLinkPage> createState() => _AddCibilLinkPageState();
}

class _AddCibilLinkPageState extends State<AddCibilLinkPage> {

  final cibilLinkController = TextEditingController();

  void _saveLink() async {

    var link = cibilLinkController.text;

    if (link.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please enter a link")));
      return;
    }

    final cibilLink = CibilLinkModel(
      link: link,
      id: controller.cibilLink.value?.id,
    );

    if (controller.cibilLink.value != null &&
        controller.cibilLink.value!.link!.isNotEmpty) {
      await controller.updateLink(cibilLink);
    }
    else {
      await controller.addLink(cibilLink);
    }

    await controller.getCibilLink();

    Get.snackbar("Successfully", "Service link updated successfully");
  }

  final controller = Get.find<Appcontroller>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (controller.cibilLink.value == null) {
      cibilLinkController.text = "";
    } else {
      cibilLinkController.text = controller.cibilLink.value!.link!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Cibil Link')),

      body: Column(
        children: [
          const SizedBox(height: 20),
          Obx(() {
            if (controller.isLoading.value) {
              return const CircularProgressIndicator();
            }
            return Column(
              children: [
                TextField(
                  controller: cibilLinkController,
                  decoration: const InputDecoration(
                    labelText: "Enter Cibil Link",
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            );
          }),
          ElevatedButton(
            onPressed:_saveLink,
            child: const Text('Add Link'),
          ),
        ],
      ),
    );
  }
}
