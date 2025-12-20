abstract interface class Clock {
  DateTime now();
}

final class SystemClock implements Clock {
  const SystemClock();

  @override
  DateTime now() => DateTime.now();
}

final class FixedClock implements Clock {
  DateTime _now;

  FixedClock(this._now);

  void setNow(DateTime value) => _now = value;

  @override
  DateTime now() => _now;
}
