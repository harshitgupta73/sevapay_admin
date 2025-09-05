// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../controllers/app_controller.dart';
// import '../model/announcement_model.dart';
//
// class AnnouncementScreen extends StatelessWidget {
//   final Appcontroller controller = Get.find<Appcontroller>();
//
//   @override
//   Widget build(BuildContext context) {
//     // controller.getAllAnnouncements(); // fetch on screen load
//
//     return Scaffold(
//       appBar: AppBar(title: Text("Announcements")),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return Center(child: CircularProgressIndicator());
//         }
//         if (controller.allAnnouncements.isEmpty) {
//           return Center(child: Text("No announcements available"));
//         }
//
//         return Column(
//           children: [
//             // Latest Announcement
//             if (controller.latestAnnouncement.value != null)
//               Card(
//                 margin: EdgeInsets.all(12),
//                 color: Colors.blue.shade50,
//                 child: ListTile(
//                   leading: Icon(Icons.announcement, color: Colors.blue),
//                   title: Text(
//                     "Latest Announcement",
//                     style: TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   subtitle: Text(controller.latestAnnouncement.value!.text),
//                 ),
//               ),
//
//             Divider(),
//
//             // All Announcements
//             Expanded(
//               child: controller.allAnnouncements.isEmpty
//                   ? Center(child: Text("No announcements available"))
//                   : ListView.builder(
//                 itemCount: controller.allAnnouncements.length,
//                 itemBuilder: (context, index) {
//                   final announcement = controller.allAnnouncements[index];
//                   return ListTile(
//                     title: Text(announcement.text),
//                     // trailing: IconButton(
//                     //   icon: Icon(Icons.delete, color: Colors.red),
//                     //   onPressed: () =>
//                     //       controller.deleteAnnouncement(announcement.id!),
//                     // ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         );
//       }),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => _showAddAnnouncementDialog(context),
//         child: Icon(Icons.add),
//       ),
//     );
//   }
//
//   void _showAddAnnouncementDialog(BuildContext context) {
//     final textController = TextEditingController();
//
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: Text("Add Announcement"),
//         content: TextField(
//           controller: textController,
//           decoration: InputDecoration(
//             hintText: "Enter announcement text",
//           ),
//         ),
//         actions: [
//           TextButton(
//             child: Text("Cancel"),
//             onPressed: () => Navigator.pop(context),
//           ),
//           ElevatedButton(
//             child: Text("Add"),
//             onPressed: () {
//               final text = textController.text.trim();
//               if (text.isNotEmpty) {
//                 controller.saveAnnouncement(text,controller.selectedCategory.value);
//               }
//               Navigator.pop(context);
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
