import 'package:flutter/material.dart';
import '../widgets/spending_item.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Monthly Spending Report",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 16),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Total Expenses (Last 30 days)",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "-\$1270.00",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFEF4444),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: const [
                      Icon(
                        Icons.arrow_upward_rounded,
                        size: 14,
                        color: Color(0xFFEF4444),
                      ),
                      SizedBox(width: 4),
                      Text(
                        "Up 12% from last month",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFFEF4444),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              "Spending Breakdown",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),

            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: const [
                  SpendingItem(
                    category: "Food & Drink",
                    amount: "\$450.00 (35%)",
                    percentage: 0.35,
                    barColor: Color(0xFFEF4444),
                  ),
                  SizedBox(height: 18),
                  SpendingItem(
                    category: "Shopping",
                    amount: "\$320.00 (25%)",
                    percentage: 0.25,
                    barColor: Color(0xFF5B5CEB),
                  ),
                  SizedBox(height: 18),
                  SpendingItem(
                    category: "Housing",
                    amount: "\$280.00 (22%)",
                    percentage: 0.22,
                    barColor: Color(0xFFF59E0B),
                  ),
                  SizedBox(height: 18),
                  SpendingItem(
                    category: "Transport",
                    amount: "\$150.00 (12%)",
                    percentage: 0.12,
                    barColor: Color(0xFF10B981),
                  ),
                  SizedBox(height: 18),
                  SpendingItem(
                    category: "Other",
                    amount: "\$70.00 (6%)",
                    percentage: 0.06,
                    barColor: Color(0xFF9CA3AF),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}