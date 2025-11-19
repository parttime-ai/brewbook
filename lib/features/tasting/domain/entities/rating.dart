/// Rating Entity
/// 
/// Represents a single rating for a tasting attribute
/// Scale: 1-9 (SCA standard)

import '../entities/attribute_type.dart';

class Rating {
  final AttributeType attribute;
  final int value;
  final ScaleDescriptor scale;

  const Rating({
    required this.attribute,
    required this.value,
    this.scale = ScaleDescriptor.sca,
  }) : assert(
          value >= 1 && value <= 9,
          'Rating value must be between 1 and 9',
        );

  bool isValid() {
    return value >= 1 && value <= 9;
  }

  String getLabel() {
    if (value <= 2) return 'Poor';
    if (value <= 4) return 'Fair';
    if (value <= 6) return 'Good';
    if (value <= 8) return 'Very Good';
    return 'Excellent';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Rating &&
          runtimeType == other.runtimeType &&
          attribute == other.attribute &&
          value == other.value &&
          scale == other.scale;

  @override
  int get hashCode => attribute.hashCode ^ value.hashCode ^ scale.hashCode;

  @override
  String toString() => '${attribute.name}: $value';
}

enum ScaleDescriptor {
  sca, // Specialty Coffee Association standard (1-9)
  custom,
}

