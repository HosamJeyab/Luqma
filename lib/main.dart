import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:luqma/core/const/app_const.dart';
import 'package:luqma/core/widgets/bottom_nav_bar.dart';
import 'package:luqma/firebase_options.dart';
import 'package:luqma/provider/auth_provider.dart';
import 'package:luqma/provider/bottom_nav_bar_provider.dart';
import 'package:luqma/provider/cart_provider.dart';
import 'package:luqma/provider/counter_provider.dart';
import 'package:luqma/provider/credit_card_provider.dart';
import 'package:luqma/provider/location_provider.dart';
import 'package:luqma/provider/menu_provider.dart';
import 'package:luqma/provider/payment_method_provider.dart';
import 'package:luqma/splash_screen.dart';
import 'package:luqma/view/cart/cart_page.dart';
import 'package:luqma/view/change_password/change_password.dart';
import 'package:luqma/view/checkout_page/checkout_page.dart';
import 'package:luqma/view/food_details_page/food_details_page.dart';
import 'package:luqma/view/menu_page/menu_page.dart';
import 'package:luqma/view/orders_page/orders_page.dart';
import 'package:luqma/view/setting_page/setting.dart';
import 'package:luqma/view/setting_page/widgets/terms_privacy.dart';
import 'package:luqma/view/signin_page/signin_page.dart';
import 'package:luqma/view/signin_page/widgets/forget_password.dart';
import 'package:luqma/view/signup_page/signup_page.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Supabase.initialize(url: AppConst.subaURL, anonKey: AppConst.subaKey);
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (context) => AuthProvider()..loadSettings(),
          ),
          ChangeNotifierProvider(create: (context) => BottomNavBarProvider()),
          ChangeNotifierProvider(create: (context) => MenuProvider()),
          ChangeNotifierProvider(create: (context) => CounterProvider()),
          ChangeNotifierProvider(create: (context) => CartProvider()),
          ChangeNotifierProvider(create: (context) => LocationProvider()),
          ChangeNotifierProvider(create: (context) => PaymentMethodProvider()),
          ChangeNotifierProvider(create: (context) => CreditCardProvider()),
        ],
        child: const LuqmaApp(),
      ),
    ),
  );
}

class LuqmaApp extends StatelessWidget {
  const LuqmaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      routes: {
        '/signin': (context) => Signin(),
        '/signup': (context) => Signup(),
        '/bottomnavbar': (context) => BottomNavBar(),
        '/menu': (context) => Menu(),
        '/orders': (context) => Orders(),
        '/setting': (context) => Setting(),
        '/terms_privacy': (context) => TermsPrivacy(),
        '/forget_password': (context) => ForgetPassword(),
        '/change_password': (context) => ChangePassword(),
        '/food_details': (context) => FoodDetails(),
        '/cart': (context) => CartPage(),
        '/checkout': (context) => CheckoutPage(),
      },
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
