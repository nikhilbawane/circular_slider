import 'package:flutter/foundation.dart';

import 'circular_slider_notch.dart';

@immutable
class CircularSliderNotchGroup {
  final List<CircularSliderNotch> notches;

  final double spacing;

  /// The index of the step according to [CircularSlider.steps].
  ///
  /// Cannot be used with [value]
  final double? stepIndex;

  /// The value where the notch should be positioned.
  ///
  /// Must be between [CircularSlider.min] and [CircularSlider.max].
  ///
  /// Cannot be used with [stepIndex]
  final double? value;

  const CircularSliderNotchGroup({
    required this.notches,
    this.spacing = 8.0,
    this.stepIndex,
    this.value,
  })  : assert(stepIndex != null || value != null),
        assert(stepIndex == null || value == null);

  CircularSliderNotchGroup copyWith({
    List<CircularSliderNotch>? notches,
    double? spacing,
    double? stepIndex,
    double? value,
  }) {
    return CircularSliderNotchGroup(
      notches: notches ?? this.notches,
      spacing: spacing ?? this.spacing,
      stepIndex: stepIndex,
      value: value,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is CircularSliderNotchGroup &&
        listEquals(other.notches, notches) &&
        other.spacing == spacing &&
        other.stepIndex == stepIndex &&
        other.value == value;
  }

  @override
  int get hashCode =>
      notches.hashCode ^ spacing.hashCode ^ stepIndex.hashCode ^ value.hashCode;
}
