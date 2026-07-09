import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'src/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // TODO: Firebase.initializeApp va Supabase.init bu yerda chaqiriladi.

  runApp(const ProviderScope(child: UzGramApp()));
}

