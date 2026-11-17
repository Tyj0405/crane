import 'dart:typed_data';

import 'package:connectrpc/connect.dart' as connect;
import 'package:crane/api/harbour_api.dart';
import 'package:crane/gen/harbour/file/v1/service.connect.client.dart';
import 'package:crane/gen/harbour/file/v1/service.pb.dart' as filev1;
import 'package:crane/gen/harbour/shipping/list/v1/get_shipping_list.pb.dart'
    as shippingget;
import 'package:crane/gen/harbour/shipping/list/v1/service.connect.client.dart';
import 'package:crane/gen/harbour/shipping/list/v1/service.pb.dart'
    as shippingv1;
import 'package:crane/gen/harbour/shipping/movement/v1/service.connect.client.dart';
import 'package:crane/gen/harbour/types/v1/cargo.pb.dart' as typesv1;
import 'package:crane/gen/harbour/types/v1/file.pb.dart' as typesv1;
import 'package:crane/gen/harbour/types/v1/shipping.pb.dart' as typesv1;
import 'package:crane/operations/models.dart';
import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'shipping uploads photos, attaches real IDs, and reuses uploads on retry',
    () async {
      final transport = _ShippingTransport()..failFirstCreate = true;
      final api = _gateway(transport);
      final bytes = Uint8List.fromList(
        List.generate(70 * 1024, (index) => index % 256),
      );
      final label = _draft([
        ShippingImageUpload(
          filename: 'cargo.png',
          mimetype: 'image/png',
          bytes: bytes,
        ),
      ], itemId: 9100);
      await expectLater(
        api.createShippingLabel(label),
        throwsA(isA<HarbourApiException>()),
      );
      expect(await api.createShippingLabel(label), 20);
      expect(transport.uploads, 1);
      expect(transport.uploadChunks.first.info.filename, 'cargo.png');
      expect(transport.uploadChunks.first.info.mimetype, 'image/png');
      expect(
        transport.uploadChunks.skip(1).expand((part) => part.content).toList(),
        bytes,
      );
      expect(transport.creates, 2);
      expect(transport.created!.info.items[0].cargoId.toInt(), 5);
      expect(transport.created!.info.items[0].id.toInt(), 9100);
      expect(transport.created!.info.items[0].images.single.fileId.toInt(), 77);
      expect(transport.created!.info.items[1].images, isEmpty);
      expect(transport.created!.info.items[1].hasId(), isFalse);
    },
  );

  test(
    'shipping photos are optional and need no upload when omitted',
    () async {
      final transport = _ShippingTransport();
      expect(await _gateway(transport).createShippingLabel(_draft([])), 20);
      expect(transport.uploads, 0);
      expect(
        transport.created!.info.items.every((item) => item.images.isEmpty),
        isTrue,
      );
    },
  );

  test(
    'shipping details map file references and ViewFile combines chunks',
    () async {
      final transport = _ShippingTransport();
      final api = _gateway(transport);
      final label = await api.getShippingLabel(20);
      expect(label.items.single.id, 91);
      expect(label.items.single.cargoId, 5);
      expect(label.items.single.images.single.file.id, 77);
      expect(label.items.single.images.single.file.filename, 'saved.png');
      expect(label.evidenceCount, 1);
      expect(await api.viewFile(77), [1, 2, 3, 4]);
      expect(transport.viewedFileId, 77);
    },
  );
}

ConnectShippingGateway _gateway(connect.Transport transport) =>
    ConnectShippingGateway(
      ShippingListServiceClient(transport),
      ShippingMovementServiceClient(transport),
      FileServiceClient(transport),
    );

ShippingLabel _draft(List<ShippingImageUpload> photos, {int itemId = 0}) =>
    ShippingLabel(
      id: 0,
      companyId: 101,
      companyName: 'Cargo Company',
      shippingCompanyId: 102,
      shippingCompanyName: 'Shipping Company',
      createdAt: DateTime(2026, 11, 17),
      routes: const [],
      items: [
        ShippingListItem(
          id: itemId,
          cargoId: 5,
          cargoName: 'Computers',
          pendingImages: photos,
        ),
        const ShippingListItem(id: 0, cargoId: 6, cargoName: 'Chairs'),
      ],
    );

class _ShippingTransport implements connect.Transport {
  var uploads = 0;
  var creates = 0;
  var failFirstCreate = false;
  int? viewedFileId;
  shippingv1.CreateShippingListRequest? created;
  List<filev1.UploadFileRequest> uploadChunks = [];

  @override
  Future<connect.UnaryResponse<I, O>> unary<I extends Object, O extends Object>(
    connect.Spec<I, O> spec,
    I input, [
    connect.CallOptions? options,
  ]) async {
    Object response;
    if (input is shippingv1.CreateShippingListRequest) {
      creates++;
      created = input;
      if (failFirstCreate && creates == 1) {
        throw const HarbourApiException('Create failed');
      }
      response = shippingv1.CreateShippingListResponse(createdId: Int64(20));
    } else if (input is shippingv1.GetShippingListRequest) {
      response = shippingv1.GetShippingListResponse(
        shippingList: shippingget.ShippingListDetails(
          info: typesv1.ShippingList(id: Int64(20)),
          items: [
            typesv1.ShippingListItem(
              id: Int64(91),
              cargo: typesv1.CargoReference(id: Int64(5), name: 'Computers'),
              images: [
                typesv1.ImageEvidenceReference(
                  file: typesv1.FileReference(
                    id: Int64(77),
                    filename: 'saved.png',
                    mimetype: 'image/png',
                    sizeKb: 1,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    } else {
      throw StateError('Unexpected request: ${spec.procedure}');
    }
    return connect.UnaryResponse(
      spec,
      connect.Headers(),
      response as O,
      connect.Headers(),
    );
  }

  @override
  Future<connect.StreamResponse<I, O>>
  stream<I extends Object, O extends Object>(
    connect.Spec<I, O> spec,
    Stream<I> input, [
    connect.CallOptions? options,
  ]) async {
    final requests = await input.toList();
    List<Object> responses;
    if (requests.first is filev1.UploadFileRequest) {
      uploads++;
      uploadChunks = requests.cast<filev1.UploadFileRequest>();
      responses = [filev1.UploadFileResponse(createdId: Int64(77))];
    } else if (requests.first is filev1.ViewFileRequest) {
      viewedFileId = (requests.first as filev1.ViewFileRequest).fileId.toInt();
      responses = [
        filev1.ViewFileResponse(content: [1, 2]),
        filev1.ViewFileResponse(content: [3, 4]),
      ];
    } else {
      throw StateError('Unexpected stream: ${spec.procedure}');
    }
    return connect.StreamResponse(
      spec,
      connect.Headers(),
      Stream.fromIterable(responses.cast<O>()),
      connect.Headers(),
    );
  }
}
