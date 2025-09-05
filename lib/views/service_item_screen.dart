// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:sevapay_admin/model/ServiceLinkModel.dart';
// import 'package:sevapay_admin/model/service_item.dart';
//
// import '../controllers/app_controller.dart';
//
// class ServiceItemScreen extends StatefulWidget {
//   final String sectionTitle;
//   final ServiceItem item;
//
//   const ServiceItemScreen(this.sectionTitle, this.item, {super.key});
//
//   @override
//   _ServiceItemScreenState createState() => _ServiceItemScreenState();
// }
//
// class _ServiceItemScreenState extends State<ServiceItemScreen> {
//   final TextEditingController _linkController = TextEditingController();
//   final controller = Get.find<Appcontroller>();
//
//   @override
//   void initState() {
//     super.initState();
//     _linkController.text = widget.item.link ?? "";
//   }
//
//   Future<void> _saveLink() async {
//     final link = _linkController.text;
//     if (link.isEmpty) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text("Please enter a link")));
//       return;
//     }
//
//     final serviceLink = ServiceLinkModel(
//       category: controller.selectedCategory.value,
//       subCategory: controller.selectedSubCategory.value,
//       link: _linkController.text,
//     );
//
//      await controller.addServiceLink(serviceLink);
//
//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(const SnackBar(content: Text("Link saved successfully!")));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(widget.item.title)),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: _linkController,
//               decoration: const InputDecoration(
//                 labelText: "Enter Service Link",
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 _saveLink();
//               },
//               child: const Text("Save Link"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sevapay_admin/model/ServiceLinkModel.dart';
import 'package:sevapay_admin/model/service_item.dart';
import '../controllers/app_controller.dart';

class ServiceItemScreen extends StatefulWidget {
  final String sectionTitle;
  final ServiceItem item;

  const ServiceItemScreen(this.sectionTitle, this.item, {super.key});

  @override
  _ServiceItemScreenState createState() => _ServiceItemScreenState();
}

class _ServiceItemScreenState extends State<ServiceItemScreen> {
  final TextEditingController _linkController = TextEditingController();
  final controller = Get.find<Appcontroller>();

  @override
  void initState() {
    super.initState();
    print("category : ${controller.selectedCategory } sub category = ${controller.selectedSubCategory}");
    getServiceLink();
    if(controller.selectedServiceLink.value!.link.isNotEmpty) {
      _linkController.text = controller.selectedServiceLink.value!.link;
    }
  }

  void getServiceLink() async {
    await controller.getSpecificServiceLink(
      controller.selectedCategory.value,
      controller.selectedSubCategory.value,
    );
  }

  Future<void> _saveLink() async {
    final link = _linkController.text.trim();

    if (link.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a link")),
      );
      return;
    }

    final serviceLink = ServiceLinkModel(
      category: controller.selectedCategory.value,
      subCategory: controller.selectedSubCategory.value,
      link: link,
      id: controller.selectedServiceLink.value?.id,
    );


    if (controller.selectedServiceLink.value != null &&
        controller.selectedServiceLink.value!.link.isNotEmpty) {
      await controller.updateServiceLink(serviceLink);
    } else {
      await controller.addServiceLink(serviceLink);
    }

    // 🔹 Always reload after save
    await controller.getServiceLink();
    await controller.getSpecificServiceLink(
      controller.selectedCategory.value,
      controller.selectedSubCategory.value,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Link saved successfully!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.item.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Obx(() {
              if (controller.isLoading.value) {
                return const CircularProgressIndicator();
              }
              return Column(
                children: [
                  TextField(
                    controller: _linkController,
                    decoration: const InputDecoration(
                      labelText: "Enter Service Link",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              );
            }),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveLink,
              child: const Text("Save Link"),
            ),
          ],
        ),
      ),
    );
  }
}

