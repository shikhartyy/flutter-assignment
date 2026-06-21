import 'package:equatable/equatable.dart';

/// A product category. [slug] is the API identifier used in requests, while
/// [name] is the human-readable label shown in the UI.
class Category extends Equatable {
  const Category({required this.slug, required this.name});

  final String slug;
  final String name;

  @override
  List<Object?> get props => [slug];
}
