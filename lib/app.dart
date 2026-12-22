import 'package:material_ui/material_ui.dart';

import 'pages/dashboard_page.dart';

class ClassworkApp extends StatelessWidget {
  const ClassworkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Classwork 3',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const DashboardPage(),
    );
  }
}
