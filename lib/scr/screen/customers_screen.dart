import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/customer_controller.dart';
import 'package:fattura_book_new_15_aug/scr/data/model/get_customer_model.dart'
    as customer_model;
import 'package:fattura_book_new_15_aug/scr/screen/customer_details_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/new_customer_screen.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_app_bar.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_buttom.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_dropdown.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

class CustomersScreen extends StatefulWidget {
  final bool isBack;

  const CustomersScreen({super.key, this.isBack = true});

  @override
  State<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
  final TextEditingController searchController = TextEditingController();

  Future<void> _openCustomerForm({String? customerId}) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => NewCustomerScreen(customerId: customerId),
      ),
    );
    if (!mounted) return;
    await context.read<CustomerController>().getCustomerApi(context);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<CustomerController>().getCustomerApi(context);
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foreground = isDark ? AppColors.darkForeground : AppColors.foreground;
    final muted = isDark
        ? AppColors.darkMutedForeground
        : AppColors.mutedForeground;
    final border = isDark ? AppColors.darkSecondary : AppColors.border;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: Column(
        children: [
          CustomAppBar(title: 'Customers', showBackButton: widget.isBack),
          Expanded(
            child: SafeArea(
              top: false,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: Consumer<CustomerController>(
                    builder: (context, customerVM, _) {
                      final customers = customerVM.getCustomer?.data ?? [];
                      final query = searchController.text.trim().toLowerCase();
                      final filtered = customers.where((customer) {
                        return [
                          customer.name,
                          customer.gstin,
                          customer.contact,
                          customer.mobile,
                          customer.email,
                        ].any(
                          (value) =>
                              (value ?? '').toLowerCase().contains(query),
                        );
                      }).toList();

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 18, 16, 14),
                            child: Wrap(
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 12,
                              runSpacing: 12,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? AppColors.darkSecondary
                                            : AppColors.secondary,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        query.isEmpty
                                            ? '${customers.length}'
                                            : '${filtered.length} / ${customers.length}',
                                        style: TextStyle(
                                          color: foreground,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      customers.length == 1
                                          ? 'customer'
                                          : 'customers',
                                      style: TextStyle(
                                        color: muted,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                                FilledButton.icon(
                                  onPressed: () => _openCustomerForm(),
                                  icon: const Icon(Iconsax.add, size: 20),
                                  label: const Text('New customer'),
                                  style: FilledButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    foregroundColor: AppColors.white,
                                    minimumSize: const Size(0, 44),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 12,
                                    ),
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                            child: TextField(
                              controller: searchController,
                              onChanged: (_) => setState(() {}),
                              style: TextStyle(color: foreground, fontSize: 14),
                              textInputAction: TextInputAction.search,
                              decoration: InputDecoration(
                                hintText: 'Search name, GSTIN, contact...',
                                hintStyle: TextStyle(
                                  color: muted,
                                  fontSize: 13,
                                ),
                                prefixIcon: Icon(
                                  Iconsax.search_normal,
                                  color: muted,
                                  size: 20,
                                ),
                                suffixIcon: searchController.text.isEmpty
                                    ? null
                                    : IconButton(
                                        tooltip: 'Clear search',
                                        icon: const Icon(
                                          Icons.close_rounded,
                                          size: 20,
                                        ),
                                        onPressed: () {
                                          searchController.clear();
                                          setState(() {});
                                        },
                                      ),
                                filled: true,
                                fillColor: isDark
                                    ? AppColors.darkCard
                                    : AppColors.card,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 14,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: border),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: border),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    color: AppColors.primary,
                                    width: 1.4,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          if (customerVM.isLoading && customers.isNotEmpty)
                            const LinearProgressIndicator(
                              minHeight: 2,
                              color: AppColors.primary,
                            ),
                          Expanded(
                            child: customerVM.isLoading && customers.isEmpty
                                ? const Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.primary,
                                    ),
                                  )
                                : RefreshIndicator(
                                    color: AppColors.primary,
                                    onRefresh: () =>
                                        customerVM.getCustomerApi(context),
                                    child: filtered.isEmpty
                                        ? ListView(
                                            physics:
                                                const AlwaysScrollableScrollPhysics(),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 24,
                                              vertical: 64,
                                            ),
                                            children: [
                                              Icon(
                                                query.isEmpty
                                                    ? Iconsax.profile_2user
                                                    : Iconsax.search_normal,
                                                size: 44,
                                                color: muted,
                                              ),
                                              const SizedBox(height: 16),
                                              Text(
                                                query.isEmpty
                                                    ? 'No customers yet'
                                                    : 'No customers found',
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  color: foreground,
                                                  fontSize: 17,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              const SizedBox(height: 8),
                                              Text(
                                                query.isEmpty
                                                    ? 'Add your first customer to get started.'
                                                    : 'Try a different name, GSTIN or contact.',
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  color: muted,
                                                  fontSize: 13,
                                                  height: 1.5,
                                                ),
                                              ),
                                            ],
                                          )
                                        : ListView.separated(
                                            physics:
                                                const AlwaysScrollableScrollPhysics(),
                                            keyboardDismissBehavior:
                                                ScrollViewKeyboardDismissBehavior
                                                    .onDrag,
                                            padding: const EdgeInsets.fromLTRB(
                                              16,
                                              0,
                                              16,
                                              24,
                                            ),
                                            itemCount: filtered.length,
                                            separatorBuilder: (_, _) =>
                                                const SizedBox(height: 14),
                                            itemBuilder: (context, index) {
                                              final customer = filtered[index];
                                              return _CustomerCard(
                                                customer: customer,
                                                onOpen: () =>
                                                    Navigator.push<void>(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (_) =>
                                                            CustomerDetailsScreen(
                                                              customerId:
                                                                  customer.id,
                                                            ),
                                                      ),
                                                    ),
                                                onRemind: _showReminderDialog,
                                                onEdit: () => _openCustomerForm(
                                                  customerId: customer.id,
                                                ),
                                                onDelete: () =>
                                                    _showDeleteDialog(
                                                      customerVM,
                                                      customer,
                                                    ),
                                              );
                                            },
                                          ),
                                  ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showReminderDialog() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        String? selectedTemplate = 'default';
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.transparent,
              insetPadding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 16.h,
              ),
              child: Container(
                width: double.infinity,
                constraints: BoxConstraints(
                  maxWidth: 900.w,
                  maxHeight: MediaQuery.of(context).size.height * 0.94,
                ),
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkBackground
                      : AppColors.background,
                  borderRadius: BorderRadius.circular(18.r),
                  border: Border.all(
                    color: isDark
                        ? AppColors.primaryLight.withValues(alpha: 0.14)
                        : AppColors.border,
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: CustomText(
                              text: 'Send Payment Reminder',
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                              color: isDark
                                  ? AppColors.darkForeground
                                  : AppColors.foreground,
                            ),
                          ),

                          InkWell(
                            onTap: () {
                              Navigator.pop(dialogContext);
                            },
                            borderRadius: BorderRadius.circular(10.r),
                            child: Padding(
                              padding: EdgeInsets.all(4.w),
                              child: Icon(
                                Iconsax.close_circle,
                                size: 22.sp,
                                color: isDark
                                    ? AppColors.darkMutedForeground
                                    : AppColors.mutedForeground,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 6.h),

                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'To Id ratione ratione ',
                              style: TextStyle(
                                color: isDark
                                    ? AppColors.darkMutedForeground
                                    : AppColors.mutedForeground,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            TextSpan(
                              text:
                                  '• configure a sender email in Settings first',
                              style: TextStyle(
                                color: AppColors.errorLight,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 20.h),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkCard : AppColors.card,
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(
                            color: isDark
                                ? AppColors.primaryLight.withValues(alpha: 0.14)
                                : AppColors.border,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(
                                horizontal: 14.w,
                                vertical: 12.h,
                              ),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? AppColors.darkSecondary.withValues(
                                        alpha: 0.35,
                                      )
                                    : AppColors.muted,
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(16.r),
                                ),
                              ),
                              child: CustomText(
                                text: 'OUTSTANDING INVOICES (0)',
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: isDark
                                    ? AppColors.darkMutedForeground
                                    : AppColors.mutedForeground,
                              ),
                            ),

                            Padding(
                              padding: EdgeInsets.all(14.w),
                              child: CustomText(
                                text:
                                    'No outstanding invoices for this customer.',
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: isDark
                                    ? AppColors.darkMutedForeground
                                    : AppColors.mutedForeground,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 18.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: CustomDropdown<String>(
                              label: 'Template',
                              hint: 'Select template',
                              prefixIcon: Iconsax.document_text,
                              value: selectedTemplate,
                              items: const [
                                DropdownMenuItem(
                                  value: 'default',
                                  child: Text('Built-in default'),
                                ),
                                DropdownMenuItem(
                                  value: 'friendly',
                                  child: Text('Friendly reminder'),
                                ),
                                DropdownMenuItem(
                                  value: 'formal',
                                  child: Text('Formal reminder'),
                                ),
                              ],
                              onChanged: (value) {
                                setDialogState(() {
                                  selectedTemplate = value;
                                });
                              },
                            ),
                          ),

                          SizedBox(width: 12.w),

                          Expanded(
                            child: CustomTextField(
                              label: 'To',
                              hint: 'Enter email address',
                              prefixIcon: Iconsax.sms,
                              keyboardType: TextInputType.emailAddress,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 14.h),

                      CustomTextField(
                        label: 'Subject',
                        hint:
                            'Payment reminder from Thomas and Boyd Associates — Outstanding ₹0',
                        prefixIcon: Iconsax.text,
                      ),

                      SizedBox(height: 14.h),

                      CustomTextField(
                        label: 'Message',
                        hint: 'Enter reminder message',
                        prefixIcon: Iconsax.message_text,
                        minLines: 8,
                        maxLines: 12,
                      ),

                      SizedBox(height: 7.h),

                      CustomText(
                        text:
                            'Placeholders like {{CustomerName}}, {{OutstandingAmount}}, {{InvoiceTable}}, {{PaymentLinkBlock}} are filled automatically. Line breaks are preserved.',
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                        color: isDark
                            ? AppColors.darkMutedForeground
                            : AppColors.mutedForeground,
                      ),

                      SizedBox(height: 20.h),

                      // ==================================================
                      // BUTTONS
                      // ==================================================
                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 50.h,
                              child: OutlinedButton(
                                onPressed: () {
                                  Navigator.pop(dialogContext);
                                },
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: isDark
                                      ? AppColors.darkForeground
                                      : AppColors.foreground,
                                  side: BorderSide(
                                    color: isDark
                                        ? AppColors.primaryLight.withValues(
                                            alpha: 0.14,
                                          )
                                        : AppColors.border,
                                  ),
                                  padding: EdgeInsets.zero,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14.r),
                                  ),
                                ),
                                child: CustomText(
                                  text: 'Cancel',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: isDark
                                      ? AppColors.darkForeground
                                      : AppColors.foreground,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(width: 10.w),

                          Expanded(
                            flex: 2,
                            child: SizedBox(
                              height: 50.h,
                              child: CustomButton(
                                height: 50.h,
                                text: 'Send Reminder',
                                icon: Iconsax.send_2,
                                onPressed: () {
                                  // Send reminder API

                                  Navigator.pop(dialogContext);
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showDeleteDialog(
    CustomerController customerVM,
    customer_model.Data customer,
  ) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        final bool isDark =
            Theme.of(dialogContext).brightness == Brightness.dark;

        return AlertDialog(
          backgroundColor: isDark ? AppColors.darkCard : AppColors.card,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22.r),
          ),
          contentPadding: EdgeInsets.fromLTRB(20.w, 22.h, 20.w, 18.h),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Delete Icon
              Container(
                height: 58.h,
                width: 58.w,
                decoration: BoxDecoration(
                  color: AppColors.error.withValues(alpha: 0.10),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.errorLight.withValues(alpha: 0.20),
                  ),
                ),
                child: Icon(
                  Iconsax.trash,
                  color: AppColors.errorLight,
                  size: 26.sp,
                ),
              ),

              SizedBox(height: 16.h),

              // Title
              Text(
                'Delete Customer?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: isDark
                      ? AppColors.darkForeground
                      : AppColors.foreground,
                ),
              ),

              SizedBox(height: 8.h),

              // Description
              Text(
                'Are you sure you want to delete this customer? '
                'This action cannot be undone.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12.5.sp,
                  height: 1.5,
                  color: isDark
                      ? AppColors.darkMutedForeground
                      : AppColors.mutedForeground,
                ),
              ),

              SizedBox(height: 22.h),

              // Buttons
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 44.h,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(dialogContext);
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color: isDark
                                ? AppColors.darkGreyDark
                                : AppColors.border,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        child: Text(
                          'Cancel',
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? AppColors.darkForeground
                                : AppColors.foreground,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 10.w),

                  Expanded(
                    child: SizedBox(
                      height: 44.h,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(dialogContext);

                          customerVM.deleteCustomerAPi(
                            context,
                            customerId: customer.id,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: AppColors.error,
                          foregroundColor: AppColors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Iconsax.trash, size: 16.sp),
                            SizedBox(width: 6.w),
                            Text(
                              'Delete',
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CustomerCard extends StatelessWidget {
  final customer_model.Data customer;
  final VoidCallback onOpen;
  final VoidCallback onRemind;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _CustomerCard({
    required this.customer,
    required this.onOpen,
    required this.onRemind,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foreground = isDark ? AppColors.darkForeground : AppColors.foreground;
    final muted = isDark
        ? AppColors.darkMutedForeground
        : AppColors.mutedForeground;
    final accent = isDark ? AppColors.successLight : AppColors.primary;
    final border = isDark ? AppColors.darkSecondary : AppColors.border;
    final name = customer.name?.trim() ?? '';
    final email = customer.email?.trim() ?? '';
    final mobile = customer.mobile?.trim() ?? '';
    final contact = customer.contact?.trim() ?? '';
    final initials = name.isEmpty
        ? '?'
        : name
              .split(RegExp(r'\s+'))
              .take(2)
              .map((word) => word.characters.first)
              .join()
              .toUpperCase();
    final contactValue = contact.isNotEmpty ? contact : mobile;
    final radius = BorderRadius.circular(18);

    return Material(
      color: isDark ? AppColors.darkCard : AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        borderRadius: radius,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 23,
                    backgroundColor: isDark
                        ? AppColors.darkSecondary
                        : AppColors.secondary,
                    child: Text(
                      initials,
                      style: TextStyle(
                        color: accent,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name.isEmpty ? 'Unnamed customer' : name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: foreground,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (email.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            email,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: muted, fontSize: 12),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.chevron_right_rounded, color: muted, size: 22),
                ],
              ),
              const SizedBox(height: 18),
              LayoutBuilder(
                builder: (context, constraints) {
                  final useOneColumn =
                      constraints.maxWidth < 250 ||
                      MediaQuery.textScalerOf(context).scale(13) > 19.5;
                  final width = useOneColumn
                      ? constraints.maxWidth
                      : (constraints.maxWidth - 16) / 2;
                  return Wrap(
                    spacing: 16,
                    runSpacing: 14,
                    children: [
                      SizedBox(
                        width: width,
                        child: _CustomerInfo(
                          label: 'GSTIN',
                          value: customer.gstin,
                        ),
                      ),
                      SizedBox(
                        width: width,
                        child: _CustomerInfo(
                          label: 'State',
                          value: customer.state,
                        ),
                      ),
                      SizedBox(
                        width: width,
                        child: _CustomerInfo(
                          label: contact.isEmpty || contact == mobile
                              ? 'Mobile'
                              : 'Contact',
                          value: contactValue,
                          secondaryValue:
                              mobile.isNotEmpty && mobile != contactValue
                              ? mobile
                              : null,
                        ),
                      ),
                      SizedBox(
                        width: width,
                        child: _CustomerInfo(
                          label: 'Credit period',
                          value: customer.creditPeriod == null
                              ? null
                              : '${customer.creditPeriod} days',
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkSecondary
                      : AppColors.secondary.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  runSpacing: 6,
                  children: [
                    Text(
                      'Opening balance',
                      style: TextStyle(
                        color: muted,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '₹${(customer.openingBalance ?? 0).toStringAsFixed(2)}',
                      style: TextStyle(
                        color: accent,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Divider(height: 1, color: border),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: onRemind,
                        icon: const Icon(Iconsax.sms, size: 18),
                        label: const Text(
                          'Remind',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        style: TextButton.styleFrom(
                          foregroundColor: accent,
                          minimumSize: const Size(0, 44),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 10,
                          ),
                          textStyle: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Edit customer',
                    onPressed: onEdit,
                    icon: const Icon(Iconsax.edit_2, size: 19),
                    style: IconButton.styleFrom(
                      foregroundColor: accent,
                      backgroundColor: isDark
                          ? AppColors.darkSecondary
                          : AppColors.secondary,
                      minimumSize: const Size(44, 44),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    tooltip: 'Delete customer',
                    onPressed: onDelete,
                    icon: const Icon(Iconsax.trash, size: 19),
                    style: IconButton.styleFrom(
                      foregroundColor: isDark
                          ? AppColors.errorLight
                          : AppColors.error,
                      minimumSize: const Size(44, 44),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CustomerInfo extends StatelessWidget {
  final String label;
  final String? value;
  final String? secondaryValue;

  const _CustomerInfo({required this.label, this.value, this.secondaryValue});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foreground = isDark ? AppColors.darkForeground : AppColors.foreground;
    final muted = isDark
        ? AppColors.darkMutedForeground
        : AppColors.mutedForeground;
    final displayValue = value?.trim() ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: muted,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          displayValue.isEmpty ? '—' : displayValue,
          style: TextStyle(
            color: foreground,
            fontSize: 13,
            fontWeight: FontWeight.w600,
            height: 1.3,
          ),
        ),
        if (secondaryValue != null) ...[
          const SizedBox(height: 3),
          Text(
            secondaryValue!,
            style: TextStyle(color: muted, fontSize: 12, height: 1.3),
          ),
        ],
      ],
    );
  }
}
