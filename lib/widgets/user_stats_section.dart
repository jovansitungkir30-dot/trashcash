import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserStatsSection extends StatefulWidget {
  const UserStatsSection({Key? key}) : super(key: key);

  @override
  State<UserStatsSection> createState() => _UserStatsSectionState();
}

class _UserStatsSectionState extends State<UserStatsSection> {
  int transactions = 0;
  int totalEarnings = 0;
  double rating = 0.0;

  @override
  void initState() {
    super.initState();
    _loadUserStats();
  }

  Future<void> _loadUserStats() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      transactions = prefs.getInt('user_transactions') ?? 12;
      totalEarnings = prefs.getInt('user_earnings') ?? 350000;
      rating = prefs.getDouble('user_rating') ?? 4.8;
    });
  }

  String _formatCurrency(int amount) {
    if (amount >= 1000000) {
      return '${(amount / 1000000).toStringAsFixed(1)}M';
    } else if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(0)}K';
    }
    return amount.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _StatCard(
            icon: Icons.swap_horiz,
            label: 'Transactions',
            value: transactions.toString(),
            color: const Color(0xFF2E8B57),
          ),
          _StatCard(
            icon: Icons.attach_money,
            label: 'Total Earnings',
            value: 'Rp ${_formatCurrency(totalEarnings)}',
            color: const Color(0xFFFFD700),
          ),
          _StatCard(
            icon: Icons.star,
            label: 'Rating',
            value: rating.toStringAsFixed(1),
            color: const Color(0xFFFF6B35),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 28, color: color),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A4D2E),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
