import 'package:flutter/material.dart';
import 'login_page.dart';
import 'edit_profile_page.dart'; // 引入新頁面
import 'change_password_page.dart'; // 引入新頁面

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const UserAccountsDrawerHeader(
          accountName: Text("測試用戶 (user)"),
          accountEmail: Text("user@example.com"),
          currentAccountPicture: CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.person),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.edit),
          title: const Text("修改個人資料"),
          subtitle: const Text("變更姓名與聯繫資訊"),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const EditProfilePage()),
            );
          },
        ),
        ListTile(
          leading: const Icon(Icons.lock),
          title: const Text("更改密碼"),
          subtitle: const Text("安全性與帳號保護"),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ChangePasswordPage(),
              ),
            );
          },
        ),
        const Divider(),
        // ... (登出按鈕保持不變)
      ],
    );
  }
}
