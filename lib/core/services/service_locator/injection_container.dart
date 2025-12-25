import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:note_craft/core/common/app/theme/data/data_sources/theme_local_remote_data_source.dart';
import 'package:note_craft/core/common/app/theme/data/repos/theme_repo_impl.dart';
import 'package:note_craft/core/common/app/theme/domain/repo/theme_repo.dart';
import 'package:note_craft/core/common/app/theme/domain/use_cases/get_theme.dart';
import 'package:note_craft/core/common/app/theme/domain/use_cases/set_theme.dart';
import 'package:note_craft/core/common/app/theme/presentation/cubit/theme_cubit.dart';
import 'package:note_craft/src/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:note_craft/src/auth/data/repos/auth_repo_impl.dart';
import 'package:note_craft/src/auth/domain/repos/auth_repo.dart';
import 'package:note_craft/src/auth/domain/use_cases/forgot_pass.dart';
import 'package:note_craft/src/auth/domain/use_cases/sign_in.dart';
import 'package:note_craft/src/auth/domain/use_cases/sign_out.dart';
import 'package:note_craft/src/auth/domain/use_cases/sign_up.dart';
import 'package:note_craft/src/auth/domain/use_cases/state_changes.dart';
import 'package:note_craft/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:note_craft/src/notes/data/data_sources/note_remote_data_source.dart';
import 'package:note_craft/src/notes/data/repos/note_repo_impl.dart';
import 'package:note_craft/src/notes/domain/repos/note_repo.dart';
import 'package:note_craft/src/notes/domain/use_cases/add_note.dart';
import 'package:note_craft/src/notes/domain/use_cases/delete_note.dart';
import 'package:note_craft/src/notes/domain/use_cases/get_notes.dart';
import 'package:note_craft/src/notes/domain/use_cases/update_note.dart';
import 'package:note_craft/src/notes/presentation/bloc/note_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> init() async {
  await _initAuth();
  await _initTheme();
  await _initNote();
}

Future<void> _initAuth() async {
  final prefs = await SharedPreferences.getInstance();
  sl
    ..registerFactory(
      () => AuthBloc(
        signInUseCase: sl(),
        signUpUseCase: sl(),
        signOutUseCase: sl(),
        forgotPassUseCase: sl(),
        stateChangesUseCase: sl(),
      ),
    )
    // usecase
    ..registerLazySingleton(() => SignIn(sl()))
    ..registerLazySingleton(() => SignUp(sl()))
    ..registerLazySingleton(() => SignOut(sl()))
    ..registerLazySingleton(() => ForgotPass(sl()))
    ..registerLazySingleton(() => StateChanges(sl()))
    // repositories
    ..registerLazySingleton<AuthRepo>(() => AuthRepoImpl(sl()))
    // data sources
    ..registerLazySingleton<AuthRemoteDataSource>(
      () =>
          AuthRemoteDataSourceImpl(authClient: sl(), cloudStorageClient: sl()),
    )
    ..registerLazySingleton(() => FirebaseAuth.instance)
    ..registerLazySingleton(() => FirebaseFirestore.instance)
    //external dependencies
    ..registerLazySingleton(() => prefs);
}

Future<void> _initTheme() async {
  sl
    ..registerFactory(() => ThemeCubit(getTheme: sl(), setTheme: sl()))
    // usecase
    ..registerLazySingleton(() => GetTheme(sl()))
    ..registerLazySingleton(() => SetTheme(sl()))
    // repositories
    ..registerLazySingleton<ThemeRepo>(() => ThemeRepoImpl(sl()))
    // data sources
    ..registerLazySingleton<ThemeLocalRemoteDataSource>(
      () => ThemeLocalRemoteDataSourceImpl(prefs: sl()),
    );
}

Future<void> _initNote() async {
  sl
    ..registerFactory(
      () => NoteBloc(
        addNote: sl(),
        getNotes: sl(),
        updateNote: sl(),
        deleteNote: sl(),
      ),
    )
    // usecase
    ..registerLazySingleton(() => AddNote(sl()))
    ..registerLazySingleton(() => GetNotes(sl()))
    ..registerLazySingleton(() => UpdateNote(sl()))
    ..registerLazySingleton(() => DeleteNote(sl()))
    // repositories
    ..registerLazySingleton<NoteRepo>(() => NoteRepoImpl(sl()))
    // data sources
    ..registerLazySingleton<NoteRemoteDataSource>(
      () => NoteRemoteDataSourceImpl(sl()),
    );
}
