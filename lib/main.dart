import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:thoughtbox_currency_conversion/controllers/currency_controller.dart';
import 'package:thoughtbox_currency_conversion/views/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => CurrencyProvider()),
          ],
          child: MaterialApp(
            title: 'Currency Converter',
            theme: ThemeData(
              useMaterial3: true,
              primarySwatch: Colors.blue,
              fontFamily: GoogleFonts.poppins().fontFamily,
            ),
            home: const HomeScreen(),
            debugShowCheckedModeBanner: false,
          ),
        );
      },
    );
  }
}
