import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../theme/app_theme.dart';
import '../widgets/branded_widgets.dart';
import '../widgets/simple_widgets.dart';
import '../services/outfit_tryon_service.dart';
import 'simple_result_screen.dart';

class SimpleHomeScreen extends StatefulWidget {
  const SimpleHomeScreen({super.key});

  @override
  State<SimpleHomeScreen> createState() => _SimpleHomeScreenState();
}

class _SimpleHomeScreenState extends State<SimpleHomeScreen> {
  File? _personImage;
  File? _outfitImage;
  bool _isLoading = false;
  String _statusMessage = '';

  final ImagePicker _picker = ImagePicker();
  final OutfitTryOnService _outfitService = OutfitTryOnService();

  Future<void> _pickPersonImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );
      if (image != null) {
        setState(() {
          _personImage = File(image.path);
        });
      }
    } catch (e) {
      _showSnackBar('Error selecting person image: $e', isError: true);
    }
  }

  Future<void> _pickOutfitImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );
      if (image != null) {
        setState(() {
          _outfitImage = File(image.path);
        });
      }
    } catch (e) {
      _showSnackBar('Error selecting outfit image: $e', isError: true);
    }
  }

  Future<void> _processOutfitTryOn() async {
    if (_personImage == null || _outfitImage == null) {
      _showSnackBar(
        'Please select both person and outfit images',
        isError: true,
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _statusMessage = 'Processing...';
    });

    try {
      final response = await _outfitService.processOutfitTryOn(
        personImage: _personImage!,
        outfitImage: _outfitImage!,
      );

      if (response['success'] == true &&
          response['data']?['generatedImageBase64'] != null) {
        final imageBytes = _outfitService.decodeBase64Image(
          response['data']['generatedImageBase64'],
        );
        if (imageBytes != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => SimpleResultScreen(
                    resultImage: imageBytes,
                    personImage: _personImage!,
                    outfitImage: _outfitImage!,
                  ),
            ),
          );
        } else {
          _showSnackBar('Failed to process the generated image', isError: true);
        }
      } else {
        _showSnackBar(
          response['error'] ?? response['message'] ?? 'Something went wrong',
          isError: true,
        );
      }
    } catch (e) {
      _showSnackBar('Error: $e', isError: true);
    } finally {
      setState(() {
        _isLoading = false;
        _statusMessage = '';
      });
    }
  }

  void _showSnackBar(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red[600] : AppTheme.accentGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: AppTheme.backgroundGradient,
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SimpleAppBar(),
                    const SizedBox(height: 32),
                    // Simple Header
                    const Text(
                      'VIRTUAL TRY-ON',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,

                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Person Image Card
                    SimpleImageCard(
                      title: 'PHOTO',
                      image: _personImage,
                      onTap: _pickPersonImage,
                      icon: Icons.person,
                    ),

                    const SizedBox(height: 16),

                    // Outfit Image Card
                    SimpleImageCard(
                      title: 'OUTFIT',
                      image: _outfitImage,
                      onTap: _pickOutfitImage,
                      icon: Icons.checkroom,
                    ),

                    const SizedBox(height: 32),

                    // Try On Button
                    SimpleButton(
                      text: 'Generate Preview',
                      onPressed:
                          (_personImage != null &&
                                  _outfitImage != null &&
                                  !_isLoading)
                              ? _processOutfitTryOn
                              : null,
                    ),

                    // Status Message
                    if (_statusMessage.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.darkCard,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _statusMessage,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],

                    const Spacer(),
                  ],
                ),
              ),
            ),
          ),

          // Loading overlay (modal, blocks interactions)
          if (_isLoading)
            Positioned.fill(
              child: AbsorbPointer(
                absorbing: true,
                child: Container(
                  color: Colors.black.withOpacity(0.6),
                  child: const Center(
                    child: SizedBox(
                      width: 28,
                      height: 28,
                      child: CircularProgressIndicator(strokeWidth: 2.5),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
