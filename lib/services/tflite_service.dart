import 'dart:io';
import 'dart:typed_data';

import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';
import '../models/pest_info.dart';

class TfliteService {
  Interpreter? _interpreter;
  late List<int> _inputShape;
  late List<int> _outputShape;
  late TensorImage _inputImage;
  late TensorBuffer _outputBuffer;

  final List<String> _labels = [
    'Adoxophyes orana',
    'Amrasca biguttula',
    'Anastrepha ludens',
    'Anastrepha suspensa',
    'Anoplophora chinensis',
    'Anoplophora glabripennis',
    'Bactrocera cucurbitae',
    'Bactrocera dorsalis',
    'Bactrocera papayae',
    'Bactrocera tryoni',
    'Blitopertha orientalis',
    'Cacoecimorpha pronubana',
    'Ceratitis cosyra',
    'Cicadulina mbila',
    'Conotrachelus nenuphar',
    'Cosmopolites sordidus',
    'Cryptoblabes gnidiella',
    'Dendroctonus micans',
    'Diatraea saccharalis',
    'Earias fabia',
    'Epiphyas postvittana',
    'Epitrix tuberis',
    'Eudocima fullonia',
    'Gilpinia hercyniae',
    'Gonipterus scutellatus',
    'Helicoverpa zea',
    'Liriomyza huidobrensis',
    'Lymantria monacha',
    'Monochamus alternatus',
    'Monochamus urussovi',
    'Perkinsiella saccharicida',
    'Pissodes castaneus',
    'Popillia japonica',
    'Prays oleae',
    'Pristiphora abietina',
    'Spodoptera eridania',
    'Spodoptera frugiperda',
    'Sternochetus mangiferae',
    'Thaumatopoea pityocampa',
    'Viteus vitifoliae',
  ];

  Future<void> _loadModel() async {
    if (_interpreter != null) return;

    _interpreter = await Interpreter.fromAsset('assets/model/best_saved_model.tflite');
    _inputShape = _interpreter!.getInputTensor(0).shape;
    _outputShape = _interpreter!.getOutputTensor(0).shape;

    _inputImage = TensorImage.fromType(_interpreter!.getInputTensor(0).type);
    _outputBuffer = TensorBuffer.createFixedSize(_outputShape, _interpreter!.getOutputTensor(0).type);
  }

  Future<List<PestPrediction>> predict(String imagePath) async {
    await _loadModel();

    final imageBytes = File(imagePath).readAsBytesSync();
    final image = img.decodeImage(imageBytes);
    if (image == null) {
      throw Exception('تصویر معتبر نیست.');
    }

    final int inputHeight = _inputShape[1];
    final int inputWidth = _inputShape[2];

    // Resize image
    final resized = img.copyResize(image, width: inputWidth, height: inputHeight);

    // Convert to TensorImage format
    final imageMatrix = List<List<List<num>>>.generate(
      inputHeight,
      (y) => List<List<num>>.generate(
        inputWidth,
        (x) {
          final pixel = resized.getPixelSafe(x, y);
          return [pixel.r / 127.5 - 1.0, pixel.g / 127.5 - 1.0, pixel.b / 127.5 - 1.0];
        },
      ),
    );

    _inputImage.loadImage(resized);
    _interpreter!.run(_inputImage.buffer, _outputBuffer.getBuffer());

    final output = _outputBuffer.getDoubleList();

    final predictions = <PestPrediction>[];
    for (var i = 0; i < output.length; i++) {
      predictions.add(PestPrediction(
        classIndex: i,
        className: _labels[i],
        probability: output[i].clamp(0.0, 1.0).toDouble(),
      ));
    }

    predictions.sort((a, b) => b.probability.compareTo(a.probability));
    return predictions.take(3).toList();
  }
}
