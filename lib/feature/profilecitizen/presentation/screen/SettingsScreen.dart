import 'package:build_guard/core/theme/ThemeProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';

class SettingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    // تعريف متغير للوصول لألوان الثيم بسهولة
    final theme = Theme.of(context);

    return Scaffold(
      // استخدام لون الخلفية من الثيم مباشرة
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          "settings".tr(), // ترجمة العنوان
          style: TextStyle(
            color: theme.textTheme.titleLarge?.color,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: theme.iconTheme.color),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 20, left: 16, right: 16),
        children: [
          _buildSectionTitle("general".tr()), // ترجمة العناوين الفرعية
          _buildSettingsGroup(context, [
            _buildListTile(
              context,
              title: "language".tr(),
              trailing: Text(
                "${context.locale.languageCode == 'en' ? 'English' : 'العربية'}  >",
                style: TextStyle(color: Colors.grey[600]),
              ),
              onTap: () {
                if (context.locale == Locale('en')) {
                  context.setLocale(Locale('ar'));
                } else {
                  context.setLocale(Locale('en'));
                }
              },
            ),
            Divider(
              height: 1,
              indent: 15,
              endIndent: 15,
              color: theme.dividerColor,
            ),
            _buildSwitchTile(
              context,
              title: "dark_mode".tr(),
              value: themeProvider.isDarkMode,
              onChanged: (v) => themeProvider.toggleTheme(v),
            ),
          ]),

          _buildSectionTitle("notifications".tr()),
          _buildSettingsGroup(context, [
            _buildSwitchTile(
              context,
              title: "push_notifications".tr(),
              value: true,
              activeColor: Colors.green,
              onChanged: (v) {},
            ),
            Divider(
              height: 1,
              indent: 15,
              endIndent: 15,
              color: theme.dividerColor,
            ),
            _buildSwitchTile(
              context,
              title: "email_alerts".tr(),
              value: false,
              onChanged: (v) {},
            ),
          ]),

          _buildSectionTitle("help_support".tr()),
          _buildSettingsGroup(context, [
            _buildListTile(context, title: "contact_us".tr(), showArrow: true),
            Divider(
              height: 1,
              indent: 15,
              endIndent: 15,
              color: theme.dividerColor,
            ),
            _buildListTile(
              context,
              title: "privacy_policy".tr(),
              showArrow: true,
            ),
          ]),

          _buildSectionTitle("about".tr()),
          _buildSettingsGroup(context, [
            _buildListTile(
              context,
              title: "version".tr(),
              trailing: Text(
                "v1.0.2",
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),
          ]),
        ],
      ),
    );
  }

  // --- Widgets Helpers ---

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8, left: 4),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _buildSettingsGroup(BuildContext context, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        // استخدام cardColor ليتغير تلقائياً مع الثيم
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildListTile(
    BuildContext context, {
    required String title,
    Widget? trailing,
    bool showArrow = false,
    VoidCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap,
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 15,
          color: Theme.of(
            context,
          ).textTheme.bodyLarge?.color, // تتبع لون النص في الثيم
        ),
      ),
      trailing:
          trailing ??
          (showArrow
              ? const Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: Colors.grey,
                )
              : null),
    );
  }

  Widget _buildSwitchTile(
    BuildContext context, {
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
    Color? activeColor,
  }) {
    return SwitchListTile(
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 15,
          color: Theme.of(context).textTheme.bodyLarge?.color,
        ),
      ),
      value: value,
      activeColor: activeColor ?? Colors.blue,
      onChanged: onChanged,
    );
  }
}
