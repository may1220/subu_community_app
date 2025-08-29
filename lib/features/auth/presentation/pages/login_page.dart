import 'package:flutter/material.dart';
import 'package:vshop/core/widget/widget.dart';
import '../widgets/login_body.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
        body: SafeArea(
      child: VShopConstrainedBox(
        child: LoginBody(),
      ),
    ));
  }
}
