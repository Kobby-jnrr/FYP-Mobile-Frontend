import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../data/mock_profile_data.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_menu_tile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const double _headerHeight = 80.0;
  static const double _avatarRadius = 50.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      color: AppColors.cardBackground,
      child: SingleChildScrollView(
        child: Stack(
          children: [
            // Blue header background
            Container(
              width: double.infinity,
              height: _headerHeight + _avatarRadius,
              color: AppColors.primary,
            ),

            // White body with rounded top corners
            Padding(
              padding: EdgeInsets.only(top: _headerHeight),
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                // Top padding = avatar that sticks out above + spacing
                padding: EdgeInsets.only(
                  left: AppSpacing.pagePaddingH,
                  right: AppSpacing.pagePaddingH,
                  top: _avatarRadius + AppSpacing.md,
                  bottom: AppSpacing.xxl,
                ),
                child: Column(
                  children: [
                    // Name
                    Text(mockUserProfile.name, style: AppTextStyles.h2),
                    const SizedBox(height: AppSpacing.xs),
                    // Email + Edit
                    const ProfileHeader(),
                    const SizedBox(height: AppSpacing.xxl),
                    // Menu tiles
                    ...mockProfileMenuItems.map(
                      (item) => ProfileMenuTile(
                        item: item,
                        onTap: () {
                          if (item.title == 'My Reports') {
                            context.push('/my-reports');
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Avatar circle centered, straddling header and white container
            Positioned(
              top: _headerHeight - _avatarRadius,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.cardBackground,
                      width: 4,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: _avatarRadius,
                    backgroundColor: AppColors.primaryLight,
                    child: PhosphorIcon(
                      PhosphorIcons.user(PhosphorIconsStyle.fill),
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
