import 'package:dartz/dartz.dart';
import 'package:note_craft/core/errors/failure.dart';

typedef ResultFuture<T> = Future<Either<Failure, T>>;
typedef Msd = Map<String, dynamic>;
typedef Mss = Map<String, String>;
typedef ResultStream<T> = Stream<Either<Failure, T>>;
