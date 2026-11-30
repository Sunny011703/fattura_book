import 'package:fattura_book_new_15_aug/scr/core/constants/app_colors.dart';
import 'package:fattura_book_new_15_aug/scr/core/helper/widget_helper.dart';
import 'package:fattura_book_new_15_aug/scr/data/controller/home_controller.dart';
import 'package:fattura_book_new_15_aug/scr/screen/custom_drower.dart';
import 'package:fattura_book_new_15_aug/scr/screen/new_invoice_screen.dart';
import 'package:fattura_book_new_15_aug/scr/screen/this_months_screen.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_card.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text.dart';
import 'package:fattura_book_new_15_aug/scr/widget/custom_text_field.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeController>().getHomeReportApi(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final double topPadding = MediaQuery.of(context).padding.top;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      drawer: const CustomDrower(),

      body: Consumer<HomeController>(
        builder: (context, homeVM, _) {
          if (homeVM.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          final getHomeData = homeVM.getHomeReport?.data?.dashboard;
          final monthlyTrend = getHomeData?.monthlyTrend ?? [];
          final ageingData = getHomeData?.ageing ?? [];
          final getRecentInvoice = homeVM.getRecentInvoice?.data ?? [];

          final double maxReceivable = monthlyTrend.isEmpty
              ? 0
              : monthlyTrend
                    .map((e) => (e.receivable ?? 0).toDouble())
                    .reduce((a, b) => a > b ? a : b);

          final double maxPayable = monthlyTrend.isEmpty
              ? 0
              : monthlyTrend
                    .map((e) => (e.payable ?? 0).toDouble())
                    .reduce((a, b) => a > b ? a : b);

          final double maxChartValue = maxReceivable > maxPayable
              ? maxReceivable
              : maxPayable;

          final double chartMaxY = maxChartValue <= 0
              ? 100
              : maxChartValue * 1.2;

          final double maxAgeingValue = ageingData.isEmpty
              ? 0
              : ageingData
                    .map(
                      (e) =>
                          ((e.receivable ?? 0) + (e.payable ?? 0)).toDouble(),
                    )
                    .reduce((a, b) => a > b ? a : b);
          final double ageingMaxY = maxAgeingValue <= 0
              ? 100
              : maxAgeingValue * 1.2;
          return Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(
                  16.w,
                  topPadding + 10.h,
                  16.w,
                  12.h,
                ),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : AppColors.primaryDark,
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Builder(
                      builder: (context) {
                        return InkWell(
                          onTap: () {
                            Scaffold.of(context).openDrawer();
                          },
                          borderRadius: BorderRadius.circular(14.r),
                          child: Container(
                            height: 44.h,
                            width: 44.w,
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.primaryDark.withOpacity(0.3)
                                  : AppColors.primaryDark.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(14.r),
                              border: Border.all(
                                color: AppColors.primaryLight.withOpacity(0.15),
                              ),
                            ),
                            child: Icon(
                              Iconsax.menu_1,
                              size: 21.sp,
                              color: AppColors.darkForeground,
                            ),
                          ),
                        );
                      },
                    ),

                    SizedBox(width: 10.w),

                    Expanded(
                      child: SizedBox(
                        height: 44.h,
                        child: CustomTextField(
                          hint: 'Search...',
                          prefixIcon: Iconsax.search_normal,
                          compact: true,
                        ),
                      ),
                    ),

                    SizedBox(width: 10.w),
                    Container(
                      height: 44.h,
                      width: 44.w,
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.primaryDark.withOpacity(0.3)
                            : AppColors.primaryDark.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(14.r),
                        border: Border.all(
                          color: AppColors.primaryLight.withOpacity(0.15),
                        ),
                      ),
                      child: Icon(
                        Iconsax.notification,
                        size: 21.sp,
                        color: AppColors.darkForeground,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10.h),
              Expanded(
                child: Container(
                  width: double.infinity,
                  color: isDark
                      ? AppColors.darkBackground
                      : AppColors.background,
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 10.h,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: 'Dashboard',
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: isDark
                              ? AppColors.darkForeground
                              : AppColors.foreground,
                        ),

                        SizedBox(height: 14.h),
                        Row(
                          children: [
                            Expanded(
                              child: WidgetHelper.buildMonthSelector(
                                context: context,
                                text: 'This Month',
                                borderColor: isDark
                                    ? AppColors.darkCard
                                    : AppColors.card,
                                backgroundColor:  isDark
                                    ? AppColors.foreground
                                    : AppColors.darkForeground,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ThisMonthsScreen(),
                                    ),
                                  );
                                },
                              ),
                            ),

                            SizedBox(width: 10.w),

                            Expanded(
                              child: WidgetHelper.buildMonthSelector(
                                context: context,
                                text: 'New Invoice',
                                icon: Iconsax.add,
                                borderColor: isDark
                                    ? AppColors.darkCard
                                    : AppColors.card,
                                backgroundColor: isDark
                                    ? AppColors.foreground
                                    : AppColors.darkForeground,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => NewInvoiceScreen(),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 15.h),
                        Row(
                          children: [
                            Expanded(
                              child: WidgetHelper.buildSummaryCard(
                                context: context,
                                cardColor: isDark
                                    ? AppColors.darkCard
                                    : AppColors.card,
                                title: 'TOTAL RECEIVABLE',
                                amount: '₹${getHomeData?.receivable ?? ""}',
                                subtitle: '2 sales invoices',
                                icon: Iconsax.trend_up,
                                iconColor: AppColors.primaryLight,
                                iconBackgroundColor: AppColors.primary
                                    .withOpacity(0.18),
                              ),
                            ),

                            SizedBox(width: 14.w),

                            Expanded(
                              child: WidgetHelper.buildSummaryCard(
                                context: context,
                                cardColor: isDark
                                    ? AppColors.darkCard
                                    : AppColors.card,
                                title: 'TOTAL PAYABLE',
                                amount: '₹${getHomeData?.payable ?? ""}',
                                icon: Iconsax.trend_down,
                                iconColor: AppColors.infoLight,
                                iconBackgroundColor: AppColors.info.withOpacity(
                                  0.16,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 10.h),
                        Row(
                          children: [
                            Expanded(
                              child: WidgetHelper.buildSummaryCard(
                                context: context,
                                cardColor: isDark ? AppColors.darkCard : AppColors.card,
                                title: 'OVERDUE',
                                amount: '₹${double.tryParse(getHomeData?.overdue?.toString() ?? '0')?.toStringAsFixed(2) ?? '0.00'}',
                                subtitle: '2 sales invoices',
                                icon: Iconsax.warning_2,
                                iconColor: AppColors.errorLight,
                                iconBackgroundColor: AppColors.error.withOpacity(0.16),
                              ),
                            ),

                            SizedBox(width: 14.w),

                            Expanded(
                              child: WidgetHelper.buildSummaryCard(
                                context: context,
                                cardColor: isDark
                                    ? AppColors.darkCard
                                    : AppColors.card,
                                title: 'DUE THIS WEEK',
                                amount: '₹${getHomeData?.dueThisWeek ?? ""}',
                                subtitle:
                                    'Today: ₹${getHomeData?.dueThisWeek ?? ""}',
                                icon: Iconsax.clock,
                                iconColor: AppColors.goldLight,
                                iconBackgroundColor: AppColors.gold.withOpacity(
                                  0.16,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 20.h),

                        CustomCard(
                          padding: EdgeInsets.all(20.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                          text: 'Receivable vs Payable',
                                          fontSize: 20,
                                          fontWeight: FontWeight.w800,
                                          color: isDark
                                              ? AppColors.darkForeground
                                              : AppColors.foreground,
                                        ),

                                        SizedBox(height: 5.h),

                                        CustomText(
                                          text:
                                              'Billed per month, last 6 months',
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          color: isDark
                                              ? AppColors.darkMutedForeground
                                              : AppColors.mutedForeground,
                                        ),
                                      ],
                                    ),
                                  ),

                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 12.w,
                                      vertical: 7.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(
                                        0.16,
                                      ),
                                      borderRadius: BorderRadius.circular(20.r),
                                    ),
                                    child: CustomText(
                                      text: 'FY 2026–27',
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                      color: isDark
                                          ? AppColors.darkForeground
                                          : AppColors.foreground,
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 18.h),

                              SizedBox(
                                height: 270.h,
                                child: LineChart(
                                  LineChartData(
                                    minX: 0,
                                    maxX: monthlyTrend.isEmpty
                                        ? 5
                                        : (monthlyTrend.length - 1).toDouble(),

                                    minY: 0,
                                    maxY: chartMaxY,

                                    clipData: FlClipData.all(),

                                    gridData: FlGridData(
                                      show: true,
                                      drawVerticalLine: false,
                                      horizontalInterval: chartMaxY / 5,

                                      getDrawingHorizontalLine: (value) {
                                        return FlLine(
                                          color: isDark
                                              ? AppColors.darkMutedForeground
                                                    .withOpacity(0.12)
                                              : AppColors.mutedForeground
                                                    .withOpacity(0.12),
                                          strokeWidth: 1,
                                          dashArray: [5, 5],
                                        );
                                      },
                                    ),

                                    borderData: FlBorderData(show: false),

                                    titlesData: FlTitlesData(
                                      topTitles: const AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: false,
                                        ),
                                      ),

                                      rightTitles: const AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: false,
                                        ),
                                      ),

                                      leftTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: true,
                                          reservedSize: 42.w,
                                          interval: chartMaxY / 5,

                                          getTitlesWidget: (value, meta) {
                                            return Text(
                                              '₹${value.toInt()}',
                                              style: TextStyle(
                                                color: isDark
                                                    ? AppColors
                                                          .darkMutedForeground
                                                    : AppColors.mutedForeground,
                                                fontSize: 9.5.sp,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            );
                                          },
                                        ),
                                      ),

                                      bottomTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: true,
                                          reservedSize: 28.h,
                                          interval: 1,

                                          getTitlesWidget: (value, meta) {
                                            final index = value.toInt();

                                            if (index < 0 ||
                                                index >= monthlyTrend.length) {
                                              return const SizedBox.shrink();
                                            }

                                            final month =
                                                monthlyTrend[index].month ?? '';

                                            return Padding(
                                              padding: EdgeInsets.only(
                                                top: 7.h,
                                              ),
                                              child: Text(
                                                month,
                                                style: TextStyle(
                                                  color: isDark
                                                      ? AppColors
                                                            .darkMutedForeground
                                                      : AppColors
                                                            .mutedForeground,
                                                  fontSize: 10.5.sp,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),

                                    lineBarsData: [
                                      LineChartBarData(
                                        spots: List.generate(
                                          monthlyTrend.length,
                                          (index) {
                                            final item = monthlyTrend[index];

                                            return FlSpot(
                                              index.toDouble(),
                                              (item.receivable ?? 0).toDouble(),
                                            );
                                          },
                                        ),

                                        isCurved: true,
                                        barWidth: 2.5,
                                        color: AppColors.primaryLight,
                                        isStrokeCapRound: true,

                                        dotData: FlDotData(
                                          show: true,
                                          getDotPainter:
                                              (spot, percent, barData, index) {
                                                return FlDotCirclePainter(
                                                  radius: 3,
                                                  color: isDark
                                                      ? AppColors.darkCard
                                                      : AppColors.card,
                                                  strokeWidth: 2,
                                                  strokeColor:
                                                      AppColors.primaryLight,
                                                );
                                              },
                                        ),

                                        belowBarData: BarAreaData(
                                          show: true,
                                          color: AppColors.primaryLight
                                              .withOpacity(0.05),
                                        ),
                                      ),

                                      LineChartBarData(
                                        spots: List.generate(
                                          monthlyTrend.length,
                                          (index) {
                                            final item = monthlyTrend[index];

                                            return FlSpot(
                                              index.toDouble(),
                                              (item.payable ?? 0).toDouble(),
                                            );
                                          },
                                        ),

                                        isCurved: true,
                                        barWidth: 2.5,
                                        color: AppColors.infoLight,
                                        isStrokeCapRound: true,

                                        dotData: FlDotData(
                                          show: true,
                                          getDotPainter:
                                              (spot, percent, barData, index) {
                                                return FlDotCirclePainter(
                                                  radius: 3,
                                                  color: isDark
                                                      ? AppColors.darkCard
                                                      : AppColors.card,
                                                  strokeWidth: 2,
                                                  strokeColor:
                                                      AppColors.infoLight,
                                                );
                                              },
                                        ),

                                        belowBarData: BarAreaData(
                                          show: true,
                                          color: AppColors.infoLight
                                              .withOpacity(0.05),
                                        ),
                                      ),
                                    ],

                                    lineTouchData: LineTouchData(
                                      enabled: true,
                                      touchTooltipData: LineTouchTooltipData(
                                        getTooltipItems: (touchedSpots) {
                                          return touchedSpots.map((spot) {
                                            final isReceivable =
                                                spot.barIndex == 0;

                                            return LineTooltipItem(
                                              '${isReceivable ? 'Receivable' : 'Payable'}\n'
                                              '₹${spot.y.toStringAsFixed(2)}',
                                              TextStyle(
                                                color: AppColors.white,
                                                fontSize: 11.sp,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            );
                                          }).toList();
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(height: 8.h),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        height: 8.h,
                                        width: 8.w,
                                        decoration: const BoxDecoration(
                                          color: AppColors.primaryLight,
                                          shape: BoxShape.circle,
                                        ),
                                      ),

                                      SizedBox(width: 6.w),

                                      CustomText(
                                        text: 'Receivable',
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.primaryLight,
                                      ),
                                    ],
                                  ),

                                  SizedBox(width: 20.w),

                                  Row(
                                    children: [
                                      Container(
                                        height: 8.h,
                                        width: 8.w,
                                        decoration: const BoxDecoration(
                                          color: AppColors.infoLight,
                                          shape: BoxShape.circle,
                                        ),
                                      ),

                                      SizedBox(width: 6.w),

                                      CustomText(
                                        text: 'Payable',
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.infoLight,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 20.h),

                        CustomCard(
                          padding: EdgeInsets.all(20.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: 'Ageing Buckets',
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: isDark
                                    ? AppColors.darkForeground
                                    : AppColors.foreground,
                              ),

                              SizedBox(height: 6.h),

                              CustomText(
                                text: 'Outstanding by age past due',
                                fontSize: 13.5,
                                fontWeight: FontWeight.w500,
                                color: isDark
                                    ? AppColors.darkMutedForeground
                                    : AppColors.mutedForeground,
                              ),

                              SizedBox(height: 20.h),

                              SizedBox(
                                height: 300.h,
                                child: BarChart(
                                  BarChartData(
                                    minY: 0,

                                    // API ke according dynamic max value
                                    maxY: ageingMaxY,

                                    alignment: BarChartAlignment.spaceAround,

                                    gridData: FlGridData(
                                      show: true,
                                      drawVerticalLine: false,
                                      horizontalInterval: ageingMaxY / 5,

                                      getDrawingHorizontalLine: (value) {
                                        return FlLine(
                                          color: isDark
                                              ? AppColors.darkMutedForeground
                                                    .withOpacity(0.12)
                                              : AppColors.mutedForeground
                                                    .withOpacity(0.12),
                                          strokeWidth: 1,
                                          dashArray: [5, 5],
                                        );
                                      },
                                    ),

                                    borderData: FlBorderData(show: false),

                                    titlesData: FlTitlesData(
                                      topTitles: const AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: false,
                                        ),
                                      ),

                                      rightTitles: const AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: false,
                                        ),
                                      ),

                                      // ================= LEFT =================
                                      leftTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: true,
                                          reservedSize: 38.w,
                                          interval: ageingMaxY / 5,

                                          getTitlesWidget: (value, meta) {
                                            return Text(
                                              '₹${value.toInt()}',
                                              style: TextStyle(
                                                color: isDark
                                                    ? AppColors
                                                          .darkMutedForeground
                                                    : AppColors.mutedForeground,
                                                fontSize: 10.sp,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            );
                                          },
                                        ),
                                      ),

                                      bottomTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: true,
                                          reservedSize: 42.h,
                                          interval: 1,

                                          getTitlesWidget: (value, meta) {
                                            final index = value.toInt();

                                            if (index < 0 ||
                                                index >= ageingData.length) {
                                              return const SizedBox.shrink();
                                            }

                                            final label =
                                                ageingData[index].bucket ?? '';

                                            return Padding(
                                              padding: EdgeInsets.only(
                                                top: 8.h,
                                              ),
                                              child: SizedBox(
                                                width: 65.w,
                                                child: Text(
                                                  label,
                                                  textAlign: TextAlign.center,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                    color: isDark
                                                        ? AppColors
                                                              .darkMutedForeground
                                                        : AppColors
                                                              .mutedForeground,
                                                    fontSize: 10.sp,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),

                                    // ================= BAR GROUPS =================
                                    barGroups: List.generate(
                                      ageingData.length,
                                      (index) {
                                        final ageing = ageingData[index];

                                        // API se value
                                        final receivable =
                                            ageing.receivable ?? 0;

                                        final payable = ageing.payable ?? 0;

                                        // Receivable + Payable
                                        final total = receivable + payable;

                                        return BarChartGroupData(
                                          x: index,

                                          barRods: [
                                            BarChartRodData(
                                              toY: total,
                                              width: 24.w,
                                              color: AppColors.primaryLight,

                                              borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(6.r),
                                                topRight: Radius.circular(6.r),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    ),

                                    // ================= TOOLTIP =================
                                    barTouchData: BarTouchData(
                                      enabled: true,

                                      touchTooltipData: BarTouchTooltipData(
                                        getTooltipColor: (_) {
                                          return isDark
                                              ? AppColors.darkSecondary
                                              : AppColors.card;
                                        },

                                        getTooltipItem: (group, groupIndex, rod, rodIndex) {
                                          if (groupIndex < 0 ||
                                              groupIndex >= ageingData.length) {
                                            return null;
                                          }

                                          final ageing = ageingData[groupIndex];

                                          final receivable =
                                              ageing.receivable ?? 0;

                                          final payable = ageing.payable ?? 0;

                                          return BarTooltipItem(
                                            '${ageing.bucket ?? ''}\n'
                                            'Receivable: ₹${receivable.toStringAsFixed(2)}\n'
                                            'Payable: ₹${payable.toStringAsFixed(2)}\n'
                                            'Total: ₹${(receivable + payable).toStringAsFixed(2)}',

                                            TextStyle(
                                              color: isDark
                                                  ? AppColors.darkForeground
                                                  : AppColors.foreground,
                                              fontSize: 10.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20.h),
                        CustomCard(
                          padding: EdgeInsets.zero,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.fromLTRB(
                                  20.w,
                                  20.h,
                                  20.w,
                                  12.h,
                                ),
                                child: CustomText(
                                  text: 'Upcoming Collections',
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: isDark
                                      ? AppColors.darkForeground
                                      : AppColors.foreground,
                                ),
                              ),

                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                padding: EdgeInsets.zero,

                                itemCount: getRecentInvoice.where((item) {
                                  final status = (item.status ?? "")
                                      .toString()
                                      .toLowerCase()
                                      .trim();

                                  return status == "overdue" ||
                                      status == "partial";
                                }).length,

                                itemBuilder: (context, index) {
                                  final upcomingCollections = getRecentInvoice
                                      .where((item) {
                                        final status = (item.status ?? "")
                                            .toString()
                                            .toLowerCase()
                                            .trim();

                                        return status == "overdue" ||
                                            status == "partial";
                                      })
                                      .toList();

                                  upcomingCollections.sort((a, b) {
                                    final statusA = (a.status ?? "")
                                        .toString()
                                        .toLowerCase()
                                        .trim();
                                    final statusB = (b.status ?? "")
                                        .toString()
                                        .toLowerCase()
                                        .trim();

                                    if (statusA == "overdue" &&
                                        statusB == "partial") {
                                      return -1;
                                    }

                                    if (statusA == "partial" &&
                                        statusB == "overdue") {
                                      return 1;
                                    }

                                    return 0;
                                  });

                                  final item = upcomingCollections[index];

                                  final status = (item.status ?? "")
                                      .toString()
                                      .toLowerCase()
                                      .trim();

                                  final double paid =
                                      double.tryParse(
                                        item.paid?.toString() ?? "0",
                                      ) ??
                                      0;

                                  final double total =
                                      double.tryParse(
                                        item.total?.toString() ?? "0",
                                      ) ??
                                      0;

                                  final double outstanding = total - paid;

                                  return Column(
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 20.w,
                                          vertical: 15.h,
                                        ),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: 6.h,
                                              ),
                                              child: Container(
                                                height: 9.h,
                                                width: 9.w,
                                                decoration: BoxDecoration(
                                                  color: status == "overdue"
                                                      ? AppColors.error
                                                      : AppColors.primaryLight,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                            ),

                                            SizedBox(width: 14.w),

                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: CustomText(
                                                          text:
                                                              item.partyNameSnapshot ??
                                                              "",
                                                          fontSize: 15,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          color: isDark
                                                              ? AppColors
                                                                    .darkForeground
                                                              : AppColors
                                                                    .foreground,
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),

                                                      SizedBox(width: 8.w),

                                                      Container(
                                                        padding:
                                                            EdgeInsets.symmetric(
                                                              horizontal: 10.w,
                                                              vertical: 5.h,
                                                            ),
                                                        decoration: BoxDecoration(
                                                          color:
                                                              status ==
                                                                  "overdue"
                                                              ? AppColors.error
                                                                    .withOpacity(
                                                                      0.10,
                                                                    )
                                                              : AppColors
                                                                    .primaryLight
                                                                    .withOpacity(
                                                                      0.10,
                                                                    ),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                20.r,
                                                              ),
                                                          border: Border.all(
                                                            color:
                                                                status ==
                                                                    "overdue"
                                                                ? AppColors
                                                                      .error
                                                                      .withOpacity(
                                                                        0.45,
                                                                      )
                                                                : AppColors
                                                                      .primaryLight
                                                                      .withOpacity(
                                                                        0.45,
                                                                      ),
                                                          ),
                                                        ),
                                                        child: CustomText(
                                                          text:
                                                              status ==
                                                                  "overdue"
                                                              ? "Overdue"
                                                              : "Partial",
                                                          fontSize: 11.5,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          color:
                                                              status ==
                                                                  "overdue"
                                                              ? AppColors.error
                                                              : AppColors
                                                                    .primaryLight,
                                                        ),
                                                      ),
                                                    ],
                                                  ),

                                                  SizedBox(height: 6.h),

                                                  Row(
                                                    children: [
                                                      CustomText(
                                                        text: item.number ?? "",
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: isDark
                                                            ? AppColors
                                                                  .darkMutedForeground
                                                            : AppColors
                                                                  .mutedForeground,
                                                      ),

                                                      SizedBox(width: 10.w),

                                                      CustomText(
                                                        text: "Due",
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: isDark
                                                            ? AppColors
                                                                  .darkMutedForeground
                                                            : AppColors
                                                                  .mutedForeground,
                                                      ),

                                                      SizedBox(width: 5.w),

                                                      CustomText(
                                                        text:
                                                            item.dueDate ?? "",
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: isDark
                                                            ? AppColors
                                                                  .darkMutedForeground
                                                            : AppColors
                                                                  .mutedForeground,
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),

                                            SizedBox(width: 12.w),

                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                CustomText(
                                                  text:
                                                      "₹${outstanding.toStringAsFixed(0)}",
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w800,
                                                  color: isDark
                                                      ? AppColors.darkForeground
                                                      : AppColors.foreground,
                                                ),

                                                SizedBox(height: 3.h),

                                                CustomText(
                                                  text:
                                                      "of ₹${total.toStringAsFixed(0)}",
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500,
                                                  color: isDark
                                                      ? AppColors
                                                            .darkMutedForeground
                                                      : AppColors
                                                            .mutedForeground,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),

                                      Divider(
                                        height: 1,
                                        thickness: 1,
                                        color: isDark
                                            ? AppColors.primaryLight
                                                  .withOpacity(0.10)
                                            : AppColors.border,
                                      ),
                                    ],
                                  );
                                },
                              ),

                              SizedBox(height: 10.h),
                            ],
                          ),
                        ),
                        SizedBox(height: 20.h),
                        CustomCard(
                          padding: EdgeInsets.zero,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.fromLTRB(
                                  20.w,
                                  20.h,
                                  20.w,
                                  12.h,
                                ),
                                child: CustomText(
                                  text: 'Recent Invoices',
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: isDark
                                      ? AppColors.darkForeground
                                      : AppColors.foreground,
                                ),
                              ),

                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                padding: EdgeInsets.zero,
                                itemCount: getRecentInvoice.length,
                                itemBuilder: (context, index) {
                                  final item = getRecentInvoice[index];

                                  return Column(
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 20.w,
                                          vertical: 15.h,
                                        ),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.only(
                                                top: 6.h,
                                              ),
                                              child: Container(
                                                height: 9.h,
                                                width: 9.w,
                                                decoration: const BoxDecoration(
                                                  color: AppColors.primaryLight,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                            ),

                                            SizedBox(width: 14.w),

                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  CustomText(
                                                    text:
                                                        '${item.number} · ${item.partyNameSnapshot}',
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.w700,
                                                    color: isDark
                                                        ? AppColors
                                                              .darkForeground
                                                        : AppColors.foreground,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),

                                                  SizedBox(height: 6.h),

                                                  Row(
                                                    children: [
                                                      CustomText(
                                                        text: '₹${item.number}',
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: isDark
                                                            ? AppColors
                                                                  .darkMutedForeground
                                                            : AppColors
                                                                  .mutedForeground,
                                                      ),

                                                      SizedBox(width: 10.w),

                                                      CustomText(
                                                        text: '•',
                                                        fontSize: 13,
                                                        color: isDark
                                                            ? AppColors
                                                                  .darkMutedForeground
                                                            : AppColors
                                                                  .mutedForeground,
                                                      ),

                                                      SizedBox(width: 10.w),

                                                      CustomText(
                                                        text: item.date ?? "",
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: isDark
                                                            ? AppColors
                                                                  .darkMutedForeground
                                                            : AppColors
                                                                  .mutedForeground,
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Divider(
                                        height: 1,
                                        thickness: 1,
                                        color: isDark
                                            ? AppColors.primaryLight
                                                  .withOpacity(0.10)
                                            : AppColors.border,
                                      ),
                                    ],
                                  );
                                },
                              ),

                              SizedBox(height: 10.h),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
