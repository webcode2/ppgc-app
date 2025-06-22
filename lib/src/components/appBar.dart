import 'package:flutter/material.dart';
import 'package:ppgc/src/routes/indexRoute.dart';

PreferredSizeWidget buildDynamicAppBar(String path, context) {
  final tab = BottomTabExtension.fromPath(path);

  return AppBar(
    backgroundColor: Colors.white,
    elevation: 0,
    toolbarHeight: 100,
    leadingWidth: MediaQuery.of(context).size.width / 2,
    leading: Padding(
      padding: const EdgeInsets.only(top: 20.0, left: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey.shade300,
            child: Icon(Icons.person_2, color: Colors.black),
          ),

          Text(
            "Hey Ugochi Miracle",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 4),
          Text(
            "Lagos, Nigeria",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    ),
    title: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [],
    ),
    actions: [
      Padding(
        padding: const EdgeInsets.only(right: 16),
        child: Icon(Icons.notifications_none, color: Colors.black),
      ),
    ],
  );
}
