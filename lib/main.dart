import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_shop_edituser/provider/item_provider.dart';
import 'package:provider_shop_edituser/provider/user_profile_provider.dart';
// Ensure that the file 'user_profile_provider.dart' exists and defines 'UserProfileProvider'
import 'package:provider_shop_edituser/screen/edit_item_screen.dart';
import 'package:provider_shop_edituser/screen/edit_user_screen.dart';
import 'package:provider_shop_edituser/screen/item_list_screen.dart';


void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ItemProvider()),
        ChangeNotifierProvider(create: (_) => UserProfileProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: ItemListScreen.routeName,
      routes: {
        ItemListScreen.routeName: (context) => const ItemListScreen(),
        EditItemScreen.routeName: (context) => const EditItemScreen(),
        EditUserScreen.routeName: (context) => const EditUserScreen(),
      },
    );
  }
}