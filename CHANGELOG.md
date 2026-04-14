## 0.1.0

- Initial release by Jatin Kalwar
- Convert HTML string, `File`, or file path to a PDF file via `FlutterHtmlToPdf`
- `HtmlToPdfService.generateAndSavePdf` — high-level method with full permission handling
- Automatically saves PDF to the Downloads folder on Android
- Automatically triggers share sheet on iOS via `share_plus`
- Built-in `MANAGE_EXTERNAL_STORAGE` permission handling with permanently denied fallback
- `PdfSnackbar` utility — success, error, and info snackbars using `NavigatorKey` (no `BuildContext` required)
