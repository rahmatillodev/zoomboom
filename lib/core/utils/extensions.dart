import 'package:flutter/material.dart';

extension StringExtension on String {
  String get firstLetter {
    if (isEmpty) return '';
    return substring(0, 1).toUpperCase();
  }
}

extension DeviceSize on BuildContext {
  double get width => MediaQuery.of(this).size.width;
  double get height => MediaQuery.of(this).size.height;
}

extension CapitalizeFirstLetter on String {
  String capitalizeFirst() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }
}

extension CapitalizeWords on String {
  String capitalizeWords() {
    if (trim().isEmpty) return this;

    return split(' ')
        .where((word) => word.isNotEmpty)
        .map((word) =>
            word[0].toUpperCase() + (word.length > 1 ? word.substring(1).toLowerCase() : ''))
        .join(' ');
  }
}

String onlyDigits(String input) {
  return input.replaceAll(RegExp('[^0-9]'), '');
}

String formatCompact(String value) {
  final number = double.tryParse(onlyDigits(value)) ?? 0;

  if (number >= 1000000000) {
    // Billion (B)
    final divided = number / 1000000000;
    final fixed = divided % 1 == 0 ? 0 : 1;
    return '${divided.toStringAsFixed(fixed)}B';
  } else if (number >= 1000000) {
    // Million (M)
    final divided = number / 1000000;
    final fixed = divided % 1 == 0 ? 0 : 1;
    return '${divided.toStringAsFixed(fixed)}M';
  } else if (number >= 1000) {
    // Thousand (K)
    final divided = number / 1000;
    final fixed = divided % 1 == 0 ? 0 : 1;
    return '${divided.toStringAsFixed(fixed)}K';
  } else {
    // Simple number
    return number.toStringAsFixed(0);
  }
}
