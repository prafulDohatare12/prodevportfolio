import 'dart:html' as html;
import 'package:flutter/services.dart' show rootBundle;

class ResumeDownloader {
  static Future<void> downloadResume() async {
    // Load the PDF from assets
    final bytes = await rootBundle.load("assets/resume.pdf");
    final blob = html.Blob([bytes.buffer.asUint8List()]);
    final url = html.Url.createObjectUrlFromBlob(blob);

    // Trigger download
    final anchor = html.AnchorElement(href: url)
      ..download =
          "My_Resume.pdf" // 👈 filename
      ..click();

    html.Url.revokeObjectUrl(url);
  }
}
