import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';
import '../controllers/image_picker_controller.dart';
import '../model/banner_model.dart';

class BannerScreen extends StatelessWidget {
  final Appcontroller controller = Get.find<Appcontroller>();
  final ImagePickerController imagePickerController = Get.put(ImagePickerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Manage Banners")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        if (controller.mainBanner.isEmpty) {
          return Center(child: Text("No banners available"));
        }
        return ListView.builder(
          itemCount: controller.mainBanner.length,
          itemBuilder: (context, index) {
            final banner = controller.mainBanner[index];
            return ListTile(
              leading: banner.imageUrl != null
                  ? CachedNetworkImage(imageUrl: banner.imageUrl, width: 100, height: 100, fit: BoxFit.cover)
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
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddBannerDialog(context),
        child: Icon(Icons.add),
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
                category: "App"
              );

              await controller.addBanner(banner);
              imagePickerController.clearImage();
              Get.back();
            },
          ),
        ],
      ),
    );
  }
}
