import 'package:teslo_shop/config/config.dart';
import 'package:teslo_shop/features/auth/infrastructure/mappers/user_mapper.dart';
import 'package:teslo_shop/features/products/domain/domain.dart';

class ProductMapper {
  static String _normalizeImagePath(String image) {
    if (image.startsWith('http')) return image;

    final normalized = image.replaceFirst(RegExp(r'^/+'), '');
    return '${Environment.apiUrl}/files/product/$normalized';
  }

  static jstonToEntity(Map<String, dynamic> json) => Product(
      id: json['id'],
      title: json['title'],
      price: double.parse(json['price'].toString()),
      description: json['description'],
      slug: json['slug'],
      stock: json['stock'],
      sizes: List<String>.from(json['sizes'].map((size) => size)),
      gender: json['gender'],
      tags: List<String>.from(json['tags'].map((size) => size)),
      images: List<String>.from(
          json['images'].map((image) => _normalizeImagePath(image))),
      user: UserMapper.userJsonToEntity(json['user']));
}
