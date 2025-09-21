import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_shop_edituser/provider/item_provider.dart';
import 'package:provider_shop_edituser/provider/user_profile_provider.dart';
import 'package:provider_shop_edituser/screen/edit_item_screen.dart';
import 'package:provider_shop_edituser/screen/edit_user_screen.dart';


class ItemListScreen extends StatelessWidget {
  static const String routeName = '/';

  const ItemListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // แสดงชื่อผู้ใช้เป็น Title
        title: Consumer<UserProfileProvider>(
          builder: (context, userProfileProvider, child) {
            return Text(
              'รายการสินค้า (ผู้ใช้: ${userProfileProvider.username})',
            );
          },
        ),
      ),
      body: Consumer<ItemProvider>(
        builder: (context, itemProvider, child) {
          final items = itemProvider.items;
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (_, index) {
              final item = items[index];
              return ListTile(
                title: Text(item.name),
                subtitle: Text(item.description),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    EditItemScreen.routeName,
                    arguments: item,
                  );
                },
              );
            },
          );
        },
      ),
      // ปุ่มแก้ไขชื่อผู้ใช้ — มุมขวาล่าง
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, EditUserScreen.routeName),
        child: const Icon(Icons.edit),
      ),
    );
  }
}