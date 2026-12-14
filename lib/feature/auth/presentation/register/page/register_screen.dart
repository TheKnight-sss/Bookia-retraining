import 'dart:developer';

import 'package:bookia/components/app_bar/app_bar_with_back.dart';
import 'package:bookia/components/buttons/main_button.dart';
import 'package:bookia/components/inputs/custom_text_field.dart';
import 'package:bookia/components/inputs/password_text_field.dart';
import 'package:bookia/core/functions/dialogs.dart';
import 'package:bookia/core/routes/navigation.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/utils/colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:bookia/feature/auth/presentation/cubit/auth_state.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class RegisterScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWithBack(),
      body: _buildLoginBody(context),
      bottomNavigationBar: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Already have an account?",
            style: TextStyles.stylesize14(color: AppColor.darkColor),
          ),
          TextButton(
            onPressed: () {
              pushTo(context, Routes.login);
            },
            child: Text("LogIn", style: TextStyles.stylesize16()),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginBody(BuildContext context) {
    var cubit = context.read<AuthCubit>();
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthLoadingState) {
          showLoadingDialog(context);
        } else if (state is AuthSuccessState) {
          pop(context);
          log("Registration succes");
          goToBase(context, Routes.main);
        } else if (state is AuthFailedState) {
          pop(context);
          showMyDialog(context, "Registration");
        }
      },
      child: Padding(
        padding: EdgeInsets.all(22),
        child: SingleChildScrollView(
          child: Form(
            key: cubit.formkey,
            child: Column(
              children: [
                Text(
                  "Hello! Register to get Started",
                  style: TextStyles.stylesize30(),
                ),
                Gap(30),
                CustomTextField(
                  controller: cubit.nameController,
                  hint: "Enter Your Name",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please Enter Your Name";
                    }
                    return null;
                  },
                ),
                Gap(12),
                CustomTextField(
                  controller: cubit.emailController,
                  hint: "Enter Your Email",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please Enter Your Email";
                    }
                    return null;
                  },
                ),
                Gap(12),
                PasswordTextField(
                  controller: cubit.passwordController,
                  hint: "Enter Your Password",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please Enter Your Password";
                    }
                    return null;
                  },
                ),
                Gap(12),
                PasswordTextField(
                  controller: cubit.confirmpassController,
                  hint: "Confirm Your Password",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please Enter the same password";
                    }
                    return null;
                  },
                ),

                Gap(30),
                MainButton(
                  onPressed: () {
                    if (cubit.formkey.currentState!.validate()) {
                      cubit.register();
                    }
                  },
                  text: "SignUp",
                ),
                Gap(20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
