import 'package:flutter/material.dart';
import 'login_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const UserAccountsDrawerHeader(
          accountName: Text("使用者名稱"),
          accountEmail: Text("user@example.com"),
          currentAccountPicture: CircleAvatar(
            child: Icon(Icons.person, size: 40),
          ),
          decoration: BoxDecoration(color: Colors.blueGrey),
        ),
        ListTile(
          leading: const Icon(Icons.edit),
          title: const Text("修改個人資料"),
          onTap: () {
            /* 進入編輯頁面 */
          },
        ),
        ListTile(
          leading: const Icon(Icons.lock),
          title: const Text("更改密碼"),
          onTap: () {
            /* 進入更改密碼頁面 */
          },
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.logout, color: Colors.red),
          title: const Text("登出", style: TextStyle(color: Colors.red)),
          onTap: () {
            // 返回登入頁並清空導覽棧
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const LoginPage()),
              (route) => false,
            );
          },
        ),
      ],
    );
  }
}
