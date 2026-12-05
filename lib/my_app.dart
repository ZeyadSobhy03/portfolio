
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/presentation/portfolio_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      color: Colors.white,
      home: PortfolioScreen(),
    );
  }
}
