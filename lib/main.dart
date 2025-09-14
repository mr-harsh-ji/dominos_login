import 'package:device_preview/device_preview.dart';
import 'package:dominos_login/number_screen.dart';
import 'package:dominos_login/phone_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

Future<void> main()
async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(DevicePreview(builder: (context) =>  MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PhoneProvider()),
      ],
      child: MyApp()), enabled: true));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NumberScreen(),
    );
  }
}
