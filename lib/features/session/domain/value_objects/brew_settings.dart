/// Brew Settings Value Object
/// 
/// Represents the brewing parameters for a tasting session
/// Immutable value object

class BrewSettings {
  final Temperature? waterTemp;
  final String? grindSize;
  final BrewRatio? ratio;
  final bool blindTastingMode;

  const BrewSettings({
    this.waterTemp,
    this.grindSize,
    this.ratio,
    this.blindTastingMode = false,
  });

  BrewSettings copyWith({
    Temperature? waterTemp,
    String? grindSize,
    BrewRatio? ratio,
    bool? blindTastingMode,
  }) {
    return BrewSettings(
      waterTemp: waterTemp ?? this.waterTemp,
      grindSize: grindSize ?? this.grindSize,
      ratio: ratio ?? this.ratio,
      blindTastingMode: blindTastingMode ?? this.blindTastingMode,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BrewSettings &&
          runtimeType == other.runtimeType &&
          waterTemp == other.waterTemp &&
          grindSize == other.grindSize &&
          ratio == other.ratio &&
          blindTastingMode == other.blindTastingMode;

  @override
  int get hashCode =>
      waterTemp.hashCode ^
      grindSize.hashCode ^
      ratio.hashCode ^
      blindTastingMode.hashCode;
}

class Temperature {
  final double celsius;

  const Temperature({required this.celsius})
      : assert(celsius >= 0 && celsius <= 100,
            'Temperature must be between 0 and 100°C');

  double get fahrenheit => (celsius * 9 / 5) + 32;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Temperature &&
          runtimeType == other.runtimeType &&
          celsius == other.celsius;

  @override
  int get hashCode => celsius.hashCode;

  @override
  String toString() => '${celsius.toStringAsFixed(1)}°C';
}

class BrewRatio {
  final double coffeeGrams;
  final double waterMl;

  const BrewRatio({
    required this.coffeeGrams,
    required this.waterMl,
  }) : assert(coffeeGrams > 0 && waterMl > 0,
            'Coffee and water amounts must be positive');

  double get ratio => waterMl / coffeeGrams;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BrewRatio &&
          runtimeType == other.runtimeType &&
          coffeeGrams == other.coffeeGrams &&
          waterMl == other.waterMl;

  @override
  int get hashCode => coffeeGrams.hashCode ^ waterMl.hashCode;

  @override
  String toString() => '1:${ratio.toStringAsFixed(1)}';
}

