import 'dart:async';
import 'dart:math' as math;
import 'package:fattura_book_new_15_aug/scr/screen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

const Color kBg = Color(0xFF032F28);
const Color kBgDark = Color(0xFF01201B);
const Color kPrimary = Color(0xFF08C99B);
const Color kPrimaryDeep = Color(0xFF06A87F);
const Color kMint = Color(0xFF7DF0CF);
const Color kGold = Color(0xFFF2C94C);
const Color kText = Color(0xFFF4F1E7);
const Color kMuted = Color(0xFFA7BDB7);
const Color kDanger = Color(0xFFFF686F);
const Color kInk = Color(0xFF001E18);
const Color kPaper = Color(0xFFF4F1E7);

// ───────── top-level helpers ─────────
Widget glassBox({
  required Widget child,
  EdgeInsets padding = const EdgeInsets.all(16),
  double radius = 22,
  Color? tint,
}) {
  return Container(
    padding: padding,
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          (tint ?? Colors.white).withOpacity(0.08),
          Colors.white.withOpacity(0.02),
        ],
      ),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: Colors.white.withOpacity(0.09)),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.25),
          blurRadius: 26,
          offset: const Offset(0, 10),
        ),
      ],
    ),
    child: child,
  );
}

Widget glowCircle(double size, Color color) => Container(
  width: size,
  height: size,
  decoration: BoxDecoration(
    shape: BoxShape.circle,
    gradient: RadialGradient(colors: [color, color.withOpacity(0)]),
  ),
);

Widget logoBox(double s) => Container(
  width: s,
  height: s,
  decoration: BoxDecoration(
    gradient: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [kMint, kPrimary],
    ),
    borderRadius: BorderRadius.circular(s * 0.32),
    boxShadow: [
      BoxShadow(
        color: kPrimary.withOpacity(0.45),
        blurRadius: 16,
        offset: const Offset(0, 6),
      ),
    ],
  ),
  child: Center(
    child: Text(
      'F',
      style: TextStyle(
        color: kInk,
        fontSize: s * 0.55,
        fontWeight: FontWeight.w900,
      ),
    ),
  ),
);

Widget skel(double w, {Color? color, double h = 5}) => Container(
  width: w == double.infinity ? null : w,
  height: h,
  decoration: BoxDecoration(
    color: color ?? Colors.white.withOpacity(0.22),
    borderRadius: BorderRadius.circular(3),
  ),
);

Widget pillLabel(String label, {Color color = kPrimary}) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
  decoration: BoxDecoration(
    color: color.withOpacity(0.10),
    borderRadius: BorderRadius.circular(100),
    border: Border.all(color: color.withOpacity(0.30)),
  ),
  child: Text(
    label,
    style: TextStyle(
      color: color,
      fontSize: 10,
      fontWeight: FontWeight.w900,
      letterSpacing: 1.6,
    ),
  ),
);

Widget bigTitle(String t, {double size = 32}) => Text(
  t,
  textAlign: TextAlign.center,
  style: TextStyle(
    color: kText,
    fontSize: size,
    height: 1.1,
    fontWeight: FontWeight.w900,
    letterSpacing: -1.2,
  ),
);

Widget subText(String t, {TextAlign align = TextAlign.center}) => Text(
  t,
  textAlign: align,
  style: const TextStyle(color: kMuted, fontSize: 14, height: 1.6),
);

Widget scrollPage(
  List<Widget> children, {
  CrossAxisAlignment align = CrossAxisAlignment.center,
}) {
  return SingleChildScrollView(
    physics: const BouncingScrollPhysics(),
    padding: const EdgeInsets.fromLTRB(22, 0, 22, 16),
    child: Column(crossAxisAlignment: align, children: children),
  );
}

String _inr(int n) {
  final s = n.toString();
  if (s.length <= 3) return s;
  final last3 = s.substring(s.length - 3);
  var rest = s.substring(0, s.length - 3);
  final parts = <String>[];
  while (rest.length > 2) {
    parts.insert(0, rest.substring(rest.length - 2));
    rest = rest.substring(0, rest.length - 2);
  }
  if (rest.isNotEmpty) parts.insert(0, rest);
  return '${parts.join(',')},$last3';
}

// ============================================================
// SCREEN
// ============================================================
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  static const int _total = 4;
  static const _labels = [
    'OVERVIEW',
    'FEATURES',
    'HOW IT WORKS',
    'GET STARTED',
  ];

  final PageController _pc = PageController();
  late final AnimationController _ambient;
  int _page = 0;

  @override
  void initState() {
    super.initState();
    _ambient = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _pc.dispose();
    _ambient.dispose();
    super.dispose();
  }

  double get _pv {
    if (_pc.hasClients && _pc.position.haveDimensions) {
      return _pc.page ?? _page.toDouble();
    }
    return _page.toDouble();
  }

  void _next() {
    if (_page < _total - 1) {
      _pc.nextPage(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOutCubic,
      );
    } else {
      _finish();
    }
  }

  void _skip() => _pc.animateToPage(
    _total - 1,
    duration: const Duration(milliseconds: 700),
    curve: Curves.easeOutCubic,
  );

  void _finish() {
    Navigator.pushReplacement(
      context, MaterialPageRoute(builder: (_) => const LoginScreen()));
    debugPrint('Onboarding finished!');
  }

  void _signIn() {
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  void _talkToUs() => debugPrint('Talk To Us');

  @override
  Widget build(BuildContext context) {
    final isLast = _page == _total - 1;

    return Scaffold(
      backgroundColor: kBgDark,
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [kBg, kBgDark],
                ),
              ),
            ),
          ),
          // Aurora glows (drift + parallax)
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: Listenable.merge([_pc, _ambient]),
                builder: (_, __) {
                  final p = _pv;
                  final t = _ambient.value * math.pi * 2;
                  return Stack(
                    children: [
                      Positioned(
                        top: -130 + math.sin(t) * 24,
                        right: -150 - p * 40 + math.cos(t) * 18,
                        child: glowCircle(360, kPrimary.withOpacity(0.24)),
                      ),
                      Positioned(
                        bottom: 90 + math.cos(t) * 24,
                        left: -180 + p * 40,
                        child: glowCircle(340, kGold.withOpacity(0.08)),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(painter: _DotGridPainter()),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _topBar(),
                Expanded(
                  child: PageView.builder(
                    controller: _pc,
                    itemCount: _total,
                    physics: const BouncingScrollPhysics(),
                    onPageChanged: (i) => setState(() => _page = i),
                    itemBuilder: (context, index) {
                      final content = switch (index) {
                        0 => _heroSlide(),
                        1 => _featuresSlide(),
                        2 => _stepsSlide(),
                        _ => _finalSlide(),
                      };
                      return AnimatedBuilder(
                        animation: _pc,
                        child: content,
                        builder: (_, child) {
                          final d = (_pv - index).clamp(-1.0, 1.0);
                          return Opacity(
                            opacity: (1 - d.abs() * 0.7).clamp(0.0, 1.0),
                            child: Transform(
                              alignment: d > 0
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                              transform: Matrix4.identity()
                                ..setEntry(3, 2, 0.0012)
                                ..rotateY(d * 0.6)
                                ..scale(
                                  1 - d.abs() * 0.06,
                                  1 - d.abs() * 0.06,
                                  1.0,
                                ),
                              child: child,
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
                _bottomBar(isLast),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // TOP BAR
  // ============================================================
  Widget _topBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 14),
      child: Row(
        children: [
          logoBox(38),
          const SizedBox(width: 10),
          const Text(
            'FatturaBook',
            style: TextStyle(
              color: kText,
              fontSize: 18,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.4,
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: _signIn,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.06),
                borderRadius: BorderRadius.circular(100),
                border: Border.all(color: Colors.white.withOpacity(0.12)),
              ),
              child: const Text(
                'Sign In',
                style: TextStyle(
                  color: kText,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SLIDE 1 — HERO
  // ============================================================
  Widget _heroSlide() {
    return scrollPage(align: CrossAxisAlignment.start, [
      const SizedBox(height: 2),
      _EntranceFade(
        delay: 50,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
          decoration: BoxDecoration(
            color: kPrimary.withOpacity(0.10),
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: kPrimary.withOpacity(0.32)),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _PulseDot(),
              SizedBox(width: 8),
              Text(
                'BUILT FOR INDIAN GST BUSINESSES',
                style: TextStyle(
                  color: kPrimary,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.6,
                ),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 18),
      _EntranceFade(
        delay: 150,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Follow Up Smarter.',
              style: TextStyle(
                color: kText,
                fontSize: 40,
                height: 1.05,
                letterSpacing: -2,
                fontWeight: FontWeight.w900,
              ),
            ),
            AnimatedBuilder(
              animation: _ambient,
              builder: (_, child) {
                final t = _ambient.value;
                return ShaderMask(
                  shaderCallback: (r) => LinearGradient(
                    colors: const [
                      kPrimary,
                      kMint,
                      Colors.white,
                      kMint,
                      kPrimary,
                    ],
                    stops: const [0, 0.35, 0.5, 0.65, 1],
                    begin: Alignment(-3 + 4 * t, 0),
                    end: Alignment(-1 + 4 * t, 0),
                  ).createShader(r),
                  child: child,
                );
              },
              child: const Text(
                'Get Paid Faster.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  height: 1.1,
                  letterSpacing: -2,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 14),
      _EntranceFade(
        delay: 250,
        child: subText(
          'FatturaBook turns invoicing, ledgers, reminders and WhatsApp orders into one calm workflow — so your receivables stop slipping through the cracks.',
          align: TextAlign.start,
        ),
      ),
      const SizedBox(height: 20),
      _EntranceFade(delay: 350, child: _dashboardCard()),
      const SizedBox(height: 16),
      const _EntranceFade(
        delay: 600,
        child: _Marquee(
          items: [
            'No Card Required',
            'GST & HSN Ready',
            'Email + WhatsApp Reminders',
            'Unlimited Ledgers',
          ],
        ),
      ),
      const SizedBox(height: 6),
    ]);
  }

  Widget _dashboardCard() {
    return glassBox(
      tint: kPrimary,
      radius: 28,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'THIS MONTH',
            style: TextStyle(
              color: kMuted,
              fontSize: 10.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              SizedBox(
                width: 124,
                height: 124,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: 1),
                      duration: const Duration(milliseconds: 1800),
                      curve: Curves.easeOutCubic,
                      builder: (_, v, __) => CustomPaint(
                        size: const Size(124, 124),
                        painter: _RingPainter(v, 310200 / 1842500),
                      ),
                    ),
                    SizedBox(
                      width: 84,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'RECEIVABLES',
                            style: TextStyle(
                              color: kMuted,
                              fontSize: 7.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.6,
                            ),
                          ),
                          const SizedBox(height: 3),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: _Counter(
                              value: 1842500,
                              prefix: '₹ ',
                              style: const TextStyle(
                                color: kText,
                                fontSize: 15,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -0.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _legend('OVERDUE', 310200, kDanger, prefix: '₹ '),
                    const SizedBox(height: 12),
                    _legend('COLLECTED', 1205000, kPrimary, prefix: '₹ '),
                    const SizedBox(height: 12),
                    _legend('REMINDERS SENT', 126, kText),
                  ],
                ),
              ),
            ],
          ),
          Container(
            height: 1,
            margin: const EdgeInsets.symmetric(vertical: 14),
            color: Colors.white.withOpacity(0.07),
          ),
          _customer('Sharma Traders', 'Overdue 12 Days', '₹ 1,20,000', kDanger),
          _customer('Nirvana Textiles', 'Due Tomorrow', '₹ 84,500', kGold),
          _customer(
            'Kaveri Enterprises',
            'Reminder Sent',
            '₹ 46,900',
            kPrimary,
          ),
        ],
      ),
    );
  }

  Widget _legend(String label, int value, Color color, {String prefix = ''}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 8,
          height: 8,
          margin: const EdgeInsets.only(top: 3),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: kMuted,
                  fontSize: 8.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 2),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: _Counter(
                  value: value,
                  prefix: prefix,
                  style: TextStyle(
                    color: color,
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.4,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _customer(String name, String status, String amount, Color color) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.07)),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [color.withOpacity(0.30), color.withOpacity(0.08)],
              ),
              border: Border.all(color: color.withOpacity(0.30)),
            ),
            child: Center(
              child: Text(
                name[0],
                style: TextStyle(
                  color: color,
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: kText,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: color,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            amount,
            style: const TextStyle(
              color: kText,
              fontSize: 13,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SLIDE 2 — FEATURES (bento with mini animated visuals)
  // ============================================================
  Widget _featuresSlide() {
    return scrollPage([
      const SizedBox(height: 4),
      _EntranceFade(delay: 50, child: pillLabel('FEATURES')),
      const SizedBox(height: 14),
      _EntranceFade(delay: 120, child: bigTitle('Everything Your\nBooks Need')),
      const SizedBox(height: 12),
      _EntranceFade(
        delay: 200,
        child: subText(
          'One workspace for invoices, parties, payments and follow-ups — designed around how Indian SMEs and CAs actually work.',
        ),
      ),
      const SizedBox(height: 22),
      _EntranceFade(
        delay: 280,
        child: _bento(
          viz: _invoiceViz(),
          vizH: 104,
          title: 'GST Compliant Invoicing',
          desc:
              'HSN codes, CGST/SGST/IGST splits, letterhead and digital signature on every PDF.',
        ),
      ),
      const SizedBox(height: 12),
      IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: _EntranceFade(
                delay: 360,
                child: _bento(
                  viz: _bellViz(),
                  vizH: 84,
                  compact: true,
                  title: 'Automated Reminders',
                  desc:
                      'Set it once — overdue customers are chased on email and WhatsApp every 3 or 7 days.',
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _EntranceFade(
                delay: 440,
                child: _bento(
                  viz: _ledgerViz(),
                  vizH: 84,
                  compact: true,
                  title: 'Living Ledgers',
                  desc:
                      'Drill into any customer or vendor for running balance, pending bills and instant statements.',
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      _EntranceFade(
        delay: 520,
        child: _bento(
          viz: _whatsappViz(),
          vizH: 104,
          title: 'WhatsApp Intake',
          desc:
              'Bills and orders sent on WhatsApp are read by AI and parked for your approval.',
        ),
      ),
      const SizedBox(height: 12),
      IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: _EntranceFade(
                delay: 600,
                child: _bento(
                  viz: _chartViz(),
                  vizH: 84,
                  compact: true,
                  title: 'Cash-Flow Clarity',
                  desc:
                      'Receivables, payables, ageing buckets and monthly trends on one dashboard.',
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _EntranceFade(
                delay: 680,
                child: _bento(
                  viz: _shieldViz(),
                  vizH: 84,
                  compact: true,
                  title: 'Your Data, Locked Down',
                  desc:
                      'Every record is scoped to your business with row-level security by default.',
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 8),
    ]);
  }

  Widget _bento({
    required Widget viz,
    required double vizH,
    required String title,
    required String desc,
    bool compact = false,
  }) {
    return SizedBox(
      width: double.infinity,
      child: glassBox(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: vizH,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.24),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(0.05)),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Center(
                  child: FittedBox(fit: BoxFit.scaleDown, child: viz),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: TextStyle(
                color: kText,
                fontSize: compact ? 14 : 16,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              desc,
              style: TextStyle(
                color: kMuted,
                fontSize: compact ? 11.5 : 12.5,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tag(String t, {Color color = kPrimary}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: color.withOpacity(0.14),
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: color.withOpacity(0.30)),
    ),
    child: Text(
      t,
      style: TextStyle(
        color: color,
        fontSize: 9.5,
        fontWeight: FontWeight.w900,
        letterSpacing: 0.4,
      ),
    ),
  );

  Widget _ripple(double size, Color color, Widget center) {
    return AnimatedBuilder(
      animation: _ambient,
      builder: (_, __) {
        return SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              for (final off in [0.0, 0.5])
                () {
                  final ph = (_ambient.value * 4 + off) % 1;
                  return Transform.scale(
                    scale: 1 + ph * 0.9,
                    child: Opacity(
                      opacity: ((1 - ph) * 0.55).clamp(0.0, 1.0),
                      child: Container(
                        width: size,
                        height: size,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: color, width: 1.5),
                        ),
                      ),
                    ),
                  );
                }(),
              center,
            ],
          ),
        );
      },
    );
  }

  // ---- mini visuals ----
  Widget _invoiceViz() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Transform.rotate(
          angle: -0.06,
          child: Container(
            width: 60,
            height: 78,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: kPaper,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: kPrimary,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(width: 4),
                    skel(20, color: kInk.withOpacity(0.25)),
                  ],
                ),
                const SizedBox(height: 8),
                skel(double.infinity, color: kInk.withOpacity(0.14)),
                const SizedBox(height: 4),
                skel(double.infinity, color: kInk.withOpacity(0.14)),
                const SizedBox(height: 4),
                skel(30, color: kInk.withOpacity(0.14)),
                const Spacer(),
                const Align(
                  alignment: Alignment.centerRight,
                  child: Icon(
                    Icons.draw_rounded,
                    size: 14,
                    color: kPrimaryDeep,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 20),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [_tag('HSN'), const SizedBox(width: 6), _tag('CGST')],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                _tag('SGST', color: kGold),
                const SizedBox(width: 6),
                _tag('IGST', color: kGold),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _bellViz() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _tag('3d', color: kMuted),
        const SizedBox(width: 12),
        _ripple(
          40,
          kGold,
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: kGold.withOpacity(0.16),
              border: Border.all(color: kGold.withOpacity(0.45)),
            ),
            child: const Icon(
              Icons.notifications_active_rounded,
              color: kGold,
              size: 20,
            ),
          ),
        ),
        const SizedBox(width: 12),
        _tag('7d', color: kMuted),
      ],
    );
  }

  Widget _ledgerViz() {
    Widget row(Color dot, double a, double b, {bool hi = false}) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          skel(a, color: hi ? kPrimary.withOpacity(0.7) : null),
          const SizedBox(width: 10),
          skel(b, color: hi ? kMint.withOpacity(0.8) : null),
        ],
      ),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        row(Colors.white38, 42, 22),
        row(Colors.white38, 34, 26),
        row(kPrimary, 46, 30, hi: true),
      ],
    );
  }

  Widget _whatsappViz() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 88,
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.10),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
              bottomRight: Radius.circular(12),
              bottomLeft: Radius.circular(3),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.receipt_long_rounded,
                    size: 13,
                    color: kMuted,
                  ),
                  const SizedBox(width: 5),
                  skel(28),
                ],
              ),
              const SizedBox(height: 7),
              skel(64),
              const SizedBox(height: 4),
              skel(44),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: kGold.withOpacity(0.16),
            border: Border.all(color: kGold.withOpacity(0.4)),
          ),
          child: const Icon(Icons.auto_awesome_rounded, color: kGold, size: 16),
        ),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: kPrimary.withOpacity(0.14),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: kPrimary.withOpacity(0.35)),
          ),
          child: Row(
            children: [
              const Icon(Icons.check_circle_rounded, color: kPrimary, size: 18),
              const SizedBox(width: 7),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  skel(40, color: kPrimary.withOpacity(0.6)),
                  const SizedBox(height: 5),
                  skel(26, color: kPrimary.withOpacity(0.35)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _chartViz() {
    const hs = [0.35, 0.5, 0.42, 0.65, 0.55, 0.8, 1.0];
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (int i = 0; i < hs.length; i++)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: hs[i] * 52),
              duration: Duration(milliseconds: 900 + i * 120),
              curve: Curves.easeOutCubic,
              builder: (_, h, __) => Container(
                width: 9,
                height: h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: i == hs.length - 1
                        ? [kMint, kPrimary]
                        : [
                            kPrimary.withOpacity(0.55),
                            kPrimary.withOpacity(0.15),
                          ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _shieldViz() {
    return _ripple(
      46,
      kPrimary,
      Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: kPrimary.withOpacity(0.16),
          border: Border.all(color: kPrimary.withOpacity(0.45)),
        ),
        child: const Stack(
          alignment: Alignment.center,
          children: [
            Icon(Icons.shield_rounded, color: kPrimary, size: 30),
            Icon(Icons.lock_rounded, color: kInk, size: 13),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // SLIDE 3 — STEPS
  // ============================================================
  Widget _stepsSlide() {
    return scrollPage([
      const SizedBox(height: 4),
      _EntranceFade(delay: 50, child: pillLabel('HOW IT WORKS', color: kGold)),
      const SizedBox(height: 14),
      _EntranceFade(delay: 120, child: bigTitle('Live In Three Steps')),
      const SizedBox(height: 12),
      _EntranceFade(
        delay: 200,
        child: subText(
          'Get your business workflow ready without a complicated setup.',
        ),
      ),
      const SizedBox(height: 30),
      const _StepsCycle(),
    ]);
  }

  // ============================================================
  // SLIDE 4 — FINAL
  // ============================================================
  Widget _finalSlide() {
    return scrollPage([
      const SizedBox(height: 2),
      _EntranceFade(delay: 50, child: _paidInvoice()),
      const SizedBox(height: 14),
      _EntranceFade(
        delay: 200,
        child: bigTitle('Stop Chasing\nPayments Manually'),
      ),
      const SizedBox(height: 14),
      _EntranceFade(
        delay: 300,
        child: subText(
          'Join the businesses that let FatturaBook do the following up while they get back to work.',
        ),
      ),
      const SizedBox(height: 22),
      _EntranceFade(
        delay: 400,
        child: _GhostButton(label: 'Talk To Us', onTap: _talkToUs),
      ),
      const SizedBox(height: 28),
      _EntranceFade(delay: 500, child: _footer()),
    ]);
  }

  Widget _paidInvoice() {
    Widget line(double w) => skel(w, color: kInk.withOpacity(0.12), h: 6);
    return SizedBox(
      height: 250,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          glowCircle(280, kPrimary.withOpacity(0.28)),
          Transform.rotate(
            angle: -0.05,
            child: Container(
              width: 236,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: kPaper,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.45),
                    blurRadius: 32,
                    offset: const Offset(0, 18),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      logoBox(26),
                      const SizedBox(width: 8),
                      const Text(
                        'FatturaBook',
                        style: TextStyle(
                          color: kInk,
                          fontSize: 13,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  line(120),
                  const SizedBox(height: 6),
                  line(86),
                  const SizedBox(height: 16),
                  const Text(
                    '₹ 1,20,000',
                    style: TextStyle(
                      color: kInk,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Sharma Traders',
                    style: TextStyle(
                      color: kInk.withOpacity(0.55),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  line(double.infinity),
                  const SizedBox(height: 6),
                  line(140),
                ],
              ),
            ),
          ),
          const Positioned(right: 4, bottom: 46, child: _PaidStamp()),
        ],
      ),
    );
  }

  Widget _footer() {
    Widget head(String t) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        t.toUpperCase(),
        style: const TextStyle(
          color: kText,
          fontSize: 10.5,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.2,
        ),
      ),
    );
    Widget link(String t) => Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Text(t, style: const TextStyle(color: kMuted, fontSize: 12.5)),
    );
    Widget divider() => Container(
      height: 1,
      margin: const EdgeInsets.symmetric(vertical: 16),
      color: Colors.white.withOpacity(0.07),
    );

    return glassBox(
      radius: 24,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              logoBox(30),
              const SizedBox(width: 10),
              const Text(
                'FatturaBook',
                style: TextStyle(
                  color: kText,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Follow Up Smarter. Get Paid Faster. GST-Ready Invoicing, Ledgers And Automated Reminders For Indian Businesses.',
            style: TextStyle(color: kMuted, fontSize: 12.5, height: 1.6),
          ),
          divider(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    head('Product'),
                    link('Features'),
                    link('Pricing'),
                    link('Sign In'),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    head('Company'),
                    link('About Us'),
                    link('Blog'),
                    link('Contact Us'),
                    link('Privacy Policy'),
                    link('Terms & Conditions'),
                  ],
                ),
              ),
            ],
          ),
          divider(),
          head('Get In Touch'),
          const Row(
            children: [
              Icon(Icons.mail_outline_rounded, color: kPrimary, size: 16),
              SizedBox(width: 8),
              Text(
                'support@fatturabook.in',
                style: TextStyle(color: kText, fontSize: 12.5),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Row(
            children: [
              Icon(Icons.schedule_rounded, color: kPrimary, size: 16),
              SizedBox(width: 8),
              Text(
                'Mon–Sat, 10:00 – 19:00 IST',
                style: TextStyle(color: kMuted, fontSize: 12.5),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BOTTOM BAR  (counter + ring button)
  // ============================================================
  Widget _bottomBar(bool isLast) {
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 14, 22, 18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [kBgDark.withOpacity(0), kBgDark.withOpacity(0.96)],
        ),
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: isLast
            ? _PrimaryButton(
                key: const ValueKey('cta'),
                label: 'Create Your Free Account',
                trailing: Icons.arrow_forward_rounded,
                onTap: _finish,
              )
            : Row(
                key: const ValueKey('nav'),
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '0${_page + 1}',
                              style: const TextStyle(
                                color: kText,
                                fontSize: 28,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -1,
                              ),
                            ),
                            const TextSpan(
                              text: ' / 04',
                              style: TextStyle(
                                color: kMuted,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        _labels[_page],
                        style: const TextStyle(
                          color: kPrimary,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.6,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: _skip,
                    behavior: HitTestBehavior.opaque,
                    child: const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),
                      child: Text(
                        'Skip',
                        style: TextStyle(
                          color: kMuted,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  _RingButton(progress: (_page + 1) / _total, onTap: _next),
                ],
              ),
      ),
    );
  }
}

// ============================================================
// STEPS (auto-cycling timeline)
// ============================================================
class _StepsCycle extends StatefulWidget {
  const _StepsCycle();

  @override
  State<_StepsCycle> createState() => _StepsCycleState();
}

class _StepsCycleState extends State<_StepsCycle> {
  static const _steps = [
    (
      '01',
      'Create Your Business Profile',
      'Add GSTIN, address, bank details, letterhead and signature once.',
    ),
    (
      '02',
      'Add Parties And Invoices',
      'Type them in, or upload a bill and let AI extract every field.',
    ),
    (
      '03',
      'Let FatturaBook Follow Up',
      'Reminders, ledgers and dispatch orders run on autopilot.',
    ),
  ];

  int _active = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 2400), (_) {
      if (mounted) setState(() => _active = (_active + 1) % _steps.length);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(_steps.length, (i) {
        return _EntranceFade(delay: 300 + i * 150, child: _row(i));
      }),
    );
  }

  Widget _row(int i) {
    final s = _steps[i];
    final active = i == _active;
    final reached = i <= _active;
    final last = i == _steps.length - 1;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 54,
            child: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 450),
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: reached
                        ? const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [kMint, kPrimary],
                          )
                        : null,
                    color: reached ? null : Colors.white.withOpacity(0.05),
                    border: Border.all(
                      color: reached
                          ? Colors.transparent
                          : Colors.white.withOpacity(0.15),
                    ),
                    boxShadow: active
                        ? [
                            BoxShadow(
                              color: kPrimary.withOpacity(0.6),
                              blurRadius: 24,
                              spreadRadius: 1,
                            ),
                          ]
                        : null,
                  ),
                  child: Center(
                    child: Text(
                      s.$1,
                      style: TextStyle(
                        color: reached ? kInk : kMuted,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
                if (!last)
                  Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 600),
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      color: i < _active
                          ? kPrimary
                          : Colors.white.withOpacity(0.12),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: last ? 0 : 16),
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 450),
                opacity: active ? 1 : 0.6,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 450),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        (active ? kPrimary : Colors.white).withOpacity(0.10),
                        Colors.white.withOpacity(0.02),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: active
                          ? kPrimary.withOpacity(0.55)
                          : Colors.white.withOpacity(0.08),
                    ),
                    boxShadow: active
                        ? [
                            BoxShadow(
                              color: kPrimary.withOpacity(0.18),
                              blurRadius: 24,
                              spreadRadius: -4,
                            ),
                          ]
                        : null,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Stack(
                      children: [
                        Positioned(
                          right: 6,
                          bottom: -14,
                          child: Text(
                            s.$1,
                            style: TextStyle(
                              fontSize: 78,
                              height: 1,
                              fontWeight: FontWeight.w900,
                              foreground: Paint()
                                ..style = PaintingStyle.stroke
                                ..strokeWidth = 1.4
                                ..color = kPrimary.withOpacity(0.28),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                s.$2,
                                style: const TextStyle(
                                  color: kText,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.3,
                                  height: 1.25,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Padding(
                                padding: const EdgeInsets.only(right: 44),
                                child: Text(
                                  s.$3,
                                  style: const TextStyle(
                                    color: kMuted,
                                    fontSize: 12.5,
                                    height: 1.55,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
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

// ============================================================
// SMALL WIDGETS
// ============================================================
class _PaidStamp extends StatefulWidget {
  const _PaidStamp();

  @override
  State<_PaidStamp> createState() => _PaidStampState();
}

class _PaidStampState extends State<_PaidStamp>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
    );
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) _c.forward();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, __) {
        final t = Curves.easeOutBack.transform(_c.value);
        return Opacity(
          opacity: (_c.value * 3).clamp(0.0, 1.0),
          child: Transform.rotate(
            angle: -0.22,
            child: Transform.scale(
              scale: 2.6 - 1.6 * t,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: kPaper.withOpacity(0.55),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: kPrimaryDeep, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: kPrimary.withOpacity(0.35),
                      blurRadius: 18,
                    ),
                  ],
                ),
                child: const Text(
                  'PAID',
                  style: TextStyle(
                    color: kPrimaryDeep,
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 3,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _PulseDot extends StatefulWidget {
  const _PulseDot();

  @override
  State<_PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<_PulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween<double>(
        begin: 0.8,
        end: 1.25,
      ).animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut)),
      child: Container(
        width: 6,
        height: 6,
        decoration: BoxDecoration(
          color: kPrimary,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: kPrimary.withOpacity(0.8), blurRadius: 10),
          ],
        ),
      ),
    );
  }
}

class _Marquee extends StatefulWidget {
  final List<String> items;

  const _Marquee({required this.items});

  @override
  State<_Marquee> createState() => _MarqueeState();
}

class _MarqueeState extends State<_Marquee>
    with SingleTickerProviderStateMixin {
  final ScrollController _sc = ScrollController();
  late final Ticker _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker((d) {
      if (_sc.hasClients) _sc.jumpTo(d.inMilliseconds / 1000.0 * 34);
    })..start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _sc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (r) => const LinearGradient(
          colors: [
            Colors.transparent,
            Colors.white,
            Colors.white,
            Colors.transparent,
          ],
          stops: [0, 0.08, 0.92, 1],
        ).createShader(r),
        child: ListView.builder(
          controller: _sc,
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (_, i) {
            final label = widget.items[i % widget.items.length];
            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(color: Colors.white.withOpacity(0.09)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: kPrimary.withOpacity(0.16),
                        border: Border.all(color: kPrimary.withOpacity(0.5)),
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        color: kPrimary,
                        size: 11,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      label,
                      style: const TextStyle(
                        color: kText,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Counter extends StatelessWidget {
  final int value;
  final String prefix;
  final TextStyle style;

  const _Counter({required this.value, required this.style, this.prefix = ''});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value.toDouble()),
      duration: const Duration(milliseconds: 1600),
      curve: Curves.easeOutCubic,
      builder: (_, v, __) => Text('$prefix${_inr(v.round())}', style: style),
    );
  }
}

class _RingButton extends StatelessWidget {
  final double progress;
  final VoidCallback onTap;

  const _RingButton({required this.progress, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: progress),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
      builder: (_, v, __) => GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: 68,
          height: 68,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(size: const Size(68, 68), painter: _ArcPainter(v)),
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [kMint, kPrimary],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: kPrimary.withOpacity(0.5),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.arrow_forward_rounded,
                  color: kInk,
                  size: 24,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ArcPainter extends CustomPainter {
  final double v;

  _ArcPainter(this.v);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(2);
    canvas.drawArc(
      rect,
      0,
      math.pi * 2,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..color = Colors.white.withOpacity(0.12),
    );
    canvas.drawArc(
      rect,
      -math.pi / 2,
      math.pi * 2 * v,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..color = kPrimary,
    );
  }

  @override
  bool shouldRepaint(covariant _ArcPainter old) => old.v != v;
}

class _RingPainter extends CustomPainter {
  final double p;
  final double share;

  _RingPainter(this.p, this.share);

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 11.0;
    final rect = Rect.fromLTWH(
      stroke / 2,
      stroke / 2,
      size.width - stroke,
      size.height - stroke,
    );

    canvas.drawArc(
      rect,
      0,
      math.pi * 2,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..color = Colors.white.withOpacity(0.07),
    );

    final start = -math.pi / 2;
    final total = math.pi * 2 * p;
    final b1 = start + total * (1 - share);
    final b2 = start + total;
    const g = 0.16;

    void arc(double a, double b, Color c) {
      final sweep = b - a;
      if (sweep <= 0.02) return;
      canvas.drawArc(
        rect,
        a,
        sweep,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke
          ..strokeCap = StrokeCap.round
          ..color = c,
      );
    }

    arc(start + g, b1 - g, kPrimary);
    arc(b1 + g, b2 - g, kDanger);
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) => old.p != p;
}

class _DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withOpacity(0.035);
    const gap = 26.0;
    for (double x = 0; x < size.width; x += gap) {
      for (double y = 0; y < size.height; y += gap) {
        canvas.drawCircle(Offset(x, y), 1, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _EntranceFade extends StatefulWidget {
  final Widget child;
  final int delay;

  const _EntranceFade({required this.child, this.delay = 0});

  @override
  State<_EntranceFade> createState() => _EntranceFadeState();
}

class _EntranceFadeState extends State<_EntranceFade>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: _fade,
    child: SlideTransition(position: _slide, child: widget.child),
  );
}

class _PrimaryButton extends StatefulWidget {
  final String label;
  final IconData? trailing;
  final VoidCallback onTap;

  const _PrimaryButton({
    super.key,
    required this.label,
    required this.onTap,
    this.trailing,
  });

  @override
  State<_PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<_PrimaryButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [kMint, kPrimary],
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: kPrimary.withOpacity(0.5),
                blurRadius: 26,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                widget.label,
                style: const TextStyle(
                  color: kInk,
                  fontSize: 15.5,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.2,
                ),
              ),
              if (widget.trailing != null) ...[
                const SizedBox(width: 8),
                Icon(widget.trailing, color: kInk, size: 20),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _GhostButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _GhostButton({required this.label, required this.onTap});

  @override
  State<_GhostButton> createState() => _GhostButtonState();
}

class _GhostButtonState extends State<_GhostButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.04),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.white.withOpacity(0.14)),
          ),
          child: Center(
            child: Text(
              widget.label,
              style: const TextStyle(
                color: kText,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
