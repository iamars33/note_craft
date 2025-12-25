import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_craft/core/common/app/providers/user_provider.dart';
import 'package:note_craft/core/common/views/loading_view.dart';
import 'package:note_craft/core/services/service_locator/injection_container.dart';
import 'package:note_craft/src/auth/data/models/local_user_model.dart';
import 'package:note_craft/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:note_craft/src/dashboard/presentation/utils/dashboard_utils.dart';
import 'package:note_craft/src/home/presentation/views/home_screen.dart';
import 'package:note_craft/src/notes/presentation/bloc/note_bloc.dart';
import '../../../auth/presentation/views/sign_in_screen.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});
  static const routeName = '/';

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<NoteBloc>(),
      child: StreamBuilder<User?>(
        stream: sl<FirebaseAuth>().authStateChanges(),
        builder: (context, authSnapshot) {
          final firebaseUser = authSnapshot.data;

          if (authSnapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(body: LoadingView());
          }

          if (firebaseUser == null) {
            // Not signed in: show auth flow
            return BlocProvider(
              create: (_) => sl<AuthBloc>(),
              child: const SignInScreen(),
            );
          }

          // Signed in: start notes watcher and user stream
          final uid = firebaseUser.uid;

          // Start notes watcher once per build
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.read<NoteBloc>().add(NotesWatchStarted(uid));
            debugPrint(
              'NotesWatchStarted dispatched in Dashboard for uid=$uid',
            );
          });

          return StreamBuilder<LocalUserModel>(
            stream: DashboardUtils.userDataStream(uid),
            builder: (context, userSnapshot) {
              if (userSnapshot.connectionState == ConnectionState.waiting) {
                return const Scaffold(body: LoadingView());
              }

              final user = userSnapshot.data;
              if (user == null) {
                // Should be rare; show loading/auth fallback
                return const Scaffold(body: LoadingView());
              }

              context.read<UserProvider>().initUser(user);

              return const Scaffold(
                body: IndexedStack(index: 0, children: [HomeScreen()]),
              );
            },
          );
        },
      ),
    );
  }
}
