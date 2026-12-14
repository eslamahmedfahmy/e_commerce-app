import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shop_app/core/network/api_constant.dart';
import 'package:shop_app/core/network/dio_client.dart';
import 'package:shop_app/core/utils/common/constant.dart';
import 'package:shop_app/main.dart';

/// Records the last request instead of hitting the network.
class _RecordingAdapter implements HttpClientAdapter {
  RequestOptions? last;

  @override
  Future<ResponseBody> fetch(RequestOptions options,
      Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    last = options;
    return ResponseBody.fromString('{}', 200, headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    });
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  testWidgets('MyApp shows the start widget', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp(startWidget: Text('start')));
    await tester.pump();
    expect(find.text('start'), findsOneWidget);
  });

  group('DioClient.api', () {
    late _RecordingAdapter adapter;

    setUp(() {
      adapter = _RecordingAdapter();
      DioClient.api.httpClientAdapter = adapter;
    });

    test('uses the shop base URL and timeouts', () {
      expect(DioClient.api.options.baseUrl, ApiConstant.baseUrl);
      expect(DioClient.api.options.connectTimeout, isNotNull);
      expect(DioClient.api.options.receiveTimeout, isNotNull);
    });

    test('sends the current token on normal requests', () async {
      token = 'abc';
      await DioClient.api.get(ApiConstant.banner);
      expect(adapter.last!.headers['Authorization'], 'abc');
      token = 'def';
      await DioClient.api.get(ApiConstant.banner);
      expect(adapter.last!.headers['Authorization'], 'def');
    });

    test('does not send a token on sign in', () async {
      token = 'abc';
      await DioClient.api.post(ApiConstant.signIn, data: {});
      expect(adapter.last!.headers.containsKey('Authorization'), isFalse);
    });
  });
}
