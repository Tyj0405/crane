import 'package:connectrpc/connect.dart' as connect;
import 'package:crane/api/harbour_api.dart';
import 'package:crane/gen/harbour/company/v1/service.connect.client.dart';
import 'package:crane/gen/harbour/company/v1/service.pb.dart' as cp;
import 'package:crane/gen/harbour/address/v1/service.connect.client.dart';
import 'package:crane/gen/harbour/address/v1/service.pb.dart' as ap;
import 'package:crane/gen/harbour/types/v1/company.pb.dart' as pb;
import 'package:crane/gen/harbour/types/v1/address.pb.dart' as pb;
import 'package:crane/gen/harbour/types/v1/pagination.pb.dart' as pb;
import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'company client reads all pages and preserves separate update masks',
    () async {
      final transport = CompanyTransport();
      final gateway = ConnectCompanyGateway(
        CompanyServiceClient(transport),
        AddressServiceClient(transport),
      );
      final companies = await gateway.listCompanies();
      expect(companies.map((c) => c.id.toInt()), [10, 20]);
      expect(
        transport.requests.whereType<cp.ListCompaniesRequest>().map(
          (r) => r.pagination.page,
        ),
        [1, 2],
      );
      final company = await gateway.getCompany(20);
      await gateway.updateCompany(company);
      expect(
        transport.requests
            .whereType<cp.UpdateCompanyRequest>()
            .last
            .updateMask
            .paths,
        ['name', 'registration_code', 'email', 'phone_number'],
      );
      await gateway.setCompanyAddresses(company);
      expect(
        transport.requests
            .whereType<cp.UpdateCompanyRequest>()
            .last
            .updateMask
            .paths,
        ['addresses'],
      );
      expect(
        await gateway.createCompany(pb.CompanyCreate(name: 'New company')),
        30,
      );
      await gateway.deleteCompany(20);
      expect(
        transport.requests
            .whereType<cp.DeleteCompanyRequest>()
            .single
            .id
            .toInt(),
        20,
      );
    },
  );
  test(
    'address update clears optional text without changing geometry',
    () async {
      final transport = CompanyTransport();
      final gateway = ConnectCompanyGateway(
        CompanyServiceClient(transport),
        AddressServiceClient(transport),
      );
      final address = pb.Address(
        id: Int64(12),
        unitNo: '4',
        address1: 'Road',
        city: 'Klang',
        state: 'Selangor',
        postcode: '41000',
        countryCode: 'MY',
        coordinate: [1, 2],
      );
      await gateway.updateAddress(address);
      final request = transport.requests
          .whereType<ap.UpdateAddressRequest>()
          .single;
      expect(request.updateMask.paths, containsAll(['address_2', 'address_3']));
      expect(request.updateMask.paths, isNot(contains('coordinate')));
      expect(request.info.hasAddress2(), false);
      expect(request.info.hasAddress3(), false);
      expect(request.info.coordinate, [1, 2]);
      expect(await gateway.createAddress(pb.AddressCreate(unitNo: '4')), 40);
    },
  );
}

class CompanyTransport implements connect.Transport {
  final requests = <Object>[];
  @override
  Future<connect.UnaryResponse<I, O>> unary<I extends Object, O extends Object>(
    connect.Spec<I, O> spec,
    I input, [
    connect.CallOptions? options,
  ]) async {
    requests.add(input);
    final Object response;
    if (input is cp.ListCompaniesRequest) {
      response = cp.ListCompaniesResponse(
        results: [pb.Company(id: Int64(input.pagination.page * 10))],
        pagination: pb.PaginationResponse(totalPage: 2),
      );
    } else if (input is cp.GetCompanyRequest) {
      response = cp.GetCompanyResponse(info: pb.Company(id: input.id));
    } else if (input is cp.CreateCompanyRequest) {
      response = cp.CreateCompanyResponse(createdId: Int64(30));
    } else if (input is cp.UpdateCompanyRequest) {
      response = cp.UpdateCompanyResponse();
    } else if (input is cp.DeleteCompanyRequest) {
      response = cp.DeleteCompanyResponse();
    } else if (input is ap.CreateAddressRequest) {
      response = ap.CreateAddressResponse(createdId: Int64(40));
    } else if (input is ap.UpdateAddressRequest) {
      response = ap.UpdateAddressResponse();
    } else {
      throw StateError('Unexpected request');
    }
    return connect.UnaryResponse(
      spec,
      connect.Headers(),
      response as O,
      connect.Headers(),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
