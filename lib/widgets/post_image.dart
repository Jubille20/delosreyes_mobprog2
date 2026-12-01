import 'package:flutter/material.dart';

class PostImage extends StatelessWidget {
  const PostImage({super.key, this.assetPath, this.networkUrl});

  final String? assetPath;
  final String? networkUrl;

  @override
  Widget build(BuildContext context) {
    final asset = assetPath?.trim() ?? '';
    final network = networkUrl?.trim() ?? '';
    final Widget image;

    if (asset.isNotEmpty) {
      image = Image.asset(
        asset,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _fallback(),
      );
    } else if (network.isNotEmpty) {
      image = Image.network(
        network,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _fallback(),
      );
    } else {
      image = _fallback();
    }

    return AspectRatio(
      aspectRatio: 16 / 9,
      child: image,
    );
  }

  Widget _fallback() {
    return Container(
      color: Colors.grey[300],
      alignment: Alignment.center,
      child: const Icon(
        Icons.broken_image_outlined,
        color: Colors.grey,
        size: 48,
      ),
    );
  }
}
