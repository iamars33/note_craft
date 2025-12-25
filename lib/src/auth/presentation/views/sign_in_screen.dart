import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_craft/core/common/app/providers/user_provider.dart';
import 'package:note_craft/core/common/views/loading_view.dart';
import 'package:note_craft/core/common/widgets/custom_text.dart';
import 'package:note_craft/core/common/widgets/intro_text_section.dart';
import 'package:note_craft/core/common/widgets/rounded_btn.dart';
import 'package:note_craft/core/common/widgets/titled_input_field.dart';
import 'package:note_craft/core/common/widgets/underlined_text.dart';
import 'package:note_craft/core/extensions/context_ext.dart';
import 'package:note_craft/core/extensions/double_ext.dart';
import 'package:note_craft/core/res/dynamic_fonts.dart';
import 'package:note_craft/core/res/fonts.dart';
import 'package:note_craft/core/utils/core_utils.dart';
import 'package:note_craft/core/utils/helper.dart';
import 'package:note_craft/src/auth/data/models/local_user_model.dart';
import 'package:note_craft/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:note_craft/src/auth/presentation/views/forgot_pass_screen.dart';
import 'package:note_craft/src/auth/presentation/views/sign_up_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});
  static const routeName = '/sign-in';

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool obscurePass = true;

  @override
  void dispose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    return GestureDetector(
      onTap: () => context.unfocus(),
      child: Scaffold(
        body: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthError) {
              CoreUtils.showSnackbar(context, state.message);
            } else if (state is SignedIn) {
              context.read<UserProvider>().initUser(
                state.user as LocalUserModel,
              );
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil('/', (route) => false);
            }
          },
          builder: (context, state) {
            return Padding(
              padding: EdgeInsets.all(Dimensions.h18),
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IntroTextSection(colorScheme: colorScheme),
                      Form(
                        key: formKey,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TitledInputField(
                              controller: emailCtrl,
                              title: "Email",
                              hintText: "Enter your email here...",
                              overrideValidator: true,
                              validator: Helper.emailValidator,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              onChanged: (value) {},
                            ),
                            Dimensions.h16.h,
                            TitledInputField(
                              controller: passwordCtrl,
                              title: "Password",
                              hintText: "Enter your password here...",
                              obscureText: obscurePass,
                              overrideValidator: true,
                              validator: Helper.passwordValidator,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    obscurePass = !obscurePass;
                                  });
                                },
                                icon: obscurePass
                                    ? Icon(Icons.visibility_off_outlined)
                                    : Icon(Icons.visibility_outlined),
                              ),
                              keyboardType: TextInputType.visiblePassword,
                              textCapitalization: TextCapitalization.sentences,
                              onChanged: (value) =>
                                  formKey.currentState?.validate(),
                            ),
                            Dimensions.h10.h,
                            Align(
                              alignment: Alignment.centerRight,
                              child: InkWell(
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    ForgotPassScreen.routeName,
                                  );
                                },
                                child: CustomText(
                                  text: 'Forgot Password?',
                                  size: Dimensions.f14,
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            (Dimensions.h16 * 2).h,
                            if (state is AuthLoading)
                              const LoadingView()
                            else
                              Row(
                                children: [
                                  Expanded(
                                    child: RoundedButton(
                                      onPressed: () {
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();
                                        FirebaseAuth.instance.currentUser
                                            ?.reload();
                                        if (formKey.currentState!.validate()) {
                                          context.read<AuthBloc>().add(
                                            SignInEvent(
                                              email: emailCtrl.text.trim(),
                                              password: passwordCtrl.text
                                                  .trim(),
                                            ),
                                          );
                                        }
                                      },
                                      child: CustomText(
                                        text: 'Sign In',
                                        color: colorScheme.onPrimary,
                                        size: Dimensions.f16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),

                      Dimensions.h16.h,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          CustomText(
                            text: "Don't have an account? ",
                            size: Dimensions.f14,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          UnderlinedText(
                            text: 'Sign Up',
                            style: TextStyle(
                              fontSize: Dimensions.f14,
                              color: colorScheme.primary,
                              fontFamily: Fonts.poppins,
                            ),
                            underlineColor: colorScheme.primary,
                            textDirection: TextDirection.ltr,
                            underlineHeight: 1,
                            onTap: () => Navigator.pushNamed(
                              context,
                              SignUpScreen.routeName,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
