import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_craft/core/common/app/providers/user_provider.dart';
import 'package:note_craft/core/common/views/loading_view.dart';
import 'package:note_craft/core/common/widgets/custom_text.dart';
import 'package:note_craft/core/extensions/context_ext.dart';
import 'package:note_craft/core/extensions/double_ext.dart';
import 'package:note_craft/core/res/dynamic_fonts.dart';
import 'package:note_craft/core/utils/core_utils.dart';
import 'package:note_craft/src/auth/data/models/local_user_model.dart';
import 'package:note_craft/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:note_craft/src/dashboard/presentation/views/dashboard.dart';

class CustomEndDrawer extends StatelessWidget {
  const CustomEndDrawer({super.key, required this.scaffoldKey});

  final GlobalKey<ScaffoldState> scaffoldKey;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (_, state) => state is SignedOut,
      listener: (context, state) {
        if (state is SignedOut) {
          final navigator = Navigator.of(context);
          CoreUtils.showSnackbar(context, state.message);
          unawaited(
            navigator.pushNamedAndRemoveUntil(
              Dashboard.routeName,
              (_) => false,
            ),
          );
        }
      },
      child: BlocBuilder<AuthBloc, AuthState>(
        buildWhen: (_, state) => state is! SignedOut,
        builder: (context, state) {
          final user = context.watch<UserProvider>().user;

          return _buildUserDrawer(
            context,
            user: user,
            state: state,
            onClose: () {
              scaffoldKey.currentState?.closeEndDrawer();
            },
          );
        },
      ),
    );
  }

  Widget _buildUserDrawer(
    BuildContext context, {
    required LocalUserModel? user,
    required AuthState state,
    required VoidCallback onClose,
  }) {
    final colorScheme = context.colorScheme;
    if (user == null) {
      return const Drawer(child: Center(child: LoadingView()));
    }
    final isLoading = state is AuthLoading;
    return Drawer(
      width: context.width,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: Dimensions.h16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(width: context.width * .1),
                  CustomText(
                    text: user.email,
                    size: Dimensions.f15,
                    color: colorScheme.onSurface,
                    overflow: TextOverflow.ellipsis,
                  ),
                  IconButton(
                    icon: Icon(Icons.clear_outlined),
                    onPressed: () => scaffoldKey.currentState?.closeEndDrawer(),
                  ),
                ],
              ),
              Dimensions.h10.h,
              CircleAvatar(
                radius: Dimensions.r12 * 4,
                backgroundColor: colorScheme.primaryContainer,
                foregroundColor: colorScheme.onPrimaryContainer,
                child: CustomText(
                  text: user.fullName.isNotEmpty
                      ? user.fullName[0].toUpperCase()
                      : '',
                  size: Dimensions.f20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Dimensions.h10.h,
              CustomText(
                text: 'Hi, ${user.fullName}!',
                fontWeight: FontWeight.w600,
                size: Dimensions.f18,
                color: colorScheme.onSurface,
              ),
              Dimensions.h16.h,
              _buildLogoutButton(context, isLoading: isLoading),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildLogoutButton(BuildContext context, {required bool isLoading}) {
  final colorScheme = context.colorScheme;

  final borderColor = colorScheme.error;
  final bgColor = colorScheme.brightness == Brightness.light
      ? colorScheme.surface
      : Colors.transparent;

  return ElevatedButton(
    style: ElevatedButton.styleFrom(
      padding: EdgeInsets.symmetric(
        horizontal: Dimensions.h20,
        vertical: Dimensions.h10,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Dimensions.r30),
        side: BorderSide(color: borderColor, width: 1),
      ),
      backgroundColor: bgColor,
      foregroundColor: borderColor,
      shadowColor: borderColor.withOpacity(0.3),
      elevation: 0,
    ),
    onPressed: isLoading
        ? null
        : () {
            context.read<AuthBloc>().add(LogoutEvent());
          },
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomText(
          text: 'Log Out',
          color: borderColor,
          size: Dimensions.f14,
          fontWeight: FontWeight.w500,
        ),
        Dimensions.h8.w,
        if (isLoading)
          SizedBox(
            height: Dimensions.h12,
            width: Dimensions.w12,
            child: LoadingView(color: borderColor),
          )
        else
          Icon(
            Icons.logout_outlined,
            color: borderColor,
            size: Dimensions.icon18,
          ),
      ],
    ),
  );
}
