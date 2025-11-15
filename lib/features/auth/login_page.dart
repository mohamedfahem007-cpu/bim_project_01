import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';

class LoginPage extends StatefulWidget {
  final Dio dio;
  const LoginPage({super.key, required this.dio});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final box = GetStorage();
  bool _loading = false;

  Future<void> _submit() async {
    final email = _emailCtrl.text.trim();
    final pass = _passCtrl.text;

    if (email.isEmpty || pass.isEmpty) {
      Get.snackbar('Error', 'enter_credentials'.tr);
      return;
    }

    setState(() => _loading = true);
    try {
      final res = await widget.dio.post(
        '/api/login',
        data: {'email': email, 'password': pass},
      );
      if (res.statusCode == 200) {
        final token = res.data['token'] ?? res.data['access_token'];
        if (token != null) {
          // احفظ التوكن - أنصح باستخدام flutter_secure_storage لاحقًا
          box.write('token', token);
          Get.offAllNamed('/home');
        } else {
          Get.snackbar('Error', 'invalid_response'.tr);
        }
      } else {
        Get.snackbar('Error', res.data['message'] ?? 'login_failed'.tr);
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _emailCtrl,
              decoration: InputDecoration(labelText: 'Email'.tr),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passCtrl,
              obscureText: true,
              decoration: InputDecoration(labelText: 'Password'.tr),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _loading ? null : _submit,
              child: _loading
                  ? const CircularProgressIndicator()
                  : Text('Login'.tr),
            ),
          ],
        ),
      ),
    );
  }
}
