import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/owner/profile/controller/my_reviews_controller.dart';
import 'package:yatos/features/owner/profile/model/my_review_model.dart';
import 'package:yatos/services/app_theme_service.dart';

class MyReviewsScreen extends StatelessWidget {
  const MyReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.put(MyReviewsController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.dark),
          onPressed: () => Get.back(),
        ),
        title: Text('Reviews',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.dark)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
          children: [
            // ───── Rating summary (laurel wreath + 5.0 + review count) ─────
            _ratingSummary(theme, c),
            const SizedBox(height: 20),

            // ───── ৫★ থেকে ১★ breakdown bar ─────
            _starBreakdown(theme, c),
            const SizedBox(height: 20),

            // ───── ৫টা badge ─────
            _badgeRow(theme, c),
            const Divider(height: 1, color: Color(0xFFEEEEEE)),
            const SizedBox(height: 16),

            // ───── Filter chip গুলো ─────
            Obx(() => SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (int i = 0; i < c.filters.length; i++) ...[
                    if (i != 0) const SizedBox(width: 8),
                    _filterChip(theme, c, c.filters[i]),
                  ],
                ],
              ),
            )),
            const SizedBox(height: 16),

            // ───── রিভিউ তালিকা ─────
            Obx(() => Column(
              children: [
                for (final r in c.reviews) ...[
                  _reviewTile(r),
                  const Divider(height: 28, color: Color(0xFFEEEEEE)),
                ],
              ],
            )),
          ],
        ),
      ),
    );
  }

  // ───── উপরের laurel wreath + rating summary ─────
  Widget _ratingSummary(AppThemeService theme, MyReviewsController c) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // বাম পাতার নকশা — আসল laurel wreath icon না পেলে এটা approximate
          Transform.flip(
            flipX: true,
            child: SvgPicture.asset(ImagesLink.icoIcon),
          ),
          const SizedBox(width: 6),
          Column(
            children: [
              Text(c.averageRating.toStringAsFixed(1),
                  style: GoogleFonts.poppins(
                      fontSize: 32,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black)),
              const SizedBox(height: 6),
              Text('(${c.totalReviews} Reviews)',
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black)),
            ],
          ),
          const SizedBox(width: 6),
          SvgPicture.asset(ImagesLink.icoIcon),
        ],
      ),
    );
  }

  // ───── ৫★ → ১★ breakdown progress bar ─────
  Widget _starBreakdown(AppThemeService theme, MyReviewsController c) {
    final maxCount = c.starCounts.reduce((a, b) => a > b ? a : b);
    return Column(
      children: List.generate(5, (i) {
        final stars = 5 - i;
        final count = c.starCounts[i];
        final ratio = maxCount == 0 ? 0.0 : count / maxCount;
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            children: [
              // ছোট star row
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  5,
                      (s) => Icon(
                    s < stars ? Icons.star : Icons.star_outlined,
                    size: 14,
                    color: s < stars
                        ? theme.primary
                        : const Color(0xFFDDDDDD),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: ratio,
                    minHeight: 6,
                    backgroundColor: const Color(0xFFEEEEEE),
                    valueColor: AlwaysStoppedAnimation(theme.primary),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                width: 28,
                child: Text('$count',
                    textAlign: TextAlign.end,
                    style: GoogleFonts.poppins(
                        fontSize: 14, color: AppColors.black)),
              ),
            ],
          ),
        );
      }),
    );
  }

  // ───── ৫টা badge (checkmark গোল আইকন + লেবেল) ─────
  Widget _badgeRow(AppThemeService theme, MyReviewsController c) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: c.badges.length,
        separatorBuilder: (_, __) => const SizedBox(width: 4),
        itemBuilder: (_, i) {
          return SizedBox(
            width: 68,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomPaint(
                  size: const Size(54, 54),
                  painter: _ArcBadgePainter(color: theme.primary),
                  child: SizedBox(
                    width: 48,
                    height: 48,
                    child: Center(
                      child: Icon(Icons.check, color: theme.primary, size: 20),
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  c.badges[i],
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ───── একটা রিভিউ সারি (avatar + নাম + star + সময় + মন্তব্য) ─────
  Widget _reviewTile(ReviewItem r) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(r.avatarUrl),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(r.name,
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: AppColors.black)),
                  Row(
                    children: [
                      Row(
                        children: List.generate(
                          5,
                              (s) => Icon(
                            s < r.rating ? Icons.star : Icons.star_border,
                            size: 12,
                            color: const Color(0xFFF9A825),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text('|', style: GoogleFonts.poppins(color: AppColors.grey)),
                      const SizedBox(width: 8),
                      Text(r.timeAgo,
                          style: GoogleFonts.poppins(
                              fontSize: 12, color: Color(0xFF919191))),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(r.comment,
            style: GoogleFonts.poppins(
                fontSize: 12, color: AppColors.black, height: 1.5)),
      ],
    );
  }

  Widget _filterChip(AppThemeService theme, MyReviewsController c, String label) {
    final isSelected = c.selectedFilter.value == label;
    return GestureDetector(
      onTap: () => c.onFilterTap(label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? theme.primary : Color(0xFFF0F0F0),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : AppColors.textColor,
          ),
        ),
      ),
    );
  }
}

class _ArcBadgePainter extends CustomPainter {
  final Color color;
  const _ArcBadgePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.8
      ..strokeCap = StrokeCap.round;

    final gapPaint = Paint()
      ..color = const Color(0xFFDDDDDD)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.8
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - 2;

    // ধূসর gap (উপরে ছোট অংশ)
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -1.75,  // -100 degree থেকে
      0.35,   // ছোট gap
      false,
      gapPaint,
    );

    // সোনালি arc (বাকি অংশ)
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -1.4,   // gap এর পর থেকে
      5.93,   // প্রায় পুরো circle
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}