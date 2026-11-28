import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/user/home_screen/controller/home_controller.dart';
import 'package:yatos/features/user/home_screen/view/home_screen.dart';
import 'package:yatos/services/app_theme_service.dart';

// ═══════════════════════════════════════════════════
// 1. SmartSuggestionCard — Home screen category card
// ═══════════════════════════════════════════════════
class SmartSuggestionCard extends StatelessWidget {
  final String title;
  final String image;
  final VoidCallback? onTap;

  const SmartSuggestionCard({
    super.key,
    required this.title,
    required this.image,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        height: 196,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                image,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFF1A1F3C),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                    colors: [
                      Colors.black.withOpacity(0.55),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 14,
                left: 14,
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════
// 2. SmartSuggestionsWizardScreen — 3 step wizard
// ═══════════════════════════════════════════════════

const _experienceOptions = [
  ('Family / Friends Gathering',
  'A cozy setup for bonding, meals & fun on board'),
  ('Business Meeting',
  'A quiet and professional setting to network or  close deals in private'),
  ('Party in Style', 'For nightlife vibes – music, lights & cocktails'),
  ('Special Occasions', 'Celebrate weddings, anniversaries, or promos'),
  ('Self-Serve / Self-Captain',
  'Take the helm with your license — true freedom\nFishing available'),
  ('Excursions', 'Adventure add-ons: Scuba diving, Snorkelling'),
];

class SmartSuggestionsWizardScreen extends StatelessWidget {
  const SmartSuggestionsWizardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.dark),
          onPressed: () {
            switch (c.suggestionStep.value) {
              case SuggestionStep.location:
                c.suggestionStep.value = SuggestionStep.experience;
                break;
              case SuggestionStep.people:
                c.suggestionStep.value = SuggestionStep.location;
                break;
              case SuggestionStep.experience:
                Get.back();
                break;
            }
          },
        ),
        title: Obx(() => Text(
          _stepTitle(c.suggestionStep.value),
          style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.dark),
        )),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              // ── এই Obx টা experiences/country/city/marina/people —
              // যেকোনোটার value বদলালেই rebuild হবে, tick live update হবে ──
              Obx(() => _stepIndicator(
                theme,
                doneStep: _completedSteps(c),
                navStep: c.suggestionStep.value.index,
              )),
              const SizedBox(height: 24),
              Obx(() {
                switch (c.suggestionStep.value) {
                  case SuggestionStep.experience:
                    return _experienceStep(theme, c);
                  case SuggestionStep.location:
                    return _locationStep(theme, c, context);
                  case SuggestionStep.people:
                    return _peopleStep(theme, c, context);
                }
              }),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      // ── button সবসময় নিচে fixed ──
      bottomNavigationBar: SafeArea(
        top: false,
        child: Obx(() {
          final isFirstStep =
              c.suggestionStep.value == SuggestionStep.experience;
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: isFirstStep
                  ? const Border(
                top: BorderSide(color: Color(0xFFF0F0F0), width: 1),
              )
                  : null,
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: _bottomBar(theme, c, showSkipGuided: isFirstStep),
            ),
          );
        }),
      ),
    );
  }

  String _stepTitle(SuggestionStep step) {
    switch (step) {
      case SuggestionStep.experience:
        return 'Your Experience';
      case SuggestionStep.location:
        return 'Location Preferences';
      case SuggestionStep.people:
        return 'How Many People';
    }
  }

  // ───── কোন কোন step এর data আসলেই fill করা আছে (live) ─────
  // step1 = কমপক্ষে ১টা experience checkbox select করা থাকলে → tick
  // step2 = country + city + marina — তিনটাই দেওয়া থাকলে → tick
  // step3 = আপনি আসলেই step3 এ আছেন এবং মানুষ সংখ্যা valid হলে → tick
  //         (step2 এ থাকা অবস্থায় কখনোই step3 এর tick আসবে না)
  int _completedSteps(HomeController c) {
    int done = 0;
    if (c.isStep1Done) {
      done = 1;
    }
    if (done == 1 && c.isStep2Done) {
      done = 2;
    }
    if (done == 2 &&
        c.suggestionStep.value == SuggestionStep.people &&
        c.isStep3Done) {
      done = 3;
    }
    return done;
  }

  // ───── Step indicator — AddBoatScreen এর pixel-same structure ─────
  // doneStep → circle এর tick/fill (live data অনুযায়ী)
  // navStep  → line এর color (কোন step এ আছেন সেই অনুযায়ী path highlight)
  Widget _stepIndicator(AppThemeService theme,
      {required int doneStep, required int navStep}) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Row(
            children: [
              _stepCircle(theme, 1, doneStep),
              _stepLine(theme, 1, navStep),
              _stepCircle(theme, 2, doneStep),
              _stepLine(theme, 2, navStep),
              _stepCircle(theme, 3, doneStep),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(child: _stepLabel('Your\nExperience')),
            Expanded(child: _stepLabel('Location\nPreferences')),
            Expanded(child: _stepLabel('How Many\nPeople')),
          ],
        ),
      ],
    );
  }

  Widget _stepLabel(String text) => Text(text,
      textAlign: TextAlign.center,
      style: GoogleFonts.poppins(fontSize: 11, color: AppColors.grey));

  // circle: data complete (doneStep) হলেই tick + primary fill
  Widget _stepCircle(AppThemeService theme, int step, int doneStep) {
    final isDone = step <= doneStep; // রিয়েল-টাইম ডেটা চেক

    return Container(
      width: 25,
      height: 25,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isDone ? theme.primary : Colors.white, // ডেটা থাকলে প্রাইমারি কালার (টিক হবে)
        border: isDone
            ? null
            : Border.all(color: const Color(0xFFE5E5E5), width: 1),
      ),
      alignment: Alignment.center,
      child: isDone
          ? const Icon(Icons.check, color: Colors.white, size: 14) // টিক আইকন
          : Text('$step',
          style: GoogleFonts.poppins(fontSize: 12, color: AppColors.grey)),
    );
  }

  // line: navStep অনুযায়ী (কোন step এ আছেন সেই path পর্যন্ত highlight)
  Widget _stepLine(AppThemeService theme, int leftStep, int navStep) {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 6),
        color: leftStep <= navStep ? theme.primary : const Color(0xFFE5E5E5),
      ),
    );
  }

  // ───── Validation (Continue button এর জন্য) ─────
  bool _isStep2Valid(HomeController c) =>
      c.selectedCountry.value.isNotEmpty &&
          c.selectedCity.value.isNotEmpty &&
          c.marinaName.value.trim().isNotEmpty;

  bool _isStep3Valid(HomeController c) => c.maxPeople.value > 0;

  void _onContinue(HomeController c) {
    switch (c.suggestionStep.value) {
      case SuggestionStep.experience:
        c.nextStep();
        break;

      case SuggestionStep.location:
        if (_isStep2Valid(c)) {
          c.nextStep();
        } else {
          Get.snackbar(
            'Incomplete',
            'Please select country, city and enter a marina name to continue.',
            snackPosition: SnackPosition.BOTTOM,
          );
        }
        break;

      case SuggestionStep.people:
        if (_isStep3Valid(c)) {
          c.nextStep();
        } else {
          Get.snackbar(
            'Incomplete',
            'Please select at least 1 person to continue.',
            snackPosition: SnackPosition.BOTTOM,
          );
        }
        break;
    }
  }

  // ── Step 1: Experience ──
  Widget _experienceStep(AppThemeService theme, HomeController c) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('What experience are you looking for?',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.black)),
        const SizedBox(height: 16),
        ..._experienceOptions.map((opt) {
          final title = opt.$1;
          final desc = opt.$2;
          return Obx(() {
            final selected = c.experiences.contains(title);
            return GestureDetector(
              onTap: () => c.toggleExperience(title),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 22,
                      height: 22,
                      margin: const EdgeInsets.only(top: 2),
                      decoration: BoxDecoration(
                        color: selected ? theme.primary : Colors.white,
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(
                          color: selected ? theme.primary : const Color(0xFFCCCCCC),
                          width: 1.5,
                        ),
                      ),
                      child: selected
                          ? const Icon(Icons.check, color: Colors.white, size: 14)
                          : null,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title,
                              style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.black)),
                          const SizedBox(height: 4),
                          ...desc.split('\n').map((line) => Padding(
                            padding: const EdgeInsets.only(bottom: 2),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('• ',
                                    style: GoogleFonts.poppins(
                                        fontSize: 14, color: AppColors.grey)),
                                Expanded(
                                  child: Text(line,
                                      style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: AppColors.grey,
                                          height: 1.4)),
                                ),
                              ],
                            ),
                          )),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          });
        }),
      ],
    );
  }

  // ── Step 2: Location ──
  Widget _locationStep(
      AppThemeService theme, HomeController c, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Where would you like that experience',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.black)),
        const SizedBox(height: 18),

        Obx(() => _dropdown(
          hint: 'Select Country',
          value: c.selectedCountry.value.isEmpty
              ? null
              : c.selectedCountry.value,
          items: HomeController.countryCities.keys.toList(),
          onChanged: (v) {
            c.selectedCountry.value = v ?? '';
            c.selectedCity.value = '';
          },
        )),
        const SizedBox(height: 16),

        Obx(() => _dropdown(
          hint: 'Select City',
          value: c.selectedCity.value.isEmpty ? null : c.selectedCity.value,
          items: c.citiesForCountry,
          onChanged: c.selectedCountry.value.isEmpty
              ? null
              : (v) => c.selectedCity.value = v ?? '',
        )),
        const SizedBox(height: 16),

        TextFormField(
          initialValue: c.marinaName.value,
          onChanged: (v) => c.marinaName.value = v,
          style: GoogleFonts.poppins(fontSize: 14, color: AppColors.black),
          decoration: InputDecoration(
            labelText: 'Enter Marina name',
            labelStyle: GoogleFonts.poppins(fontSize: 14, color: AppColors.grey),
            floatingLabelStyle: GoogleFonts.poppins(fontSize: 12, color: AppColors.grey),
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: theme.primary),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
            ),
          ),
        ),
      ],
    );
  }

  // ── Step 3: People ──
  Widget _peopleStep(
      AppThemeService theme, HomeController c, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('How many people are you?',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.black)),
        const SizedBox(height: 40),
        Obx(() => Column(
          children: [
            Text(
              '${c.minPeople.value.toInt()} - ${c.maxPeople.value.toInt()}',
              style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: theme.primary),
            ),
            const SizedBox(height: 12),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: theme.primary,
                inactiveTrackColor: const Color(0xFFE0E0E0),
                thumbColor: theme.primary,
                overlayColor: theme.primary.withOpacity(0.1),
              ),
              child: RangeSlider(
                values: RangeValues(c.minPeople.value, c.maxPeople.value),
                min: 0,
                max: 130,
                onChanged: (v) {
                  c.minPeople.value = v.start;
                  c.maxPeople.value = v.end;
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('0',
                    style: GoogleFonts.poppins(
                        fontSize: 14, color: AppColors.black)),
                Text('130',
                    style: GoogleFonts.poppins(
                        fontSize: 14, color: AppColors.black)),
              ],
            ),
          ],
        )),
      ],
    );
  }

  // ───── Dropdown — AddBoatScreen এর _dropdown এর সাথে pixel-same ─────
  Widget _dropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?>? onChanged,
  }) {
    return DropdownButtonFormField2<String>(
      value: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: hint,
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        labelStyle: GoogleFonts.poppins(fontSize: 14, color: AppColors.grey),
        floatingLabelStyle: GoogleFonts.poppins(fontSize: 12, color: AppColors.grey),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
        ),
      ),
      hint: Text(hint, style: const TextStyle(color: AppColors.grey)),
      iconStyleData: const IconStyleData(
        icon: Icon(Icons.keyboard_arrow_down, color: AppColors.black),
      ),
      dropdownStyleData: DropdownStyleData(
        maxHeight: 320,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE6E6E6)),
        ),
        offset: const Offset(0, -4),
      ),
      menuItemStyleData: const MenuItemStyleData(
        height: 50,
        padding: EdgeInsets.symmetric(horizontal: 16),
      ),
      selectedItemBuilder: (context) {
        return items.map((e) {
          return Container(
            alignment: Alignment.centerLeft,
            child: Text(
              e,
              style: GoogleFonts.poppins(fontSize: 14, color: AppColors.dark),
            ),
          );
        }).toList();
      },
      items: List.generate(items.length, (i) {
        final isLast = i == items.length - 1;
        return DropdownMenuItem<String>(
          value: items[i],
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              border: isLast
                  ? null
                  : const Border(
                bottom:
                BorderSide(color: Color(0xFFEEEEEE), width: 1),
              ),
            ),
            alignment: Alignment.centerLeft,
            child: Text(items[i], style: GoogleFonts.poppins(fontSize: 14)),
          ),
        );
      }),
      onChanged: onChanged,
    );
  }

  // ───── Bottom bar ─────
  // step1 (experience) এ: Skip Guided + Continue একই row এ
  // step2/step3 এ: শুধু Continue (full width), validation সহ
  Widget _bottomBar(AppThemeService theme, HomeController c,
      {bool showSkipGuided = false}) {
    if (showSkipGuided) {
      return Row(
        children: [
          GestureDetector(
            onTap: () async {
              c.skipSuggestions();
              Get.back();
              await Future.delayed(const Duration(milliseconds: 300));
              await Get.bottomSheet(
                FilterSheet(theme: theme, c: c),
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
              );
            },
            child: Text('Skip Guided',
                style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w500, color: Color(0xFF919191))),
          ),
          const Spacer(),
          SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: () => _onContinue(c),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
              child: Text('Continue',
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w500)),
            ),
          ),
        ],
      );
    }

    return SizedBox(
      height: 52,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => _onContinue(c),
        style: ElevatedButton.styleFrom(
          backgroundColor: theme.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
        ),
        child: Text('Continue',
            style: GoogleFonts.poppins(
                fontSize: 16, fontWeight: FontWeight.w500)),
      ),
    );
  }
}