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
import 'package:crane/gen/harbour/shipping/movement/v1/get_shipping_movement.pb.dart'
    as movementv1;
import 'package:crane/gen/harbour/shipping/movement/v1/service.connect.client.dart';
import 'package:crane/gen/harbour/shipping/movement/v1/service.pb.dart'
    as movementv1;
import 'package:crane/gen/harbour/types/v1/cargo.pb.dart' as typesv1;
import 'package:crane/gen/harbour/types/v1/file.pb.dart' as typesv1;
import 'package:crane/gen/harbour/types/v1/shipping.pb.dart' as typesv1;
import 'package:crane/gen/harbour/types/v1/vessel.pb.dart' as typesv1;
import 'package:crane/operations/models.dart';
import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'shipping item edit, photo append and removal preserve optional fields',
    () async {
      final transport = _ShippingTransport();
      final api = _gateway(transport);
      await api.updateShippingItem(91, cargoId: 5, remarks: '');
      final edit =
          transport.mutations.last as shippingv1.UpdateShippingListItemRequest;
      expect(edit.id.toInt(), 91);
      expect(edit.item.cargoId.toInt(), 5);
      expect(edit.item.hasRemarks(), true);
      expect(edit.item.remarks, '');
      final photo = ShippingImageUpload(
        filename: 'test.jpg',
        mimetype: 'image/jpeg',
        bytes: Uint8List.fromList([1, 2, 3]),
      );
      await api.updateShippingItem(91, photos: [photo]);
      final append =
          transport.mutations.last as shippingv1.UpdateShippingListItemRequest;
      expect(append.item.hasCargoId(), false);
      expect(append.item.hasRemarks(), false);
      expect(append.item.images.single.fileId.toInt(), 77);
      await api.removeShippingItem(91);
      expect(
        (transport.mutations.last as shippingv1.RemoveShippingListItemRequest)
            .id
            .toInt(),
        91,
      );
    },
  );

  test(
    'movement management sends correct IDs, type and uploaded file references',
    () async {
      final transport = _ShippingTransport();
      final api = _gateway(transport);
      for (final type in CargoMovementType.values) {
        final movement = CargoMovement(
          id: 20,
          type: type,
          shippingLabelId: 20,
          vesselId: 209,
          vesselName: 'Vessel',
          createdAt: DateTime(2026),
          items: [],
        );
        await api.updateMovement(movement, 210, '');
        final update =
            transport.mutations.last
                as movementv1.UpdateShippingMovementInfoRequest;
        expect(update.shippingListId.toInt(), 20);
        expect(update.info.vesselId.toInt(), 210);
        expect(update.info.hasRemarks(), true);
        expect(
          update.movementType.value,
          type == CargoMovementType.onloading ? 1 : 2,
        );
        await api.updateMovementItem(
          movement,
          ShippingListItem(
            id: 91,
            cargoId: 5,
            cargoName: 'Cargo',
            remarks: 'updated',
            pendingImages: [
              ShippingImageUpload(
                filename: 'photo.jpg',
                mimetype: 'image/jpeg',
                bytes: Uint8List.fromList([1, 2, 3]),
              ),
            ],
          ),
        );
        final item =
            transport.mutations.last
                as movementv1.UpdateShippingMovementItemRequest;
        expect(item.id.toInt(), 91);
        expect(item.item.cargoId.toInt(), 5);
        expect(item.item.images.single.fileId.toInt(), 77);
        await api.removeMovementPhoto(movement, 91, 77);
        expect(
          (transport.mutations.last
                  as movementv1.RemoveShippingMovementItemImageRequest)
              .fileId
              .toInt(),
          77,
        );
        await api.removeMovementItem(movement, 91);
        expect(
          (transport.mutations.last
                  as movementv1.RemoveShippingMovementItemRequest)
              .id
              .toInt(),
          91,
        );
        await api.removeMovement(movement);
        expect(
          (transport.mutations.last as movementv1.RemoveShippingMovementRequest)
              .shippingListId
              .toInt(),
          20,
        );
      }
    },
  );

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
      ]);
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
      expect(transport.created!.info.items[0].images.single.fileId.toInt(), 77);
      expect(transport.created!.info.items[1].images, isEmpty);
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

  test('movement submits selected vessel and uploaded photos', () async {
    final transport = _ShippingTransport();
    final api = _gateway(transport);
    final vessels = await api.listMovementVessels();
    expect(vessels, {209: 'Database vessel'});
    final movement = CargoMovement(
      id: 20,
      type: CargoMovementType.unloading,
      shippingLabelId: 20,
      vesselId: vessels.keys.single,
      vesselName: vessels.values.single,
      createdAt: DateTime(2026, 11, 17),
      items: _draft([
        ShippingImageUpload(
          filename: 'unloading.png',
          mimetype: 'image/png',
          bytes: Uint8List.fromList([1, 2, 3]),
        ),
      ]).items,
    );
    await api.progressShippingMovement(movement);
    expect(transport.uploads, 1);
    expect(transport.progressed!.vesselId.toInt(), 209);
    expect(transport.progressed!.shippingListId.toInt(), 20);
    expect(transport.progressed!.items.first.images.single.fileId.toInt(), 77);
    expect(transport.progressed!.items.last.images, isEmpty);

    final details = await api.getShippingMovement(movement);
    expect(details.type, CargoMovementType.unloading);
    expect(details.items.single.images.single.file.id, 77);
  });

  test('shipping management passes label, item and file IDs', () async {
    final transport = _ShippingTransport();
    final api = _gateway(transport);
    await api.updateShippingLabel(20, (
      companyId: 101,
      shippingCompanyId: 102,
      remarks: '',
    ));
    expect(transport.updated!.id.toInt(), 20);
    expect(transport.updated!.info.companyId.toInt(), 101);
    expect(transport.updated!.info.shippingCompanyId.toInt(), 102);
    expect(transport.updated!.info.hasRemarks(), isTrue);
    await api.removeShippingLabelPhoto(91, 77);
    expect(transport.removedPhoto!.itemId.toInt(), 91);
    expect(transport.removedPhoto!.fileId.toInt(), 77);
    await api.deleteShippingLabel(20);
    expect(transport.deleted!.id.toInt(), 20);
  });
}

ConnectShippingGateway _gateway(connect.Transport transport) =>
    ConnectShippingGateway(
      ShippingListServiceClient(transport),
      ShippingMovementServiceClient(transport),
      FileServiceClient(transport),
    );

ShippingLabel _draft(List<ShippingImageUpload> photos) => ShippingLabel(
  id: 0,
  companyId: 101,
  companyName: 'Cargo Company',
  shippingCompanyId: 102,
  shippingCompanyName: 'Shipping Company',
  createdAt: DateTime(2026, 11, 17),
  routes: const [],
  items: [
    ShippingListItem(
      id: 0,
      cargoId: 5,
      cargoName: 'Computers',
      pendingImages: photos,
    ),
    const ShippingListItem(id: 0, cargoId: 6, cargoName: 'Chairs'),
  ],
);

class _ShippingTransport implements connect.Transport {
  final mutations = <Object>[];
  var uploads = 0;
  var creates = 0;
  var failFirstCreate = false;
  int? viewedFileId;
  shippingv1.CreateShippingListRequest? created;
  shippingv1.UpdateShippingListInfoRequest? updated;
  shippingv1.RemoveShippingListItemImageRequest? removedPhoto;
  shippingv1.DeleteShippingListRequest? deleted;
  movementv1.ProgressShippingMovementRequest? progressed;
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
    } else if (input is shippingv1.UpdateShippingListInfoRequest) {
      updated = input;
      response = shippingv1.UpdateShippingListInfoResponse();
    } else if (input is shippingv1.RemoveShippingListItemImageRequest) {
      removedPhoto = input;
      response = shippingv1.RemoveShippingListItemImageResponse();
    } else if (input is shippingv1.DeleteShippingListRequest) {
      deleted = input;
      response = shippingv1.DeleteShippingListResponse();
    } else if (input is shippingv1.UpdateShippingListItemRequest) {
      mutations.add(input);
      response = shippingv1.UpdateShippingListItemResponse();
    } else if (input is shippingv1.RemoveShippingListItemRequest) {
      mutations.add(input);
      response = shippingv1.RemoveShippingListItemResponse();
    } else if (input is movementv1.UpdateShippingMovementInfoRequest) {
      mutations.add(input);
      response = movementv1.UpdateShippingMovementInfoResponse();
    } else if (input is movementv1.UpdateShippingMovementItemRequest) {
      mutations.add(input);
      response = movementv1.UpdateShippingMovementItemResponse();
    } else if (input is movementv1.RemoveShippingMovementRequest) {
      mutations.add(input);
      response = movementv1.RemoveShippingMovementResponse();
    } else if (input is movementv1.RemoveShippingMovementItemRequest) {
      mutations.add(input);
      response = movementv1.RemoveShippingMovementItemResponse();
    } else if (input is movementv1.RemoveShippingMovementItemImageRequest) {
      mutations.add(input);
      response = movementv1.RemoveShippingMovementItemImageResponse();
    } else if (input is movementv1.ListShippingMovementVesselsRequest) {
      response = movementv1.ListShippingMovementVesselsResponse(
        vessels: [
          typesv1.VesselReference(id: Int64(209), name: 'Database vessel'),
        ],
      );
    } else if (input is movementv1.ProgressShippingMovementRequest) {
      progressed = input;
      response = movementv1.ProgressShippingMovementResponse();
    } else if (input is shippingv1.GetShippingListRequest) {
      response = shippingv1.GetShippingListResponse(
        shippingList: shippingget.ShippingListDetails(
          info: typesv1.ShippingList(id: Int64(20)),
          movements: [
            for (final type in [
              typesv1.ShippingMovementType.SHIPPING_MOVEMENT_TYPE_ONLOADING,
              typesv1.ShippingMovementType.SHIPPING_MOVEMENT_TYPE_UNLOADING,
            ])
              movementv1.ShippingMovementDetails(
                shippingMovement: typesv1.ShippingMovement(
                  id: Int64(20),
                  shippingLabelId: Int64(20),
                  movementType: type,
                ),
                items: [
                  if (type ==
                      typesv1
                          .ShippingMovementType
                          .SHIPPING_MOVEMENT_TYPE_UNLOADING)
                    typesv1.ShippingMovementItem(
                      id: Int64(91),
                      cargo: typesv1.CargoReference(id: Int64(5)),
                      images: [
                        typesv1.ImageEvidenceReference(
                          file: typesv1.FileReference(id: Int64(77)),
                        ),
                      ],
                    ),
                ],
              ),
          ],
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
