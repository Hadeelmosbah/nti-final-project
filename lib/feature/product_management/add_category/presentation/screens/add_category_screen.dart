import 'package:final_project/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/theme/style.dart';
import '../../../../../core/widgets/custom_textfeild.dart';
import '../widgets/added_image_section.dart';
import '../widgets/custom_header_section.dart';

class AddCategoryScreen extends StatefulWidget {
  const AddCategoryScreen({super.key});

  @override
  State<AddCategoryScreen> createState() => _AddCategoryScreenState();
}

class _AddCategoryScreenState extends State<AddCategoryScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = AppThemeColors.of(context);
    final screenSize = MediaQuery.sizeOf(context);

    final isSmallScreen = screenSize.width < 360;
    final isShortScreen = screenSize.height < 700;

    final horizontalPadding = isSmallScreen ? 16.0 : 24.0;
    final topPadding = isShortScreen ? 20.0 : 28.0;
    final sectionSpacing = isShortScreen ? 16.0 : 20.0;
    final containerRadius = isSmallScreen ? 22.0 : 28.0;

    return Scaffold(
      backgroundColor: colors.banner,

      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomHeaderSection(
              title: 'Add Category',
              subtitle: 'Give it a name and a cover picture.',
            ),

            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: colors.background,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(containerRadius),
                  ),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: EdgeInsets.fromLTRB(
                        horizontalPadding,
                        topPadding,
                        horizontalPadding,
                        24,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 520),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Cover picture',
                                  style: AppTextStyles.style14Medium.copyWith(
                                    color: theme.colorScheme.onSurface,
                                  ),
                                ),

                                SizedBox(height: isSmallScreen ? 6 : 8),

                                const AddedImageSection(),

                                SizedBox(height: sectionSpacing),

                                CustomTextField(
                                  controller: _nameController,
                                  labelText: 'Category name',
                                  hintText: 'e.g. Scarves',
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'Please enter a category name';
                                    }
                                    return null;
                                  },
                                ),

                                SizedBox(height: sectionSpacing),

                                CustomButton(
                                  onPressed: () {},
                                  title: 'Add Category',
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
