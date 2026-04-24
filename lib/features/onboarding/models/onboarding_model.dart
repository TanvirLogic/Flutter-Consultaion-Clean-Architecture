/// Data model for the onboarding pages.
/// Contains information about the image, title, and description displayed.
class OnboardingModel {
  /// Asset path for the illustration
  final String image;

  /// Main headline for the page
  final String title;

  /// Detailed description text
  final String description;

  /// Text to be displayed on the primary action button
  final String buttonText;

  OnboardingModel({
    required this.image,
    required this.title,
    required this.description,
    required this.buttonText,
  });
}
