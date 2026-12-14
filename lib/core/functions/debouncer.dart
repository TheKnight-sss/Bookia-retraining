import 'dart:async';

class Debouncer {
  final int milliseconds;
  Function? action;
  Timer? _timer;

  Debouncer({required this.milliseconds});

  void run(Function action) {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milliseconds), () {
      action();
    });
  }

  void depose() {
    _timer?.cancel();
  }
}