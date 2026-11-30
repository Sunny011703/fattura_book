import 'dart:io';
import 'dart:typed_data';

import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/company_view_model.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class LetterheadSignatureScreen extends StatefulWidget {
  const LetterheadSignatureScreen({super.key});

  @override
  State<LetterheadSignatureScreen> createState() =>
      _LetterheadSignatureScreenState();
}

class _LetterheadSignatureScreenState extends State<LetterheadSignatureScreen> {
  final ImagePicker _picker = ImagePicker();

  File? letterheadImage;
  File? signatureImage;
  bool _pickingImage = false;

  Future<void> _removeImage(bool isLetterhead) async {
    final success = await context.read<CompanyViewModel>().removeCompanyImage(
      context,
      isLetterhead: isLetterhead,
    );
    if (!mounted || !success) return;
    setState(() {
      if (isLetterhead) {
        letterheadImage = null;
      } else {
        signatureImage = null;
      }
    });
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;

      await context.read<CompanyViewModel>().getCompanyApi(
        context,
        loadImages: true,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final CompanyViewModel companyVM = context.watch<CompanyViewModel>();

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,

      body: SafeArea(
        bottom: false,
        child: AbsorbPointer(
          absorbing: companyVM.isLoading || _pickingImage,
          child: Column(
            children: [
              if (companyVM.isLoading) const LinearProgressIndicator(),

              // ============================================================
              // APP BAR
              // ============================================================
              const CustomAppBar(title: "Letterhead & Signature"),

              // ============================================================
              // CONTENT
              // ============================================================
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),

                  padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 100.h),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      // ==================================================
                      // LETTERHEAD
                      // ==================================================
                      _titleRow(
                        isDark: isDark,
                        title: "Letterhead",

                        actionText:
                            (letterheadImage == null &&
                                companyVM.letterheadPath?.isNotEmpty != true)
                            ? null
                            : "Remove",

                        onActionTap:
                            (letterheadImage == null &&
                                companyVM.letterheadPath?.isNotEmpty != true)
                            ? null
                            : () => _removeImage(true),
                      ),

                      SizedBox(height: 10.h),

                      // IMPORTANT:
                      // Letterhead -> letterheadImage
                      // Letterhead -> letterheadBytes
                      // Letterhead -> isLetterhead true
                      _imageUploadBox(
                        isDark: isDark,
                        image: letterheadImage,
                        serverImage: companyVM.letterheadBytes,
                        isLoading: companyVM.isLoading,
                        hasSavedImage:
                            companyVM.letterheadPath?.isNotEmpty == true,
                        emptyText: "No letterhead uploaded",

                        onTap: () {
                          _showImagePicker(isLetterhead: true);
                        },
                      ),

                      SizedBox(height: 10.h),

                      _bottomInfoRow(
                        isDark: isDark,
                        text: "PNG/JPG — full-width header (max 5 MB)",

                        buttonText:
                            (letterheadImage == null &&
                                companyVM.letterheadPath?.isNotEmpty != true)
                            ? "Upload"
                            : "Replace",

                        onTap: () {
                          _showImagePicker(isLetterhead: true);
                        },
                      ),

                      SizedBox(height: 28.h),

                      // ==================================================
                      // SIGNATURE
                      // ==================================================
                      _titleRow(
                        isDark: isDark,
                        title: "Signature",

                        actionText:
                            (signatureImage == null &&
                                companyVM.signaturePath?.isNotEmpty != true)
                            ? null
                            : "Remove",

                        onActionTap:
                            (signatureImage == null &&
                                companyVM.signaturePath?.isNotEmpty != true)
                            ? null
                            : () => _removeImage(false),
                      ),

                      SizedBox(height: 10.h),

                      // Signature -> signatureImage
                      // Signature -> signatureBytes
                      // Signature -> isLetterhead false
                      _imageUploadBox(
                        isDark: isDark,
                        image: signatureImage,
                        serverImage: companyVM.signatureBytes,
                        isLoading: companyVM.isLoading,
                        hasSavedImage:
                            companyVM.signaturePath?.isNotEmpty == true,
                        emptyText: "No signature uploaded",

                        onTap: () {
                          _showImagePicker(isLetterhead: false);
                        },
                      ),

                      SizedBox(height: 10.h),

                      _bottomInfoRow(
                        isDark: isDark,
                        text: "Transparent PNG preferred (max 5 MB)",

                        buttonText:
                            (signatureImage == null &&
                                companyVM.signaturePath?.isNotEmpty != true)
                            ? "Upload"
                            : "Replace",

                        onTap: () {
                          _showImagePicker(isLetterhead: false);
                        },
                      ),

                      SizedBox(height: 25.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // TITLE ROW
  // ============================================================

  Widget _titleRow({
    required bool isDark,
    required String title,
    String? actionText,
    VoidCallback? onActionTap,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,

            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w700,

              color: isDark ? AppColors.darkForeground : AppColors.foreground,
            ),
          ),
        ),

        if (actionText != null)
          InkWell(
            borderRadius: BorderRadius.circular(8.r),

            onTap: onActionTap,

            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 3.h),

              child: Text(
                actionText,

                style: TextStyle(
                  fontSize: 12.5.sp,
                  fontWeight: FontWeight.w700,

                  color: isDark
                      ? AppColors.darkForeground
                      : AppColors.foreground,
                ),
              ),
            ),
          ),
      ],
    );
  }

  // ============================================================
  // IMAGE UPLOAD BOX
  // ============================================================

  Widget _imageUploadBox({
    required bool isDark,
    required File? image,
    required Uint8List? serverImage,
    required String emptyText,
    required bool isLoading,
    required bool hasSavedImage,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(18.r),

      onTap: onTap,

      child: Container(
        width: double.infinity,
        height: 225.h,

        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.card,

          borderRadius: BorderRadius.circular(18.r),

          border: Border.all(
            color: isDark
                ? AppColors.darkMutedForeground
                : AppColors.mutedForeground,

            width: 1,
          ),
        ),

        child: image != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(18.r),

                child: Image.file(
                  image,

                  width: double.infinity,
                  height: double.infinity,

                  fit: BoxFit.contain,
                  errorBuilder: (_, error, stack) => const Center(
                    child: Text('Unable to display image. Please replace it.'),
                  ),
                ),
              )
            : serverImage != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(18.r),

                child: Image.memory(
                  serverImage,

                  width: double.infinity,
                  height: double.infinity,

                  fit: BoxFit.contain,
                  errorBuilder: (_, error, stack) => const Center(
                    child: Text('Unable to display image. Please replace it.'),
                  ),
                ),
              )
            : isLoading
            ? const Center(child: CircularProgressIndicator())
            : Center(
                child: Text(
                  hasSavedImage
                      ? 'Image could not be loaded. Tap to replace it.'
                      : emptyText,

                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,

                    color: isDark
                        ? AppColors.darkMutedForeground
                        : AppColors.mutedForeground,
                  ),
                ),
              ),
      ),
    );
  }

  // ============================================================
  // BOTTOM INFO + BUTTON
  // ============================================================

  Widget _bottomInfoRow({
    required bool isDark,
    required String text,
    required String buttonText,
    required VoidCallback onTap,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,

      children: [
        Expanded(
          child: Text(
            text,

            style: TextStyle(
              fontSize: 11.5.sp,
              fontWeight: FontWeight.w500,

              color: isDark
                  ? AppColors.darkMutedForeground
                  : AppColors.mutedForeground,
            ),
          ),
        ),

        SizedBox(width: 10.w),

        InkWell(
          borderRadius: BorderRadius.circular(14.r),

          onTap: onTap,

          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 10.h),

            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : AppColors.background,

              borderRadius: BorderRadius.circular(14.r),

              border: Border.all(
                color: isDark
                    ? AppColors.darkMutedForeground
                    : AppColors.mutedForeground,

                width: 0.8,
              ),
            ),

            child: Text(
              buttonText,

              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,

                color: isDark ? AppColors.darkForeground : AppColors.foreground,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // IMAGE PICKER POPUP
  // ============================================================

  void _showImagePicker({required bool isLetterhead}) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,

      backgroundColor: Colors.transparent,

      builder: (sheetContext) {
        return Container(
          padding: EdgeInsets.fromLTRB(18.w, 15.h, 18.w, 25.h),

          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.background,

            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              // ========================================================
              // HANDLE
              // ========================================================
              Container(
                width: 42.w,
                height: 4.h,

                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkMutedForeground
                      : AppColors.mutedForeground,

                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),

              SizedBox(height: 18.h),

              // ========================================================
              // TITLE
              // ========================================================
              Text(
                isLetterhead ? "Upload Letterhead" : "Upload Signature",

                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,

                  color: isDark
                      ? AppColors.darkForeground
                      : AppColors.foreground,
                ),
              ),

              SizedBox(height: 18.h),

              // ========================================================
              // CAMERA
              // ========================================================
              _pickerOption(
                isDark: isDark,
                icon: Icons.camera_alt_outlined,
                title: "Camera",
                subtitle: "Take a new photo",

                onTap: () {
                  Navigator.pop(sheetContext);

                  _pickImage(ImageSource.camera, isLetterhead);
                },
              ),

              SizedBox(height: 10.h),

              // ========================================================
              // GALLERY
              // ========================================================
              _pickerOption(
                isDark: isDark,
                icon: Icons.photo_library_outlined,
                title: "Gallery",
                subtitle: "Choose from your gallery",

                onTap: () {
                  Navigator.pop(sheetContext);

                  _pickImage(ImageSource.gallery, isLetterhead);
                },
              ),

              SizedBox(height: 10.h),

              // ========================================================
              // CANCEL
              // ========================================================
              SizedBox(
                width: double.infinity,

                child: TextButton(
                  onPressed: () {
                    Navigator.pop(sheetContext);
                  },

                  child: Text(
                    "Cancel",

                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,

                      color: isDark
                          ? AppColors.darkForeground
                          : AppColors.foreground,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ============================================================
  // PICKER OPTION
  // ============================================================

  Widget _pickerOption({
    required bool isDark,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(14.r),

      onTap: onTap,

      child: Container(
        width: double.infinity,

        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),

        decoration: BoxDecoration(
          color: isDark ? AppColors.darkBackground : AppColors.card,

          borderRadius: BorderRadius.circular(14.r),

          border: Border.all(
            color: isDark
                ? AppColors.darkMutedForeground
                : AppColors.mutedForeground,

            width: 0.7,
          ),
        ),

        child: Row(
          children: [
            Container(
              width: 42.w,
              height: 42.w,

              decoration: BoxDecoration(
                color: AppColors.primaryDark,

                borderRadius: BorderRadius.circular(12.r),
              ),

              child: Icon(
                icon,
                size: 21.sp,

                color: isDark ? AppColors.darkForeground : AppColors.foreground,
              ),
            ),

            SizedBox(width: 12.w),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    title,

                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w700,

                      color: isDark
                          ? AppColors.darkForeground
                          : AppColors.foreground,
                    ),
                  ),

                  SizedBox(height: 2.h),

                  Text(
                    subtitle,

                    style: TextStyle(
                      fontSize: 10.5.sp,
                      fontWeight: FontWeight.w500,

                      color: isDark
                          ? AppColors.darkMutedForeground
                          : AppColors.mutedForeground,
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              Icons.chevron_right_rounded,
              size: 22.sp,

              color: isDark
                  ? AppColors.darkMutedForeground
                  : AppColors.mutedForeground,
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // PICK IMAGE + API CALL
  // ============================================================

  Future<void> _pickImage(ImageSource source, bool isLetterhead) async {
    if (_pickingImage || context.read<CompanyViewModel>().isLoading) return;
    setState(() => _pickingImage = true);
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        imageQuality: 90,
        maxWidth: 2000,
        maxHeight: 2000,
      );

      if (pickedFile == null) {
        return;
      }

      if (await pickedFile.length() > 5 * 1024 * 1024) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please choose an image smaller than 5 MB.'),
          ),
        );
        return;
      }
      final File selectedImage = File(pickedFile.path);

      if (!mounted) {
        return;
      }

      setState(() {
        if (isLetterhead) {
          letterheadImage = selectedImage;
        } else {
          signatureImage = selectedImage;
        }
      });

      final CompanyViewModel companyVM = context.read<CompanyViewModel>();

      final bool success = await companyVM.uploadAndSaveImage(
        context,
        image: selectedImage,
        isLetterhead: isLetterhead,
      );

      if (!mounted) {
        return;
      }

      // ============================================================
      // SUCCESS
      // ============================================================

      if (success) {
        setState(() {
          if (isLetterhead) {
            letterheadImage = null;
          } else {
            signatureImage = null;
          }
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isLetterhead
                  ? "Letterhead uploaded successfully"
                  : "Signature uploaded successfully",
            ),
          ),
        );

        return;
      }

      setState(() {
        if (isLetterhead) {
          letterheadImage = null;
        } else {
          signatureImage = null;
        }
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isLetterhead
                ? "Letterhead upload failed"
                : "Signature upload failed",
          ),
        ),
      );
    } catch (e) {
      if (!mounted) {
        return;
      }

      setState(() {
        if (isLetterhead) {
          letterheadImage = null;
        } else {
          signatureImage = null;
        }
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Unable to select image: $e")));
    } finally {
      if (mounted) setState(() => _pickingImage = false);
    }
  }
}
