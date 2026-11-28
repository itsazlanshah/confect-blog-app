import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:confect_app/core/theme/app_display_settings.dart';

class DisplaySettingsSheet extends StatefulWidget {
  const DisplaySettingsSheet({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.4),
      isScrollControlled: true,
      builder: (_) => const DisplaySettingsSheet(),
    );
  }

  @override
  State<DisplaySettingsSheet> createState() => _DisplaySettingsSheetState();
}

class _DisplaySettingsSheetState extends State<DisplaySettingsSheet> {
  late double _brightness;
  late bool _nightLightEnabled;

  @override
  void initState() {
    super.initState();
    _brightness = AppDisplaySettings.brightness;
    _nightLightEnabled = AppDisplaySettings.isNightLightEnabled;
  }

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: const Color(0xFF0C0C0E),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Display Settings',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        const Icon(
                          Icons.wb_sunny_outlined,
                          color: Color(0xFF9E9E9E),
                          size: 20,
                        ),
                        Expanded(
                          child: Slider(
                            value: _brightness,
                            activeColor: const Color(0xFF2979FF),
                            inactiveColor: const Color(0xFF36363A),
                            onChanged: (value) {
                              AppDisplaySettings.setBrightness(value);
                              setState(() => _brightness = value);
                            },
                          ),
                        ),
                        const Icon(
                          Icons.wb_sunny,
                          color: Colors.white,
                          size: 20,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Night Light',
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ),
                        CupertinoSwitch(
                          value: _nightLightEnabled,
                          activeTrackColor: const Color(0xFF22C55E),
                          onChanged: (value) {
                            AppDisplaySettings.setNightLight(value);
                            setState(() => _nightLightEnabled = value);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(
                    backgroundColor: const Color(0xFF0C0C0E),
                    foregroundColor: const Color(0xFF2979FF),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Done',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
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
