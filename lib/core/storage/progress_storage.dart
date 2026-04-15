/// Progress Storage
///
/// Conditional export - uses web implementation for web,
/// stub (SharedPreferences) implementation for mobile/desktop.

export 'progress_storage_stub.dart' if (dart.library.html) 'progress_storage_web.dart';
