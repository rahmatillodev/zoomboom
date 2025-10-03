// ignore_for_file: use_function_type_syntax_for_parameters

/// A functional programming type that represents a value of one of two possible types.
/// Either is right-biased, which means that `Right` is considered the success case
/// and `Left` is considered the failure case.
/// Base class for the Either type.
abstract final class Either<L, R> {
  /// Applies one of two functions depending on the contained value.
  B fold<B>(B Function(L l) ifLeft, B Function(R r) ifRight);

  /// Returns true if this is a Left, false otherwise.
  bool isLeft() => fold((_) => true, (_) => false);

  /// Returns true if this is a Right, false otherwise.
  bool isRight() => fold((_) => false, (_) => true);

  /// Gets the Left value.
  /// Throws an [Exception] if this is a Right.
  L getLeft() => fold((l) => l, (_) => throw Exception('getLeft() called on Right'));

  /// Gets the Right value.
  /// Throws an [Exception] if this is a Left.
  R getRight() => fold((_) => throw Exception('getRight() called on Left'), (r) => r);
}

/// The left side of the Either type.
final class Left<L, R> extends Either<L, R> {
  final L _l;

  /// Creates a new Left instance.
  Left(this._l);

  /// Gets the contained value.
  L get value => _l;

  @override
  B fold<B>(B Function(L l) ifLeft, B Function(R r) ifRight) => ifLeft(_l);

  @override
  bool operator ==(Object other) => other is Left && other._l == _l;

  @override
  int get hashCode => _l.hashCode;

  @override
  String toString() => 'Left($_l)';
}

/// The right side of the Either type.
final class Right<L, R> extends Either<L, R> {
  final R _r;

  /// Creates a new Right instance.
  Right(this._r);

  /// Gets the contained value.
  R get value => _r;

  @override
  B fold<B>(B Function(L l) ifLeft, B Function(R r) ifRight) => ifRight(_r);

  @override
  bool operator ==(Object other) => other is Right && other._r == _r;

  @override
  int get hashCode => _r.hashCode;

  @override
  String toString() => 'Right($_r)';
}

/// Creates a new Left instance.
Either<L, R> left<L, R>(L l) => Left(l);

/// Creates a new Right instance.
Either<L, R> right<L, R>(R r) => Right(r);

/// A type alias for asynchronous operations that may fail with a String error.
typedef ExceptionOr<T> = Future<Either<String, T>>;

/// A type alias for asynchronous operations that may return a String error.
typedef MaybeException = Future<String?>;
