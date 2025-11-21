import 'package:flutter/material.dart';
import 'package:holoconnect_app/features/professional/controllers/professional_controller.dart';
import 'package:get/get.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final ProfessionalController controller = Get.find();
  String query = "";
  final SearchController searchController = Get.put(SearchController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Professionals"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          // SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  query = value.trim();
                });
                controller.searchProfessionals(value);
              },
              decoration: InputDecoration(
                hintText: "Search by name, title, or skills...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // SEARCH RESULTS
          Expanded(
            child: Obx(() {
              if (controller.isSearchLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.searchResults.isEmpty && query.isNotEmpty) {
                return const Center(
                  child: Text(
                    "No results found",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                );
              }

              return ListView.builder(
                itemCount: controller.searchResults.length,
                itemBuilder: (context, index) {
                  final item = controller.searchResults[index];

                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: AssetImage("assets/default_profile.png")
                              as ImageProvider,
                    ),
                    title: Text(item.name),
                    subtitle: Text(item.title),
                    trailing: const Icon(Icons.arrow_forward),
                    onTap: () {
                    },
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
