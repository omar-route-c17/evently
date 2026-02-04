import 'package:evently/app_theme.dart';
import 'package:evently/providers/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TabItem extends StatelessWidget {
  String label;
  IconData icon;
  bool isSelected;

  TabItem({required this.label, required this.icon, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    Color primaryColor = Theme.of(context).primaryColor;
    SettingsProvider settingsProvider = Provider.of<SettingsProvider>(context);

    return Container(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: isSelected
            ? primaryColor
            : settingsProvider.isDark
            ? AppTheme.navy
            : AppTheme.white,
        borderRadius: BorderRadius.circular(16),
        border: isSelected
            ? null
            : Border.all(
                color: settingsProvider.isDark
                    ? AppTheme.borderDark
                    : AppTheme.offWhite,
              ),
      ),
      child: Row(
        children: [
          Icon(icon, color: isSelected ? AppTheme.white : primaryColor),
          SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
              color: isSelected
                  ? AppTheme.white
                  : settingsProvider.isDark
                  ? AppTheme.white
                  : AppTheme.black,
            ),
          ),
        ],
      ),
    );
  }
}
