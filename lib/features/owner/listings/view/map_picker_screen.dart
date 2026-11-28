import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/owner/listings/controller/map_picker_controller.dart';
import 'package:yatos/services/app_theme_service.dart';

// বড় map screen — drag করে জায়গা বাছাই + search (suggestion সহ) + Confirm Address
class MapPickerScreen extends StatelessWidget {
  const MapPickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.find<MapPickerController>();

    return Scaffold(
      body: Stack(
        children: [
          // ───── পুরো screen জুড়ে map ─────
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: c.center.value,
              zoom: 14,
            ),
            onMapCreated: (m) => c.mapController = m,
            onCameraMove: c.onCameraMove,
            onCameraIdle: c.onCameraIdle,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
          ),

          // ───── মাঝখানে স্থির পিন (map সরে, পিন থাকে) ─────
          const Center(
            child: Padding(
              padding: EdgeInsets.only(bottom: 44),
              child: Icon(Icons.location_on,
                  color: Color(0xFFEA4335), size: 46),
            ),
          ),

          // ───── উপরে: back + search box + suggestion list ─────
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Column(
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: Container(
                          width: 46,
                          height: 46,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.arrow_back,
                              color: AppColors.dark),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          height: 48,
                          padding:
                          const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.search,
                                  color: AppColors.grey),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextField(
                                  controller: c.searchCtrl,
                                  textInputAction: TextInputAction.search,
                                  onChanged: c.onSearchChanged,
                                  onSubmitted: (_) => c.search(),
                                  decoration: const InputDecoration(
                                    hintText: 'Search location',
                                    border: InputBorder.none,
                                    isCollapsed: true,
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  c.searchCtrl.clear();
                                  c.onSearchChanged('');
                                },
                                child: const Icon(Icons.close,
                                    color: AppColors.grey, size: 20),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  // ───── suggestion list ─────
                  Obx(() => c.predictions.isEmpty
                      ? const SizedBox.shrink()
                      : Container(
                    margin: const EdgeInsets.only(top: 8),
                    padding:
                    const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: c.predictions
                          .map((p) => _suggestionTile(p, c))
                          .toList(),
                    ),
                  )),
                ],
              ),
            ),
          ),

          // ───── নিচে: Confirm Address sheet ─────
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Confirm Address',
                            style: GoogleFonts.poppins(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: AppColors.dark)),
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: const Icon(Icons.close, color: AppColors.dark),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // ঠিকানা box — map সরালে live বদলায়
                    Obx(() => Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border:
                        Border.all(color: const Color(0xFFE6E6E6)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Address',
                              style: GoogleFonts.poppins(
                                  fontSize: 12, color: AppColors.grey)),
                          const SizedBox(height: 4),
                          Text(
                            c.loading.value
                                ? 'Finding address...'
                                : (c.address.value.isEmpty
                                ? '—'
                                : c.address.value),
                            style: GoogleFonts.poppins(
                                fontSize: 15, color: AppColors.dark),
                          ),
                        ],
                      ),
                    )),
                    const SizedBox(height: 16),

                    SizedBox(
                      height: 52,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: c.confirm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text('Add Address',
                            style: GoogleFonts.poppins(
                                fontSize: 16, fontWeight: FontWeight.w500)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ───── একটা suggestion সারি (পিন + মোটা/হালকা লেখা) ─────
  Widget _suggestionTile(PlacePrediction p, MapPickerController c) {
    return GestureDetector(
      onTap: () => c.selectPrediction(p),
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFEDE9FE),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.location_on,
                  color: Color(0xFF7C5CFC), size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text.rich(
                TextSpan(children: [
                  TextSpan(
                    text: p.mainText,
                    style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.dark),
                  ),
                  if (p.secondaryText.isNotEmpty)
                    TextSpan(
                      text: ' ${p.secondaryText}',
                      style: GoogleFonts.poppins(
                          fontSize: 15, color: AppColors.grey),
                    ),
                ]),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}