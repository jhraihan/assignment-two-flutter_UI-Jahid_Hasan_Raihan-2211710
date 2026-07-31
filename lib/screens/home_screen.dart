import 'package:flutter/material.dart';
import 'package:assignment_2/screens/cards_screen.dart';
import 'package:assignment_2/screens/profile_screen.dart';
import 'package:assignment_2/screens/reports_screen.dart';
import 'package:assignment_2/widgets/custom_card.dart';
import '../widgets/action_card.dart';
import '../widgets/my_appbar.dart';
import '../widgets/transaction_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Widget _buildHomeView() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const BalanceCard(),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: const [
                  Expanded(
                    child: ActionCard(
                      icon: Icons.compare_arrows_rounded,
                      title: "Transfer",
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: ActionCard(
                      icon: Icons.receipt_long_rounded,
                      title: "Pay Bills",
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: ActionCard(
                      icon: Icons.link_rounded,
                      title: "Invest",
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                const Text(
                  "Recent Transactions",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff1F2937),
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    "View All",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff5B5CEB),
                    ),
                  ),
                ),
              ],
            ),
            Column(
              children: const [
                TransactionCard(
                  icon: Icons.movie_outlined,
                  title: "Netflix Subscription",
                  subtitle: "Entertainment • Today",
                  amount: "\$19.99",
                ),
                SizedBox(height: 16),
                TransactionCard(
                  icon: Icons.coffee_outlined,
                  title: "Coffee Shop",
                  subtitle: "Food & Drink • Today",
                  amount: "\$4.50",
                ),
                SizedBox(height: 16),
                TransactionCard(
                  icon: Icons.coffee_outlined,
                  title: "Coffee Shop",
                  subtitle: "Food & Drink • Today",
                  amount: "\$4.50",
                ),
                SizedBox(height: 16),
                TransactionCard(
                  icon: Icons.coffee_outlined,
                  title: "Coffee Shop",
                  subtitle: "Food & Drink • Today",
                  amount: "\$4.50",
                ),
                SizedBox(height: 16),
                TransactionCard(
                  icon: Icons.attach_money,
                  title: "Salary Deposit",
                  subtitle: "Income • Yesterday",
                  amount: "+\$3500.00",
                  income: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      _buildHomeView(),
      const ReportsScreen(),
      const CardsScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(90),
        child: MyAppBar(),
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF5B5CEB),
        unselectedItemColor: const Color(0xFF9CA3AF),
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.insert_chart_outlined_rounded),
            activeIcon: Icon(Icons.insert_chart_rounded),
            label: "Reports",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.credit_card_outlined),
            activeIcon: Icon(Icons.credit_card_rounded),
            label: "Cards",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person_rounded),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}