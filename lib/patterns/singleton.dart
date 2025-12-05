/// A generic class to implement the Singleton pattern.
class Singleton<T> {
  static final Map<Type, dynamic> _instances = {};

  /// Returns the single instance of type [T].
  /// If an instance of [T] does not exist, it creates one using the [constructor] function.
  static T getInstance<T>(T Function() constructor) {
    if (!_instances.containsKey(T)) {
      _instances[T] = constructor();
    }
    return _instances[T];
  }
}
