import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/values_manager.dart';
import 'package:flutter_app/features/profile/provider/profile_provider.dart';
import 'package:provider/provider.dart';

class ProfileIndicator extends StatelessWidget {
  const ProfileIndicator({super.key});

  static const double _circleSize = 24;
  static const double _trackHeight = 5;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();

    return Center(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double width = constraints.maxWidth * 0.5;
          return SizedBox(
            height: AppSize.s65,
            width: width,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // ===== Background track =====
                Positioned(
                  left: _circleSize / 2,
                  right: _circleSize / 2,
                  child: Container(
                    height: _trackHeight,
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(226, 232, 240, 1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),

                // ===== Active progress =====
                Positioned(
                  left: _circleSize / 2,
                  right: _circleSize / 2,
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: provider.progress == 0
                        ? 0.05
                        : provider.progress,
                    child: Container(
                      height: _trackHeight,
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(30, 64, 175, 1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),

                // ===== Step circles =====
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(provider.totalSteps, (index) {
                    final step = index + 1;
                    final isActive = step == provider.currentStep;
                    final isCompleted = step < provider.currentStep;

                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: _circleSize,
                      height: _circleSize,
                      decoration: BoxDecoration(
                        color: isActive
                            ? const Color.fromRGBO(30, 64, 175, 1)
                            : Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isCompleted || isActive
                              ? const Color.fromRGBO(30, 64, 175, 1)
                              : const Color.fromRGBO(203, 213, 225, 1),
                          width: 2,
                        ),
                        boxShadow: isActive
                            ? [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.25),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : [],
                      ),
                    );
                  }),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
