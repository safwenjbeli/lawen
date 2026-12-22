import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const LawwinApp());
}

class LawwinApp extends StatelessWidget {
  const LawwinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lawwin',
      home: StudioPage(),
    );
  }
}

class StudioPage extends StatefulWidget {
  const StudioPage({super.key});

  @override
  State<StudioPage> createState() => _StudioPageState();
}

class _StudioPageState extends State<StudioPage> {
  final FlutterTts _tts = FlutterTts();
  late final WebViewController _web;
  final List<Map<String, dynamic>> _queue = [];
  bool _speaking = false;

  @override
  void initState() {
    super.initState();
    _tts.awaitSpeakCompletion(true);
    _web = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..enableZoom(false) // no accidental pinch-zoom for small fingers
      ..setBackgroundColor(const Color(0xFFFFF6D6))
      // The page sends {t, lc} to speak a line, or {stop: 1} to stop.
      ..addJavaScriptChannel('LawwinTTS',
          onMessageReceived: (m) => _onSpeech(m.message))
      ..loadFlutterAsset('assets/index.html');
  }

  Future<void> _onSpeech(String raw) async {
    final msg = jsonDecode(raw) as Map<String, dynamic>;
    if (msg.containsKey('stop')) {
      _queue.clear();
      await _tts.stop();
      return;
    }
    _queue.add(msg);
    if (_speaking) return;
    _speaking = true;
    while (_queue.isNotEmpty) {
      final line = _queue.removeAt(0);
      try {
        await _tts.setLanguage(line['lc'] as String);
        await _tts.setSpeechRate(0.42);
        await _tts.setPitch(1.1);
        await _tts.speak(line['t'] as String);
      } catch (_) {}
    }
    _speaking = false;
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Android back button: go back inside the app (book -> library) before leaving it.
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (await _web.canGoBack()) {
          await _web.goBack();
        } else {
          await SystemNavigator.pop();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF6D6),
        body: SafeArea(child: WebViewWidget(controller: _web)),
      ),
    );
  }
}
