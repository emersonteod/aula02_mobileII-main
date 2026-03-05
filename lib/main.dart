import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'ui/app_root.dart';
import 'viewmodels/product_viewmodel.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductViewModel()),
      ],
      child: const AppRoot(),
    ),
  );
}
