import 'package:flutter/cupertino.dart';
import 'package:qr_flutter/qr_flutter.dart';

class AppQR extends StatelessWidget {
  final String text;
  final double size;
  const AppQR({super.key, required this.text, this.size = 200.0});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: QrImageView(
        data: text,
        version: QrVersions.auto,
        size: size,
      ),
    );
  }
}
