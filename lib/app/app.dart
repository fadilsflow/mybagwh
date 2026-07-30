import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mybagwh/app/theme/app_theme.dart';
import 'package:mybagwh/app/routes/app_router.dart';
import 'package:mybagwh/features/product/presentation/providers/product_provider.dart';
import 'package:mybagwh/features/order/presentation/providers/cart_provider.dart';
import 'package:mybagwh/features/order/presentation/providers/order_provider.dart';
import 'package:mybagwh/features/order/presentation/providers/location_provider.dart';
import 'package:mybagwh/features/auth/presentation/providers/auth_provider.dart';
import 'package:mybagwh/features/admin/presentation/providers/admin_provider.dart';
import 'package:mybagwh/core/network/network_info.dart';
import 'package:mybagwh/core/storage/secure_storage.dart';
import 'package:mybagwh/core/database/database_helper.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final secureStorage = SecureStorage();
    final networkInfo = NetworkInfo();
    final dbHelper = DatabaseHelper.instance;

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) =>
              ProductProvider(networkInfo: networkInfo, dbHelper: dbHelper),
        ),
        ChangeNotifierProvider(
          create: (_) => AuthProvider(secureStorage: secureStorage),
        ),
        ChangeNotifierProxyProvider<AuthProvider, CartProvider>(
          create: (_) => CartProvider(),
          update: (_, auth, cart) {
            final cartProvider = cart ?? CartProvider();
            cartProvider.updateUser(auth.user?.id);
            return cartProvider;
          },
        ),
        ChangeNotifierProvider(
          create: (_) => OrderProvider(networkInfo: networkInfo),
        ),
        ChangeNotifierProvider(create: (_) => LocationProvider()),
        ChangeNotifierProvider(create: (_) => AdminProvider()),
      ],
      child: MaterialApp.router(
        title: 'MyBagWH',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
