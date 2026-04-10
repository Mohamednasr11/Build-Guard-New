
import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/service_provider_profile/presentation/screen/profile_service_screen.dart';
import 'package:build_guard/feature/service_provider_Home/viewmodels/service_view_model.dart';
import 'package:flutter/material.dart';

class ProviderCard extends StatelessWidget {
  final ProviderViewModel viewModel;
  final VoidCallback? onTap;

  const ProviderCard({super.key, required this.viewModel, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProfileProviderScreen.fromProvider(
                provider: viewModel.provider,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              /// ====== TOP ROW (Avatar + Name + Status) ======
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Avatar + Verified Badge
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: AssetImage(viewModel.displayImage),
                      ),
                      if (viewModel.isVerified)
                        Positioned(
                          bottom: -4,
                          right: -10,
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            child: Image.asset(
                              AppImages.verified,
                              width: 24,
                              height: 24,
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(width: 12),

                  /// Name + Profession
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          viewModel.displayName,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          viewModel.displayProfession,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// Status Badge
                  Container(
                    width: 81,
                    height: 28,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: viewModel.displayStatusColor,
                    ),
                    child: Center(
                      child: Text(
                        viewModel.displayStatus,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: viewModel.displayStatusTextColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              /// ====== DIVIDER ======
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Divider(
                  color: Color(0xFFE0E0E0),
                  thickness: 1,
                  height: 1,
                ),
              ),

              /// ====== BOTTOM ROW (Location + Rating) ======
              Row(
                children: [
                  /// Location
                  if (viewModel.hasLocation)
                    Row(
                      children: [
                        Stack(
                          children: [
                            Positioned(
                              top: 0,
                              right: 0,
                              bottom: 0,
                              left: 0,
                              child: Image.asset(AppImages.location1),
                            ),
                            Image.asset(
                              AppImages.location,
                              width: 14,
                              height: 14,
                            ),
                          ],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          viewModel.displayLocation!,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            color: Color(0xff797979),
                          ),
                        ),
                      ],
                    ),

                  const Spacer(),

                  /// Rating & Review Count
                  if (viewModel.hasRating)
                    Row(
                      children: [
                        Image.asset(AppImages.star),
                        const SizedBox(width: 4),
                        Text(
                          viewModel.displayRating!,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (viewModel.hasReviewCount) ...[
                          const SizedBox(width: 4),
                          Text(
                            viewModel.displayReviewCount!,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ],
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
