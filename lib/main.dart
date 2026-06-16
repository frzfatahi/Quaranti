import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'models/pest_info.dart';
import 'services/tflite_service.dart';

void main() {
  runApp(const QuarantinePestDetectorApp());
}

class QuarantinePestDetectorApp extends StatelessWidget {
  const QuarantinePestDetectorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pest Detector',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TfliteService _tfliteService = TfliteService();
  final ImagePicker _picker = ImagePicker();

  File? _imageFile;
  bool _isLoading = false;
  List<PestPrediction> _predictions = [];
  String _statusMessage = 'برای شروع روی دوربین یا گالری کلیک کنید.';

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source, maxWidth: 1024, maxHeight: 1024);
    if (pickedFile == null) return;

    setState(() {
      _imageFile = File(pickedFile.path);
      _isLoading = true;
      _statusMessage = 'در حال تحلیل تصویر...';
      _predictions = [];
    });

    try {
      final predictions = await _tfliteService.predict(_imageFile!.path);
      setState(() {
        _predictions = predictions;
        _statusMessage = predictions.isEmpty
            ? 'هیچ تشخیصی با دقت کافی پیدا نشد.'
            : 'سه تشخیص برتر با احتمال نمایش داده شدند.';
      });
    } catch (e) {
      setState(() {
        _statusMessage = 'خطا در تحلیل مدل: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Widget _buildPredictionCard(PestPrediction prediction) {
    final info = pestInfoList[prediction.classIndex];
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${prediction.className} (${(prediction.probability * 100).toStringAsFixed(1)}%)',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('میزبان: ${info.host}'),
            Text('پراکنش: ${info.distribution}'),
            Text('نوع خسارت: ${info.damage}'),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final topPredictions = _predictions.take(3).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('تشخیص آفات قرنطینه'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_imageFile != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.file(_imageFile!, height: 280, fit: BoxFit.cover),
              ),
            const SizedBox(height: 16),
            Text(
              _statusMessage,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : Column(
                    children: [
                      ElevatedButton.icon(
                        icon: const Icon(Icons.photo_camera),
                        label: const Text('دوربین'),
                        onPressed: () => _pickImage(ImageSource.camera),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.photo_library),
                        label: const Text('گالری'),
                        onPressed: () => _pickImage(ImageSource.gallery),
                      ),
                    ],
                  ),
            const SizedBox(height: 18),
            if (!_isLoading && topPredictions.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: topPredictions.map(_buildPredictionCard).toList(),
              ),
          ],
        ),
      ),
    );
  }
}
