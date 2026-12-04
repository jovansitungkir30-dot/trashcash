import 'package:flutter/material.dart';
import '../app_styles.dart';

class FAQItem {
  final String question;
  final String answer;
  final IconData icon;

  FAQItem({
    required this.question,
    required this.answer,
    required this.icon,
  });
}

class FAQScreen extends StatefulWidget {
  const FAQScreen({Key? key}) : super(key: key);

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  final List<FAQItem> _faqItems = [
    FAQItem(
      question: 'How do I sell waste on Trash Cash?',
      answer:
          'To sell waste, use the "Scan Now" feature on the home page. Take a photo of your waste and the AI will detect its type and estimate a price. Fill in details such as weight and location, then publish your offer.',
      icon: Icons.camera_alt,
    ),
    FAQItem(
      question: 'What types of waste are accepted?',
      answer:
          'We accept many kinds of recyclable waste such as plastic bottles, cardboard, used paper, aluminum cans, glass bottles, and used electronics. Make sure the waste is clean and not mixed.',
      icon: Icons.recycling,
    ),
    FAQItem(
      question: 'How does payment work on Trash Cash?',
      answer:
          'Payment is made directly between seller and buyer. You can negotiate the price through chat. For safety, meet in a public place and make sure the item matches what was agreed.',
      icon: Icons.payment,
    ),
    FAQItem(
      question: 'Is there a fee to use the app?',
      answer:
          'Trash Cash is completely free! We charge nothing for registration, posting offers, or using chat. This app is built to support the circular economy.',
      icon: Icons.money_off,
    ),
    FAQItem(
      question: 'How do I use the chat feature?',
      answer:
          'After finding an interesting offer, tap "Chat" to start negotiating. You can discuss price, pickup time, and other details. Your chats are saved in the "Chat & Messages" menu.',
      icon: Icons.chat,
    ),
    FAQItem(
      question: 'What are upcycling ideas and how do I use them?',
      answer:
          'Upcycling ideas are inspiration for turning waste into useful items. Each scan result shows upcycling suggestions with full tutorials. Tap one to see the step-by-step details.',
      icon: Icons.lightbulb,
    ),
    FAQItem(
      question: 'How do points and levels work?',
      answer:
          'You earn points from activities such as selling waste, buying from others, and joining the community. Points determine your Eco Warrior level and unlock special features.',
      icon: Icons.star,
    ),
    FAQItem(
      question: 'What should I do if there is a problem with a transaction?',
      answer:
          'If you run into a problem with a transaction, report it through the "Help" menu or contact our support. Include the transaction details and a screenshot for faster handling.',
      icon: Icons.report_problem,
    ),
    FAQItem(
      question: 'How can I stay safe when making transactions?',
      answer:
          'Safety tips: 1) Meet in a public place, 2) Check the item before the transaction, 3) Don\'t transfer money before seeing the item, 4) Use the rating system as a reference.',
      icon: Icons.security,
    ),
    FAQItem(
      question:
          'Can I edit or delete an offer I have already published?',
      answer:
          'Yes, you can edit or delete offers from your profile. However, if someone has already chatted or negotiated, it is best to let the potential buyer know first.',
      icon: Icons.edit,
    ),
  ];

  final TextEditingController _searchController = TextEditingController();
  List<FAQItem> _filteredFAQs = [];

  @override
  void initState() {
    super.initState();
    _filteredFAQs = _faqItems;
  }

  void _filterFAQs(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredFAQs = _faqItems;
      } else {
        _filteredFAQs = _faqItems
            .where((faq) =>
                faq.question.toLowerCase().contains(query.toLowerCase()) ||
                faq.answer.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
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
          'Help & FAQ',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          // Search Section
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: TextField(
              controller: _searchController,
              onChanged: _filterFAQs,
              decoration: InputDecoration(
                hintText: 'Search questions...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
          ),
          // Contact Support Section
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primaryGreen,
                  AppColors.primaryGreen.withOpacity(0.8),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.headset_mic, color: Colors.white, size: 32),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Need more help?',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Contact our support team',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Opening support chat...'),
                        backgroundColor: AppColors.primaryGreen,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primaryGreen,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Chat'),
                ),
              ],
            ),
          ),
          // FAQ List
          Expanded(
            child: _filteredFAQs.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'No FAQs found',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _filteredFAQs.length,
                    itemBuilder: (context, index) {
                      final faq = _filteredFAQs[index];
                      return _buildFAQCard(faq);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFAQCard(FAQItem faq) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ExpansionTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primaryGreen.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            faq.icon,
            color: AppColors.primaryGreen,
            size: 20,
          ),
        ),
        title: Text(
          faq.question,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              faq.answer,
              style: TextStyle(
                fontSize: 14,
                height: 1.6,
                color: Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
