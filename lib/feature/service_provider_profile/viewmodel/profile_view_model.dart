import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/feature/ChatProvider/models/chat_arguments.dart';
import 'package:build_guard/feature/booking_role/presentation/widgets/book_first_dialog.dart';
import 'package:flutter/material.dart';
import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/service_provider_profile/models/about.dart';
import 'package:build_guard/feature/service_provider_profile/models/previous_work.dart';
import 'package:build_guard/feature/service_provider_profile/models/reviews.dart';
import 'package:build_guard/feature/service_provider_Home/models/service.dart';

class ProfileViewModel {
  final Provider provider;
  final AboutProfileProvider aboutProfileProvider;
  final List<ReviewsProfileProvider> reviewsProfileProvider;
  final PreviousWorkProfileProvider previousWorkProfileProvider;

  ProfileTab _currentTab = const AboutTab();

  ProfileViewModel({
    required this.provider,
    required this.aboutProfileProvider,
    required this.reviewsProfileProvider,
    required this.previousWorkProfileProvider,
  });

  factory ProfileViewModel.fromProvider(
    Provider provider, {
    String? customAbout,
    List<String>? customSkills,
    List<String>? customPreviousWorkImages,
  }) {
    return ProfileViewModel(
      provider: provider,
      aboutProfileProvider: AboutProfileProvider(
        id: provider.id,
        bio: customAbout ?? _generateAboutText(provider),
        skills: customSkills ?? _generateSkills(provider.profession),
      ),
      reviewsProfileProvider: _generateReviews(provider.id),
      previousWorkProfileProvider: customPreviousWorkImages != null
          ? PreviousWorkProfileProvider(
              id: provider.id,
              images: customPreviousWorkImages,
            )
          : _generatePreviousWork(provider.id),
    );
  }

  // Computed Properties
  String get displayName => provider.name;

  String get displayProfession => provider.profession;

  String get displayLocation => provider.location ?? '';

  String get displayImage => provider.imageUrl;

  bool get hasRating => provider.rating != null;

  bool get isVerified => provider.isVerified;

  String get ratingText => ' ${provider.rating?.toStringAsFixed(1) ?? '0.0'}';

  String get displayReviewCount =>
      ' (${provider.reviewCount} Review${provider.reviewCount! > 1 ? 's' : ''})';

  Color get availabilityColor => provider.isAvailable
      ? AppColors.statusTextAvailableColor
      : AppColors.statusTextUnavailableColor;

  String get availabilityText =>
      provider.isAvailable ? 'Available' : 'Unavailable';

  ProfileTab get currentTab => _currentTab;

  void changeTab(int index) {
    _currentTab = switch (index) {
      0 => const AboutTab(),
      1 => const PreviousWorkTab(),
      2 => const ReviewsTab(),
      _ => const AboutTab(),
    };
  }

  String get aboutText => aboutProfileProvider.bio;

  List<String> get skills => aboutProfileProvider.skills;

  bool get isAvailable => provider.isAvailable;

  static String _generateAboutText(Provider provider) {
    return "A professional ${provider.profession} with extensive experience in the field. "
        "Dedicated to delivering high-quality work and exceeding client expectations. "
        "${provider.location != null && provider.location!.isNotEmpty ? 'Based in ${provider.location}. ' : ''}"
        "Committed to safety, quality, and timely project completion.";
  }

  static List<String> _generateSkills(String profession) {
    final Map<String, List<String>> skillsByProfession = {
      'Civil Engineer': [
        'Structural Design',
        'Project Management',
        'AutoCAD',
        'Quality Control',
      ],
      'Structural Integrity': [
        'Safety Inspection',
        'Material Testing',
        'Structural Assessment',
        'Quality Test',
      ],
      'Architect': [
        '3D Modeling',
        'Interior Design',
        'Building Codes',
        'Project Planning',
      ],
    };

    return skillsByProfession[profession] ??
        [
          'Professional Work',
          'Quality Service',
          'Time Management',
          'Client Satisfaction',
        ];
  }

  static List<ReviewsProfileProvider> _generateReviews(String providerId) {
    return List.generate(
      5,
      (index) => ReviewsProfileProvider(
        id: 'r$index',
        userName: 'User ${index + 1}',
        rating: 4.0 + (index * 0.1),
        comment: ' The best one who saves me.',
        date: DateTime.now().subtract(Duration(days: index * 30)),
        userImage: AppImages.userImageReview,
      ),
    );
  }

  static PreviousWorkProfileProvider _generatePreviousWork(String providerId) {
    return PreviousWorkProfileProvider(
      id: providerId,
      images: [
        AppImages.previousWork1,
        AppImages.previousWork2,
        AppImages.previousWork3,
        AppImages.previousWork4,
        AppImages.previousWork5,
        AppImages.previousWork6,
        AppImages.previousWork7,
        AppImages.previousWork8,
      ],
    );
  }

  // Mock Data
  factory ProfileViewModel.mock() {
    final mockProvider = Provider.fromProfileModel(
      id: '1',
      name: 'Helal Ghanem',
      profession: 'Structural Integrity',
      rating: 4.5,
      location: 'Giza',
      countReview: 120,
      imageUrl: AppImages.providerImage,
      isAvailable: true,
      isVerified: true,
    );
    return ProfileViewModel.fromProvider(mockProvider);
  }

  void bookNow(BuildContext context) {
    Navigator.pushNamed(context, AppRoute.bookProvider, arguments: provider);
  }

  void startChat(BuildContext context, {bool hasActiveBooking = false}) {
    if (!hasActiveBooking) {
      BookFirstDialog.show(context, onBookNow: () => bookNow(context));
      return;
    }

    Navigator.pushNamed(
      context,
      AppRoute.chatScreen,
      arguments: ChatScreenArguments(provider: provider),
    );
  }
}

// Tab Management
sealed class ProfileTab {
  const ProfileTab();
}

class AboutTab extends ProfileTab {
  const AboutTab();
}

class ReviewsTab extends ProfileTab {
  const ReviewsTab();
}

class PreviousWorkTab extends ProfileTab {
  const PreviousWorkTab();
}
