import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/constants/constants.dart';

class CustomDrawer extends StatelessWidget {
  final String userName;
  final String userEmail;
  final String? userAvatar;
  final List<DrawerMenuItem> menuItems;
  final VoidCallback? onProfileTap;
  final VoidCallback? onLogout;

  const CustomDrawer({
    super.key,
    required this.userName,
    required this.userEmail,
    this.userAvatar,
    required this.menuItems,
    this.onProfileTap,
    this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          width: AppSizes.drawerWidth,
          height: size.height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [
                      AppColors.darkSurface.withOpacity(0.95),
                      AppColors.darkBackground.withOpacity(0.95),
                    ]
                  : [
                      Colors.white.withOpacity(0.95),
                      AppColors.lightBackground.withOpacity(0.95),
                    ],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                _buildHeader(context, isDark),
                const SizedBox(height: 20),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: menuItems.length,
                    itemBuilder: (context, index) {
                      return _buildMenuItem(context, menuItems[index], isDark);
                    },
                  ),
                ),
                _buildFooter(context, isDark),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryGradientStart.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                AppStrings.appName,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: AppSizes.fontXXL,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(
                  Icons.close_rounded,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: onProfileTap,
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: userAvatar != null
                        ? Image.network(
                            userAvatar!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => _buildDefaultAvatar(),
                          )
                        : _buildDefaultAvatar(),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontL,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        userEmail,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: AppSizes.fontS,
                          color: Colors.white.withOpacity(0.8),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Colors.white,
                  size: 16,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDefaultAvatar() {
    return Container(
      color: Colors.white.withOpacity(0.3),
      child: const Icon(
        Icons.person_rounded,
        color: Colors.white,
        size: 30,
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, DrawerMenuItem item, bool isDark) {
    final isSelected = item.isSelected;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        gradient: isSelected ? AppColors.primaryGradient : null,
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: AppColors.primaryGradientStart.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ]
            : null,
      ),
      child: ListTile(
        onTap: () {
          Navigator.pop(context);
          item.onTap?.call();
        },
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isSelected
                ? Colors.white.withOpacity(0.2)
                : (isDark ? AppColors.darkCard : AppColors.lightDivider),
            borderRadius: BorderRadius.circular(AppSizes.radiusM),
          ),
          child: Icon(
            item.icon,
            color: isSelected
                ? Colors.white
                : (isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
            size: 22,
          ),
        ),
        title: Text(
          item.title,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: AppSizes.fontM,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected
                ? Colors.white
                : (isDark ? AppColors.darkText : AppColors.lightText),
          ),
        ),
        trailing: item.badge != null
            ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white.withOpacity(0.2)
                      : AppColors.error,
                  borderRadius: BorderRadius.circular(AppSizes.radiusCircular),
                ),
                child: Text(
                  item.badge!,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: AppSizes.fontXS,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              )
            : null,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Divider(),
          ListTile(
            onTap: onLogout,
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppSizes.radiusM),
              ),
              child: const Icon(
                Icons.logout_rounded,
                color: AppColors.error,
                size: 22,
              ),
            ),
            title: const Text(
              AppStrings.logout,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: AppSizes.fontM,
                fontWeight: FontWeight.w500,
                color: AppColors.error,
              ),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSizes.radiusL),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Version ${AppStrings.appVersion}',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: AppSizes.fontXS,
              color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class DrawerMenuItem {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;
  final bool isSelected;
  final String? badge;

  const DrawerMenuItem({
    required this.icon,
    required this.title,
    this.onTap,
    this.isSelected = false,
    this.badge,
  });
}
