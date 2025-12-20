import 'package:injectable/injectable.dart';

import '../../time/clock.dart';

@module
abstract class CoreModule {
  @lazySingleton
  Clock clock() => const SystemClock();
}
