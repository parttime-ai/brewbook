/// Coffee Entity
/// 
/// Represents a coffee being tasted in a session
/// Core domain entity

import '../value_objects/money.dart';
import '../value_objects/flavor_attribute.dart';
import 'roast_level.dart';

class Coffee {
  final String id;
  final String name;
  final String roaster;
  final List<String> varieties;
  final List<String> origins;
  final RoastLevel roastLevel;
  final Money? pricePerKg;
  final String? photoUrl;
  final List<FlavorAttribute> flavorProfile;

  Coffee({
    required this.id,
    required this.name,
    required this.roaster,
    required this.varieties,
    required this.origins,
    required this.roastLevel,
    this.pricePerKg,
    this.photoUrl,
    this.flavorProfile = const [],
  }) : assert(name.isNotEmpty, 'Coffee name cannot be empty'),
       assert(roaster.isNotEmpty, 'Roaster name cannot be empty'),
       assert(varieties.isNotEmpty, 'Coffee must have at least one variety'),
       assert(origins.isNotEmpty, 'Coffee must have at least one origin');

  bool validate() {
    if (name.isEmpty || roaster.isEmpty) return false;
    if (varieties.isEmpty || origins.isEmpty) return false;
    return true;
  }

  String getDisplayName() {
    return name;
  }

  String getFullDescription() {
    final originStr = origins.join(', ');
    final varietyStr = varieties.join(', ');
    return '$originStr • $varietyStr';
  }

  Coffee copyWith({
    String? id,
    String? name,
    String? roaster,
    List<String>? varieties,
    List<String>? origins,
    RoastLevel? roastLevel,
    Money? pricePerKg,
    String? photoUrl,
    List<FlavorAttribute>? flavorProfile,
  }) {
    return Coffee(
      id: id ?? this.id,
      name: name ?? this.name,
      roaster: roaster ?? this.roaster,
      varieties: varieties ?? this.varieties,
      origins: origins ?? this.origins,
      roastLevel: roastLevel ?? this.roastLevel,
      pricePerKg: pricePerKg ?? this.pricePerKg,
      photoUrl: photoUrl ?? this.photoUrl,
      flavorProfile: flavorProfile ?? this.flavorProfile,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Coffee &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Coffee($name by $roaster)';
}

