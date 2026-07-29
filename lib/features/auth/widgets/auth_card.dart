import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../view_models/auth_view_model.dart';
import 'auth_text_field.dart';
import 'mode_switch.dart';

class AuthCard extends StatefulWidget {
  const AuthCard({super.key});

  @override
  State<AuthCard> createState() => _AuthCardState();
}

class _AuthCardState extends State<AuthCard> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<AuthViewModel>();
    final copy = viewModel.content.auth;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.86),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1D2554).withValues(alpha: 0.10),
            blurRadius: 34,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            const ModeSwitch(),
            const SizedBox(height: 28),
            Text(
              viewModel.isLogin ? copy.loginTitle : copy.signupTitle,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: AppColors.onSurface,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              viewModel.isLogin ? copy.loginSubtitle : copy.signupSubtitle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            if (!viewModel.isLogin) ...[
              AuthTextField(
                controller: viewModel.fullNameController,
                label: copy.nameLabel,
                hint: copy.nameHint,
                icon: Icons.person_outline,
                textInputAction: TextInputAction.next,
                validator: (value) =>
                    viewModel.validateRequired(copy.nameLabel, value),
              ),
              const SizedBox(height: 16),
              AuthTextField(
                controller: viewModel.shopNameController,
                label: 'Shop Name / دکان کا نام',
                hint: 'e.g. Khattak Clothes House / MK',
                icon: Icons.storefront_outlined,
                textInputAction: TextInputAction.next,
                validator: (value) =>
                    viewModel.validateRequired('Shop Name', value),
              ),
              const SizedBox(height: 16),
            ],
            AuthTextField(
              controller: viewModel.emailController,
              label: copy.emailLabel,
              hint: copy.emailHint,
              icon: Icons.mail_outline,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: viewModel.validateEmail,
            ),
            const SizedBox(height: 16),
            AuthTextField(
              controller: viewModel.passwordController,
              label: copy.passwordLabel,
              hint: copy.passwordHint,
              icon: Icons.lock_outline,
              obscureText: viewModel.obscurePassword,
              validator: viewModel.validatePassword,
              suffixIcon: IconButton(
                tooltip: viewModel.obscurePassword
                    ? 'Show password'
                    : 'Hide password',
                onPressed: viewModel.togglePasswordVisibility,
                icon: Icon(
                  viewModel.obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
            if (viewModel.isLogin) ...[
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text(copy.forgotPassword),
                ),
              ),
            ],
            const SizedBox(height: 12),
            FilledButton(
              onPressed: viewModel.isSubmitting
                  ? null
                  : () async {
                      if (_formKey.currentState?.validate() ?? false) {
                        await context.read<AuthViewModel>().submit();
                      }
                    },
              child: viewModel.isSubmitting
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.4,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      viewModel.isLogin ? copy.loginButton : copy.signupButton,
                    ),
            ),
            if (viewModel.message != null) ...[
              const SizedBox(height: 14),
              Text(
                viewModel.message!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: viewModel.messageIsError
                      ? AppColors.error
                      : AppColors.success,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
