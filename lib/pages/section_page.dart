import 'package:flutter/material.dart';

import '../models/section.dart';
import '../data/section_data.dart';
import '../data/section_route_loader.dart';

import 'map_page.dart';
import '../widgets/triangle_number.dart';

class SectionListScreen extends StatefulWidget {
  const SectionListScreen({super.key});

  @override
  State<SectionListScreen> createState() => _SectionListScreenState();
}

class _SectionListScreenState extends State<SectionListScreen> {
  List<SectionRoute> sectionRoutes = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadRoutes();
  }

  Future<void> _loadRoutes() async {
    try {
      final routes = await SectionRouteLoader.loadRoutes();
      setState(() {
        sectionRoutes = routes;
        isLoading = false;
      });
      debugPrint("✅ Routes loaded: ${routes.length}");
    } catch (e) {
      debugPrint("❌ Route loading failed: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            "assets/images/bg_section.jpg",
            fit: BoxFit.cover,
          ),
          Container(
            color: const Color.fromARGB(120, 0, 0, 0),
          ),
          Column(
            children: [
              const SizedBox(height: 40),

              // 🔹 Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Image.asset(
                      "assets/images/sail_logo.png",
                      height: 45,
                    ),
                    const SizedBox(width: 10),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "SSP",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "Emergency Navigator",
                          style: TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 240, 240, 240),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: const [
                    Icon(Icons.add_box, color: Colors.white),
                    SizedBox(width: 8),
                    Text(
                      "Sections",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // 🔹 Section List
              Expanded(
                child: isLoading
                    ? const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        itemCount: sections.length,
                        itemBuilder: (context, index) {
                          final section = sections[index];

                          return Container(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(120, 0, 0, 0),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: InkWell(
                              onTap: () {
                                // 🔹 Find route for this section
                                final SectionRoute? route = sectionRoutes
                                        .where((r) => r.sectionId == section.id)
                                        .isNotEmpty
                                    ? sectionRoutes.firstWhere(
                                        (r) => r.sectionId == section.id,
                                      )
                                    : null;

                                if (route == null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        "No route found for ${section.name}",
                                      ),
                                    ),
                                  );
                                  return;
                                }

                                // 🔹 Open Map Page
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => MapPage(
                                      section: section,
                                      sectionRoute: route,
                                    ),
                                  ),
                                );
                              },
                              child: Row(
                                children: [
                                  TriangleNumber(number: index + 1),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      section.name,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                  const Icon(
                                    Icons.arrow_forward_ios,
                                    color: Colors.white70,
                                    size: 16,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
