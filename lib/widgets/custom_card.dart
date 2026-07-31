import 'package:flutter/material.dart';

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF5B5CEB), Color(0xFF4A3EE8)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  "Total Balance",
                  style: TextStyle(
                    color: Color(0xFFE4E6FF),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),

              Icon(
                Icons.account_balance_wallet_outlined,
                color: Colors.white,
                size: 30,
              ),
            ],
          ),

          const SizedBox(height: 20),

          RichText(
            text: const TextSpan(
              children: [
                TextSpan(
                  text: "\$8,945",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                TextSpan(
                  text: ".32",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFE4E6FF),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),
          Divider(color: Colors.white),

          const SizedBox(height: 18),
          Row(
            children: [
              RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: "Savings: ",
                      style: TextStyle(color: Color(0xFFE4E6FF), fontSize: 12),
                    ),
                    TextSpan(
                      text: "\$5,500",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              const Text(
                "Last 30 days:",
                style: TextStyle(color: Color(0xFFE4E6FF), fontSize: 12),
              ),

              const SizedBox(width: 6),

              const Text(
                "+\$300",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(width: 6),

              const Icon(Icons.arrow_forward, color: Colors.white, size: 16),
            ],
          ),
        ],
      ),
    );
  }
}