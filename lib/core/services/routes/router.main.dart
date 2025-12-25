part of 'router.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case '/':
      return pageBuilder((context) {
        // if (sl<FirebaseAuth>().currentUser != null) {
        //   final user = sl<FirebaseAuth>().currentUser!;
        //   final localUser = LocalUserModel(
        //     uid: user.uid,
        //     email: user.email ?? '',
        //     fullName: user.displayName ?? '',
        //   );
        //   context.userProvider.initUser(localUser);
        return const Dashboard();
        // }
        // return BlocProvider(
        //   create: (_) => sl<AuthBloc>(),
        //   child: SignInScreen(),
        // );
      }, settings: settings);
    case SignInScreen.routeName:
      return pageBuilder(
        (_) =>
            BlocProvider(create: (_) => sl<AuthBloc>(), child: SignInScreen()),
        settings: settings,
      );

    case SignUpScreen.routeName:
      return pageBuilder(
        (_) =>
            BlocProvider(create: (_) => sl<AuthBloc>(), child: SignUpScreen()),
        settings: settings,
      );

    case HomeScreen.routeName:
      return pageBuilder((context) {
        return const HomeScreen();
      }, settings: settings);

    case NewAndEditNoteScreen.routeName:
      final note = settings.arguments as Note?;
      return pageBuilder(
        (context) => NewAndEditNoteScreen(note: note),
        settings: settings,
      );

    default:
      return pageBuilder((_) => const Dashboard(), settings: settings);
  }
}

PageRouteBuilder<dynamic> pageBuilder(
  Widget Function(BuildContext) page, {
  required RouteSettings settings,
}) {
  return PageRouteBuilder(
    settings: settings,
    transitionsBuilder: (_, animation, __, child) {
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(1.0, 0.0),
          end: Offset.zero,
        ).animate(animation),
        child: FadeTransition(opacity: animation, child: child),
      );
    },
    pageBuilder: (ctx, __, ___) => page(ctx),
  );
}
