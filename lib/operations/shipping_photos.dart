import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'models.dart';

Future<List<ShippingImageUpload>> pickShippingPhotos() async {
  final files = await ImagePicker().pickMultiImage(
    imageQuality: 85,
    maxWidth: 2048,
    requestFullMetadata: false,
  );
  return _shippingImageUploads(files);
}

Future<List<ShippingImageUpload>> takeShippingPhoto() async {
  final file = await ImagePicker().pickImage(
    source: ImageSource.camera,
    imageQuality: 85,
    maxWidth: 2048,
    requestFullMetadata: false,
  );
  return _shippingImageUploads([?file]);
}

Future<List<ShippingImageUpload>> _shippingImageUploads(
  List<XFile> files,
) async {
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

class ShippingAttachmentPhotos extends StatefulWidget {
  const ShippingAttachmentPhotos({
    super.key,
    required this.item,
    this.viewFile,
    this.onRemove,
  });

  final ShippingListItem item;
  final Future<Uint8List> Function(int fileId)? viewFile;
  final ValueChanged<RecordImage>? onRemove;

  @override
  State<ShippingAttachmentPhotos> createState() =>
      _ShippingAttachmentPhotosState();
}

class _ShippingAttachmentPhotosState extends State<ShippingAttachmentPhotos> {
  final Map<int, Future<Uint8List>> _files = {};
  int? _expandedId;

  Future<Uint8List> _load(int id) =>
      _files.putIfAbsent(id, () async => widget.viewFile!(id));

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final onRemove = widget.onRemove;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final image in item.images) ...[
          Row(
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: ActionChip(
                    key: ValueKey('shipping-photo-${item.id}-${image.file.id}'),
                    avatar: Icon(
                      _expandedId == image.file.id
                          ? Icons.expand_less
                          : Icons.image_outlined,
                      size: 18,
                    ),
                    label: Text(
                      'File #${image.file.id} · ${image.file.filename} · ${image.file.sizeKb} KB',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onPressed: widget.viewFile == null
                        ? null
                        : () => setState(() {
                            _expandedId = _expandedId == image.file.id
                                ? null
                                : image.file.id;
                          }),
                  ),
                ),
              ),
              if (onRemove != null)
                IconButton(
                  tooltip: 'Remove ${image.file.filename}',
                  icon: const Icon(Icons.link_off_outlined),
                  onPressed: () => onRemove(image),
                ),
            ],
          ),
          if (_expandedId == image.file.id && widget.viewFile != null)
            _preview(image),
        ],
        if (item.pendingImages.isNotEmpty)
          ShippingPhotoEditor(images: item.pendingImages),
      ],
    );
  }

  Widget _preview(RecordImage image) => FutureBuilder<Uint8List>(
    future: _load(image.file.id),
    builder: (context, snapshot) {
      if (snapshot.connectionState != ConnectionState.done) {
        return const Padding(
          padding: EdgeInsets.all(12),
          child: Center(child: CircularProgressIndicator()),
        );
      }
      if (snapshot.hasError) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Could not load photo: ${snapshot.error}'),
            TextButton(
              onPressed: () => setState(() => _files.remove(image.file.id)),
              child: const Text('Retry photo'),
            ),
          ],
        );
      }
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('File reference #${image.file.id}'),
            const SizedBox(height: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 380),
              child: Image.memory(
                snapshot.requireData,
                width: double.infinity,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) =>
                    const Text('Unable to decode this image.'),
              ),
            ),
            if (image.remarks?.isNotEmpty == true) Text(image.remarks!),
          ],
        ),
      );
    },
  );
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
