import 'package:flutter/material.dart';
import 'package:gunadarma_hackathon/models/upcycling_idea.dart';

class ScanFlowScreen extends StatefulWidget {
  final Function(UpcyclingIdea) onSaveIdea;
  const ScanFlowScreen({super.key, required this.onSaveIdea});

  @override
  State<ScanFlowScreen> createState() => _ScanFlowScreenState();
}

class _ScanFlowScreenState extends State<ScanFlowScreen> {
  // 'scan' atau 'result'
  String _currentStep = 'scan'; 
  String _scannedItem = '';

  final List<UpcyclingIdea> _scanResults = [
    UpcyclingIdea(id: '4', title: 'Cute Piggy Bank', image: 'assets/placeholder.png', material: 'Plastic', difficulty: 'Easy', value: 'Rp 15.000'),
    UpcyclingIdea(id: '5', title: 'Decorative Lamp', image: 'assets/placeholder.png', material: 'Plastic', difficulty: 'Medium', value: 'Rp 25.000'),
    UpcyclingIdea(id: '6', title: 'Bird Feeder', image: 'assets/placeholder.png', material: 'Plastic', difficulty: 'Easy', value: 'Rp 10.000'),
  ];

  void _performScan() {
    setState(() {
      _scannedItem = 'PET Plastic Bottles';
      _currentStep = 'result';
    });
  }
  
  void _resetScan() {
    setState(() {
      _currentStep = 'scan';
      _scannedItem = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_currentStep == 'result') {
      return _buildScanResultScreen();
    }
    return _buildScanScreen();
  }

  Widget _buildScanScreen() {
    // ... (Kode dari _renderScanScreen())
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Scan Item', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Container(
              height: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(child: Icon(Icons.camera_alt_outlined, size: 80, color: Colors.grey)),
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: Column(
              children: [
                Text(
                  'Point the camera at the scrap item you want to identify',
                  style: Theme.of(context).textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: _performScan,
                  icon: const Icon(Icons.camera_alt, size: 24),
                  label: const Text('🔍 Scan Now', style: TextStyle(fontSize: 18)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    minimumSize: const Size(double.infinity, 60),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScanResultScreen() {
    // ... (Kode dari _renderScanResultScreen())
    // Ditambahkan tombol kembali
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: _resetScan,
              ),
              Text('Scan Result', style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.black12,
                      borderRadius: BorderRadius.circular(12),
                      image: const DecorationImage(
                        image: AssetImage('assets/placeholder.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(_scannedItem, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                   Text(
                    'PET plastic bottles can be recycled into various products or sold to collectors.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text('🎨 Upcycling Ideas for $_scannedItem', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          ..._scanResults.map((idea) => Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(idea.image, width: 64, height: 64, fit: BoxFit.cover),
                ),
                title: Text(idea.title),
                subtitle: Text('Difficulty: ${idea.difficulty}\nEstimated value: ${idea.value ?? '-'}'),
                trailing: IconButton(
                  icon: const Icon(Icons.bookmark_add_outlined),
                  onPressed: () => widget.onSaveIdea(idea),
                ),
              ),
            ),
          )),
        ],
      ),
    );
  }
}