import 'dart:async';

import 'package:easy_sse/easy_sse.dart';
import 'package:easy_sse/sse_request_method.dart';

void main() {
  StreamController sseController = StreamController();
  final easySSE = EasySSE(
    url: Uri.parse("https://www.w3schools.com/html/demo_sse.php"),
    streamController: sseController,
    sseRequestMethod: SseRequestMethod.get,
    header: {"Accept": "text/event-stream", "connection": "keep-alive"},
  );

  easySSE.subscribe().listen((data) {
    print(data);
  });
}
