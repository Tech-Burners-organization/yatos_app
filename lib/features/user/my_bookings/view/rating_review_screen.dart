import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/user/my_bookings/model/user_booking.dart';
import 'package:yatos/services/app_theme_service.dart';

class RatingReviewScreen extends StatefulWidget {
  final UserBooking booking;
  final VoidCallback onSubmitted;

  const RatingReviewScreen({
    super.key,
    required this.booking,
    required this.onSubmitted,
  });

  @override
  State<RatingReviewScreen> createState() => _RatingReviewScreenState();
}

// step 0 = rating + tags, step 1 = comment box, step 2 = success
enum _RRStep { rating, comment, success }

class _RatingReviewScreenState extends State<RatingReviewScreen> {
  final theme = Get.find<AppThemeService>();

  _RRStep _step = _RRStep.rating;

  double _rating = 0;
  final _reviewCtrl = TextEditingController();
  Timer? _successTimer;

  // like/dislike গুলো
  final _tags = [
    'Exceeded expectations',
    'Smooth and hassle-free booking',
    'Everything was well organised',
    'Quick to respond',
    'No confusion at all – everything clear',
  ];
  final _tagState = <String, bool?>{}; // true = like, false = dislike, null = neutral

  @override
  void dispose() {
    _reviewCtrl.dispose();
    _successTimer?.cancel();
    super.dispose();
  }

  void _onTagTap(String tag, bool isLike) {
    setState(() {
      if (_tagState[tag] == isLike) {
        _tagState[tag] = null; // toggle off
      } else {
        _tagState[tag] = isLike;
      }
    });
  }

  // Step 1 → Step 2 (rating থেকে comment box এ)
  void _goToComment() {
    if (_rating == 0) {
      Get.snackbar('Rating required', 'Please select a star rating.');
      return;
    }
    setState(() => _step = _RRStep.comment);
  }

  // Step 2 → Success (comment থেকে submit)
  void _submitReview() {
    setState(() => _step = _RRStep.success);

    // success screen কিছুক্ষণ দেখিয়ে My Booking এ ফেরত পাঠাবে
    _successTimer = Timer(const Duration(seconds: 3), () {
      widget.onSubmitted();
      // Booking Details + Rating Review দুইটা screen বন্ধ করে
      // সরাসরি My Booking list এ ফেরত
      Get.close(2);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_step == _RRStep.success) {
      return _successState();
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text('Rating & Review',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.dark)),
        actions: [
          IconButton(
            icon: const Icon(Icons.close, color: AppColors.dark),
            onPressed: () => Get.back(),
          ),
        ],
      ),
      body: SafeArea(
        child: _step == _RRStep.rating ? _ratingForm() : _commentForm(),
      ),
      // ── button এখন সবসময় স্ক্রিনের নিচে fixed, step অনুযায়ী বদলায় ──
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: SizedBox(
            height: 52,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _step == _RRStep.rating ? _goToComment : _submitReview,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                  _step == _RRStep.rating ? 'Continue' : 'Submit Review',
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w500)),
            ),
          ),
        ),
      ),
    );
  }

  // ───── Owner avatar + name (দুই ধাপেই দেখাবে) ─────
  Widget _ownerHeader() {
    return Column(
      children: [
        CircleAvatar(
          radius: 36,
          backgroundColor: const Color(0xFFE6E6E6),
          backgroundImage: AssetImage(widget.booking.ownerImage),
          onBackgroundImageError: (_, __) {},
        ),
        const SizedBox(height: 10),
        Text(widget.booking.ownerName,
            style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: AppColors.black)),
        const SizedBox(height: 4),
        Text(
          'Your valuable feedback will be displayed on the boat owner\'s profile',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
              fontSize: 14, color: const Color(0xFF36353D), height: 1.4),
        ),
      ],
    );
  }

  // ───── Step 1: Rating + like/dislike tags ─────
  Widget _ratingForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _ownerHeader(),
          const SizedBox(height: 20),

          // Star rating
          Text('Was your experience everything you hoped for?',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black)),
          const SizedBox(height: 18),

          // Rating display
          Text(
            _rating == 0 ? '0.0' : _rating.toStringAsFixed(1),
            style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: AppColors.black),
          ),
          const SizedBox(height: 14),

          // Stars
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (i) {
              return GestureDetector(
                onTap: () => setState(() => _rating = i + 1.0),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(
                    i < _rating ? Icons.star_outlined : Icons.star,
                    color: i < _rating
                        ? const Color(0xFFFFBA19)
                        : const Color(0xFFE5E5E5),
                    size: 36,
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 24),

          // Like/Dislike tags
          Align(
            alignment: Alignment.centerLeft,
            child: Text('What did you like specifically?',
                style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black)),
          ),
          const SizedBox(height: 12),

          ..._tags.asMap().entries.expand((entry) => [
            _tagRow(entry.value),
            if (entry.key != _tags.length - 1)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: const Divider(height: 1, color: Color(0xFFE6E6E6)),
              ),
          ]),
        ],
      ),
    );
  }

  // ───── Step 2: Comment box ─────
  Widget _commentForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _ownerHeader(),
          const SizedBox(height: 24),

          Text("We'd love to hear more about your trip!",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black)),
          const SizedBox(height: 32),

          TextField(
            controller: _reviewCtrl,
            minLines: 8,
            maxLines: null,
            textAlignVertical: TextAlignVertical.top,
            style: GoogleFonts.poppins(fontSize: 14, color: AppColors.black),
            decoration: InputDecoration(
              hintText: 'Write a few words about your experience...',
              hintStyle: GoogleFonts.poppins(fontSize: 14, color: AppColors.textColor2),
              contentPadding: const EdgeInsets.all(14),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: theme.primary),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tagRow(String tag) {
    final state = _tagState[tag];
    return Row(
      children: [
        Expanded(
          child: Text(tag,
              style: GoogleFonts.poppins(
                  fontSize: 14, color: AppColors.black)),
        ),
        // Like
        GestureDetector(
          onTap: () => _onTagTap(tag, true),
          child: Icon(
            state == true ? Icons.thumb_up_alt : Icons.thumb_up_alt_outlined,
            size: 20,
            color: state == true ? theme.primary : const Color(0xFFCCCCCC),
          ),
        ),
        const SizedBox(width: 12),
        // Dislike
        GestureDetector(
          onTap: () => _onTagTap(tag, false),
          child: Icon(
            state == false ? Icons.thumb_down_alt : Icons.thumb_down_alt_outlined,
            size: 20,
            color: state == false ? theme.primary : const Color(0xFFCCCCCC),
          ),
        ),
      ],
    );
  }

  // ───── Step 3: Success (AccountSetupCompleteScreen এর মতো) ─────
  // কিছুক্ষণ পর নিজে থেকেই My Booking এ চলে যাবে
  Widget _successState() {
    return Scaffold(
      backgroundColor: const Color(0xFF9E96F9),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(ImagesLink.successWhite,
                  width: 100,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.check_circle,
                    size: 90,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),

                Text(
                  'Thank You for Your Review!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),

                Text(
                  'Your feedback helps us keep the waves smooth and the experiences unforgettable.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    height: 1.5,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}