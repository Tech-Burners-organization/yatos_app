import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/user/home_screen/controller/home_controller.dart';
import 'package:yatos/features/user/home_screen/view/boat_listing_details_screen.dart';
import 'package:yatos/features/user/home_screen/view/choose_experience_screen.dart';
import 'package:yatos/features/user/home_screen/view/listing_card.dart';
import 'package:yatos/features/user/home_screen/view/smart_suggestion_screen.dart';
import 'package:yatos/routes/app_routes.dart';
import 'package:yatos/services/app_theme_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _categoryImages = <String, String>{
    'Family & Friend Gathering': ImagesLink.yachtSample,
    'Business Meeting': ImagesLink.yachtSample,
    'Party Boat': ImagesLink.yachtSample,
    'Special Occasions': ImagesLink.yachtSample,
    'Jet Skis': ImagesLink.yachtSample,
  };

  static const _heroBanners = [
    ('Book the Perfect Yacht', 'Monaco · Caribbean · Maldives', ImagesLink.yachtSample),
    ('Book the Perfect Yacht', 'Monaco · Caribbean · Maldives', ImagesLink.yachtSample),
    ('Book the Perfect Yacht', 'Monaco · Caribbean · Maldives', ImagesLink.yachtSample),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.isRegistered<HomeController>()
        ? Get.find<HomeController>()
        : Get.put(HomeController(), permanent: true);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F8F8),
        body: Column(
          children: [
            _header(theme, c),
            Expanded(
              child: SafeArea(
                top: false,
                child: Obx(() {
                  if (c.hasSuggestion.value) {
                    return _suggestionResultView(theme, c);
                  }
                  return _defaultHomeView(theme, c);
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───── Header ─────
  Widget _header(AppThemeService theme, HomeController c) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0F1C2E),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
          child: Column(
            children: [
              Row(
                children: [
                  // Logo — ClipOval + 1px border (round)
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.userPrimary, width: 1),
                    ),
                    child: ClipOval(
                      child: Container(
                        color: Colors.white.withOpacity(0.15),
                        child: Center(child: Image.asset(ImagesLink.logo,
                            width: 36, height: 36,
                            errorBuilder: (_, __, ___) => Text('Y',
                                style: GoogleFonts.poppins(
                                    fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)))),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text('Welcome Jackson',
                      style: GoogleFonts.poppins(
                          fontSize: 16, fontWeight: FontWeight.w500, color: Colors.white)),
                  const Spacer(),
                  Obx(() => c.hasSuggestion.value
                      ? GestureDetector(
                    onTap: () => _openFilterSheet(theme, c),
                    child: SvgPicture.asset(ImagesLink.filterIcon,
                        color: Color(0xFF6558F5), height: 22),
                  )
                      : const SizedBox.shrink()),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () => c.safeNavigate(
                            () async => await Get.toNamed(AppRoutes.notifications)),
                    child: SvgPicture.asset(ImagesLink.notificationIcon,
                        color: Colors.white),
                  ),
                ],
              ),


              // Search bar — actual typeable field
              Obx(() {
                if (!c.hasSuggestion.value) return const SizedBox.shrink();
                return Container(
                  margin: const EdgeInsets.only(top: 12),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9F9F9),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          onChanged: (v) => c.searchQuery.value = v,
                          style: GoogleFonts.poppins(
                              fontSize: 14, color: const Color(0xFF2E2E2E)),
                          decoration: InputDecoration(
                            isDense: true,
                            border: InputBorder.none,
                            hintText: 'Edit Smart Yacht Guide',
                            hintStyle: GoogleFonts.poppins(
                                fontSize: 14, color: const Color(0xFF919191)),
                            contentPadding:
                            const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          c.editSuggestion();
                          _openWizard(theme, c);
                        },
                        child: SvgPicture.asset(ImagesLink.editIcon),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  // ───── Default home ─────
  Widget _defaultHomeView(AppThemeService theme, HomeController c) {
    return Stack(
      children: [
        SingleChildScrollView(
          // bottom padding যাতে Explore Now button এর নিচে content না চাপে
          padding: const EdgeInsets.only(top: 16, bottom: 74),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Crafted for You, guided by us',
                        style: GoogleFonts.poppins(
                            fontSize: 18, fontWeight: FontWeight.w500, color: AppColors.black)),
                    const SizedBox(height: 4),
                    Text('Find the perfect boat or aircraft for your journey.',
                        style: GoogleFonts.poppins(fontSize: 14, color: AppColors.black)),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // Hero banner — horizontal padding নাই, edge to edge
              _heroBanner(theme, c),
              const SizedBox(height: 10),

              // ── Boat / Air tab — horizontal padding নাই ──
              _boatAirTab(theme, c),
              const SizedBox(height: 16),

              // Category cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: HomeController.categories
                      .map((cat) => SmartSuggestionCard(
                    title: cat,
                    image: _categoryImages[cat] ?? ImagesLink.yachtSample,
                    onTap: () => _openWizard(theme, c),
                  ))
                      .toList(),
                ),
              ),
            ],
          ),
        ),

        // ── Floating Explore Now button ──
        Positioned(
          bottom: 12,
          left: 20,
          right: 20,
          child: SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: () => _openWizard(theme, c),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primary,
                foregroundColor: Colors.white,
                elevation: 4,
                shadowColor: theme.primary.withOpacity(0.4),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
              child: Text('Explore Now',
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w500)),
            ),
          ),
        ),
      ],
    );
  }

  // ───── Hero banner carousel ─────
  Widget _heroBanner(AppThemeService theme, HomeController c) {
    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PageView.builder(
            controller: PageController(viewportFraction: 0.9),
            itemCount: _heroBanners.length,
            onPageChanged: (i) => c.bannerIndex.value = i,
            itemBuilder: (_, i) {
              final (title, subtitle, image) = _heroBanners[i];
              return Padding(
                // শুধু ডানে gap, বাঁয়ে কোনো gap নেই
                padding: const EdgeInsets.only(right: 10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(image, fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(color: const Color(0xFF1A1F3C))),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              Colors.black.withOpacity(0.65),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 16,
                        right: 16,
                        bottom: 32,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(title,
                                style: GoogleFonts.poppins(
                                    fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
                            const SizedBox(height: 4),
                            Text(subtitle,
                                style: GoogleFonts.poppins(
                                    fontSize: 14, fontWeight: FontWeight.w400, color: Colors.white)),
                            const SizedBox(height: 16),
                            SizedBox(
                              height: 38,
                              child: ElevatedButton(
                                onPressed: () => _openWizard(theme, c),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: theme.primary,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(horizontal: 26),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16)),
                                ),
                                child: Text('Explore',
                                    style: GoogleFonts.poppins(
                                        fontSize: 15, fontWeight: FontWeight.w500)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_heroBanners.length, (i) => AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: c.bannerIndex.value == i ? 18 : 6,
            height: 6,
            decoration: BoxDecoration(
              color: c.bannerIndex.value == i
                  ? theme.primary
                  : const Color(0xFFE0E0E0),
              borderRadius: BorderRadius.circular(3),
            ),
          )),
        )),
      ],
    );
  }

  // ───── Boat / Air tab — MyBookingsScreen style ─────
  Widget _boatAirTab(AppThemeService theme, HomeController c) {
    return Obx(() => Row(
      children: [
        _tab(theme, c, 'Boat', 0),
        _tab(theme, c, 'Air', 1),
      ],
    ));
  }

  Widget _tab(AppThemeService theme, HomeController c, String label, int index) {
    final selected = c.tabIndex.value == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => c.changeTab(index),
        behavior: HitTestBehavior.opaque,
        child: Column(
          children: [
            Text(label,
                style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: selected ? theme.primary : AppColors.grey)),
            const SizedBox(height: 8),
            Container(
              height: 1.5,
              color: selected ? theme.primary : const Color(0xFFE6E6E6),
            ),
          ],
        ),
      ),
    );
  }

  // ───── Suggestion result view ─────
  Widget _suggestionResultView(AppThemeService theme, HomeController c) {
    return Obx(() {
      final list = c.filtered;
      final showTabs = c.anyTabHasResults;

      if (!showTabs) {
        return _noMatchState(theme, c);
      }

      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: _boatAirTab(theme, c),
          ),
          Expanded(
            child: list.isEmpty
                ? _noMatchState(theme, c)
                : ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              itemCount: list.length,
              itemBuilder: (_, i) => ListingCard(
                listing: list[i],
                onTap: () => Get.to(() => BoatListingDetailsScreen(listing: list[i])),
              ),
            ),
          ),
        ],
      );
    });
  }

  // ───── No match ─────
  Widget _noMatchState(AppThemeService theme, HomeController c) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(ImagesLink.searchEmpty, width: 120,
                errorBuilder: (_, __, ___) =>
                const Icon(Icons.search_off, size: 80, color: AppColors.grey)),
            Text('Oops! Nothing found',
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black)),
            const SizedBox(height: 8),
            Text("No boats match your filters.\nTry adjusting your search \ncriteria.",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(fontSize: 14, color: AppColors.black, height: 1.5)),
          ],
        ),
      ),
    );
  }

  // ───── Choose experience = এখন bottom sheet ─────
  void _openWizard(AppThemeService theme, HomeController c) {
    c.safeNavigate(() async {
      final proceed = await Get.bottomSheet(
        const ChooseExperienceScreen(),
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
      );
      if (proceed == true) {
        c.suggestionStep.value = SuggestionStep.experience;
        Get.to(() => const SmartSuggestionsWizardScreen());
      }
      return null;
    });
  }

  // ───── Filter Sheet ─────
  void _openFilterSheet(AppThemeService theme, HomeController c) {
    c.safeNavigate(() => Get.bottomSheet(
      FilterSheet(theme: theme, c: c),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    ));
  }
}

// ═══════════════════════════════════════════════════
// Filter Bottom Sheet
// ═══════════════════════════════════════════════════
class FilterSheet extends StatelessWidget {
  final AppThemeService theme;
  final HomeController c;
  const FilterSheet({super.key, required this.theme, required this.c});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Title + Close (padding সহ) ──
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Filter',
                        style: GoogleFonts.poppins(
                            fontSize: 18, fontWeight: FontWeight.w500, color: AppColors.black)),
                    GestureDetector(
                        onTap: () => Get.back(),
                        child: const Icon(Icons.close, color: AppColors.black)),
                  ],
                ),
              ),

              // ── Divider — কোনো horizontal padding নেই, edge-to-edge ──
              Container(height: 1, color: const Color(0xFFEEEEEE)),

              // ── বাকি সব content — এটাই scroll হবে ──
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Price',
                          style: GoogleFonts.poppins(
                              fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black)),
                      const SizedBox(height: 16),
                      Obx(() => Column(children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('\$${c.minPrice.value.toInt()} – \$${c.maxPrice.value.toInt()}',
                                style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w500, color: theme.primary)),
                            Text('\$500',
                                style: GoogleFonts.poppins(fontSize: 14, color: AppColors.grey)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            activeTrackColor: theme.primary,
                            inactiveTrackColor: const Color(0xFFE0E0E0),
                            thumbColor: theme.primary,
                            trackHeight: 4,
                            rangeThumbShape: const RoundRangeSliderThumbShape(
                              enabledThumbRadius: 8,
                            ),
                            overlayShape: SliderComponentShape.noOverlay, // touch করলে বড় halo effect বন্ধ করতে (optional)
                          ),
                          child: RangeSlider(
                            values: c.priceRange,
                            min: 0,
                            max: 500,
                            onChanged: c.setPriceRange,
                          ),
                        ),
                      ])),
                      const SizedBox(height: 16),

                      _sectionTitle('Type of Rental'),
                      const SizedBox(height: 12),
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _checkGridItemSingle('Bareboat', c.filterBareboat),
                          ),
                          _checkGridItemSingle('With captain', c.filterWithCaptain),
                        ],
                      ),
                      const SizedBox(height: 16),

                      _sectionTitle('Type of Boat'),
                      const SizedBox(height: 12),
                      _checkGrid(HomeController.boatTypes, c.filterBoatTypes),
                      const SizedBox(height: 16),

                      _sectionTitle('Type of Activity'),
                      const SizedBox(height: 12),
                      _checkGrid(HomeController.activities, c.filterActivities),
                      const SizedBox(height: 24),

                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 52,
                              child: OutlinedButton(
                                onPressed: c.clearFilter,
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: const Color(0xFFF0F0F0),
                                  side: BorderSide.none,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16)),
                                ),
                                child: Text('Clear all',
                                    style: GoogleFonts.poppins(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.black)),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: SizedBox(
                              height: 52,
                              child: ElevatedButton(
                                onPressed: c.applyFilter,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: theme.primary,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16)),
                                ),
                                child: Text('Apply Filter',
                                    style: GoogleFonts.poppins(
                                        fontSize: 16, fontWeight: FontWeight.w500)),
                              ),
                            ),
                          ),
                        ],
                      ),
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

  // ───── Single boolean checkbox item — Type of Rental এর জন্য, একই ডিজাইন ─────
  Widget _checkGridItemSingle(String label, RxBool value) {
    return Obx(() {
      final selected = value.value;
      return GestureDetector(
        onTap: () => value.value = !selected,
        behavior: HitTestBehavior.opaque,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 22,
              height: 22,
              margin: const EdgeInsets.only(top: 1),
              decoration: BoxDecoration(
                color: selected ? theme.primary : Colors.white,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  color: selected ? theme.primary : const Color(0xFFA5A5A5),
                  width: 1.5,
                ),
              ),
              child: selected
                  ? const Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(label,
                  style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textColor)),
            ),
          ],
        ),
      );
    });
  }

  // ───── Two-column checkbox grid — Type of Boat / Type of Activity ─────
  Widget _checkGrid(List<String> items, RxSet<String> selectedSet) {
    return Column(
      children: [
        for (int i = 0; i < items.length; i += 2)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _checkGridItem(items[i], selectedSet)),
                const SizedBox(width: 10),
                Expanded(
                  child: i + 1 < items.length
                      ? _checkGridItem(items[i + 1], selectedSet)
                      : const SizedBox(),
                ),
              ],
            ),
          ),
      ],
    );
  }

// ───── Single checkbox item — SmartSuggestionsWizardScreen এর checkbox এর সাথে pixel-same ─────
  Widget _checkGridItem(String label, RxSet<String> selectedSet) {
    return Obx(() {
      final selected = selectedSet.contains(label);
      return GestureDetector(
        onTap: () => selected ? selectedSet.remove(label) : selectedSet.add(label),
        behavior: HitTestBehavior.opaque,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 22,
              height: 22,
              margin: const EdgeInsets.only(top: 1),
              decoration: BoxDecoration(
                color: selected ? theme.primary : Colors.white,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  color: selected ? theme.primary : const Color(0xFFA5A5A5),
                  width: 1.5,
                ),
              ),
              child: selected
                  ? const Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(label,
                style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textColor)),
            ),
          ],
        ),
      );
    });
  }

  Widget _sectionTitle(String t) => Text(t,
      style: GoogleFonts.poppins(
          fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black));
}