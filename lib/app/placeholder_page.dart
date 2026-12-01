// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Temporary route target until the corresponding feature lands.
/// Kept deliberately generic so no fake content ships in the meantime.
class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(title, style: Theme.of(context).textTheme.titleMedium),
      ),
    );
  }
}
