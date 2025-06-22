import 'package:flutter/material.dart';
import 'package:ppgc/src/utils/themeData.dart';

class OutlineBTNWidget extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;
  const OutlineBTNWidget({
    super.key,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        padding: WidgetStatePropertyAll(
          EdgeInsets.symmetric(vertical: 14, horizontal: 40),
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            side: BorderSide(width: 1, color: AppColors.toColor),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        backgroundColor: WidgetStatePropertyAll(Colors.white),
      ),
      child: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: Colors.black,
          fontSize: 14,
        ),
      ),
    );
  }
}

class BTNWidget extends StatelessWidget {
  final String title;
  const BTNWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.fromColor, AppColors.toColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextButton(
        onPressed: () {},

        style: ButtonStyle(
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(vertical: 14, horizontal: 40),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          foregroundColor: const WidgetStatePropertyAll(Colors.white),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: Colors.black,

            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
