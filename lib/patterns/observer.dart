abstract class Observer<T> {
  void update(T subject);
}

abstract class Subject<T> {
  List<Observer<T>> _observers = [];

  void attach(Observer<T> observer) {
    _observers.add(observer);
  }

  void detach(Observer<T> observer) {
    _observers.remove(observer);
  }

  void notifyObservers() {
    for (var observer in _observers) {
      observer.update(this as T);
    }
  }
}
