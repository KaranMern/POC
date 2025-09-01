import 'package:flutter_test/flutter_test.dart';
import 'package:poc/models/item_model.dart';

void main() {
  group('ItemModel', () {
    test('fromMap parses common keys', () {
      final map = {
        'productId': '123',
        'title': 'T',
        'description': 'D',
        'image': 'url',
        'createdAt': DateTime(2024, 1, 1).toIso8601String(),
      };
      final m = ItemModel.fromMap(map);
      expect(m.id, '123');
      expect(m.title, 'T');
      expect(m.description, 'D');
      expect(m.imageUrl, 'url');
      expect(m.createdAt.year, 2024);
    });

    test('toMap mirrors important fields', () {
      final m = ItemModel(
        id: '1',
        title: 'a',
        description: 'b',
        imageUrl: 'u',
        createdAt: DateTime(2024, 2, 2),
      );
      final map = m.toMap();
      expect(map['id'], '1');
      expect(map['title'], 'a');
      expect(map['description'], 'b');
      expect(map['image'], 'u');
      expect(map['createdAt'], isA<String>());
    });
  });
}


