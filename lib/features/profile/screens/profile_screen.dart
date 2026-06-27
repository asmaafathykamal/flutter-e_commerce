import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../core/constants/app_colors.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  User? user;

  @override
  void initState() {
    super.initState();

    _loadUser();
  }

  Future<void> _loadUser() async {
    final currentUser = FirebaseAuth.instance.currentUser;

    await currentUser?.reload();

    if (!mounted) return;

    setState(() {
      user = FirebaseAuth.instance.currentUser;
    });
  }

  @override
  Widget build(BuildContext context) {
    final String userName = user?.displayName?.trim().isNotEmpty == true
        ? user!.displayName!.trim()
        : 'User';

    final String email = user?.email ?? '';

    return Scaffold(
      backgroundColor: AppColors.background,

      // ================= APP BAR =================
      appBar: AppBar(
        title: const Text(
          'Profile',

          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        centerTitle: true,

        backgroundColor: AppColors.primary,

        foregroundColor: AppColors.white,

        elevation: 0,
      ),

      // ================= BODY =================
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            // ================= PROFILE HEADER =================
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                color: AppColors.primary,

                borderRadius: BorderRadius.circular(24),
              ),

              child: Column(
                children: [
                  // ================= AVATAR =================
                  CircleAvatar(
                    radius: 48,

                    backgroundColor: AppColors.surface,

                    child: Text(
                      userName.isNotEmpty ? userName[0].toUpperCase() : 'U',

                      style: const TextStyle(
                        fontSize: 40,

                        fontWeight: FontWeight.bold,

                        color: AppColors.primary,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ================= USER NAME =================
                  Text(
                    userName,

                    style: const TextStyle(
                      color: AppColors.white,

                      fontSize: 22,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // ================= EMAIL =================
                  Text(
                    email,

                    style: TextStyle(
                      color: AppColors.white.withOpacity(0.8),

                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ================= EDIT PROFILE =================
            _ProfileItem(
              icon: Icons.person_outline,

              title: 'Edit Profile',

              onTap: () {
                // هنضيفها بعدين
              },
            ),

            // ================= FAVORITES =================
            _ProfileItem(
              icon: Icons.favorite_border,

              title: 'My Favorites',

              onTap: () {
                Navigator.pushNamed(context, Routes.favorites);
              },
            ),

            // ================= CART =================
            _ProfileItem(
              icon: Icons.shopping_cart_outlined,

              title: 'My Cart',

              onTap: () {
                Navigator.pushNamed(context, Routes.cart);
              },
            ),

            // ================= SETTINGS =================
            _ProfileItem(
              icon: Icons.settings_outlined,

              title: 'Settings',

              onTap: () {
                // هنضيفها بعدين
              },
            ),

            const SizedBox(height: 16),

            // ================= LOGOUT =================
            _ProfileItem(
              icon: Icons.logout,

              title: 'Logout',

              isLogout: true,

              onTap: () async {
                await FirebaseAuth.instance.signOut();

                if (!context.mounted) return;

                Navigator.pushNamedAndRemoveUntil(
                  context,

                  Routes.login,

                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// PROFILE ITEM
// =====================================================

class _ProfileItem extends StatelessWidget {
  final IconData icon;

  final String title;

  final VoidCallback onTap;

  final bool isLogout;

  const _ProfileItem({
    required this.icon,

    required this.title,

    required this.onTap,

    this.isLogout = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      decoration: BoxDecoration(
        color: AppColors.surface,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: AppColors.divider),
      ),

      child: ListTile(
        onTap: onTap,

        leading: Icon(
          icon,

          color: isLogout ? AppColors.error : AppColors.primary,
        ),

        title: Text(
          title,

          style: TextStyle(
            fontWeight: FontWeight.w600,

            color: isLogout ? AppColors.error : AppColors.textPrimary,
          ),
        ),

        trailing: Icon(
          Icons.arrow_forward_ios,

          size: 16,

          color: AppColors.grey,
        ),
      ),
    );
  }
}
