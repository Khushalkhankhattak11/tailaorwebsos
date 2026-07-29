export 'receipt_printer_stub.dart'
    if (dart.library.html) 'receipt_printer_web.dart';

import 'package:qr/qr.dart';
import '../config/app_content.dart';

String generateQrSvgString(String text, {double size = 100}) {
  try {
    final qrCode = QrCode(
      payload: QrPayload.fromString(text),
      errorCorrectLevel: QrErrorCorrectLevel.low,
    );
    final qrImage = QrImage(qrCode);
    final moduleCount = qrImage.moduleCount;

    final pathBuffer = StringBuffer();
    for (var x = 0; x < moduleCount; x++) {
      for (var y = 0; y < moduleCount; y++) {
        if (qrImage.isDark(y, x)) {
          pathBuffer.write('M$x,${y}h1v1h-1z ');
        }
      }
    }

    return '''
      <svg xmlns="http://www.w3.org/2000/svg" width="${size.toInt()}" height="${size.toInt()}" viewBox="0 0 $moduleCount $moduleCount" shape-rendering="crispEdges">
        <rect width="100%" height="100%" fill="#ffffff"/>
        <path d="$pathBuffer" fill="#000000"/>
      </svg>
    ''';
  } catch (_) {
    return '';
  }
}

String generateReceiptHtml({
  required String customerName,
  required String serial,
  required String date,
  required String totalAmount,
  required String paidAmount,
  required String remainingAmount,
  String instructions = '',
  List<MeasurementInput> measurements = const [],
  Map<String, bool> stylingPreferences = const {},
  bool withClothes = false,
  String fabricName = '',
  String shopName = 'Khattak Clothes House',
}) {
  final cleanName = customerName.isEmpty ? 'Customer' : customerName;
  final cleanSerial = serial.isEmpty ? '-' : serial;
  final cleanDate = date.isEmpty ? '-' : date;

  final measurementRows = measurements
      .where((m) => m.value.trim().isNotEmpty)
      .map((m) => '<div class="measure"><span>${_esc(m.label)}</span><b>${_esc(m.value)}${_esc(m.unit)}</b></div>')
      .join();

  final selectedPrefs = stylingPreferences.entries
      .where((e) => e.value)
      .map((e) => '<div class="pref"><span>${_esc(e.key)}</span><b>Yes</b></div>')
      .join();

  final prefBlock = selectedPrefs.isEmpty
      ? ''
      : '<div class="section"><h2>Styling Preferences</h2><div class="pref-grid">$selectedPrefs</div></div>';

  final instBlock = instructions.trim().isEmpty
      ? ''
      : '<div class="section"><h2>Instructions</h2><p class="note">${_esc(instructions.trim())}</p></div>';

  final fabricBlock = !withClothes
      ? ''
      : '''
        <div class="section">
          <h2>Fabric</h2>
          <div class="item"><span>Fabric: ${_esc(fabricName.isEmpty ? "Standard Fabric" : fabricName)}</span></div>
        </div>
      ''';

  final baseUrl = 'https://tailorwebpanel.web.app';
  final trackingUrl = '$baseUrl/?order=${Uri.encodeComponent(cleanSerial)}';
  final qrSvg = generateQrSvgString(trackingUrl, size: 100);

  final qrBlock = '''
    <div class="qr-block">
      $qrSvg
      <div class="qr-text">Scan QR Code to Track Clothes Progress Live</div>
    </div>
  ''';

  String copy({required bool tailor}) {
    if (tailor) {
      return '''
        <section class="copy tailor">
          <div class="copy-title">TAILOR COPY</div>
          <div class="receipt-head">
            <div><span>Name</span><b>${_esc(cleanName)}</b></div>
            <div class="right"><span>Serial</span><b>${_esc(cleanSerial)}</b></div>
          </div>
          <div class="delivery-row"><span>Delivery Date</span><b>${_esc(cleanDate)}</b></div>
          ${measurementRows.isNotEmpty ? '<div class="section"><h2>Measurements</h2><div class="measure-grid">$measurementRows</div></div>' : ''}
          $fabricBlock
          $prefBlock
          <div class="section">
            <h2>Payment</h2>
            <div class="line total"><span>Total Payment</span><b>$totalAmount</b></div>
            <div class="line"><span>Remaining</span><b>$remainingAmount</b></div>
          </div>
          $instBlock
        </section>
      ''';
    }

    return '''
      <section class="copy customer">
        <div class="copy-title">CUSTOMER COPY</div>
        <div class="receipt-head">
          <div><span>Name</span><b>${_esc(cleanName)}</b></div>
          <div class="right"><span>Serial</span><b>${_esc(cleanSerial)}</b></div>
        </div>
        <div class="delivery-row"><span>Delivery Date</span><b>${_esc(cleanDate)}</b></div>
        $fabricBlock
        <div class="section">
          <h2>Payment Summary</h2>
          <div class="line total"><span>Total Payable</span><b>$totalAmount</b></div>
          <div class="line"><span>Paid Payment</span><b>$paidAmount</b></div>
          <div class="line"><span>Remaining</span><b>$remainingAmount</b></div>
        </div>
        $qrBlock
      </section>
    ''';
  }

  return '''
    <!doctype html>
    <html>
    <head>
      <meta charset="utf-8">
      <title>TailorFlow Receipt</title>
      <style>
        @page { size: A4; margin: 8mm; }
        * { box-sizing: border-box; }
        body {
          background: #f2f2f2;
          color: #111;
          font-family: "Courier New", Courier, monospace;
          font-size: 10px;
          line-height: 1.25;
          margin: 0;
          padding: 10px;
        }
        .paper {
          background: #fff;
          box-shadow: 0 10px 30px rgba(0,0,0,.18);
          margin: 0 auto;
          max-width: 360px;
          min-height: calc(297mm - 16mm);
          padding: 14px 16px;
        }
        .brand {
          border-bottom: 1px dashed #111;
          margin-bottom: 8px;
          padding-bottom: 8px;
          text-align: center;
        }
        .brand h1 { font-family: Arial, sans-serif; font-size: 22px; margin: 0; }
        .brand p { margin: 3px 0 0; }
        .copy { border-bottom: 1px dashed #111; padding: 8px 0 10px; }
        .copy.customer { border-bottom: 0; }
        .copy-title {
          background: #111; color: #fff; font-family: Arial, sans-serif;
          font-size: 11px; font-weight: 700; margin: 0 auto 8px;
          padding: 4px 8px; text-align: center; width: max-content;
        }
        .receipt-head, .delivery-row, .line, .item, .measure, .pref {
          display: flex; justify-content: space-between; gap: 10px;
        }
        .receipt-head { align-items: flex-start; margin-bottom: 4px; }
        .receipt-head > div { display: flex; flex-direction: column; max-width: 50%; }
        .receipt-head .right { align-items: flex-end; text-align: right; }
        .delivery-row { border-bottom: 1px dotted #aaa; padding-bottom: 5px; }
        .receipt-head span, .delivery-row span, .line span, .measure span, .pref span, .item span, .muted { color: #555; }
        h2 { border-bottom: 1px dotted #aaa; font-family: Arial, sans-serif; font-size: 10px; margin: 8px 0 5px; padding-bottom: 3px; text-transform: uppercase; }
        .measure-grid {
          display: grid;
          gap: 4px 8px;
          grid-template-columns: repeat(3, 1fr);
        }
        .pref-grid { display: grid; gap: 3px 10px; grid-template-columns: 1fr; }
        .measure b, .pref b, .line b { font-weight: 700; text-align: right; }
        .receipt-head b, .delivery-row b { font-weight: 700; overflow-wrap: anywhere; }
        .item { border-bottom: 1px dotted #ddd; padding: 4px 0; }
        .line { border-bottom: 1px dotted #ddd; padding: 3px 0; }
        .line.total { border-bottom: 1px dashed #111; border-top: 1px dashed #111; font-size: 11px; margin: 4px 0; padding: 5px 0; }
        .qr-block {
          border-top: 1px dashed #111;
          margin-top: 10px;
          padding-top: 8px;
          text-align: center;
        }
        .qr-block img {
          display: block;
          margin: 0 auto 4px;
        }
        .qr-text {
          color: #222;
          font-family: Arial, sans-serif;
          font-size: 8.5px;
          font-weight: 700;
          letter-spacing: 0.2px;
        }
        .note { margin: 0; white-space: pre-wrap; }
        .thanks { border-top: 1px dashed #111; font-family: Arial, sans-serif; font-size: 10px; font-weight: 700; margin-top: 10px; padding-top: 8px; text-align: center; }
        @media print {
          body { background: #fff; padding: 0; }
          .paper { box-shadow: none; margin: 0 auto; max-width: 360px; min-height: auto; padding: 0; }
        }
      </style>
    </head>
    <body>
      <main class="paper">
        <header class="brand">
          <h1>${_esc(shopName.isEmpty ? "Khattak Clothes House" : shopName)}</h1>
          <p>Quality Tailoring Receipt</p>
        </header>
        ${copy(tailor: true)}
        ${copy(tailor: false)}
        <div class="thanks">Thank you for your order</div>
      </main>
    </body>
    </html>
  ''';
}

String _esc(String val) => val.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;');
