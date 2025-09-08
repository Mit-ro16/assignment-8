// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i3;
import 'package:cities/presentation/features/first_screen/screens/home_screen.dart'
    as _i2;
import 'package:cities/presentation/features/second_screen/screens/details_screen.dart'
    as _i1;
import 'package:flutter/material.dart' as _i4;

/// generated route for
/// [_i1.DetailsScreen]
class DetailsRoute extends _i3.PageRouteInfo<DetailsRouteArgs> {
  DetailsRoute({
    _i4.Key? key,
    required String country,
    required String postalCode,
    List<_i3.PageRouteInfo>? children,
  }) : super(
         DetailsRoute.name,
         args: DetailsRouteArgs(
           key: key,
           country: country,
           postalCode: postalCode,
         ),
         initialChildren: children,
       );

  static const String name = 'DetailsRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DetailsRouteArgs>();
      return _i1.DetailsScreen(
        key: args.key,
        country: args.country,
        postalCode: args.postalCode,
      );
    },
  );
}

class DetailsRouteArgs {
  const DetailsRouteArgs({
    this.key,
    required this.country,
    required this.postalCode,
  });

  final _i4.Key? key;

  final String country;

  final String postalCode;

  @override
  String toString() {
    return 'DetailsRouteArgs{key: $key, country: $country, postalCode: $postalCode}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DetailsRouteArgs) return false;
    return key == other.key &&
        country == other.country &&
        postalCode == other.postalCode;
  }

  @override
  int get hashCode => key.hashCode ^ country.hashCode ^ postalCode.hashCode;
}

/// generated route for
/// [_i2.HomeScreen]
class HomeRoute extends _i3.PageRouteInfo<void> {
  const HomeRoute({List<_i3.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i2.HomeScreen();
    },
  );
}
