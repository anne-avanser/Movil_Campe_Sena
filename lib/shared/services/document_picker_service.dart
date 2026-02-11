import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class DocumentPickerService {
  final ImagePicker _picker = ImagePicker();

  /// PDF (picker del sistema)
  Future<File?> pickPdf() async {
    try {
      final res = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ["pdf"],
        withData: false,
      );

      if (res == null || res.files.isEmpty) return null;

      final path = res.files.single.path;
      if (path == null || path.isEmpty) return null;

      return File(path);
    } catch (_) {
      return null;
    }
  }

  /// Tomar foto (pide permiso al tocar)
  Future<File?> takePhoto() async {
    final ok = await _ensureCameraPermission();
    if (!ok) return null;

    try {
      final xfile = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );
      if (xfile == null) return null;

      return File(xfile.path);
    } catch (_) {
      return null;
    }
  }

  /// Galería (opcional)
  Future<File?> pickPhotoFromGallery() async {
    final ok = await _ensureGalleryPermissionIfNeeded();
    if (!ok) return null;

    try {
      final xfile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (xfile == null) return null;

      return File(xfile.path);
    } catch (_) {
      return null;
    }
  }

  Future<bool> _ensureCameraPermission() async {
    final status = await Permission.camera.status;
    if (status.isGranted) return true;

    final req = await Permission.camera.request();
    if (req.isGranted) return true;

    if (req.isPermanentlyDenied) {
      await openAppSettings();
    }
    return false;
  }

  Future<bool> _ensureGalleryPermissionIfNeeded() async {
    if (Platform.isIOS) {
      final status = await Permission.photos.status;
      if (status.isGranted || status.isLimited) return true;

      final req = await Permission.photos.request();
      if (req.isGranted || req.isLimited) return true;

      if (req.isPermanentlyDenied) {
        await openAppSettings();
      }
      return false;
    }
    // Android: normalmente funciona sin permisos extra usando picker moderno
    return true;
  }
}
