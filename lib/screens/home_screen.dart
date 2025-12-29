import '../widgets/fade_slide.dart';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../widgets/memory_card.dart';
import '../services/daily_picker.dart';
import '../services/user_memory_service.dart';
import 'library_screen.dart';

const eraConfigs = {
  '2005–2010': {
    'file': 'lib/data/era_2005.json',
    'bg': Color(0xFFF3EADB),
    'text': Color(0xFF3B2F2F),
    'accent': Color(0xFFD97706),
  },
  '2010–2015': {
    'file': 'lib/data/era_2010.json',
    'bg': Color(0xFFE0E7FF),
    'text': Color(0xFF1E293B),
    'accent': Color(0xFF4F46E5),
  },
  '2015–2020': {
    'file': 'lib/data/era_2015.json',
    'bg': Color(0xFFECFEFF),
    'text': Color(0xFF042F2E),
    'accent': Color(0xFF0891B2),
  },
};

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedEra = '2005–2010';

  Future<Map<String, dynamic>> loadTodayMemory() async {
  final config = eraConfigs[selectedEra]!;
  final jsonString = await rootBundle.loadString(config['file'] as String);
  final Map<String, dynamic> data = json.decode(jsonString);

  // Built-in memories
  final List<dynamic> builtIn = data.values
      .expand((category) => category as List<dynamic>)
      .toList();

  // User memories
  final userMemories = await UserMemoryService.load(selectedEra);

  // Merge
  final allMemories = [...builtIn, ...userMemories];

  return pickTodayMemory(allMemories);
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              Text(
  "🕰️ Today’s Memory",
  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
        color: Colors.white,
      ),
),


              const SizedBox(height: 16),

              DropdownButton<String>(
                value: selectedEra,
                isExpanded: true,
                dropdownColor: const Color(0xFF020617),
                style: const TextStyle(color: Colors.white),
                underline: Container(height: 1, color: Colors.white24),
                items: eraConfigs.keys.map((era) {
                  return DropdownMenuItem(
                    value: era,
                    child: Text(era),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedEra = value!;
                  });
                },
              ),

              const SizedBox(height: 24),

              FutureBuilder<Map<String, dynamic>>(
                future: loadTodayMemory(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Padding(
                      padding: EdgeInsets.only(top: 40),
                      child: CircularProgressIndicator(),
                    );
                  }

                  final memory = snapshot.data!;
                  final config = eraConfigs[selectedEra]!;

                  return FadeSlide(
  child: MemoryCard(
    title: memory['title'],
    text: memory['text'],
    backgroundColor: config['bg'] as Color,
    textColor: config['text'] as Color,
    accentColor: config['accent'] as Color,
  ),
);

                },
              ),

              const SizedBox(height: 24),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white12,
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LibraryScreen(era: selectedEra),
                    ),
                  );
                },
                child: const Text("📚 Explore this era"),
              ),

              const SizedBox(height: 12),

              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Colors.white24),
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: const Color(0xFF020617),
                    shape: const RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(24)),
                    ),
                    builder: (_) => _AddMemorySheet(era: selectedEra),
                  );
                },
                child: const Text("✍️ Add your own memory"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddMemorySheet extends StatefulWidget {
  final String era;

  const _AddMemorySheet({required this.era});

  @override
  State<_AddMemorySheet> createState() => _AddMemorySheetState();
}

class _AddMemorySheetState extends State<_AddMemorySheet> {
  final titleController = TextEditingController();
  final textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Your Memory",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),

          TextField(
            controller: titleController,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              hintText: "Title",
              hintStyle: TextStyle(color: Colors.white54),
            ),
          ),

          const SizedBox(height: 12),

          TextField(
            controller: textController,
            maxLines: 4,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              hintText: "Write your memory…",
              hintStyle: TextStyle(color: Colors.white54),
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () async {
              if (titleController.text.isEmpty ||
                  textController.text.isEmpty) {
                return;
              }

              await UserMemoryService.save(
                widget.era,
                titleController.text,
                textController.text,
              );

              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }
}
