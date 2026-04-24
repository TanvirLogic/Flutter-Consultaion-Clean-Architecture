/// Base class for all failures in the application.
/// Used to represent errors in the domain layer.
abstract class Failure {
  final String message;
  Failure(this.message);
}

/// Represents a failure originating from a remote server/API.
class ServerFailure extends Failure {
  ServerFailure(super.message);
}

/// Represents a failure originating from the local cache.
class CacheFailure extends Failure {
  CacheFailure(super.message);
}
