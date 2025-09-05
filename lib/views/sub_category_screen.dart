import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sevapay_admin/model/section_data.dart';
import 'package:sevapay_admin/views/service_item_screen.dart';

import '../controllers/app_controller.dart';
import '../controllers/image_picker_controller.dart';
import '../model/banner_model.dart';

class SubCategoryScreen extends StatefulWidget {
  final SectionData section;

  SubCategoryScreen(this.section, {super.key});

  @override
  State<SubCategoryScreen> createState() => _SubCategoryScreenState();
}

class _SubCategoryScreenState extends State<SubCategoryScreen> {
  final imagePickerController = Get.put(ImagePickerController());
  final controller = Get.find<Appcontroller>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.fetchAnnouncement(widget.section.title);
    controller.fetchBannerByCategory(widget.section.title);
  }

  @override
  Widget build(BuildContext context) {
    final descController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: Text(widget.section.title)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddBannerDialog(context),
        child: Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              itemCount: widget.section.items.length,
              itemBuilder: (context, index) {
                final item = widget.section.items[index];
                return ListTile(
                  leading: Icon(item.icon, color: item.color),
                  title: Text(item.title),
                  subtitle: Text(item.description),
                  onTap: () {
                    controller.selectedSubCategory.value = item.title;
                    Get.to(ServiceItemScreen(widget.section.title, item));
                  },
                );
              },
            ),
            const SizedBox(height: 10),

            Obx( () {
              final announcement = controller.latestAnnouncement.value;
              if (announcement != null && announcement.category == widget.section.title) {
                descController.text = announcement.text;
              }
              return TextField(
                controller: descController,
                decoration: const InputDecoration(
                  labelText: "Enter Announcement",
                  border: OutlineInputBorder(),
                ),
              );
            }),

            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),)),
                onPressed: () {
                  final desc = descController.text.trim();
                  if (desc.isEmpty) {
                    Get.snackbar("Error", "Please enter a description");
                    return;
                  }
                  controller.saveAnnouncement(desc,controller.selectedCategory.value);
                  Get.snackbar("Success", "Announcement saved successfully",);
                },
                child: Text("Add Announcement",style: TextStyle(color: Colors.white),),
              ),
            ),

            const SizedBox(height: 5),

            Obx(() {
              if (controller.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }
              if (controller.selectedBanner.isEmpty) {
                return Center(child: Text("No banners available"));
              }
              return ListView.builder(
                shrinkWrap: true,
                itemCount: controller.selectedBanner.length,
                itemBuilder: (context, index) {
                  final banner = controller.selectedBanner[index];
                  return ListTile(
                    leading: banner.imageUrl != null
                        ? CachedNetworkImage(imageUrl: banner.imageUrl, width: 50, height: 50, fit: BoxFit.cover)
                        : Icon(Icons.image, size: 40),
                    title: Text(banner.title),
                    subtitle: Text(banner.description),
                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () => controller.deleteBanner(banner.id!),
                    ),
                  );
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  void _showAddBannerDialog(BuildContext context) {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Add Banner"),
        content: Obx(() {
          final pickedImage = imagePickerController.selectedImage.value;
          return SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(labelText: "Title"),
                ),
                TextField(
                  controller: descriptionController,
                  decoration: InputDecoration(labelText: "Description"),
                ),
                const SizedBox(height: 10),
                pickedImage != null
                    ? Column(
                  children: [
                    Image.file(pickedImage, height: 100, fit: BoxFit.cover),
                    TextButton(
                      onPressed: imagePickerController.clearImage,
                      child: Text("Remove Image"),
                    ),
                  ],
                )
                    : TextButton.icon(
                  icon: Icon(Icons.image),
                  label: Text("Pick Image"),
                  onPressed: () => imagePickerController.pickImageFromGallery(),
                ),
              ],
            ),
          );
        }),
        actions: [
          TextButton(
            child: Text("Cancel"),
            onPressed: () {
              imagePickerController.clearImage();
              Get.back();
            },
          ),
          ElevatedButton(
            child: Text("Add"),
            onPressed: () async {
              final pickedImage = imagePickerController.selectedImage.value;
              if (pickedImage == null) {
                Get.snackbar("Error", "Please select an image");
                return;
              }
              if (titleController.text.isEmpty || descriptionController.text.isEmpty) {
                Get.snackbar("Error", "Please fill in all fields");
                return;
              }

              final imageUrl = await controller.uploadImage(pickedImage);

              final banner = BannerModel(
                id: null,
                title: titleController.text.trim(),
                description: descriptionController.text.trim(),
                imageUrl: imageUrl, // replace with Firebase URL
                category: controller.selectedCategory.value
              );

              controller.addBanner(banner);
              imagePickerController.clearImage();
              Get.back();
            },
          ),
        ],
      ),
    );
  }
}
