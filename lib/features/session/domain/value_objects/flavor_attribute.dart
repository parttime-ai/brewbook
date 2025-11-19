/// Flavor Attribute Value Object
/// 
/// Represents a flavor characteristic of coffee
/// Immutable value object

class FlavorAttribute {
  final FlavorCategory category;
  final String name;

  FlavorAttribute({
    required this.category,
    required this.name,
  }) : assert(name.isNotEmpty, 'Flavor name cannot be empty');

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FlavorAttribute &&
          runtimeType == other.runtimeType &&
          category == other.category &&
          name == other.name;

  @override
  int get hashCode => category.hashCode ^ name.hashCode;

  @override
  String toString() => name;
}

enum FlavorCategory {
  fruity,
  floral,
  nutty,
  chocolatey,
  spicy,
  earthy,
  citrusy,
  sweet,
  bitter,
  acidic,
  other,
}

