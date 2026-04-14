import 'dart:io';

import 'package:flutter_html_to_pdf_downloader/flutter_html_to_pdf_downloader.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';

class HtmlToPdfService {
  /// Generates a PDF from [htmlContent] and saves it to the Downloads folder
  /// on Android or shares it on iOS.
  ///
  /// Requires [PdfSnackbar.navigatorKey] to be set for snackbar notifications.
  static Future<void> generateAndSavePdf(String htmlContent) async {
    if (Platform.isAndroid) {
      await _handleAndroid(htmlContent);
    } else if (Platform.isIOS) {
      PdfSnackbar.showInfo("Generating PDF...");
      await _createPdf(htmlContent);
    }
  }

  static Future<void> _handleAndroid(String htmlContent) async {
    final status = await Permission.manageExternalStorage.request();

    if (status.isGranted) {
      await _createPdf(htmlContent);
    } else if (status.isPermanentlyDenied) {
      PdfSnackbar.showError("Permission permanently denied. Please enable it in app settings.");
      await openAppSettings();
    } else {
      PdfSnackbar.showError("Permission denied. Cannot save PDF.");
    }
  }

  static Future<void> _createPdf(String htmlContent) async {
    try {
      final fileName = "report_${DateTime.now().millisecondsSinceEpoch}";
      final tempDir = await getTemporaryDirectory();

      final generatedPdf = await FlutterHtmlToPdf.convertFromHtmlContent(
        htmlContent,
        tempDir.path,
        fileName,
      );

      if (Platform.isAndroid) {
        final saveDir = Directory('/storage/emulated/0/Download');
        if (!await saveDir.exists()) await saveDir.create(recursive: true);

        await File(generatedPdf.path).copy('${saveDir.path}/$fileName.pdf');
        PdfSnackbar.showSuccess("PDF saved to Downloads folder.");
      } else {
        await SharePlus.instance.share(
          ShareParams(files: [XFile(generatedPdf.path)]),
        );
      }
    } on Exception catch (e) {
      PdfSnackbar.showError("Error generating PDF: $e");
    }
  }
}
