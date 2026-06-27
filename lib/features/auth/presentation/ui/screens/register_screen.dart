import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/localization/extention.dart';
import 'package:task_manager/core/routing/route_paths.dart';
import 'package:task_manager/core/shared/widgets/custom_text_field.dart';
import 'package:task_manager/core/theme/app_typography.dart';
import 'package:task_manager/core/theme/extensions/app_theme_extension.dart';
import 'package:task_manager/core/theme/palette/app_palette.dart';
import 'package:task_manager/features/auth/domain/inputs/register_inputs.dart';
import 'package:task_manager/features/auth/presentation/blocs/auth/auth_bloc.dart';
import 'package:task_manager/features/auth/presentation/blocs/auth/auth_state.dart';
import 'package:task_manager/features/auth/presentation/ui/widgets/primary_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _usernameController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _usernameController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppPalette.white,
      appBar: AppBar(
        backgroundColor: AppPalette.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: context.colors.bgPrimary.normal.focused,
            size: 20.r,
          ),
          onPressed: () => context.go(RoutePaths.login),
        ),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStatus.registered) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message ?? "Registration Successful"),
                backgroundColor: Colors.green.shade600,
              ),
            );
            context.go(RoutePaths.login);
          } else if (state.status == AuthStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.message ?? context.l10n.something_went_wrong,
                ),
                backgroundColor: context.colors.bgPrimary.normal.focused,
              ),
            );
          }
        },
        builder: (context, state) => SafeArea(
          child: Center(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 28.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Icon(
                        Icons.person_add_alt_1_rounded,
                        size: 72.r,
                        color: context.colors.bgPrimary.normal.defaultColor,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Text(
                      context.l10n.register,
                      style: context.textStyles.text3XlBold,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "Create an account to start managing your projects.",
                      style: context.textStyles.titleMedium?.copyWith(
                        color: context.colors.bgPrimary.normal.focused,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 36),
                    CustomTextField(
                      controller: _nameController,
                      labelText: context.l10n.name,
                      hintText: context.l10n.name_hint,
                      prefixIcon: Icons.badge_outlined,
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return context.l10n.name_required;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      controller: _emailController,
                      labelText: context.l10n.email,
                      hintText: context.l10n.email_hint,
                      prefixIcon: Icons.email_outlined,
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return context.l10n.email_required;
                        }
                        final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                        if (!emailRegex.hasMatch(val.trim())) {
                          return context.l10n.invalid_email;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      controller: _usernameController,
                      labelText: context.l10n.username,
                      hintText: context.l10n.username_hint,
                      prefixIcon: Icons.person_outline_rounded,
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return context.l10n.username_required;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      controller: _passwordController,
                      labelText: context.l10n.password,
                      hintText: context.l10n.password_hint,
                      prefixIcon: Icons.lock_open_rounded,
                      isPassword: true,
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return context.l10n.password_required;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 32),
                    PrimaryButton(
                      text: context.l10n.sign_up,
                      isLoading: state.status == AuthStatus.loading,
                      onPressed: state.status == AuthStatus.loading
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                context.read<AuthBloc>().add(
                                      RegisterEvent(
                                        RegisterInputs(
                                          name: _nameController.text,
                                          email: _emailController.text,
                                          username: _usernameController.text,
                                          password: _passwordController.text,
                                        ),
                                      ),
                                    );
                              }
                            },
                    ),
                    const SizedBox(height: 24),
                    Center(
                      child: GestureDetector(
                        onTap: () => context.go(RoutePaths.login),
                        child: Text(
                          context.l10n.already_have_account,
                          style: context.textStyles.titleMedium?.copyWith(
                            color: context.colors.bgPrimary.normal.defaultColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
