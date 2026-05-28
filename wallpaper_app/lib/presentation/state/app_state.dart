import 'package:equatable/equatable.dart';

enum ThemeMode { light, dark, system }

class AppState extends Equatable {
  final ThemeMode themeMode;
  final bool isLoggedIn;
  final String? userId;
  final bool onboardingCompleted;
  final String? selectedLanguage;

  const AppState({
    this.themeMode = ThemeMode.system,
    this.isLoggedIn = false,
    this.userId,
    this.onboardingCompleted = false,
    this.selectedLanguage,
  });

  AppState copyWith({
    ThemeMode? themeMode,
    bool? isLoggedIn,
    String? userId,
    bool? onboardingCompleted,
    String? selectedLanguage,
  }) {
    return AppState(
      themeMode: themeMode ?? this.themeMode,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      userId: userId ?? this.userId,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      selectedLanguage: selectedLanguage ?? this.selectedLanguage,
    );
  }

  @override
  List<Object?> get props => [
        themeMode,
        isLoggedIn,
        userId,
        onboardingCompleted,
        selectedLanguage,
      ];
}
