// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use

import 'dart:js' as js;

void printReceiptHtml(String receiptHtml) {
  final newWindow = js.context.callMethod('open', ['', '_blank']);
  if (newWindow == null) return;
  final window = newWindow as js.JsObject;
  final document = window['document'] as js.JsObject;
  document.callMethod('open');
  document.callMethod('write', [receiptHtml]);
  document.callMethod('close');
  window.callMethod('focus');
  window.callMethod('print');
}
