import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class CreditDisplay extends StatelessWidget {
  final int credits;
  final bool showLabel;
  final double? size;

  const CreditDisplay({
    super.key,
    required this.credits,
    this.showLabel = true,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacingM,
        vertical: AppConstants.spacingS,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppConstants.primaryColor,
            AppConstants.secondaryColor,
          ],
        ),
        borderRadius: BorderRadius.circular(AppConstants.radiusL),
        boxShadow: [
          BoxShadow(
            color: AppConstants.primaryColor.withOpacity(0.3),
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.account_balance_wallet,
            color: Colors.white,
            size: size ?? 20,
          ),
          const SizedBox(width: AppConstants.spacingS),
          if (showLabel)
            Text(
              'Credits: ',
              style: TextStyle(
                color: Colors.white,
                fontSize: size != null ? size! * 0.8 : AppConstants.fontSizeS,
                fontWeight: FontWeight.w500,
              ),
            ),
          Text(
            credits.toString(),
            style: TextStyle(
              color: Colors.white,
              fontSize: size != null ? size! * 0.9 : AppConstants.fontSizeM,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
