import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:auto_route/auto_route.dart';
import 'package:cities/presentation/features/first_screen/providers/place_notifier.dart';

@RoutePage()
class DetailsScreen extends ConsumerWidget {
  final String country;
  final String postalCode;

  const DetailsScreen({
    super.key,
    required this.country,
    required this.postalCode,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(postalNotifierProvider);

    ref
        .read(postalNotifierProvider.notifier)
        .fetchPostalInfo(country, postalCode);

    return Scaffold(
      appBar: AppBar(title: const Text("Postal Details")),
      body: state.when(
        data: (postal) {
          if (postal == null) return const Center(child: Text("No Data"));
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                "Country: ${postal.country} (${postal.countryAbbreviation})",
              ),
              Text("Post Code: ${postal.postCode}"),
              const SizedBox(height: 10),
              ...postal.places.map(
                (p) => Card(
                  child: ListTile(
                    title: Text(p.placeName),
                    subtitle: Text("${p.state} (${p.stateAbbreviation})"),
                    trailing: Text("Lat: ${p.latitude}, Lng: ${p.longitude}"),
                  ),
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text("Error: $err")),
      ),
    );
  }
}
