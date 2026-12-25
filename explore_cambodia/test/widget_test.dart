import 'dart:io';

import 'package:explore_cambodia/data/destination_data.dart';
import 'package:explore_cambodia/data/province_data.dart';
import 'package:explore_cambodia/utils/search.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('25 divisions in 5 regions', () {
    expect(provinces.length, 25);
    expect(regions.length, 5);
  });

  test('destination ids are unique and point to real provinces', () {
    final ids = destinations.map((d) => d.id).toSet();
    expect(ids.length, destinations.length);
    for (final d in destinations) {
      expect(provinceById(d.provinceId), isNotNull, reason: d.id);
    }
  });

  test('every province has a destination', () {
    for (final p in provinces) {
      expect(destinationsForProvince(p.id), isNotEmpty, reason: p.id);
    }
  });

  test('every referenced image file exists', () {
    for (final d in destinations) {
      for (final path in d.images) {
        expect(File(path).existsSync(), isTrue, reason: path);
      }
    }
  });

  test('search finds by landmark, province and Khmer name', () {
    expect(searchDestinations('angkor').map((d) => d.id), contains('angkor-wat'));
    expect(searchDestinations('kratie').map((d) => d.id), contains('kampi-dolphins'));
    expect(searchDestinations('សៀមរាប').map((d) => d.id), contains('angkor-wat'));
  });
}
