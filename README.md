# flutter_html_to_pdf_downloader

A Flutter package to convert HTML content to PDF and save or share it, with built-in permission handling and snackbar notifications.

## Features

- Convert HTML string, `File`, or file path to a PDF file
- Automatically saves PDF to the **Downloads** folder on Android
- Automatically triggers **share sheet** on iOS
- Built-in **permission handling** for Android external storage
- Common **snackbar notifications** (success, error, info) via a `NavigatorKey` — no `BuildContext` passing required

## Getting started

### 1. Add dependency

```yaml
dependencies:
  flutter_html_to_pdf_downloader: ^0.1.0
```

### 2. Android permissions

Add to `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.MANAGE_EXTERNAL_STORAGE"/>
```

### 3. iOS permissions

Add to `ios/Runner/Info.plist`:

```xml
<key>NSDocumentsFolderUsageDescription</key>
<string>Required to save PDF files.</string>
```

---

## Setup

Register your `NavigatorKey` once in your app so snackbars work without needing a `BuildContext`:

```dart
import 'package:flutter_html_to_pdf_downloader/flutter_html_to_pdf_downloader.dart';

final navigatorKey = GlobalKey<NavigatorState>();

void main() {
  PdfSnackbar.navigatorKey = navigatorKey;
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      home: HomeScreen(),
    );
  }
}
```

---

## Usage

### `HtmlToPdfService.generateAndSavePdf`

The high-level method. Handles permissions, generates the PDF, saves it to Downloads (Android) or shares it (iOS), and shows snackbar feedback automatically.

```dart
await HtmlToPdfService.generateAndSavePdf('<h1>Hello PDF</h1>');
```

---

### `FlutterHtmlToPdf.convertFromHtmlContent`

Converts an HTML string to a PDF `File`.

```dart
final file = await FlutterHtmlToPdf.convertFromHtmlContent(
  '<h1>Hello</h1>',
  targetDirectory,  // e.g. (await getTemporaryDirectory()).path
  'my_report',      // output file name (without extension)
);
// returns File at targetDirectory/my_report.pdf
```

---

### `FlutterHtmlToPdf.convertFromHtmlFile`

Converts an existing HTML `File` to a PDF `File`.

```dart
final htmlFile = File('/path/to/file.html');
final pdfFile = await FlutterHtmlToPdf.convertFromHtmlFile(
  htmlFile,
  targetDirectory,
  'my_report',
);
```

---

### `FlutterHtmlToPdf.convertFromHtmlFilePath`

Converts an HTML file at a given path string to a PDF `File`.

```dart
final pdfFile = await FlutterHtmlToPdf.convertFromHtmlFilePath(
  '/path/to/file.html',
  targetDirectory,
  'my_report',
);
```

---

### `PdfSnackbar`

A utility class for showing floating snackbars using a `NavigatorKey`. Requires `PdfSnackbar.navigatorKey` to be set (see Setup above).

```dart
PdfSnackbar.showSuccess("PDF saved successfully!");
PdfSnackbar.showError("Something went wrong.");
PdfSnackbar.showInfo("Generating PDF...");
```

---

## Error handling

All methods in `HtmlToPdfService` catch exceptions and display them via `PdfSnackbar.showError`. The low-level `FlutterHtmlToPdf` methods can throw:

- `PlatformException` — native conversion failure
- `MissingPluginException` — platform channel not registered

---

## Additional information

- File issues or contribute at the package repository.
- For native Android/iOS PDF rendering, this package uses a `MethodChannel` (`flutter_html_to_pdf`) — ensure the native implementation is registered in your app.
