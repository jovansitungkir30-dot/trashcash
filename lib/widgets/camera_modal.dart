import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:typed_data';
import '../services/marketplace_service.dart';
import '../services/scan_service.dart';
import 'ai_analysis_loading.dart';

class CameraModal extends StatefulWidget {
  const CameraModal({Key? key}) : super(key: key);

  @override
  State<CameraModal> createState() => _CameraModalState();
}

class _CameraModalState extends State<CameraModal> {
  Uint8List? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  // Webcam langsung hanya dipakai di web desktop. Di HP, kamera bawaan dibuka
  // lewat image_picker.
  CameraController? _controller;
  String? _cameraError;
  bool _cameraLoading = false;

  bool get _useLiveCamera =>
      kIsWeb &&
      defaultTargetPlatform != TargetPlatform.android &&
      defaultTargetPlatform != TargetPlatform.iOS;

  bool get _liveReady =>
      _controller != null && _controller!.value.isInitialized;

  @override
  void initState() {
    super.initState();
    if (_useLiveCamera) _initCamera();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _initCamera() async {
    setState(() {
      _cameraLoading = true;
      _cameraError = null;
    });
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        throw Exception('No camera found');
      }
      final controller = CameraController(
        cameras.first,
        ResolutionPreset.high,
        enableAudio: false,
      );
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() {
        _controller = controller;
        _cameraLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _cameraLoading = false;
        _cameraError =
            'Camera unavailable. Allow camera access in your browser, or use Gallery.';
      });
    }
  }

  Future<void> _onShutter() async {
    if (!_useLiveCamera) {
      return _pickImage(ImageSource.camera);
    }
    if (!_liveReady) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_cameraError ?? 'Camera is not ready yet.')),
      );
      return;
    }
    try {
      final file = await _controller!.takePicture();
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      setState(() => _selectedImage = bytes);
      _showPhotoPreview();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to take photo: $e')),
      );
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        maxWidth: 1280,
        maxHeight: 1280,
        imageQuality: 80,
      );
      if (image != null) {
        final bytes = await image.readAsBytes();
        if (!mounted) return;
        setState(() {
          _selectedImage = bytes;
        });
        // Navigate to photo preview
        _showPhotoPreview();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error picking image: $e')),
      );
    }
  }

  Future<void> _showPhotoPreview() async {
    final image = _selectedImage!;
    // Tampilkan loading selama AI menganalisis
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: false,
      builder: (context) => const AIAnalysisLoadingScreen(),
    );

    ScanResult? result;
    String? error;
    try {
      result = await ScanService.scan(image);
    } catch (e) {
      error = e.toString().replaceFirst('Exception: ', '');
    }

    if (!mounted) return;
    Navigator.pop(context); // tutup loading

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('AI analysis failed: $error. Please fill in manually.')),
      );
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      constraints: const BoxConstraints(maxWidth: 640),
      builder: (context) => PhotoPreviewModal(image: image, result: result),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Take a Photo of Waste',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A4D2E),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),

          // Camera preview area
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: _selectedImage != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.memory(
                        _selectedImage!,
                        fit: BoxFit.cover,
                      ),
                    )
                  : _liveReady
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Center(
                            child: AspectRatio(
                              aspectRatio: _controller!.value.aspectRatio,
                              child: CameraPreview(_controller!),
                            ),
                          ),
                        )
                      : Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                if (_cameraLoading)
                                  const CircularProgressIndicator()
                                else
                                  const Icon(
                                    Icons.camera_alt,
                                    size: 64,
                                    color: Colors.grey,
                                  ),
                                const SizedBox(height: 16),
                                Text(
                                  _cameraLoading
                                      ? 'Starting camera...'
                                      : (_cameraError ??
                                          'Point the camera at the waste'),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
                                  ),
                                ),
                                if (_cameraError != null)
                                  TextButton(
                                    onPressed: _initCamera,
                                    child: const Text('Try again'),
                                  ),
                              ],
                            ),
                          ),
                        ),
            ),
          ),

          // Camera controls
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Gallery button
                _CameraButton(
                  icon: Icons.photo_library,
                  label: 'Gallery',
                  onTap: () => _pickImage(ImageSource.gallery),
                ),

                // Camera shutter button
                GestureDetector(
                  onTap: _onShutter,
                  child: Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E8B57),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ),

                // Flash button
                _CameraButton(
                  icon: Icons.flash_off,
                  label: 'Flash',
                  onTap: () {
                    // Toggle flash (placeholder)
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CameraButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _CameraButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.grey[600]),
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

class PhotoPreviewModal extends StatefulWidget {
  final Uint8List image;
  final ScanResult? result;

  const PhotoPreviewModal({Key? key, required this.image, this.result})
      : super(key: key);

  @override
  State<PhotoPreviewModal> createState() => _PhotoPreviewModalState();
}

class _PhotoPreviewModalState extends State<PhotoPreviewModal> {
  late final TextEditingController _typeController;
  late final TextEditingController _weightController;
  late final TextEditingController _priceController;
  static const List<String> _units = ['kg', 'gram', 'sacks', 'pcs'];
  String _selectedUnit = 'kg';

  @override
  void initState() {
    super.initState();
    final r = widget.result;
    _typeController = TextEditingController(text: r?.type ?? '');
    _weightController = TextEditingController(
        text: (r != null && r.weight > 0)
            ? (r.weight == r.weight.roundToDouble()
                ? r.weight.toInt().toString()
                : r.weight.toString())
            : '');
    _priceController = TextEditingController(text: r?.price ?? '');
    if (r != null && _units.contains(r.unit)) {
      _selectedUnit = r.unit;
    }
  }

  // Upcycling ideas data for plastic bottles
  final List<Map<String, String>> _defaultIdeas = [
    {
      'image': 'lib/assets/images/upcycling1.webp',
      'title': 'Planter',
      'estimatedPrice': 'Rp 25.000'
    },
    {
      'image': 'lib/assets/images/upcycling2.webp',
      'title': 'Palm Fiber Broom',
      'estimatedPrice': 'Rp 15.000'
    },
    {
      'image': 'lib/assets/images/upcycling3.webp',
      'title': 'Pencil Holder',
      'estimatedPrice': 'Rp 35.000'
    },
    {
      'image': 'lib/assets/images/upcycling4.webp',
      'title': 'Decorative Lamp',
      'estimatedPrice': 'Rp 20.000'
    },
  ];

  static const _ideaImages = [
    'lib/assets/images/upcycling1.webp',
    'lib/assets/images/upcycling2.webp',
    'lib/assets/images/upcycling3.webp',
    'lib/assets/images/upcycling4.webp',
  ];

  List<Map<String, String>> get _upcyclingIdeas {
    final r = widget.result;
    if (r == null) return _defaultIdeas;
    return [
      for (var i = 0; i < r.ideas.length; i++)
        {
          'image': _ideaImages[i % _ideaImages.length],
          'title': r.ideas[i].title,
          'estimatedPrice': r.ideas[i].estimatedPrice,
        }
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Waste Details',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A4D2E),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image preview
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.memory(
                        widget.image,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Form fields
                  _buildTextField('Waste Type', _typeController),
                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: _buildTextField(
                            'Estimated Weight', _weightController),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _selectedUnit,
                          decoration: const InputDecoration(
                            labelText: 'Unit',
                            border: OutlineInputBorder(),
                          ),
                          items: _units.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              _selectedUnit = newValue!;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Location',
                      hintText: 'Ciseeng, Kab. Bogor',
                      border: OutlineInputBorder(),
                      enabled: false,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Price section with estimated price
                  Row(
                    children: [
                      const Text(
                        'Price',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A4D2E),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.orange[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          '(estimated price)',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.orange,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  _buildTextField('Estimated Price', _priceController),
                  const SizedBox(height: 24),

                  // Upcycling ideas section
                  const Text(
                    'Upcycling Ideas',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A4D2E),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 150,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _upcyclingIdeas.length,
                      itemBuilder: (context, index) {
                        final idea = _upcyclingIdeas[index];
                        return GestureDetector(
                          onTap: () {
                            // Upcycling idea tapped - no action for now
                          },
                          child: Container(
                            width: 120,
                            margin: const EdgeInsets.only(right: 12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  spreadRadius: 1,
                                  blurRadius: 3,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 80,
                                  decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(12),
                                      topRight: Radius.circular(12),
                                    ),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(12),
                                      topRight: Radius.circular(12),
                                    ),
                                    child: Image.asset(
                                      idea['image']!,
                                      width: double.infinity,
                                      height: 80,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return Container(
                                          color: Colors.grey[200],
                                          child: const Icon(Icons.image,
                                              color: Colors.grey),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        idea['title']!,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        idea['estimatedPrice']!,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: Colors.green,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Environmental impact section
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.red[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.red[200]!),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.warning,
                                color: Colors.red[600], size: 20),
                            const SizedBox(width: 8),
                            const Text(
                              'Environmental Impact',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          '🌊 Plastic bottles take 450-1000 years to fully decompose in nature!',
                          style: TextStyle(fontSize: 14, color: Colors.black87),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          '🐢 Plastic waste in the ocean kills 1 million seabirds and 100,000 marine mammals every year.',
                          style: TextStyle(fontSize: 14, color: Colors.black87),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          '♻️ By recycling this plastic bottle, you protect the environment and create new economic value!',
                          style: TextStyle(
                              fontSize: 14,
                              color: Colors.green,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom button
          Container(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  _showPublishPreview();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E8B57),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  'Publish Offer',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }

  void _showPublishPreview() {
    final title = _typeController.text.trim();
    final weight = _weightController.text.trim();
    final price = _priceController.text.trim();
    if (title.isEmpty ||
        title.toLowerCase() == 'not detected' ||
        price.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Please fill in the waste type and price first.')),
      );
      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Publish Offer'),
        content: Text(
            'Your offer "$title" will be published to the marketplace.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(dialogContext); // Close dialog
              try {
                await MarketplaceService.addListing(
                  title: title,
                  price: price,
                  weight: weight.isEmpty ? '-' : '$weight $_selectedUnit',
                  photo: widget.image,
                );
              } catch (e) {
                messenger.showSnackBar(
                  SnackBar(content: Text('Failed to publish offer: $e')),
                );
                return;
              }
              navigator.pop(); // Close preview modal
              navigator.pop(); // Close camera modal
              messenger.showSnackBar(
                const SnackBar(
                  content: Text(
                      'Offer published! Check it in the Marketplace tab.'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Publish'),
          ),
        ],
      ),
    );
  }
}
