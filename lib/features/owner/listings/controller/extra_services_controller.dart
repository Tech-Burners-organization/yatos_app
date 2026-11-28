import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/owner/listings/model/listing_model.dart';
import 'package:yatos/services/app_theme_service.dart';

// একটা extra service
class ExtraService {
  final String name;
  final bool custom; // নিজে যোগ করা কিনা
  final selected = false.obs;
  final price = ''.obs;
  final notes = ''.obs;
  ExtraService(this.name, {this.custom = false});
}

class ExtraServicesController extends GetxController {
  final Listing listing;
  ExtraServicesController(this.listing);

  // ছবি অনুযায়ী ডিফল্ট service
  static const _defaults = [
    'Concierge Service',
    'Private Chef/Catering',
    'DJ/Live Entertainment',
    'Beverage/Bar Package',
    'Water Toy (e.g., Jet Ski, Paddle Board)',
    'Decorations (Romantic, Party themes)',
    'Photography/Videography Service',
  ];

  final services = <ExtraService>[].obs;

  @override
  void onInit() {
    super.onInit();
    for (final n in _defaults) {
      services.add(ExtraService(n));
    }
    // আগে সেভ করা থাকলে ফিরিয়ে আনি
    for (final saved in listing.extraServices) {
      final name = saved['name'] ?? '';
      ExtraService? match;
      for (final s in services) {
        if (s.name == name) {
          match = s;
          break;
        }
      }
      if (match == null) {
        // custom — তালিকায় ছিল না
        match = ExtraService(name, custom: true);
        services.add(match);
      }
      match.selected.value = true;
      match.price.value = saved['price'] ?? '';
      match.notes.value = saved['notes'] ?? '';
    }
  }

  // চেকবক্সে চাপ — অন থাকলে অফ, নাহলে sheet খুলে দাম সেট
  void onCheckTap(ExtraService s) {
    if (s.selected.value) {
      s.selected.value = false;
    } else {
      openSheet(s);
    }
  }

  // দাম দেখানোর জন্য
  String priceLabel(ExtraService s) {
    final p = s.price.value.trim();
    if (p.isEmpty) return '';
    return p.startsWith('\$') ? p : '\$$p';
  }

  // ───── sheet: existing হলে edit, null হলে নতুন service ─────
  void openSheet(ExtraService? existing) {
    final theme = Get.find<AppThemeService>();
    final isNew = existing == null;

    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final priceCtrl = TextEditingController(text: existing?.price.value ?? '');
    final notesCtrl = TextEditingController(text: existing?.notes.value ?? '');

    Get.bottomSheet(
      Builder(builder: (ctx) {
        final keyboard = MediaQuery.of(ctx).viewInsets.bottom;
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          // পুরো জিনিস একটাই scroll এর ভেতরে — তাই কখনো overflow হবে না
          child: SingleChildScrollView(
            // কীবোর্ডের সমান ফাঁকা scroll এর নিচে — sheet নিচেই আটকে থাকবে
            padding: EdgeInsets.fromLTRB(20, 20, 20, 24 + keyboard),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(isNew ? 'Add Service' : existing.name,
                          style: GoogleFonts.poppins(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              color: AppColors.black)),
                    ),
                    const SizedBox(width: 12),
                    GestureDetector(
                      onTap: () => Get.back(),
                      child:
                      const Icon(Icons.close, color: AppColors.dark),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // নতুন হলে নাম
                if (isNew) ...[
                  TextField(
                    controller: nameCtrl,
                    decoration: _dec('Service name'),
                  ),
                  const SizedBox(height: 16),
                ],

                // দাম
                TextField(
                  controller: priceCtrl,
                  keyboardType: TextInputType.number,
                  decoration: _dec('Per rental price'),
                ),
                const SizedBox(height: 18),

                Text('Optional Notes field',
                    style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black)),
                const SizedBox(height: 10),
                TextField(
                  controller: notesCtrl,
                  maxLines: 5,
                  decoration: _dec("What's included in this service?"),
                ),
                const SizedBox(height: 20),

                SizedBox(
                  height: 52,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (isNew) {
                        final name = nameCtrl.text.trim();
                        if (name.isEmpty) {
                          Get.snackbar(
                              'Name', 'Please enter service name.');
                          return;
                        }
                        final s = ExtraService(name, custom: true);
                        s.selected.value = true;
                        s.price.value = priceCtrl.text.trim();
                        s.notes.value = notesCtrl.text.trim();
                        services.add(s);
                      } else {
                        existing.selected.value = true;
                        existing.price.value = priceCtrl.text.trim();
                        existing.notes.value = notesCtrl.text.trim();
                      }
                      Get.back();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text('Save',
                        style: GoogleFonts.poppins(
                            fontSize: 16, fontWeight: FontWeight.w500)),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
      isScrollControlled: true,
    );
  }

  InputDecoration _dec(String label) {
    return InputDecoration(
      labelText: label,
      floatingLabelBehavior: FloatingLabelBehavior.auto,
      labelStyle: const TextStyle(color: AppColors.grey),
      floatingLabelStyle: const TextStyle(color: AppColors.grey),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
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
    );
  }

  void onSave() {
    final list = services
        .where((s) => s.selected.value)
        .map((s) => {
      'name': s.name,
      'price': s.price.value,
      'notes': s.notes.value,
      'custom': s.custom ? '1' : '0',
    })
        .toList();
    listing.extraServices = list;
    listing.extraServicesDone.value = true;
    Get.back();
  }
}