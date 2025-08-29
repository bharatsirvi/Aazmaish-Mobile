import 'package:flutter/material.dart';
import 'dart:io';
import '../theme/app_theme.dart';

class SimpleImageCard extends StatelessWidget {
  final String title;
  final File? image;
  final VoidCallback onTap;
  final IconData icon;

  const SimpleImageCard({
    super.key,
    required this.title,
    required this.image,
    required this.onTap,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 160,
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Image Preview
              Container(
                width: 120,
                height: 160,
                decoration: BoxDecoration(
                  color: AppTheme.darkSurfaceVariant,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppTheme.primaryPurple.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child:
                    image != null
                        ? ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(image!, fit: BoxFit.cover),
                        )
                        : Center(
                          child: Icon(
                            icon,
                            size: 40,
                            color: AppTheme.primaryPurple,
                          ),
                        ),
              ),

              const SizedBox(width: 16),

              // Title and Action
              Expanded(
                child: Row(
                  children: [
                    const SizedBox(width: 16),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context).textTheme.bodyLarge?.color,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          image != null ? 'Selected' : 'Tap to select',
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium?.copyWith(
                            color:
                                image != null
                                    ? AppTheme.accentGreen
                                    : Theme.of(
                                      context,
                                    ).textTheme.bodySmall?.color,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SimpleButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final double height;

  const SimpleButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.height = 56,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Container(
        decoration: BoxDecoration(
          gradient:
              onPressed != null && !isLoading
                  ? AppTheme.primaryGradient
                  : LinearGradient(
                    colors: [Colors.grey.shade700, Colors.grey.shade800],
                  ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(12),
            child: Center(
              child:
                  isLoading
                      ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                      : Text(
                        text,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
            ),
          ),
        ),
      ),
    );
  }
}
