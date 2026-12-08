import 'package:material_ui/material_ui.dart';
import 'pages/generatenumber.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const GenerateNumber(),
    );
  }
}
