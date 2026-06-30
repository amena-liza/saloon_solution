import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/extensions/app_localization.dart';
import '../../../../../core/extensions/validation.dart';
import '../../../../../core/utiliity/validation/validation.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../controllers/login_controller.dart';
import '../widgets/akboria_logo.dart';
import '../widgets/language_switcher.dart';

part '../widgets/login_form.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final srIdController = TextEditingController();
  final passwordController = TextEditingController();
  late final LoginController _loginController;
  late final Worker _loginWorker;
  bool _canSubmit = false;

  @override
  void initState() {
    super.initState();
    _loginController = Get.find<LoginController>();
    _loginWorker = ever(_loginController.status, _onLoginStatusChanged);
    srIdController.addListener(_updateCanSubmit);
    passwordController.addListener(_updateCanSubmit);
  }

  void _updateCanSubmit() {
    final canSubmit = srIdController.text.trim().isNotEmpty &&
        passwordController.text.trim().isNotEmpty;
    if (canSubmit != _canSubmit) {
      setState(() => _canSubmit = canSubmit);
    }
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
    srIdController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _onLogin() {
    if (_formKey.currentState!.validate()) {
      _loginController.login(
        srId: srIdController.text.trim(),
        password: passwordController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: context.color.scaffoldBackground,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.fromLTRB(
                context.padding.p24,
                context.spacing.s24,
                context.padding.p24,
                bottomInset + context.spacing.s24,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - context.spacing.s48,
                ),
                child: Column(
                  children: [
                    const AkboriaLogoWidget(width: 178),
                    Gap(context.spacing.s40),
                    Text(
                      context.locale.welcome,
                      style: context.textStyle.loginWelcome.copyWith(
                        color: context.color.headingAccent,
                      ),
                    ),
                    Gap(context.spacing.s48),
                    Form(
                      key: _formKey,
                      child: _LoginForm(
                        srIdController: srIdController,
                        passwordController: passwordController,
                        onFieldChanged: _updateCanSubmit,
                        onSubmit: _onLogin,
                      ),
                    ),
                    Gap(context.spacing.s32),
                    Obx(
                      () => FilledButton(
                        onPressed: _canSubmit &&
                                _loginController.status.value !=
                                    LoginStatus.loading
                            ? _onLogin
                            : null,
                        child: _loginController.status.value ==
                                LoginStatus.loading
                            ? const LoadingIndicator()
                            : Text(context.locale.loginAction),
                      ),
                    ),
                    Gap(context.spacing.s24),
                    const LanguageSwitcherWidget(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
