import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';

void main() {
  runApp(const AplikasiEditingVideo());
}

class AplikasiEditingVideo extends StatelessWidget {
  const AplikasiEditingVideo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Editing Video',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const EditorPage(),
    );
  }
}

class EditorPage extends StatefulWidget {
  const EditorPage({super.key});

  @override
  State<EditorPage> createState() => _EditorPageState();
}

class _EditorPageState extends State<EditorPage> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF111111))
      ..loadFlutterAsset('assets/index.html');

    // Izinkan tombol impor file di halaman web membuka pemilih file Android.
    final platform = _controller.platform;
    if (platform is AndroidWebViewController) {
      AndroidWebViewController.enableDebugging(false);
      platform.setMediaPlaybackRequiresUserGesture(false);
      platform.setOnShowFileSelector((params) async {
        // Pemilih file bawaan Android ditangani WebView; kembalikan kosong
        // bila pengguna membatalkan. (Lihat catatan di README.)
        return <String>[];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111111),
      body: SafeArea(child: WebViewWidget(controller: _controller)),
    );
  }
}
