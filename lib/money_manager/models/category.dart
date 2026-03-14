class Category {
  final String id;
  final String name;
  final String? parentId; // null = top-level, non-null = subcategory
  final String icon;
  final int colorValue;

  const Category({
    required this.id,
    required this.name,
    this.parentId,
    required this.icon,
    required this.colorValue,
  });

  bool get isSubcategory => parentId != null;

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'parentId': parentId,
        'icon': icon,
        'colorValue': colorValue,
      };

  factory Category.fromMap(Map<String, dynamic> map) => Category(
        id: map['id'] as String,
        name: map['name'] as String,
        parentId: map['parentId'] as String?,
        icon: map['icon'] as String,
        colorValue: map['colorValue'] as int,
      );
}
