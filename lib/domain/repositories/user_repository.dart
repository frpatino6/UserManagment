import 'user_reader.dart';
import 'user_writer.dart';

/// Abstract repository for user data operations
/// Combines reading and writing operations
abstract class UserRepository implements UserReader, UserWriter {
  // This interface combines both reading and writing capabilities
  // Individual use cases can depend on the specific interface they need
}
