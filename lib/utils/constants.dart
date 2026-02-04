/// Constants used throughout the application
class AppConstants {
  // App Information
  static const String appName = 'Rjesh Notes';
  
  // Default Categories
  static const List<String> categories = [
    'All',
    'Work',
    'Personal',
    'Study',
    'Ideas',
  ];
  
  // Default category for new notes
  static const String defaultCategory = 'Personal';
  
  // Validation
  static const int minPasswordLength = 6;
  static const int maxTitleLength = 100;
  static const int maxBodyLength = 10000;
  
  // Firestore Collections
  static const String usersCollection = 'users';
  static const String notesCollection = 'notes';
}
