import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/bento_card.dart';
import '../widgets/mesh_gradient.dart';

// ── Sub-App Data Model ─────────────────────────────────────────────────────
class _SubApp {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color bgColor;
  final Color iconColor;
  final Color accentColor;
  final int? badge;

  const _SubApp({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.bgColor,
    required this.iconColor,
    required this.accentColor,
    this.badge,
  });
}

const _subApps = [
  _SubApp(
    id: 'randevu',
    title: 'Akıllı Randevu',
    subtitle: '3 bekleyen randevu',
    icon: Icons.calendar_today_rounded,
    bgColor: AppColors.appRandevuBg,
    iconColor: AppColors.appRandevuIcon,
    accentColor: AppColors.appRandevuAccent,
    badge: 3,
  ),
  _SubApp(
    id: 'yoklama',
    title: 'Yoklama',
    subtitle: '%98 devam oranı',
    icon: Icons.how_to_reg_rounded,
    bgColor: AppColors.appYoklamaBg,
    iconColor: AppColors.appYoklamaIcon,
    accentColor: AppColors.appYoklamaAccent,
  ),
  _SubApp(
    id: 'toplanti',
    title: 'Toplantı Özeti',
    subtitle: '5 özet hazır',
    icon: Icons.article_rounded,
    bgColor: AppColors.appToplantiBg,
    iconColor: AppColors.appTopantiIcon,
    accentColor: AppColors.appTopantiAccent,
  ),
  _SubApp(
    id: 'admin',
    title: 'Admin Paneli',
    subtitle: 'Sistem yönetimi',
    icon: Icons.admin_panel_settings_rounded,
    bgColor: AppColors.appAdminBg,
    iconColor: AppColors.appAdminIcon,
    accentColor: AppColors.appAdminAccent,
  ),
];

// ── Home Screen ───────────────────────────────────────────────────────────
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _entryCtrl;
  late List<Animation<Offset>> _slideAnims;
  late List<Animation<double>> _fadeAnims;

  late String _greeting;
  int _navIndex = 0;

  @override
  void initState() {
    super.initState();
    _updateGreeting();

    // Staggered entry: header + 4 app cards + bottom nav = 6 items
    const items = 6;
    _entryCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _slideAnims = List.generate(items, (i) {
      final start = (i * 0.10).clamp(0.0, 0.60);
      final end = (start + 0.44).clamp(0.0, 1.0);
      return Tween<Offset>(begin: const Offset(0, 0.14), end: Offset.zero)
          .animate(CurvedAnimation(
        parent: _entryCtrl,
        curve: Interval(start, end, curve: Curves.easeOutCubic),
      ));
    });

    _fadeAnims = List.generate(items, (i) {
      final start = (i * 0.10).clamp(0.0, 0.60);
      final end = (start + 0.44).clamp(0.0, 1.0);
      return Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
        parent: _entryCtrl,
        curve: Interval(start, end, curve: Curves.easeOut),
      ));
    });

    _entryCtrl.forward();

    // Refresh greeting every 30 min
    Future.doWhile(() async {
      await Future.delayed(const Duration(minutes: 30));
      if (mounted) setState(() => _updateGreeting());
      return mounted;
    });
  }

  void _updateGreeting() {
    final h = DateTime.now().hour;
    _greeting = h < 12 ? 'Günaydın' : h < 17 ? 'İyi günler' : 'İyi akşamlar';
  }

  @override
  void dispose() {
    _entryCtrl.dispose();
    super.dispose();
  }

  Widget _anim(int i, Widget child) => FadeTransition(
        opacity: _fadeAnims[i],
        child: SlideTransition(position: _slideAnims[i], child: child),
      );

  // ── BUILD ────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true,
      body: Stack(
        children: [
          // Animated mesh background
          Positioned.fill(
            child: AnimatedMeshBackground(child: const SizedBox.expand()),
          ),
          // Main content
          SafeArea(
            bottom: false,
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(22, 24, 22, 0),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      // ── Header ──────────────────────────────────────────
                      _anim(0, _buildHeader()),
                      const SizedBox(height: 32),

                      // ── Section label ───────────────────────────────────
                      _anim(1, _buildSectionLabel('Uygulamalar', _subApps.length)),
                      const SizedBox(height: 14),

                      // ── App Grid ────────────────────────────────────────
                      _anim(2, _buildAppGrid()),

                      // Spacer for bottom nav
                      const SizedBox(height: 110),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _anim(5, _buildBottomNav()),
    );
  }

  // ── HEADER ───────────────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Avatar
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [AppColors.burgundy, AppColors.burgundyLight],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.burgundy.withAlpha(60),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Text(
              'SC',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
        const SizedBox(width: 14),

        // Name + greeting
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$_greeting 👋',
                style: GoogleFonts.inter(
                  color: AppColors.textMuted,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Selim Can',
                style: GoogleFonts.inter(
                  color: AppColors.primary,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),

        // Role chip
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.appAdminBg,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: AppColors.appAdminIcon.withAlpha(40)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.appAdminIcon,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                'Yönetici',
                style: GoogleFonts.inter(
                  color: AppColors.appAdminIcon,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 10),

        // Notification bell
        _HeaderIconBtn(
          icon: Icons.notifications_none_rounded,
          badge: 2,
          onTap: () => _snack('Bildirimler'),
        ),
      ],
    );
  }

  // ── SECTION LABEL ────────────────────────────────────────────────────────
  Widget _buildSectionLabel(String title, int count) {
    return Row(
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            color: AppColors.primary,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: AppColors.primary.withAlpha(10),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            '$count',
            style: GoogleFonts.inter(
              color: AppColors.secondary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  // ── APP GRID ─────────────────────────────────────────────────────────────
  Widget _buildAppGrid() {
    // Uniform 2-column grid — all apps equally weighted
    final rows = <Widget>[];
    for (int i = 0; i < _subApps.length; i += 2) {
      final left = _subApps[i];
      final right = (i + 1 < _subApps.length) ? _subApps[i + 1] : null;

      rows.add(
        Row(
          children: [
            Expanded(child: _buildAppCard(left, i + 2)),
            if (right != null) ...[
              const SizedBox(width: 14),
              Expanded(child: _buildAppCard(right, i + 3)),
            ] else
              const Expanded(child: SizedBox()),
          ],
        ),
      );

      if (i + 2 < _subApps.length) rows.add(const SizedBox(height: 14));
    }

    return Column(children: rows);
  }

  Widget _buildAppCard(_SubApp app, int animIndex) {
    return _anim(
      animIndex.clamp(0, 5),
      BentoCard(
        accentColor: app.bgColor,
        onTap: () => _snack('${app.title} açılıyor…'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon + badge row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Coloured icon container
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: app.bgColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: app.iconColor.withAlpha(25),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: app.iconColor.withAlpha(12),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Icon(
                      app.icon,
                      color: app.iconColor,
                      size: 20,
                    ),
                  ),
                  // Badge
                  if (app.badge != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 3),
                      decoration: BoxDecoration(
                        color: app.iconColor,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '${app.badge}',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),

              // Title
              Text(
                app.title,
                style: GoogleFonts.inter(
                  color: AppColors.primary,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.2,
                  height: 1.2,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),

              // Subtitle
              Text(
                app.subtitle,
                style: GoogleFonts.inter(
                  color: AppColors.textMuted,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),

              // Open button — full-width, accent tinted
              Container(
                height: 30,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: app.iconColor.withAlpha(12),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: app.iconColor.withAlpha(25),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Aç',
                      style: GoogleFonts.inter(
                        color: app.iconColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 3),
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: app.iconColor,
                      size: 12,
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

  // ── BOTTOM NAVIGATION BAR ─────────────────────────────────────────────────
  Widget _buildBottomNav() {
    const items = [
      (Icons.home_rounded, Icons.home_outlined, 'Ana Sayfa'),
      (Icons.grid_view_rounded, Icons.grid_view_outlined, 'Uygulamalar'),
      (Icons.notifications_rounded, Icons.notifications_outlined, 'Bildirimler'),
      (Icons.person_rounded, Icons.person_outlined, 'Profil'),
    ];

    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 32, sigmaY: 32),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(220),
            border: Border(
              top: BorderSide(
                color: AppColors.primary.withAlpha(12),
                width: 1,
              ),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(items.length, (i) {
                  final item = items[i];
                  final isActive = _navIndex == i;
                  return GestureDetector(
                    onTap: () {
                      setState(() => _navIndex = i);
                      if (i != 0) _snack(item.$3);
                    },
                    behavior: HitTestBehavior.opaque,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOutCubic,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColors.primary.withAlpha(10)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isActive ? item.$1 : item.$2,
                            color: isActive
                                ? AppColors.navActive
                                : AppColors.navInactive,
                            size: 24,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.$3,
                            style: GoogleFonts.inter(
                              color: isActive
                                  ? AppColors.navActive
                                  : AppColors.navInactive,
                              fontSize: 10,
                              fontWeight: isActive
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── SNACK ────────────────────────────────────────────────────────────────
  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg,
          style: GoogleFonts.inter(color: Colors.white, fontSize: 14)),
      backgroundColor: AppColors.burgundy,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 90),
      duration: const Duration(seconds: 2),
    ));
  }
}

// ── Header Icon Button ─────────────────────────────────────────────────────
class _HeaderIconBtn extends StatelessWidget {
  final IconData icon;
  final int? badge;
  final VoidCallback onTap;

  const _HeaderIconBtn({
    required this.icon,
    required this.onTap,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(200),
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primary.withAlpha(12),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(8),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          if (badge != null && badge! > 0)
            Positioned(
              top: -2,
              right: -2,
              child: Container(
                width: 16,
                height: 16,
                decoration: const BoxDecoration(
                  color: AppColors.burgundy,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '$badge',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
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
