import 'package:note_craft/core/utils/typedefs.dart';

abstract class UseCaseWithParams<T, Params> {
  const UseCaseWithParams();
  ResultFuture<T> call(Params params);
}

abstract class UseCaseWithoutParams<T> {
  const UseCaseWithoutParams();
  ResultFuture<T> call();
}

abstract class StreamUseCaseWithParams<T, Params> {
  const StreamUseCaseWithParams();
  ResultStream<T> call(Params params);
}

abstract class StreamUseCaseWithoutParams<T> {
  const StreamUseCaseWithoutParams();
  ResultStream<T> call();
}
