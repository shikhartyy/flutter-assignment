import '../../domain/entities/category.dart';

/// Maps a category object from `/products/categories`:
/// `{ "slug": "beauty", "name": "Beauty", "url": "..." }`.
class CategoryModel extends Category {
  const CategoryModel({required super.slug, required super.name});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      slug: (json['slug'] ?? '') as String,
      name: (json['name'] ?? '') as String,
    );
  }

  Map<String, dynamic> toJson() => {'slug': slug, 'name': name};
}
