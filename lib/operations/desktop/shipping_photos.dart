import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models.dart';

Future<List<ShippingImageUpload>> pickShippingPhotos() async {
  final files = await ImagePicker().pickMultiImage(
    imageQuality: 85,
    maxWidth: 2048,
    requestFullMetadata: false,
  );
  final images = <ShippingImageUpload>[];
  for (final file in files) {
    final bytes = await file.readAsBytes();
    if (bytes.isEmpty) throw StateError('${file.name} is empty.');
    final name = file.name.toLowerCase();
    final mimetype =
        file.mimeType ??
        switch (name) {
          final value when value.endsWith('.png') => 'image/png',
          final value when value.endsWith('.webp') => 'image/webp',
          final value when value.endsWith('.gif') => 'image/gif',
          final value when value.endsWith('.bmp') => 'image/bmp',
          final value when value.endsWith('.heic') || value.endsWith('.heif') =>
            'image/heic',
          _ => 'image/jpeg',
        };
    images.add(
      ShippingImageUpload(
        filename: file.name,
        mimetype: mimetype,
        bytes: bytes,
      ),
    );
  }
  return images;
}

class ShippingPhotoEditor extends StatelessWidget {
  const ShippingPhotoEditor({
    super.key,
    required this.images,
    this.onAdd,
    this.onRemove,
    this.loading = false,
  });

  final List<ShippingImageUpload> images;
  final VoidCallback? onAdd;
  final ValueChanged<int>? onRemove;
  final bool loading;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Expanded(child: Text(onAdd == null ? 'Photos' : 'Photos (optional)')),
          if (loading)
            const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          if (onAdd != null)
            OutlinedButton.icon(
              onPressed: loading ? null : onAdd,
              icon: const Icon(Icons.add_photo_alternate_outlined, size: 18),
              label: const Text('Add photos'),
            ),
        ],
      ),
      if (images.isNotEmpty) ...[
        const SizedBox(height: 10),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (var index = 0; index < images.length; index++)
              SizedBox(
                width: 150,
                child: Column(
                  children: [
                    Stack(
                      children: [
                        InkWell(
                          onTap: () => showDialog<void>(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text(images[index].filename),
                              content: SizedBox(
                                width: 680,
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    maxHeight: 480,
                                  ),
                                  child: Image.memory(
                                    images[index].bytes,
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, _, _) => const Text(
                                      'Unable to preview this image.',
                                    ),
                                  ),
                                ),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Close'),
                                ),
                              ],
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.memory(
                              images[index].bytes,
                              width: 150,
                              height: 100,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => const SizedBox(
                                width: 150,
                                height: 100,
                                child: Center(
                                  child: Icon(Icons.image_outlined),
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (onRemove != null)
                          Positioned(
                            top: 2,
                            right: 2,
                            child: IconButton.filled(
                              tooltip: 'Remove ${images[index].filename}',
                              onPressed: () => onRemove!(index),
                              icon: const Icon(Icons.close, size: 16),
                              visualDensity: VisualDensity.compact,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      images[index].filename,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    ],
  );
}
