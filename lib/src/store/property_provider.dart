import 'package:hooks_riverpod/hooks_riverpod.dart';

// Dummy structure
final propertyDetailsProvider = FutureProvider.family<
  Map<String, dynamic>,
  String
>((ref, propertyId) async {
  // Simulate network delay
  await Future.delayed(const Duration(seconds: 1));

  // Simulate fetching data using propertyId
  // In real use: fetch from Firebase, REST API, Supabase, etc.
  return {
    'imageUrl':
        'https://images.unsplash.com/photo-1570129477492-45c003edd2be?auto=format&fit=crop&w=800&q=80',
    'title': 'Property $propertyId',
    'location': 'Bimda Avenue',
    "propertyId": propertyId,
    "description":
        "The one storey apartment with a modern design has a 4 bedroom, a decent pool behind and a driveway to fit 2 cars.",
    "attributes": {
      "bathrooms": 4,
      "bedrooms": 3,
      "electricity": "24/7",
      "water": true,
    },
    "property_tour": [
      'https://images.unsplash.com/photo-1570129477492-45c003edd2be?auto=format&fit=crop&w=800&q=80',
      'https://images.unsplash.com/photo-1570129477492-45c003edd2be?auto=format&fit=crop&w=800&q=80',
      'https://images.unsplash.com/photo-1570129477492-45c003edd2be?auto=format&fit=crop&w=800&q=80',
    ],
  };
});
