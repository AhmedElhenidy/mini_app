import 'dart:math';
import '../models/item_model.dart';
import '../../domain/entities/item_entity.dart';

abstract class ItemRemoteDataSource {
  Future<List<ItemModel>> getItems();
}

class ItemRemoteDataSourceImpl implements ItemRemoteDataSource {
  final Random _random = Random();

  // Mock data for demonstration
  final List<String> _sampleTitles = [
    'Flutter Development Tips',
    'Dart Programming Guide',
    'Mobile App Architecture',
    'State Management Patterns',
    'UI/UX Design Principles',
    'Performance Optimization',
    'Testing Best Practices',
    'Firebase Integration',
    'API Design Guidelines',
    'Cross-Platform Development',
    'Material Design Components',
    'Animation Techniques',
    'Local Database Storage',
    'Security Implementation',
    'Deployment Strategies',
    'Code Review Process',
    'Git Workflow Management',
    'Agile Development',
    'Clean Code Practices',
    'Documentation Standards',
  ];

  @override
  Future<List<ItemModel>> getItems() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    final List<ItemModel> items = [];
    final now = DateTime.now();

    for (int i = 0; i < 15; i++) {
      final title = _sampleTitles[i % _sampleTitles.length];
      final randomHours = _random.nextInt(168); // Random hours in past week
      final timestamp = now.subtract(Duration(hours: randomHours));
      
      final item = ItemModel(
        id: 'item_$i',
        title: '$title ${i + 1}',
        timestamp: timestamp,
        tag: _getRandomTag(),
      );
      
      items.add(item);
    }

    // Sort by timestamp (newest first)
    items.sort((a, b) => b.timestamp.compareTo(a.timestamp));

    return items;
  }

  ItemTag _getRandomTag() {
    final tags = ItemTag.values;
    return tags[_random.nextInt(tags.length)];
  }
}
