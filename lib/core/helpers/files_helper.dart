import 'package:universal_html/html.dart' as universal_html;
import 'dart:typed_data';

class FilesHelper{

  static String ? mimeType;
  /*
  static String determineMimeType() {
    switch (mimeType!.toLowerCase()) {
      case 'csv':
        return 'text/csv';
      case 'pdf':
        return 'application/pdf';
      case 'txt':
        return 'text/plain';
      default:
        return 'application/octet-stream';
    }
  }*/


  static void downloadFileBlob({
  required List<int> list,
  required String fileName,
}){
    Uint8List uint8list = Uint8List.fromList(list);

    // Create a Blob object
    final blob = universal_html.Blob([uint8list], mimeType);

    // Generate a URL for the Blob
    final url = universal_html.Url.createObjectUrlFromBlob(blob);

    // Create an anchor element and configure it
    final anchor = universal_html.AnchorElement(href: url)
      ..download = fileName // Set the suggested file name
      ..style.display = 'none'; // Hide the anchor element

    // Add the anchor element to the document
    universal_html.document.body?.append(anchor);

    // Trigger the "Save As" dialog by simulating a click
    anchor.click();

    // Clean up: remove the anchor element and release the object URL
    anchor.remove();
    universal_html.Url.revokeObjectUrl(url);
  }
}