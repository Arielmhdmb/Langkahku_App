class CategoryModel {
  final String id;
  final String name;
  final String icon;
  final int order;

  CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.order,
  });

  factory CategoryModel.fromMap(Map<String, dynamic> map, String documentId) {
    return CategoryModel(
      id: map['id'] ?? documentId,
      name: map['name'] ?? '',
      icon: map['icon'] ?? 'category',
      order: (map['order'] ?? 0) as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'order': order,
    };
  }
}