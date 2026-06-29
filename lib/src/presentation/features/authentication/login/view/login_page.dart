import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/extensions/app_localization.dart';
import '../../../../../core/extensions/validation.dart';
import '../../../../../core/utiliity/validation/validation.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/link_text.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../controllers/login_controller.dart';
import '../widgets/language_switcher.dart';

part '../widgets/login_form.dart';
part '../widgets/login_form_footer.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final shouldRemember = ValueNotifier<bool>(false);
  late final LoginController _loginController;
  late final Worker _loginWorker;

  @override
  void initState() {
    super.initState();
    _loginController = Get.find<LoginController>();
    _loginWorker = ever(_loginController.status, _onLoginStatusChanged);
  }

  void _onLoginStatusChanged(LoginStatus status) {
    switch (status) {
      case LoginStatus.success:
        context.pushReplacementNamed(Routes.home);
      case LoginStatus.error:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_loginController.errorMessage.value.toString()),
          ),
        );
      case LoginStatus.idle:
      case LoginStatus.loading:
        break;
    }
  }

  @override
  void dispose() {
    _loginWorker.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _onLogin() {
    if (_formKey.currentState!.validate()) {
      _loginController.login(
        email: emailController.text,
        password: passwordController.text,
        shouldRemember: shouldRemember.value,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: context.padding.p16),
          child: Column(
            children: [
              Align(
                alignment: Directionality.of(context) == TextDirection.ltr
                    ? Alignment.topRight
                    : Alignment.topLeft,
                child: const LanguageSwitcherWidget(),
              ),
              Gap(context.spacing.s16),
              const FlutterLogo(size: 200),
              Gap(context.spacing.s80),
              Form(
                key: _formKey,
                child: _LoginForm(
                  emailController: emailController,
                  passwordController: passwordController,
                  shouldRemember: shouldRemember,
                ),
              ),
              Gap(context.spacing.s32),
              Obx(
                () => FilledButton(
                  onPressed: _onLogin,
                  child: _loginController.status.value == LoginStatus.loading
                      ? const LoadingIndicator()
                      : Text(context.locale.login),
                ),
              ),
              LinkText(
                text: context.locale.dontHaveAccount,
                linkText: context.locale.signUp,
                onTap: () {
                  context.pushNamed(Routes.registration);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
