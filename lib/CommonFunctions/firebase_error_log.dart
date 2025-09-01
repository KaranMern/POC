import 'package:flutter/foundation.dart';

class FirebaseErrorLogger {
  static void logError(Object error, StackTrace stackTrace, {String? hint}) {
    debugPrint('[FirebaseError] ${hint ?? ''} -> $error');
    debugPrint(stackTrace.toString());
  }
}


