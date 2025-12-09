import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ppgc/src/components/featuredPropertyWidget.dart';
import 'package:ppgc/src/components/propertyWidget.dart';
import 'package:ppgc/src/components/titleWidget.dart';
import 'package:ppgc/src/routes/routeConstant.dart';

class BookingScreen extends HookConsumerWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchController = useTextEditingController();

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.only(left: 16, right: 16, bottom: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TitleWidget(title: "Most popular"),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "View all",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(bottom: 20),
              child: Featuredpropertywidget(),
            ),
            // Properties
            Padding(
              padding: const EdgeInsets.only(
                left: 14.0,
                right: 14.0,
                bottom: 16,
              ),
              child: Align(
                child: TitleWidget(title: "Available rooms"),
                alignment: Alignment.centerLeft,
              ),
            ),
            Container(
              margin: EdgeInsets.only(bottom: 10, left: 14, right: 14),
              child: InkWell(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                onTap:
                    () => context.push(
                      AppRoutes.singleProperty,
                      extra: "46te5y5rer",
                    ),
                child: PropertyCard(
                  imageUrl:
                      'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=800&q=80',
                  title: 'Furnished Self-Contain',
                  price: '₦180,000.00 / Month',
                  roomsAndToilet: {"bedroom": 3, "toilet": 4},
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(bottom: 10, left: 14, right: 14),
              child: InkWell(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                onTap:
                    () => context.push(
                      AppRoutes.singleProperty,
                      extra: "46te5y5rer",
                    ),
                child: PropertyCard(
                  imageUrl:
                      'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=800&q=80',
                  title: 'Furnished Self-Contain',
                  price: '₦180,000.00 / Month',
                  roomsAndToilet: {"bedroom": 3, "toilet": 4},
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(bottom: 10, left: 14, right: 14),
              child: InkWell(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                onTap:
                    () => context.push(
                      AppRoutes.singleProperty,
                      extra: "46te5y5rer",
                    ),
                child: PropertyCard(
                  imageUrl:
                      'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=800&q=80',
                  title: 'Furnished Self-Contain',
                  price: '₦180,000.00 / Month',
                  roomsAndToilet: {"bedroom": 3, "toilet": 4},
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(bottom: 10, left: 14, right: 14),
              child: InkWell(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                onTap:
                    () => context.push(
                      AppRoutes.singleProperty,
                      extra: "46te5y5rer",
                    ),
                child: PropertyCard(
                  imageUrl:
                      'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=800&q=80',
                  title: 'Furnished Self-Contain',
                  price: '₦180,000.00 / Month',
                  roomsAndToilet: {"bedroom": 3, "toilet": 4},
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(bottom: 10, left: 14, right: 14),
              child: InkWell(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                onTap:
                    () => context.push(
                      AppRoutes.singleProperty,
                      extra: "46te5y5rer",
                    ),
                child: PropertyCard(
                  imageUrl:
                      'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=800&q=80',
                  title: 'Furnished Self-Contain',
                  price: '₦180,000.00 / Month',
                  roomsAndToilet: {"bedroom": 3, "toilet": 4},
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
