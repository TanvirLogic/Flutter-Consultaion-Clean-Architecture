import 'package:dartz/dartz.dart';
import '../error/failures.dart';

/// Abstract class for all use cases.
/// [Type] is the return type of the use case.
/// [Params] is the parameter class to be passed to the use case.
abstract class UseCase<Type, Params> {
  /// Executes the use case.
  Future<Either<Failure, Type>> call(Params params);
}

/// Class to be used as [Params] for use cases that don't require parameters.
class NoParams {}
