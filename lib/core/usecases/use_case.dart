// shared files for use cases
abstract class UseCaseWithParameters<Params, T> {
  Future<T> call(Params params);
}

abstract class UseCaseWithoutParameters<T> {
  Future<T> call();
}
