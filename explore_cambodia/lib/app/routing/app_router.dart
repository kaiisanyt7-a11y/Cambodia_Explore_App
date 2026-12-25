import 'package:flutter/material.dart';

import '../../models/destination.dart';
import '../../models/province.dart';
import '../../screens/destination_detail/destination_detail_screen.dart';
import '../../screens/provinces/province_detail_screen.dart';

/// Small navigation helpers so every screen opens pages the same way.
Route<T> _fade<T>(Widget page) => PageRouteBuilder<T>(
      transitionDuration: const Duration(milliseconds: 320),
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) =>
          FadeTransition(opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut), child: child),
    );

void openDestination(BuildContext context, Destination d, {String heroPrefix = 'dest'}) {
  Navigator.of(context).push(_fade(DestinationDetailScreen(destination: d, heroTag: '$heroPrefix-${d.id}')));
}

void openProvince(BuildContext context, Province p) {
  Navigator.of(context).push(_fade(ProvinceDetailScreen(province: p)));
}
