import 'package:cartzy_app/core/dialogs/app_dialogs.dart';
import 'package:cartzy_app/core/dialogs/app_toasts.dart';
import 'package:cartzy_app/feature/auth/data/api/auth_api.dart';
import 'package:cartzy_app/feature/auth/data/repo/data_scource/auth_data_scource_contract.dart';
import 'package:cartzy_app/feature/auth/data/repo/data_scource/auth_data_source_impl.dart';
import 'package:cartzy_app/feature/auth/data/repo/repository/auth_repo_contract.dart';
import 'package:cartzy_app/feature/auth/data/repo/repository/auth_repo_impl.dart';
import 'package:cartzy_app/feature/auth/presentation/controller/register/register_cubit.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:cartzy_app/core/common/widget/custom_form_text_fiel.dart';
import 'package:cartzy_app/core/utils/validator_functions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  static const String routeName = "RegisterScreen";

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late GlobalKey<FormState> formKey;
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;

  @override
  void initState() {
    super.initState();
    formKey = GlobalKey<FormState>();
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // AuthRemoteDataScourceContract datasource = AuthRemoteDataSourceImpl();
    // AuthRepositoryContract repo = AuthRepositoryImplement(datasource);
    final registercubit = RegisterCubit(injectableAuthrepo());
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "SignUp",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Color(0xff1F1F1F),
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: BlocListener<RegisterCubit, RegisterState>(
          bloc: registercubit,
          listener: (context, state) {
            if (state is RegisterLoading) {
              AppDialogs.showLoadingDialog(context);
            }

            if (state is RegisterError) {
              Navigator.of(context).pop();
              AppToast.showToast(
                context: context,
                title: "Error",
                description: "Error Description",
                type: ToastificationType.error,
              );
            }

            if (state is RegisterSuccess) {
              Navigator.of(context).pop();
              AppToast.showToast(
                context: context,
                title: "Success",
                description: "Done Created Profile",
                type: ToastificationType.success,
              );
            }
          },
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),
                const Text(
                  "Username",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 5),
                CustomTextFormField(
                  controller: nameController,
                  validator: Validator.validateName,
                  hintText: "Enter your name",
                  keyboardType: TextInputType.text,
                  action: TextInputAction.next,
                ),
                const SizedBox(height: 30),
                const Text(
                  "Email",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 5),
                CustomTextFormField(
                  controller: emailController,
                  validator: Validator.validateEmail,
                  hintText: "Enter your email",
                  keyboardType: TextInputType.emailAddress,
                  action: TextInputAction.next,
                ),
                const SizedBox(height: 30),
                const Text(
                  "Password",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 5),
                CustomTextFormField(
                  controller: passwordController,
                  validator: Validator.validatePassword,
                  hintText: "Enter your password",
                  isPassword: true,
                  keyboardType: TextInputType.text,
                  action: TextInputAction.next,
                ),
                const SizedBox(height: 30),
                const Text(
                  "Confirm Password",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 5),
                CustomTextFormField(
                  controller: confirmPasswordController,
                  validator: (value) => Validator.validateConfirmPassword(
                    value,
                    passwordController.text,
                  ),
                  hintText: "Enter your confirm password",
                  isPassword: true,
                  keyboardType: TextInputType.text,
                  action: TextInputAction.done,
                ),
                const SizedBox(height: 30),
                MaterialButton(
                  minWidth: double.infinity,
                  height: 50,
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {}

                    await registercubit.register(
                      nameController.text,
                      emailController.text,
                      passwordController.text,
                    );
                  },
                  color: const Color(0xff212121),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    "Sign up",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xffFFFFFF),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButtonAnimator: FloatingActionButtonAnimator.noAnimation,
      floatingActionButton: MediaQuery.of(context).viewInsets.bottom == 0
          ? Align(
              alignment: Alignment.bottomCenter,
              child: Text.rich(
                TextSpan(
                  text: "Already have an account? ",
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xff6E6A7C),
                  ),
                  children: [
                    TextSpan(
                      text: "Login",
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xff212121),
                        fontWeight: FontWeight.w500,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.of(context).pop();
                        },
                    ),
                  ],
                ),
              ),
            )
          : null,
    );
  }
}
