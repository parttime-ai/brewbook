/// Dependency Injection Container
/// 
/// Sets up GetIt for dependency injection
/// Registers all repositories, services, and use cases

import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../features/auth/domain/repositories/user_repository.dart';
import '../../features/auth/domain/services/authentication_service.dart';
import '../../features/auth/domain/usecases/authenticate_user_usecase.dart';
import '../../features/auth/data/repositories/supabase_user_repository.dart';
import '../../features/auth/data/services/supabase_authentication_service.dart';
import '../../features/session/domain/repositories/session_repository.dart';
import '../../features/session/domain/services/session_code_generator.dart';
import '../../features/session/domain/services/session_validator.dart';
import '../../features/session/domain/usecases/create_session_usecase.dart';
import '../../features/session/domain/usecases/join_session_usecase.dart';
import '../../features/session/domain/usecases/start_session_usecase.dart';
import '../../features/session/domain/usecases/complete_session_usecase.dart';
import '../../features/session/domain/usecases/get_session_results_usecase.dart';
import '../../features/session/data/repositories/supabase_session_repository.dart';
import '../../features/tasting/domain/repositories/tasting_note_repository.dart';
import '../../features/tasting/domain/services/session_score_calculator.dart';
import '../../features/tasting/domain/usecases/submit_tasting_note_usecase.dart';
import '../../features/tasting/data/repositories/supabase_tasting_note_repository.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/session/presentation/bloc/session_bloc.dart';
import '../../features/tasting/presentation/bloc/tasting_bloc.dart';

final getIt = GetIt.instance;

/// Initialize dependency injection container
/// 
/// Call this in main.dart before running the app
Future<void> setupDependencyInjection() async {
  // Domain Services
  getIt.registerLazySingleton<SessionCodeGenerator>(
    () => SessionCodeGenerator(getIt<ISessionRepository>()),
  );

  getIt.registerLazySingleton<SessionValidator>(
    () => SessionValidator(),
  );

  getIt.registerLazySingleton<SessionScoreCalculator>(
    () => SessionScoreCalculator(),
  );

  // Use Cases
  getIt.registerLazySingleton<CreateSessionUseCase>(
    () => CreateSessionUseCase(
      sessionRepo: getIt<ISessionRepository>(),
      codeGenerator: getIt<SessionCodeGenerator>(),
      validator: getIt<SessionValidator>(),
    ),
  );

  getIt.registerLazySingleton<JoinSessionUseCase>(
    () => JoinSessionUseCase(
      sessionRepo: getIt<ISessionRepository>(),
      userRepo: getIt<IUserRepository>(),
    ),
  );

  getIt.registerLazySingleton<StartSessionUseCase>(
    () => StartSessionUseCase(
      sessionRepo: getIt<ISessionRepository>(),
    ),
  );

  getIt.registerLazySingleton<SubmitTastingNoteUseCase>(
    () => SubmitTastingNoteUseCase(
      noteRepo: getIt<ITastingNoteRepository>(),
      validator: getIt<SessionValidator>(),
    ),
  );

  getIt.registerLazySingleton<CompleteSessionUseCase>(
    () => CompleteSessionUseCase(
      sessionRepo: getIt<ISessionRepository>(),
      noteRepo: getIt<ITastingNoteRepository>(),
    ),
  );

  getIt.registerLazySingleton<GetSessionResultsUseCase>(
    () => GetSessionResultsUseCase(
      sessionRepo: getIt<ISessionRepository>(),
      noteRepo: getIt<ITastingNoteRepository>(),
      calculator: getIt<SessionScoreCalculator>(),
    ),
  );

  getIt.registerLazySingleton<AuthenticateUserUseCase>(
    () => AuthenticateUserUseCase(
      authService: getIt<IAuthenticationService>(),
      userRepo: getIt<IUserRepository>(),
    ),
  );

  // Supabase Client
  getIt.registerLazySingleton<SupabaseClient>(
    () => Supabase.instance.client,
  );

  // Repositories and Services
  getIt.registerLazySingleton<ISessionRepository>(
    () => SupabaseSessionRepository(getIt<SupabaseClient>()),
  );

  getIt.registerLazySingleton<ITastingNoteRepository>(
    () => SupabaseTastingNoteRepository(getIt<SupabaseClient>()),
  );

  getIt.registerLazySingleton<IUserRepository>(
    () => SupabaseUserRepository(getIt<SupabaseClient>()),
  );

  getIt.registerLazySingleton<IAuthenticationService>(
    () => SupabaseAuthenticationService(getIt<SupabaseClient>()),
  );

  // BLoCs - Factory registration for new instances per screen
  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(
      authenticateUserUseCase: getIt<AuthenticateUserUseCase>(),
    ),
  );

  getIt.registerFactory<SessionBloc>(
    () => SessionBloc(
      createSessionUseCase: getIt<CreateSessionUseCase>(),
      joinSessionUseCase: getIt<JoinSessionUseCase>(),
      startSessionUseCase: getIt<StartSessionUseCase>(),
      completeSessionUseCase: getIt<CompleteSessionUseCase>(),
      sessionRepository: getIt<ISessionRepository>(),
    ),
  );

  getIt.registerFactory<TastingBloc>(
    () => TastingBloc(
      submitTastingNoteUseCase: getIt<SubmitTastingNoteUseCase>(),
      tastingNoteRepository: getIt<ITastingNoteRepository>(),
    ),
  );
}

