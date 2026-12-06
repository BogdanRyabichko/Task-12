import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ResourceLabApp());
}

class ResourceLabApp extends StatefulWidget {
  const ResourceLabApp({super.key});

  @override
  State<ResourceLabApp> createState() => _ResourceLabAppState();
}

class _ResourceLabAppState extends State<ResourceLabApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Resource Lab',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6750A4)),
        useMaterial3: true,
        fontFamilyFallback: const ['Roboto', 'Arial'],
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD0BCFF),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        fontFamilyFallback: const ['Roboto', 'Arial'],
      ),
      home: ResourceHomePage(onToggleTheme: _toggleTheme),
    );
  }
}

class Region {
  const Region({required this.name, required this.cities});

  final String name;
  final List<String> cities;

  factory Region.fromJson(Map<String, dynamic> json) {
    return Region(
      name: json['name'] as String,
      cities: (json['cities'] as List<dynamic>).cast<String>(),
    );
  }
}

class ResourceHomePage extends StatefulWidget {
  const ResourceHomePage({required this.onToggleTheme, super.key});

  final VoidCallback onToggleTheme;

  @override
  State<ResourceHomePage> createState() => _ResourceHomePageState();
}

class _ResourceHomePageState extends State<ResourceHomePage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _lottieController;
  late final Future<List<Region>> _regionsFuture;
  late final Future<String> _privacyFuture;
  late final Future<int> _binarySizeFuture;
  bool _manualAnimation = false;

  @override
  void initState() {
    super.initState();
    _lottieController = AnimationController(vsync: this);
    _regionsFuture = _loadRegions();
    _privacyFuture = rootBundle.loadString('assets/docs/privacy.txt');
    _binarySizeFuture = _loadBinaryResource();
  }

  Future<List<Region>> _loadRegions() async {
    final jsonText = await rootBundle.loadString('assets/data/regions.json');
    final decoded = jsonDecode(jsonText) as List<dynamic>;
    return decoded
        .map((item) => Region.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<int> _loadBinaryResource() async {
    final ByteData data = await rootBundle.load('assets/data/sample.bin');
    final Uint8List bytes = data.buffer.asUint8List(
      data.offsetInBytes,
      data.lengthInBytes,
    );
    return bytes.length;
  }

  @override
  void dispose() {
    _lottieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Resource Lab'),
        actions: [
          IconButton(
            tooltip: 'Переключить тему',
            onPressed: widget.onToggleTheme,
            icon: const Icon(Icons.brightness_6_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  SvgPicture.asset(
                    'assets/icons/app_logo.svg',
                    width: 64,
                    height: 64,
                    semanticsLabel: 'Логотип Resource Lab',
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ресурсы приложения',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text('SVG, Lottie, JSON, TXT и бинарные данные'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _sectionTitle('1. Lottie и управление прогрессом'),
          Card(
            child: Column(
              children: [
                SizedBox(
                  height: 130,
                  child: Lottie.asset(
                    'assets/animations/loading.json',
                    controller: _lottieController,
                    onLoaded: (composition) {
                      _lottieController.duration = composition.duration;
                      if (!_manualAnimation) {
                        _lottieController.repeat();
                      }
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Slider(
                    value: _lottieController.value.clamp(0.0, 1.0).toDouble(),
                    onChangeStart: (_) {
                      setState(() => _manualAnimation = true);
                      _lottieController.stop();
                    },
                    onChanged: (value) {
                      setState(() {
                        _lottieController.value = value;
                      });
                    },
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() => _manualAnimation = false);
                    _lottieController
                      ..stop()
                      ..forward(from: 0);
                  },
                  child: const Text('Запустить анимацию один раз'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _sectionTitle('2. Типографика и табличные цифры'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '00:59:01',
                    style: TextStyle(
                      fontSize: 30,
                      fontFeatures: [FontFeature.tabularFigures()],
                      fontFamilyFallback: ['Roboto Mono', 'monospace'],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Резервные гарнитуры задаются через fontFamilyFallback. '
                    'Локальные TTF-файлы подключаются в pubspec.yaml.',
                  ),
                  Text(
                    'DPR устройства: ${MediaQuery.devicePixelRatioOf(context)}',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _sectionTitle('3. Чтение JSON через rootBundle'),
          FutureBuilder<List<Region>>(
            future: _regionsFuture,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return _errorCard('Ошибка JSON: ${snapshot.error}');
              }
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              return Card(
                child: Column(
                  children: snapshot.data!
                      .map(
                        (region) => ListTile(
                          title: Text(region.name),
                          subtitle: Text(region.cities.join(', ')),
                          leading: const Icon(Icons.location_city),
                        ),
                      )
                      .toList(),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          _sectionTitle('4. Чтение текстового файла'),
          FutureBuilder<String>(
            future: _privacyFuture,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return _errorCard('Ошибка TXT: ${snapshot.error}');
              }
              if (!snapshot.hasData) {
                return const LinearProgressIndicator();
              }
              return Card(
                child: ExpansionTile(
                  title: const Text('Учебная политика конфиденциальности'),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(snapshot.data!),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          _sectionTitle('5. Чтение бинарного ресурса'),
          FutureBuilder<int>(
            future: _binarySizeFuture,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return _errorCard('Ошибка бинарного ресурса: ${snapshot.error}');
              }
              if (!snapshot.hasData) {
                return const LinearProgressIndicator();
              }
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.memory),
                  title: const Text('Размер sample.bin'),
                  subtitle: Text('${snapshot.data} байт'),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          _sectionTitle('6. Безопасная заглушка изображения'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Image.asset(
                'assets/images/demo.png',
                width: 120,
                height: 90,
                fit: BoxFit.cover,
                cacheWidth: 240,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 120,
                    height: 90,
                    alignment: Alignment.center,
                    color: colors.surfaceContainerHighest,
                    child: const Icon(Icons.broken_image_outlined, size: 36),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Для эксперимента с DPR добавьте demo.png и варианты в папки '
            '2.0x и 3.0x. Заглушка показывает обработку отсутствующего файла.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(title, style: Theme.of(context).textTheme.titleMedium),
    );
  }

  Widget _errorCard(String message) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.error_outline, color: Colors.red),
        title: Text(message),
      ),
    );
  }
}
