extension StringExtensions on String {
  bool get isNotNullOrEmpty => isNotEmpty && trim().isNotEmpty;
  
  bool get isNullOrEmpty => isEmpty || trim().isEmpty;
  
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
  
  String get titleCase {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize).join(' ');
  }
  
  bool isValidEmail() {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  }
  
  bool isValidPassword() {
    return RegExp(r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{8,}$').hasMatch(this);
  }
  
  String truncate(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}...';
  }
  
  List<String> splitByComma() {
    return split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
  }
}
