import 'package:flutter/material.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:note_craft/core/common/app/providers/user_provider.dart';
import 'package:note_craft/core/common/app/theme/presentation/cubit/theme_cubit.dart';
import 'package:note_craft/core/services/routes/router.dart';
import 'package:note_craft/core/services/service_locator/injection_container.dart';
import 'package:note_craft/src/auth/presentation/providers/auth_provider.dart';
import 'package:note_craft/src/notes/presentation/bloc/note_bloc.dart';
import 'package:note_craft/src/notes/presentation/providers/note_provider.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<ThemeCubit>()),
        BlocProvider(create: (_) => sl<NoteBloc>()),
      ],
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => UserProvider()),
          ChangeNotifierProvider(create: (_) => NoteProvider()),
          ChangeNotifierProvider(create: (_) => AuthProvider()),
        ],
        child: BlocBuilder<ThemeCubit, ThemeState>(
          builder: (context, themeState) {
            return GetMaterialApp(
              title: 'NoteCraft',
              theme: themeState.themeData,
              debugShowCheckedModeBanner: false,
              onGenerateRoute: onGenerateRoute,
            );
          },
        ),
      ),
    );
  }
}
