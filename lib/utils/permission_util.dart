import 'dart:io';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/foundation.dart';

class PermissionUtil {
  /// Requests microphone and storage permissions.
  static Future<void> requestAppPermissions() async {
    try {
      Map<Permission, PermissionStatus> statuses = await [
        Permission.microphone,
        Permission.storage,
      ].request();
      
      bool storageGranted = statuses[Permission.storage] == PermissionStatus.granted;
      // On Android 13+ (API 33+), Permission.storage might be denied but it's not needed if using other APIs,
      // but path_provider handles app specific docs. For explicit external storage directory:
      if (storageGranted || (Platform.isAndroid && await Permission.manageExternalStorage.isGranted)) {
         // Create the folder
         await createRecordingsFolder();
      } else {
         // Fallback and try to create it anyway, sometimes scoped storage allows it in specific dirs
         await createRecordingsFolder();
         debugPrint("Storage permission status: ${statuses[Permission.storage]}");
      }
      
      if (statuses[Permission.microphone] != PermissionStatus.granted) {
        debugPrint("Microphone permission denied");
      }
    } catch (e) {
      debugPrint("Error requesting permissions: $e");
    }
  }

  /// Creates a 'Recordings' folder in the external storage directory.
  static Future<void> createRecordingsFolder() async {
    try {
      Directory? externalDir;
      if (Platform.isAndroid) {
        // App-specific external storage directory (usually requested by clean architecture without scoped storage issues)
        externalDir = await getExternalStorageDirectory();
      } else if (Platform.isIOS) {
        externalDir = await getApplicationDocumentsDirectory();
      }
      
      if (externalDir != null) {
        final String folderPath = '${externalDir.path}/Recordings';
        final Directory recordingsFolder = Directory(folderPath);

        if (await recordingsFolder.exists()) {
          debugPrint("Recordings folder already exists at: $folderPath");
        } else {
          await recordingsFolder.create(recursive: true);
          debugPrint("Recordings folder created at: $folderPath");
        }
      }
    } catch (e) {
      debugPrint("Error creating Recordings folder: $e");
    }
  }
}
