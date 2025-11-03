import 'dart:async';
import 'dart:convert';
import 'package:easy_sse/sse_request_method.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';

class EasySSE {
  final Uri url;
  final Map<String, dynamic>? body;
  final Map<String, String>? header;
  final StreamController streamController;
  final SseRequestMethod sseRequestMethod;

  EasySSE({
    required this.url,
    this.body,
    this.header,
    required this.streamController,
    required this.sseRequestMethod,
  });

  Stream<dynamic> subscribe() {
    final client = http.Client();
    StreamController streamController = StreamController();

    Request request = http.Request(
      (sseRequestMethod == SseRequestMethod.get) ? "get" : "post",
      url,
    );

    if (body != null) {
      request.body = jsonEncode(body);
    }

    if (header != null) {
      header?.forEach((k, v) {
        request.headers[k] = v;
      });
    }

    Future<StreamedResponse> response = client.send(
      Request((sseRequestMethod == SseRequestMethod.get) ? "get" : "post", url),
    );

    response.asStream().listen((streamedResponse) {
      streamedResponse.stream.listen((data) {
        streamController.add(utf8.decode(data));
      });
    });

    return streamController.stream;
  }
}
