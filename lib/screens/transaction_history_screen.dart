import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../app_styles.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({Key? key}) : super(key: key);

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Sell', 'Buy', 'Completed', 'Pending'];

  final List<Transaction> _transactions = [
    Transaction(
      id: '1',
      type: 'sell',
      itemName: 'PET Plastic Bottles',
      quantity: '2 sacks',
      price: 'Rp 15.000',
      status: 'completed',
      date: DateTime.now().subtract(const Duration(days: 2)),
      buyerSeller: 'Mr. Budi',
      imageUrl: 'lib/assets/images/botolplastik1.jpg',
    ),
    Transaction(
      id: '2',
      type: 'sell',
      itemName: 'Used Cardboard',
      quantity: '5 kg',
      price: 'Rp 10.000',
      status: 'completed',
      date: DateTime.now().subtract(const Duration(days: 5)),
      buyerSeller: 'Mrs. Sari',
      imageUrl: 'lib/assets/images/kardus1.jpeg',
    ),
    Transaction(
      id: '3',
      type: 'buy',
      itemName: 'Aluminum Cans',
      quantity: '1 kg',
      price: 'Rp 12.000',
      status: 'pending',
      date: DateTime.now().subtract(const Duration(days: 1)),
      buyerSeller: 'Mr. Ahmad',
      imageUrl: 'lib/assets/images/kaleng1.jpg',
    ),
    Transaction(
      id: '4',
      type: 'sell',
      itemName: 'Used Paper',
      quantity: '3 kg',
      price: 'Rp 8.000',
      status: 'completed',
      date: DateTime.now().subtract(const Duration(days: 7)),
      buyerSeller: 'Mrs. Ani',
      imageUrl: 'lib/assets/images/kertasbekas1.jpg',
    ),
    Transaction(
      id: '5',
      type: 'sell',
      itemName: 'Glass Bottle',
      quantity: '10 pcs',
      price: 'Rp 20.000',
      status: 'pending',
      date: DateTime.now().subtract(const Duration(hours: 6)),
      buyerSeller: 'Mr. Dedi',
    ),
  ];

  List<Transaction> get _filteredTransactions {
    if (_selectedFilter == 'All') {
      return _transactions;
    } else if (_selectedFilter == 'Sell' || _selectedFilter == 'Buy') {
      return _transactions
          .where((t) => t.type == _selectedFilter.toLowerCase())
          .toList();
    } else {
      return _transactions
          .where((t) => t.status == _selectedFilter.toLowerCase())
          .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: AppColors.primaryGreen,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Transaction History',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          // Filter Section
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Filter Transactions',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _filters.map((filter) {
                      final isSelected = _selectedFilter == filter;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(filter),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              _selectedFilter = filter;
                            });
                          },
                          backgroundColor: Colors.grey[100],
                          selectedColor:
                              AppColors.primaryGreen.withOpacity(0.2),
                          checkmarkColor: AppColors.primaryGreen,
                          labelStyle: TextStyle(
                            color: isSelected
                                ? AppColors.primaryGreen
                                : Colors.black54,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          // Transactions List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _filteredTransactions.length,
              itemBuilder: (context, index) {
                final transaction = _filteredTransactions[index];
                return _buildTransactionCard(transaction);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionCard(Transaction transaction) {
    final isJual = transaction.type == 'sell';
    final statusColor = transaction.status == 'completed'
        ? Colors.green
        : transaction.status == 'pending'
            ? Colors.orange
            : Colors.red;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Image
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey[200],
              ),
              child: transaction.imageUrl != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        transaction.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.recycling,
                              color: Colors.grey);
                        },
                      ),
                    )
                  : const Icon(Icons.recycling, color: Colors.grey),
            ),
            const SizedBox(width: 16),
            // Transaction Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isJual
                              ? Colors.green.withOpacity(0.1)
                              : Colors.blue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          isJual ? 'SELL' : 'BUY',
                          style: TextStyle(
                            color: isJual ? Colors.green : Colors.blue,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          transaction.status.toUpperCase(),
                          style: TextStyle(
                            color: statusColor,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    transaction.itemName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${transaction.quantity} • ${transaction.price}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        isJual ? Icons.person : Icons.shopping_bag,
                        size: 14,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${isJual ? 'Pembeli' : 'Penjual'}: ${transaction.buyerSeller}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatDate(transaction.date),
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
