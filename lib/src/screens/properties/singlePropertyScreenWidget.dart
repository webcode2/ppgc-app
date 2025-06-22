import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ppgc/src/components/property/propertyTourWidget.dart';
import 'package:ppgc/src/components/titleWidget.dart';
import 'package:ppgc/src/routes/routeConstant.dart';
import 'package:ppgc/src/store/property_provider.dart';
import 'package:ppgc/src/utils/themeData.dart';

import '../../components/btnsWidgets.dart';

class SinglePropertyScreen extends HookConsumerWidget {
  final String propertyId;

  const SinglePropertyScreen({required this.propertyId, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final propertyAsync = ref.watch(propertyDetailsProvider(propertyId));

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: propertyAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Center(child: Text('Error: $err')),

          data: (property) {
            final attributes = property["attributes"] as Map<String, dynamic>;

            return SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Stack(
                        children: [
                          // Background Image
                          Image.network(
                            property['imageUrl']!,
                            width: double.infinity,
                            height: 250,
                            fit: BoxFit.cover,
                          ),

                          // Semi-transparent dark overlay
                          Container(
                            width: double.infinity,
                            height: 250,
                            color: Colors.black12,
                          ),

                          // Top-right heart icon
                          Positioned(
                            top: 12,
                            right: 12,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.favorite_border,
                                color: Colors.red,
                                size: 20,
                              ),
                            ),
                          ),

                          // Bottom-left property title
                          Positioned(
                            left: 12,
                            bottom: 12,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  property["title"] ?? '',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    shadows: [
                                      Shadow(
                                        offset: Offset(1, 1),
                                        blurRadius: 3,
                                        color: Colors.black38,
                                      ),
                                    ],
                                  ),
                                ),
                                //   Location
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      property["location"],
                                      style: TextStyle(
                                        color: AppColors.lightGrayColor,
                                        shadows: [
                                          Shadow(
                                            offset: Offset(1, 1),
                                            blurRadius: 3,
                                            color: Colors.black38,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Icon(
                                      Icons.location_on,
                                      color: AppColors.lightGrayColor,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Todo Description
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        TitleWidget(title: "Description"),
                        SizedBox(height: 6),
                        Text(
                          property["description"],
                          style: TextTheme.of(context).bodyMedium,
                        ),
                      ],
                    ),
                  ),

                  // TODO Attributes
                  Container(
                    padding: const EdgeInsets.only(left: 16.0, right: 16),
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        ...attributes.entries.map((entry) {
                          final key = entry.key;
                          final value = entry.value;
                          final icon = iconMap[key];
                          return buildAttributeRow(key, value, icon: icon);
                        }).toList(),
                      ],
                    ),
                  ),

                  // TODO Apartment Tour
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 16.0,
                          right: 16,
                          bottom: 10,
                          top: 20,
                        ),
                        child: TitleWidget(title: "Apartment Tour"),
                      ),
                      PropertyTourGallery(
                        images: List<String>.from(property["property_tour"]),
                      ),
                    ],
                  ),

                  // TODO inspect or buy-now BTN
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 40),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OutlineBTNWidget(
                          title: "Inspect",
                          onPressed: () {
                            print(property["propertyId"]);
                            context.push(
                              AppRoutes.inspect_property,
                              extra: property["propertyId"],
                            );
                          },
                        ),
                        SizedBox(width: 40),
                        BTNWidget(title: "Buy now"),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

Widget buildAttributeRow(String label, dynamic value, {IconData? icon}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
    child: Row(
      children: [
        if (icon != null) ...[Icon(icon, size: 18), const SizedBox(width: 6)],
        label == "water"
            ? Text(
              "Running",
              style: const TextStyle(fontWeight: FontWeight.bold),
            )
            : Text(
              "$value",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
        const SizedBox(width: 4),
        Text(label[0].toUpperCase() + label.substring(1)),
      ],
    ),
  );
}

// Icon map for known attributes
final iconMap = {
  "bedrooms": Icons.bed_sharp,
  "bathrooms": Icons.bathroom_outlined,
  "electricity": Icons.bolt,
  "water": Icons.water_drop_outlined,
};
