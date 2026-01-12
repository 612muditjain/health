import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/constants/constants.dart';

class CustomFilePicker extends StatelessWidget {
  final String? label;
  final String? hint;
  final File? selectedFile;
  final String? selectedFileName;
  final VoidCallback onTap;
  final VoidCallback? onRemove;
  final bool isGlass;
  final Widget? prefixIcon;
  final bool enabled;
  final bool showPreview;
  final List<String>? allowedExtensions;

  const CustomFilePicker({
    super.key,
    this.label,
    this.hint,
    this.selectedFile,
    this.selectedFileName,
    required this.onTap,
    this.onRemove,
    this.isGlass = true,
    this.prefixIcon,
    this.enabled = true,
    this.showPreview = true,
    this.allowedExtensions,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.darkText : AppColors.lightText,
            ),
          ),
          const SizedBox(height: 8),
        ],
        GestureDetector(
          onTap: enabled ? onTap : null,
          child: isGlass
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(AppSizes.radiusL),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: _buildFilePicker(isDark),
                  ),
                )
              : _buildFilePicker(isDark),
        ),
      ],
    );
  }

  Widget _buildFilePicker(bool isDark) {
    final hasFile = selectedFile != null || selectedFileName != null;

    return Container(
      padding: const EdgeInsets.all(AppSizes.paddingL),
      decoration: isGlass
          ? BoxDecoration(
              borderRadius: BorderRadius.circular(AppSizes.radiusL),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.15),
                  Colors.white.withOpacity(0.05),
                ],
              ),
              border: Border.all(
                color: isDark ? AppColors.glassBorder : AppColors.lightDivider,
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            )
          : BoxDecoration(
              borderRadius: BorderRadius.circular(AppSizes.radiusL),
              color: isDark ? AppColors.darkCard : AppColors.lightSurface,
              border: Border.all(
                color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
                width: 1,
              ),
            ),
      child: hasFile ? _buildSelectedFile(isDark) : _buildEmptyState(isDark),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient.scale(0.3),
            borderRadius: BorderRadius.circular(AppSizes.radiusL),
          ),
          child: const Icon(
            Icons.cloud_upload_outlined,
            color: AppColors.primaryGradientStart,
            size: 30,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          hint ?? 'Tap to select a file',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: AppSizes.fontM,
            color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
          ),
        ),
        if (allowedExtensions != null) ...[
          const SizedBox(height: 4),
          Text(
            'Allowed: ${allowedExtensions!.join(", ")}',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: AppSizes.fontXS,
              color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSelectedFile(bool isDark) {
    return Row(
      children: [
        if (showPreview && selectedFile != null && _isImage(selectedFile!.path))
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.radiusM),
            child: Image.file(
              selectedFile!,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          )
        else
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.primaryGradientStart.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppSizes.radiusM),
            ),
            child: Icon(
              _getFileIcon(),
              color: AppColors.primaryGradientStart,
              size: 30,
            ),
          ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                selectedFileName ?? selectedFile?.path.split('/').last ?? 'File selected',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: AppSizes.fontM,
                  fontWeight: FontWeight.w500,
                  color: isDark ? AppColors.darkText : AppColors.lightText,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                'Tap to change',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: AppSizes.fontXS,
                  color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                ),
              ),
            ],
          ),
        ),
        if (onRemove != null)
          IconButton(
            onPressed: onRemove,
            icon: Icon(
              Icons.close_rounded,
              color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
            ),
          ),
      ],
    );
  }

  bool _isImage(String path) {
    final ext = path.toLowerCase().split('.').last;
    return ['jpg', 'jpeg', 'png', 'gif', 'webp', 'bmp'].contains(ext);
  }

  IconData _getFileIcon() {
    if (selectedFile == null && selectedFileName == null) {
      return Icons.insert_drive_file_outlined;
    }

    final path = selectedFile?.path ?? selectedFileName ?? '';
    final ext = path.toLowerCase().split('.').last;

    if (['jpg', 'jpeg', 'png', 'gif', 'webp', 'bmp'].contains(ext)) {
      return Icons.image_outlined;
    } else if (['pdf'].contains(ext)) {
      return Icons.picture_as_pdf_outlined;
    } else if (['doc', 'docx'].contains(ext)) {
      return Icons.description_outlined;
    } else if (['xls', 'xlsx'].contains(ext)) {
      return Icons.table_chart_outlined;
    } else if (['mp4', 'mov', 'avi'].contains(ext)) {
      return Icons.video_file_outlined;
    } else if (['mp3', 'wav', 'aac'].contains(ext)) {
      return Icons.audio_file_outlined;
    }

    return Icons.insert_drive_file_outlined;
  }
}

class CustomImagePicker extends StatelessWidget {
  final String? label;
  final File? selectedImage;
  final String? imageUrl;
  final VoidCallback onTap;
  final VoidCallback? onRemove;
  final double size;
  final bool isCircular;
  final bool isGlass;
  final bool enabled;

  const CustomImagePicker({
    super.key,
    this.label,
    this.selectedImage,
    this.imageUrl,
    required this.onTap,
    this.onRemove,
    this.size = 120,
    this.isCircular = true,
    this.isGlass = true,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasImage = selectedImage != null || imageUrl != null;

    return Column(
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.darkText : AppColors.lightText,
            ),
          ),
          const SizedBox(height: 12),
        ],
        GestureDetector(
          onTap: enabled ? onTap : null,
          child: Stack(
            children: [
              Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: isCircular ? BoxShape.circle : BoxShape.rectangle,
                  borderRadius: isCircular ? null : BorderRadius.circular(AppSizes.radiusXL),
                  gradient: hasImage
                      ? null
                      : LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppColors.primaryGradientStart.withOpacity(0.1),
                            AppColors.primaryGradientEnd.withOpacity(0.1),
                          ],
                        ),
                  border: Border.all(
                    color: hasImage
                        ? AppColors.primaryGradientStart
                        : (isDark ? AppColors.darkDivider : AppColors.lightDivider),
                    width: hasImage ? 3 : 2,
                  ),
                  boxShadow: hasImage
                      ? [
                          BoxShadow(
                            color: AppColors.primaryGradientStart.withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ]
                      : null,
                ),
                child: ClipRRect(
                  borderRadius: isCircular
                      ? BorderRadius.circular(size / 2)
                      : BorderRadius.circular(AppSizes.radiusXL - 2),
                  child: hasImage
                      ? _buildImage()
                      : Icon(
                          Icons.add_a_photo_outlined,
                          color: AppColors.primaryGradientStart,
                          size: size * 0.3,
                        ),
                ),
              ),
              if (hasImage)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isDark ? AppColors.darkBackground : Colors.white,
                        width: 3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryGradientStart.withOpacity(0.3),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.edit_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              if (hasImage && onRemove != null)
                Positioned(
                  top: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: onRemove,
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isDark ? AppColors.darkBackground : Colors.white,
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.close_rounded,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildImage() {
    if (selectedImage != null) {
      return Image.file(
        selectedImage!,
        fit: BoxFit.cover,
        width: size,
        height: size,
      );
    } else if (imageUrl != null) {
      return Image.network(
        imageUrl!,
        fit: BoxFit.cover,
        width: size,
        height: size,
        errorBuilder: (_, __, ___) => Icon(
          Icons.broken_image_outlined,
          color: AppColors.lightTextSecondary,
          size: size * 0.3,
        ),
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                  : null,
              strokeWidth: 2,
              color: AppColors.primaryGradientStart,
            ),
          );
        },
      );
    }
    return const SizedBox();
  }
}
