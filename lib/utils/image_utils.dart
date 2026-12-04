import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';

/// Profile photos are stored as base64 so they work on web and mobile
/// (web has no real file paths). Legacy file-path values are ignored.
ImageProvider? profileImageProvider(String? stored) {
  if (stored == null || stored.isEmpty) return null;
  try {
    return MemoryImage(base64Decode(stored));
  } catch (_) {
    return null;
  }
}

String encodeImage(Uint8List bytes) => base64Encode(bytes);
