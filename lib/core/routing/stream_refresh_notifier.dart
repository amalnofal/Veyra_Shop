import 'dart:async';

import 'package:flutter/foundation.dart';

/// Makes GoRouter run its redirect again every time the stream emits.
class StreamRefreshNotifier extends ChangeNotifier {
  StreamRefreshNotifier(Stream<dynamic> stream) {
    _subscription = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}