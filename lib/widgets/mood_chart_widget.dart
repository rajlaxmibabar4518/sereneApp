import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../utils/providers.dart';

class MoodChartWidget extends StatelessWidget {
  final List<ChartData> data;

  const MoodChartWidget({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return const SizedBox(height: 140);
    }

    final maxVal =
    data.fold<double>(1, (m, d) => d.value > m ? d.value : m);

    return SizedBox(
      height: 140, // 🔥 FIX: increased height
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: data.map((d) {
          final item = d;

          final pct = maxVal > 0 ? item.value / maxVal : 0.0;
          final isToday = item == data.last;

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (item.hasData)
                    Text(
                      item.value.round().toString(),
                      style: TextStyle(
                        fontSize: 9,
                        color: isToday
                            ? AppTheme.rose
                            : AppTheme.textLight,
                      ),
                    ),

                  const SizedBox(height: 2), // 🔥 reduced spacing

                  // 🔥 BAR
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    height: 80 * pct + 6, // 🔥 smoother + more space
                    decoration: BoxDecoration(
                      color: item.hasData
                          ? (isToday
                          ? AppTheme.rose
                          : AppTheme.lavMid)
                          : AppTheme.border,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),

                  const SizedBox(height: 4), // 🔥 reduced

                  // 🔥 DAY LABEL
                  Text(
                    item.day,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight:
                      isToday ? FontWeight.w600 : FontWeight.w400,
                      color: isToday
                          ? AppTheme.rose
                          : AppTheme.textLight,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}