## 0.2.1

* Removed deprecated 'package:flutter/material.dart' from the package.
* The package itself is compatible with flutter >=1.17.0, however the example
  project will require a newer flutter version.

## 0.2.0

* Performance: static layers (track, arrow, notches, segments, markers) are now
  painted behind `RepaintBoundary` and their `CustomPainter` instances are cached
  across builds, so a value change only repaints the knob layer instead of the
  whole slider.
* Fixed: track/segment gradient, stroke-cap, and gradient-mode changes now
  trigger a repaint (`SliderTrackPainter.shouldRepaint` compares all fields).
* Fixed: `CircularSliderNotchGroup` equality now accounts for `spacing`.
* Added: `copyWith` to `CircularSliderTrack`, `CircularSliderSegment`,
  `CircularSliderMarker` and `CircularSliderNotchGroup`.
* Fully backwards compatible with 0.1.1 — no public API changes.

## 0.1.1

* Updated CircularSliderSegment to use normalized values
* Updated README.md

## 0.1.0

* Gradient colors support for track and segments
* New `CircularSliderTrack` class for all track properties
* Renamed all `strokeWidth` fields to `width`
* Fixed Segment length calculation

## 0.0.4

1. Update example project with additional slider examples

2. Updated CircularSlider styling and interaction and fixed min-max implementation

- Added parameters for track caps, track gradients, interaction mode
- Added parameters for Knob rotation lock, alignment and interaction
- Added KnobBuilder type definition
- Added InteractionMode to control using slider's track or knob
- Fixed logic for value between non-default min & max
- Updated SliderUtils functions

## 0.0.3

* Updated example to better demonstrate the widget
* Reduced Dart SDK requirement to 2.17

## 0.0.2

* Fixed pub analysis errors.

## 0.0.1

* Initial release.
