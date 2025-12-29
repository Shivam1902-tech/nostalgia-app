import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../widgets/library_card.dart';
import '../widgets/fade_slide.dart';
import '../services/user_memory_service.dart';
import 'home_screen.dart';

class LibraryScreen extends StatelessWidget {
  final String era;

  const LibraryScreen({super.key, required this.era});

  /// Load built-in memories + user memories and merge
  Future<Map<String, dynamic>> loadEraMemories() async {
    final config = eraConfigs[era]!;

    final jsonString = await rootBundle.loadString(config['file'] as String);
    final Map<String, dynamic> data = json.decode(jsonString);

    // Load user memories
    final userMemories = await UserMemoryService.load(era);

    if (userMemories.isNotEmpty) {
      data['📝 Your Memories'] = userMemories;
    }

    return data;
  }

  @override
  Widget build(BuildContext context) {
    final config = eraConfigs[era]!;

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              // 🔙 Header
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Explore $era",
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall!
                        .copyWith(color: Colors.white),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // 📚 Library Content
              Expanded(
                child: FutureBuilder<Map<String, dynamic>>(
                  future: loadEraMemories(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    if (snapshot.hasError || !snapshot.hasData) {
                      return const Center(
                        child: Text(
                          "Failed to load memories",
                          style: TextStyle(color: Colors.white70),
                        ),
                      );
                    }

                    final Map<String, dynamic> data = snapshot.data!;

                    return ListView(
                      children: data.entries.map<Widget>((entry) {
                        final String category = entry.key;
                        final List<dynamic> items =
                            entry.value as List<dynamic>;

                        if (items.isEmpty) {
                          return const SizedBox.shrink();
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 24),

                            // 🏷 Category Title
                            Text(
                              category,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall!
                                  .copyWith(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                            ),

                            const SizedBox(height: 12),

                            // 🎴 Cards
                            ...items.map((memory) {
                              return FadeSlide(
                                child: LibraryCard(
                                  title: memory['title'],
                                  text: memory['text'],
                                  link: memory['link'], // ✅ FIXED
                                  backgroundColor:
                                      config['bg'] as Color,
                                  textColor:
                                      config['text'] as Color,
                                  accentColor:
                                      config['accent'] as Color,
                                ),
                              );
                            }),
                          ],
                        );
                      }).toList(),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
