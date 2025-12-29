import 'dart:math';

Map<String, dynamic> pickTodayMemory(List<dynamic> memories) {
  final today = DateTime.now().toIso8601String().substring(0, 10);
  final seed = today.hashCode;
  final random = Random(seed);
  return memories[random.nextInt(memories.length)];
}
