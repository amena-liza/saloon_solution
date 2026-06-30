part of '../view/login_page.dart';

class _LoginForm extends StatefulWidget {
  const _LoginForm({
    required this.srIdController,
    required this.passwordController,
    required this.onFieldChanged,
    required this.onSubmit,
  });

  final TextEditingController srIdController;
  final TextEditingController passwordController;
  final VoidCallback onFieldChanged;
  final VoidCallback onSubmit;

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> {
  bool _isPasswordVisible = false;

  void _togglePasswordVisibility() {
    setState(() => _isPasswordVisible = !_isPasswordVisible);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.locale.srId,
          style: context.textStyle.loginLabel.copyWith(
            color: context.color.text.primary,
          ),
        ),
        Gap(context.spacing.s8),
        TextFormField(
          controller: widget.srIdController,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            hintText: context.locale.srIdPlaceholder,
          ),
          validator: context.validator.apply([RequiredValidation()]),
          onChanged: (_) => widget.onFieldChanged(),
        ),
        Gap(context.spacing.s24),
        Text(
          context.locale.password,
          style: context.textStyle.loginLabel.copyWith(
            color: context.color.text.primary,
          ),
        ),
        Gap(context.spacing.s8),
        TextFormField(
          controller: widget.passwordController,
          obscureText: !_isPasswordVisible,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => widget.onSubmit(),
          decoration: InputDecoration(
            hintText: context.locale.password,
            suffixIcon: IconButton(
              onPressed: _togglePasswordVisibility,
              icon: Icon(
                _isPasswordVisible
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: context.color.icon,
              ),
            ),
          ),
          validator: context.validator.apply([RequiredValidation()]),
          onChanged: (_) => widget.onFieldChanged(),
        ),
      ],
    );
  }
}
