import 'package:flutter/material.dart';
import 'dbvertex_logo.dart';

PreferredSizeWidget buildCompanyAppBar(
  BuildContext context, {
  String? title,
  List<Widget>? actions,
  PreferredSizeWidget? bottom,
}) {
  return AppBar(
    title: title != null
        ? Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          )
        : null,
    backgroundColor: Theme.of(context).colorScheme.inversePrimary,
    actions: [
      ...?actions,
      const Padding(
        padding: EdgeInsets.only(right: 12.0),
        child: Center(
          child: DbVertexLogo(scale: 0.34),
        ),
      ),
    ],
    bottom: bottom,
  );
}
