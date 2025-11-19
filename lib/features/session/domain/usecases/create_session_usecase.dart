/// Create Session Use Case
/// 
/// Application layer use case for creating a new tasting session
/// Orchestrates domain services and repositories

import '../entities/tasting_session.dart';
import '../entities/coffee.dart';
import '../entities/session_type.dart';
import '../entities/session_status.dart';
import '../value_objects/brew_settings.dart';
import '../value_objects/session_code.dart';
import '../repositories/session_repository.dart';
import '../services/session_code_generator.dart';
import '../services/session_validator.dart';

class CreateSessionRequest {
  final String name;
  final SessionType type;
  final String hostId;
  final List<Coffee> coffees;
  final BrewSettings? brewSettings;
  final bool allowLateJoin;

  const CreateSessionRequest({
    required this.name,
    required this.type,
    required this.hostId,
    required this.coffees,
    this.brewSettings,
    this.allowLateJoin = false,
  });
}

class CreateSessionResponse {
  final bool success;
  final TastingSession? session;
  final String? errorMessage;

  const CreateSessionResponse({
    required this.success,
    this.session,
    this.errorMessage,
  });

  factory CreateSessionResponse.success(TastingSession session) {
    return CreateSessionResponse(success: true, session: session);
  }

  factory CreateSessionResponse.failure(String errorMessage) {
    return CreateSessionResponse(success: false, errorMessage: errorMessage);
  }
}

class CreateSessionUseCase {
  final ISessionRepository sessionRepo;
  final SessionCodeGenerator codeGenerator;
  final SessionValidator validator;

  CreateSessionUseCase({
    required this.sessionRepo,
    required this.codeGenerator,
    required this.validator,
  });

  Future<CreateSessionResponse> execute(CreateSessionRequest request) async {
    try {
      // Validate coffee details
      for (final coffee in request.coffees) {
        final validation = validator.validateCoffeeDetails(coffee);
        if (!validation.isValid) {
          return CreateSessionResponse.failure(
            'Invalid coffee details: ${validation.errors.join(", ")}',
          );
        }
      }

      // Generate session code for group sessions
      SessionCode? sessionCode;
      if (request.type == SessionType.group) {
        sessionCode = await codeGenerator.generateUniqueCode();
      }

      // Create session entity
      final session = TastingSession(
        id: _generateId(),
        name: request.name,
        type: request.type,
        hostId: request.hostId,
        coffees: request.coffees,
        status: SessionStatus.created,
        createdAt: DateTime.now(),
        brewSettings: request.brewSettings,
        sessionCode: sessionCode,
        allowLateJoin: request.allowLateJoin,
      );

      // Validate session
      final sessionValidation = validator.validateSessionStart(session);
      if (!sessionValidation.isValid) {
        return CreateSessionResponse.failure(
          'Invalid session: ${sessionValidation.errors.join(", ")}',
        );
      }

      // Save to repository
      final createdSession = await sessionRepo.create(session);

      return CreateSessionResponse.success(createdSession);
    } catch (e) {
      return CreateSessionResponse.failure('Failed to create session: $e');
    }
  }

  String _generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
}

